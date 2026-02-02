from langchain_chroma import Chroma
from langchain_core.documents import Document
from utils.config_handler import chroma_conf
from model.factory import embed_model
from langchain_text_splitters import RecursiveCharacterTextSplitter
from utils.path_tool import get_abs_path
from utils.file_handler import pdf_loader, txt_loader, listdir_with_allowed_type, get_file_md5_hex
from utils.logger_handler import logger
import os

# 混合检索相关导入
from langchain_classic.retrievers import EnsembleRetriever
from langchain_classic.retrievers import ContextualCompressionRetriever
from langchain_classic.retrievers.document_compressors import CrossEncoderReranker
from langchain_community.retrievers import BM25Retriever
from sentence_transformers import CrossEncoder


class VectorStoreService:
    def __init__(self):
        self.vector_store = Chroma(
            collection_name=chroma_conf["collection_name"],
            embedding_function=embed_model,
            persist_directory=chroma_conf["persist_directory"],
        )

        self.spliter = RecursiveCharacterTextSplitter(
            chunk_size=chroma_conf["chunk_size"],
            chunk_overlap=chroma_conf["chunk_overlap"],
            separators=chroma_conf["separators"],
            length_function=len,
        )
        
        # 初始化BM25检索器（延迟加载）
        self.bm25_retriever = None
        self.all_documents = []  # 存储所有文档用于BM25
        self.cross_encoder = None  # 重排序模型

    def _get_all_documents_from_vector_store(self):
        """从向量库获取所有文档用于BM25"""
        try:
            # 获取向量库中的所有文档
            # 使用一个通用查询来获取尽可能多的文档
            all_docs = self.vector_store.similarity_search("", k=1000)  # 获取大量文档
            logger.info(f"从向量库获取了 {len(all_docs)} 个文档用于BM25")
            return all_docs
        except Exception as e:
            logger.error(f"从向量库获取文档失败: {str(e)}")
            return []
    
    def _init_bm25_retriever(self):
        """初始化BM25检索器"""
        # 如果内存中没有文档，尝试从向量库获取
        if not self.all_documents:
            self.all_documents = self._get_all_documents_from_vector_store()
            
        if not self.all_documents:
            logger.warning("没有文档可用于初始化BM25检索器")
            return None
            
        try:
            self.bm25_retriever = BM25Retriever.from_documents(self.all_documents)
            self.bm25_retriever.k = chroma_conf["k"] * 2  # 获取更多结果用于混合
            logger.info("BM25检索器初始化成功")
            return self.bm25_retriever
        except Exception as e:
            logger.error(f"BM25检索器初始化失败: {str(e)}")
            return None
    
    def _init_cross_encoder(self):
        """初始化交叉编码器用于重排序"""
        try:
            model_name = chroma_conf.get("reranker_model", "cross-encoder/ms-marco-MiniLM-L-6-v2")
            self.cross_encoder = CrossEncoder(model_name)
            logger.info(f"交叉编码器初始化成功: {model_name}")
            return self.cross_encoder
        except Exception as e:
            logger.error(f"交叉编码器初始化失败: {str(e)}")
            return None
    
    def get_retriever(self):
        """获取混合检索器"""
        retrieval_strategy = chroma_conf.get("retrieval_strategy", "hybrid")
        
        # 基础向量检索器
        vector_retriever = self.vector_store.as_retriever(
            search_kwargs={"k": chroma_conf["k"] * 2}  # 获取更多结果用于重排序
        )
        
        if retrieval_strategy == "vector_only":
            logger.info("使用纯向量检索策略")
            return vector_retriever
        
        # 初始化BM25检索器（如果需要）
        if retrieval_strategy in ["hybrid", "keyword_only"]:
            if self.bm25_retriever is None:
                self._init_bm25_retriever()
        
        if retrieval_strategy == "keyword_only":
            logger.info("使用纯关键词检索策略")
            return self.bm25_retriever if self.bm25_retriever else vector_retriever
        
        # 混合检索策略
        logger.info("使用混合检索策略")
        if not self.bm25_retriever:
            logger.warning("BM25检索器未初始化，回退到纯向量检索")
            return vector_retriever
        
        # 创建混合检索器
        hybrid_weights = chroma_conf.get("hybrid_weights", {"vector": 0.6, "keyword": 0.4})
        ensemble_retriever = EnsembleRetriever(
            retrievers=[vector_retriever, self.bm25_retriever],
            weights=[hybrid_weights["vector"], hybrid_weights["keyword"]]
        )
        
        # 检查是否需要重排序
        if chroma_conf.get("enable_reranking", True):
            if self.cross_encoder is None:
                self._init_cross_encoder()
            
            if self.cross_encoder:
                reranker_top_n = chroma_conf.get("reranker_top_n", 5)
                compressor = CrossEncoderReranker(
                    model=self.cross_encoder, 
                    top_n=reranker_top_n
                )
                compression_retriever = ContextualCompressionRetriever(
                    base_compressor=compressor,
                    base_retriever=ensemble_retriever
                )
                logger.info(f"混合检索器已启用重排序 (top_n={reranker_top_n})")
                return compression_retriever
        
        logger.info("混合检索器已创建（无重排序）")
        return ensemble_retriever

    def load_document(self):
        """
        从数据文件夹内读取数据文件，转为向量存入向量库
        要计算文件的MD5做去重
        :return: None
        """

        def check_md5_hex(md5_for_check: str):
            if not os.path.exists(get_abs_path(chroma_conf["md5_hex_store"])):
                # 创建文件
                open(get_abs_path(chroma_conf["md5_hex_store"]), "w", encoding="utf-8").close()
                return False            # md5 没处理过

            with open(get_abs_path(chroma_conf["md5_hex_store"]), "r", encoding="utf-8") as f:
                for line in f.readlines():
                    line = line.strip()
                    if line == md5_for_check:
                        return True     # md5 处理过

                return False            # md5 没处理过

        def save_md5_hex(md5_for_check: str):
            with open(get_abs_path(chroma_conf["md5_hex_store"]), "a", encoding="utf-8") as f:
                f.write(md5_for_check + "\n")

        def get_file_documents(read_path: str):
            if read_path.endswith("txt"):
                return txt_loader(read_path)

            if read_path.endswith("pdf"):
                return pdf_loader(read_path)

            return []

        allowed_files_path: list[str] = listdir_with_allowed_type(
            get_abs_path(chroma_conf["data_path"]),
            tuple(chroma_conf["allow_knowledge_file_type"]),
        )

        for path in allowed_files_path:
            # 获取文件的MD5
            md5_hex = get_file_md5_hex(path)

            if check_md5_hex(md5_hex):
                logger.info(f"[加载知识库]{path}内容已经存在知识库内，跳过")
                continue

            try:
                documents: list[Document] = get_file_documents(path)

                if not documents:
                    logger.warning(f"[加载知识库]{path}内没有有效文本内容，跳过")
                    continue

                split_document: list[Document] = self.spliter.split_documents(documents)

                if not split_document:
                    logger.warning(f"[加载知识库]{path}分片后没有有效文本内容，跳过")
                    continue

                # 将内容存入向量库
                self.vector_store.add_documents(split_document)
                
                # 保存文档用于BM25检索
                self.all_documents.extend(split_document)

                # 记录这个已经处理好的文件的md5，避免下次重复加载
                save_md5_hex(md5_hex)

                logger.info(f"[加载知识库]{path} 内容加载成功")
            except Exception as e:
                # exc_info为True会记录详细的报错堆栈，如果为False仅记录报错信息本身
                logger.error(f"[加载知识库]{path}加载失败：{str(e)}", exc_info=True)
                continue


if __name__ == '__main__':
    vs = VectorStoreService()

    vs.load_document()

    retriever = vs.get_retriever()

    res = retriever.invoke("迷路")
    for r in res:
        print(r.page_content)
        print("-"*20)


