"""Infrastructure: SQL Server connection factory."""
import os
import warnings

import pyodbc
from contextlib import contextmanager
from pathlib import Path

warnings.filterwarnings(
    "ignore", message="The 'validation_alias' attribute", category=UserWarning
)

try:
    from dotenv import load_dotenv

    # Nạp .env theo đường dẫn tuyệt đối (back-end-python/.env) — không phụ thuộc CWD
    load_dotenv(Path(__file__).resolve().parents[2] / ".env", override=False)
except ImportError:
    pass

# Mặc định dùng SQL Server Express (localhost\SQLEXPRESS) để máy thiếu .env vẫn kết nối được;
# máy dùng tên máy chủ khác thì đặt DB_CONNECTION_STRING trong .env.
DEFAULT_CONN_STR = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost\\SQLEXPRESS;"
    "DATABASE=OnThiDGNL_DB;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

DB_CONNECTION_STRING = os.getenv("DB_CONNECTION_STRING", DEFAULT_CONN_STR)


def open_connection() -> pyodbc.Connection:
    conn = pyodbc.connect(DB_CONNECTION_STRING)
    conn.autocommit = False
    return conn


@contextmanager
def get_db():
    conn = open_connection()
    try:
        yield conn
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
