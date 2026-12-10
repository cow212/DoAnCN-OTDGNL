# -*- coding: utf-8 -*-
"""Phần dùng chung của các bộ kiểm thử: địa chỉ API, chuỗi kết nối CSDL, hàm gọi API và bảng kết quả."""
import json
import os
import time
import urllib.error
import urllib.request

B = "http://127.0.0.1:8000/api"
# May khac ten SQL Server hoac dung ODBC Driver 18: dat bien moi truong DB_CONNECTION_STRING (cung chuoi trong .env).
CS = os.getenv("DB_CONNECTION_STRING") or r"DRIVER={ODBC Driver 17 for SQL Server};SERVER=localhost\SQLEXPRESS;DATABASE=OnThiDGNL_DB;Trusted_Connection=yes;TrustServerCertificate=yes;"


def call(m, path, body=None, tok=None, raw=None, ctype="application/json"):
    """Gọi một API, trả (mã trạng thái, nội dung). raw: gửi nguyên dữ liệu byte thay cho body JSON."""
    h = {"Content-Type": ctype}
    if tok:
        h["Authorization"] = "Bearer " + tok
    data = raw if raw is not None else (None if body is None else json.dumps(body).encode())
    r = urllib.request.Request(B + path, data=data, headers=h, method=m)
    try:
        with urllib.request.urlopen(r) as x:
            return x.status, x.read().decode()
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()


def J(r):
    """Đổi nội dung (phần tử thứ hai) của kết quả call() từ chuỗi JSON thành đối tượng."""
    return json.loads(r[1])


def bang_ket_qua(rong_ten, rong_mong=10, rong_thuc=None):
    """Tạo (kq, ca, nhom): danh sách kết quả, hàm in một ca và hàm in tiêu đề nhóm với độ rộng cột cho trước.
    Đặt biến môi trường KT_CHAM (giây) nếu muốn in chậm từng dòng khi quay màn hình."""
    rong_thuc = rong_thuc or rong_mong
    kq = []

    def ca(ma, ten, mong, thuc):
        ok = str(mong) == str(thuc)
        kq.append((ma[:2], ok))
        time.sleep(float(os.getenv("KT_CHAM", "0")))
        print(f"{ma:6}{ten:{rong_ten}}{str(mong):>{rong_mong}}{str(thuc):>{rong_thuc}}  {'DAT' if ok else 'KHONG DAT'}")

    def nhom(t):
        print()
        print(t)
        print(f"{'Ma':6}{'Dau vao':{rong_ten}}{'Mong doi':>{rong_mong}}{'Thuc te':>{rong_thuc}}  Ket qua")

    return kq, ca, nhom
