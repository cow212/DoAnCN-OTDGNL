# -*- coding: utf-8 -*-
"""Sinh tệp SQL nhập đề từ các tệp JSON trong database/de_<môn>/ (mỗi tệp một bộ đề).

Chạy ở thư mục gốc dự án:  python database\\tao_sql_tu_json.py  [tệp_ra.sql]
Mặc định ghi ra database\\_sinh_tu_json.sql. Mỗi bộ đề chỉ được thêm khi mã đề chưa có câu hỏi,
và bộ đề được tạo trong bảng Exams trước (khóa ngoại Questions.ExamCode của bản V12).
Không ghi đè BoSung_NganHangDe_8Mon.sql đang dùng.
"""
import glob
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
COLS = ["Content", "OptionA", "OptionB", "OptionC", "OptionD", "CorrectAnswer", "SubjectCategory", "Explanation", "ExamCode"]


def s(value) -> str:
    """Chuỗi Unicode trong T-SQL: thêm tiền tố N và nhân đôi dấu nháy đơn."""
    return "N'" + str(value).replace("'", "''") + "'"


def doc_bo_de():
    for path in sorted(glob.glob(os.path.join(HERE, "de_*", "*.json"))):
        with open(path, encoding="utf8") as f:
            rows = json.load(f)
        code = rows[0]["ExamCode"]
        assert all(r["ExamCode"] == code for r in rows), f"{path}: lẫn nhiều mã đề"
        assert all(r["CorrectAnswer"] in "ABCD" and len(r["CorrectAnswer"]) == 1 for r in rows), f"{path}: đáp án sai"
        yield code, rows[0]["SubjectCategory"], rows


def main() -> None:
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "_sinh_tu_json.sql")
    lines = ["USE OnThiDGNL_DB;", "SET NOCOUNT ON;", "GO"]
    n_sets = n_rows = 0
    for code, subject, rows in doc_bo_de():
        minutes = max(5, math.ceil(len(rows) * 1.25))
        values = ",\n".join("(" + ",".join(s(r.get(c, "")) for c in COLS) + ")" for r in rows)
        lines += [f"IF OBJECT_ID(N'dbo.Exams', N'U') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = {s(code)})",
                  f"    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes) VALUES ({s(code)}, {s(code)}, {s(subject)}, {minutes});",
                  f"IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = {s(code)})",
                  f"INSERT INTO dbo.Questions ({', '.join(COLS)}) VALUES\n{values};", "GO"]
        n_sets, n_rows = n_sets + 1, n_rows + len(rows)
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print(f"Đã sinh {n_sets} bộ đề, {n_rows} câu hỏi -> {out}")


if __name__ == "__main__":
    main()
