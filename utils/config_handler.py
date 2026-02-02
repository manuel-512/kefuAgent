"""
配置文件处理器
用于加载和管理各种YAML配置文件
"""
import yaml
from utils.path_tool import get_abs_path


def load_rag_config(config_path: str=get_abs_path("config/rag.yml"), encoding: str="utf-8"):
    """加载RAG配置"""
    with open(config_path, "r", encoding=encoding) as f:
        return yaml.load(f, Loader=yaml.FullLoader)


def load_chroma_config(config_path: str=get_abs_path("config/chroma.yml"), encoding: str="utf-8"):
    """加载ChromaDB配置"""
    with open(config_path, "r", encoding=encoding) as f:
        return yaml.load(f, Loader=yaml.FullLoader)


def load_prompts_config(config_path: str=get_abs_path("config/prompts.yml"), encoding: str="utf-8"):
    """加载提示词配置"""
    with open(config_path, "r", encoding=encoding) as f:
        return yaml.load(f, Loader=yaml.FullLoader)


def load_agent_config(config_path: str=get_abs_path("config/agent.yml"), encoding: str="utf-8"):
    """加载Agent配置"""
    with open(config_path, "r", encoding=encoding) as f:
        return yaml.load(f, Loader=yaml.FullLoader)


def load_postgres_config(config_path: str=get_abs_path("config/postgres.yml"), encoding: str="utf-8"):
    """加载PostgreSQL数据库配置"""
    try:
        with open(config_path, "r", encoding=encoding) as f:
            return yaml.load(f, Loader=yaml.FullLoader)
    except FileNotFoundError:
        # 如果配置文件不存在，返回默认配置
        default_config = {
            "database": {
                "host": "localhost",
                "port": 5432,
                "database": "kefu_db",
                "username": "postgres",
                "password": "123456",
                "schema": "public"
            },
            "connection_pool": {
                "min_connections": 1,
                "max_connections": 10,
                "connection_timeout": 30,
                "idle_timeout": 300
            }
        }
        return default_config


# 全局配置实例
rag_conf = load_rag_config()
chroma_conf = load_chroma_config()
prompts_conf = load_prompts_config()
agent_conf = load_agent_config()
postgres_conf = load_postgres_config()


if __name__ == '__main__':
    print("RAG配置模型:", rag_conf.get("chat_model_name"))
    print("PostgreSQL配置数据库:", postgres_conf.get("database", {}).get("database"))
