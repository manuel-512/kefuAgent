"""
PostgreSQL数据库连接处理器
用于连接和操作kefu_db数据库
"""

import psycopg2
from psycopg2 import pool
from psycopg2.extras import RealDictCursor
import logging
import time
from typing import Any, Dict, List, Optional, Tuple, Union
from contextlib import contextmanager

from utils.config_handler import load_postgres_config
from utils.logger_handler import get_logger

# 设置日志
logger = get_logger("postgres_handler")


class PostgresHandler:
    """PostgreSQL数据库处理器"""
    
    def __init__(self, config: Optional[Dict] = None):
        """
        初始化PostgreSQL处理器
        
        Args:
            config: PostgreSQL配置字典，如果为None则从配置文件加载
        """
        self.config = config or load_postgres_config()
        self.db_config = self.config.get("database", {})
        self.pool_config = self.config.get("connection_pool", {})
        self.connection_params = self.config.get("connection_params", {})
        self.retry_config = self.config.get("retry", {})
        
        # 连接池
        self.connection_pool = None
        self._init_connection_pool()
        
        logger.info(f"PostgreSQL处理器初始化完成，连接数据库: {self.db_config.get('database')}")
    
    def _init_connection_pool(self):
        """初始化数据库连接池"""
        try:
            # 构建连接参数
            conn_params = {
                "host": self.db_config.get("host", "localhost"),
                "port": self.db_config.get("port", 5432),
                "database": self.db_config.get("database", "kefu_db"),
                "user": self.db_config.get("username", "postgres"),
                "password": self.db_config.get("password", ""),
                **self.connection_params
            }
            
            # 创建连接池
            self.connection_pool = pool.SimpleConnectionPool(
                minconn=self.pool_config.get("min_connections", 1),
                maxconn=self.pool_config.get("max_connections", 10),
                **conn_params
            )
            
            logger.info("数据库连接池初始化成功")
            
        except Exception as e:
            logger.error(f"初始化数据库连接池失败: {e}")
            raise
    
    @contextmanager
    def get_connection(self):
        """获取数据库连接（上下文管理器）"""
        connection = None
        try:
            connection = self.connection_pool.getconn()
            yield connection
        except Exception as e:
            logger.error(f"获取数据库连接失败: {e}")
            raise
        finally:
            if connection:
                self.connection_pool.putconn(connection)
    
    @contextmanager
    def get_cursor(self, connection=None, dict_cursor: bool = True):
        """获取数据库游标（上下文管理器）"""
        cursor = None
        own_connection = False
        
        try:
            if connection is None:
                connection = self.connection_pool.getconn()
                own_connection = True
            
            if dict_cursor:
                cursor = connection.cursor(cursor_factory=RealDictCursor)
            else:
                cursor = connection.cursor()
            
            yield cursor
            
            connection.commit()
            
        except Exception as e:
            if connection:
                connection.rollback()
            logger.error(f"数据库操作失败: {e}")
            raise
        finally:
            if cursor:
                cursor.close()
            if own_connection and connection:
                self.connection_pool.putconn(connection)
    
    def execute_query(self, query: str, params: Optional[Tuple] = None, 
                     fetch: bool = True, dict_cursor: bool = True) -> Union[List[Dict], int, None]:
        """
        执行SQL查询
        
        Args:
            query: SQL查询语句
            params: 查询参数
            fetch: 是否获取结果
            dict_cursor: 是否使用字典游标
            
        Returns:
            查询结果或影响的行数
        """
        max_attempts = self.retry_config.get("max_attempts", 3)
        delay = self.retry_config.get("delay", 1)
        
        for attempt in range(max_attempts):
            try:
                with self.get_cursor(dict_cursor=dict_cursor) as cursor:
                    cursor.execute(query, params)
                    
                    if fetch and query.strip().upper().startswith("SELECT"):
                        result = cursor.fetchall()
                        logger.debug(f"查询成功，返回 {len(result)} 条记录")
                        return result
                    elif fetch and query.strip().upper().startswith(("INSERT", "UPDATE", "DELETE")):
                        result = cursor.rowcount
                        logger.debug(f"操作成功，影响 {result} 行")
                        return result
                    else:
                        logger.debug("执行成功")
                        return None
                        
            except Exception as e:
                if attempt == max_attempts - 1:
                    logger.error(f"查询执行失败（尝试{max_attempts}次）: {e}")
                    raise
                
                logger.warning(f"查询执行失败，第{attempt + 1}次重试: {e}")
                time.sleep(delay * (2 ** attempt))  # 指数退避
    
    def fetch_one(self, query: str, params: Optional[Tuple] = None, 
                 dict_cursor: bool = True) -> Optional[Dict]:
        """
        获取单条记录
        
        Args:
            query: SQL查询语句
            params: 查询参数
            dict_cursor: 是否使用字典游标
            
        Returns:
            单条记录或None
        """
        try:
            with self.get_cursor(dict_cursor=dict_cursor) as cursor:
                cursor.execute(query, params)
                result = cursor.fetchone()
                return result
        except Exception as e:
            logger.error(f"获取单条记录失败: {e}")
            raise
    
    def fetch_all(self, query: str, params: Optional[Tuple] = None,
                 dict_cursor: bool = True) -> List[Dict]:
        """
        获取所有记录
        
        Args:
            query: SQL查询语句
            params: 查询参数
            dict_cursor: 是否使用字典游标
            
        Returns:
            所有记录列表
        """
        try:
            with self.get_cursor(dict_cursor=dict_cursor) as cursor:
                cursor.execute(query, params)
                result = cursor.fetchall()
                return result
        except Exception as e:
            logger.error(f"获取所有记录失败: {e}")
            raise
    
    def insert(self, table: str, data: Dict, return_id: bool = False) -> Optional[int]:
        """
        插入数据
        
        Args:
            table: 表名
            data: 数据字典
            return_id: 是否返回插入的ID
            
        Returns:
            插入的ID（如果return_id为True）
        """
        columns = ", ".join(data.keys())
        placeholders = ", ".join(["%s"] * len(data))
        values = tuple(data.values())
        
        query = f"INSERT INTO {table} ({columns}) VALUES ({placeholders})"
        
        if return_id:
            query += " RETURNING id"
        
        try:
            with self.get_cursor(dict_cursor=False) as cursor:
                cursor.execute(query, values)
                
                if return_id:
                    result = cursor.fetchone()
                    return result[0] if result else None
                else:
                    return cursor.rowcount
                    
        except Exception as e:
            logger.error(f"插入数据失败: {e}")
            raise
    
    def update(self, table: str, data: Dict, condition: str, 
              condition_params: Optional[Tuple] = None) -> int:
        """
        更新数据
        
        Args:
            table: 表名
            data: 更新的数据字典
            condition: WHERE条件
            condition_params: 条件参数
            
        Returns:
            影响的行数
        """
        set_clause = ", ".join([f"{key} = %s" for key in data.keys()])
        values = tuple(data.values())
        
        if condition_params:
            values += condition_params
        
        query = f"UPDATE {table} SET {set_clause} WHERE {condition}"
        
        try:
            with self.get_cursor(dict_cursor=False) as cursor:
                cursor.execute(query, values)
                return cursor.rowcount
        except Exception as e:
            logger.error(f"更新数据失败: {e}")
            raise
    
    def delete(self, table: str, condition: str, 
              condition_params: Optional[Tuple] = None) -> int:
        """
        删除数据
        
        Args:
            table: 表名
            condition: WHERE条件
            condition_params: 条件参数
            
        Returns:
            影响的行数
        """
        query = f"DELETE FROM {table} WHERE {condition}"
        
        try:
            with self.get_cursor(dict_cursor=False) as cursor:
                cursor.execute(query, condition_params)
                return cursor.rowcount
        except Exception as e:
            logger.error(f"删除数据失败: {e}")
            raise
    
    def get_table_info(self, table_name: str) -> List[Dict]:
        """
        获取表结构信息
        
        Args:
            table_name: 表名
            
        Returns:
            表结构信息列表
        """
        query = """
        SELECT 
            column_name,
            data_type,
            is_nullable,
            column_default,
            character_maximum_length,
            numeric_precision,
            numeric_scale
        FROM information_schema.columns
        WHERE table_name = %s
        ORDER BY ordinal_position
        """
        
        return self.fetch_all(query, (table_name,))
    
    def get_all_tables(self) -> List[str]:
        """获取所有表名"""
        query = """
        SELECT table_name 
        FROM information_schema.tables 
        WHERE table_schema = %s
        """
        
        schema = self.db_config.get("schema", "public")
        results = self.fetch_all(query, (schema,), dict_cursor=False)
        return [row[0] for row in results]
    
    def test_connection(self) -> bool:
        """测试数据库连接"""
        try:
            with self.get_cursor() as cursor:
                cursor.execute("SELECT 1")
                result = cursor.fetchone()
                logger.info("数据库连接测试成功")
                return True
        except Exception as e:
            logger.error(f"数据库连接测试失败: {e}")
            return False
    
    def close(self):
        """关闭连接池"""
        if self.connection_pool:
            self.connection_pool.closeall()
            logger.info("数据库连接池已关闭")


# 全局数据库处理器实例
_postgres_handler = None


def get_postgres_handler() -> PostgresHandler:
    """获取全局PostgreSQL处理器实例"""
    global _postgres_handler
    if _postgres_handler is None:
        _postgres_handler = PostgresHandler()
    return _postgres_handler


if __name__ == "__main__":
    # 测试代码
    handler = get_postgres_handler()
    
    # 测试连接
    if handler.test_connection():
        print("数据库连接测试成功！")
        
        # 获取所有表
        tables = handler.get_all_tables()
        print(f"数据库中的表: {tables}")
        
        # 如果有表，获取表结构
        if tables:
            for table in tables[:3]:  # 只显示前3个表的结构
                print(f"\n表 '{table}' 的结构:")
                columns = handler.get_table_info(table)
                for col in columns:
                    print(f"  {col['column_name']}: {col['data_type']} "
                          f"({'NULL' if col['is_nullable'] == 'YES' else 'NOT NULL'})")
    
    handler.close()