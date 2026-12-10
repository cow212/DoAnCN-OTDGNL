@echo off
rem Cai dat CSDL OnThiDGNL_DB theo dung thu tu. Chay lai nhieu lan van an toan (khong xoa du lieu).
rem Cach dung: CaiDatCSDL.bat                    (mac dinh may chu localhost\SQLEXPRESS)
rem            CaiDatCSDL.bat TEN_MAY\TEN_PHIEN_BAN
chcp 65001 >nul
setlocal
set "SV=%~1"
if "%SV%"=="" set "SV=localhost\SQLEXPRESS"
cd /d "%~dp0"
for %%F in (OnThiDGNL_DB.sql BoSung_NganHangDe_8Mon.sql NangCap_V8_LichSu_HinhAnh.sql NangCap_V12_AnToan_DuLieu.sql NangCap_V13_NhieuDangCau.sql BoSung_DeV13.sql NangCap_V14_SuaSauRaSoat.sql NangCap_V16_RangBuoc.sql) do (
    echo ==== Dang chay %%F tren %SV%
    sqlcmd -S "%SV%" -E -C -f 65001 -b -i "%%F"
    if errorlevel 1 (
        echo LOI khi chay %%F. Kiem tra ten may chu SQL Server va thu lai.
        exit /b 1
    )
)
echo ==== Kiem tra: so dong cua 8 bang
sqlcmd -S "%SV%" -E -C -f 65001 -d OnThiDGNL_DB -Q "SET NOCOUNT ON; SELECT N'Users' Bang, COUNT(*) SoDong FROM Users UNION ALL SELECT N'Questions', COUNT(*) FROM Questions UNION ALL SELECT N'Exams', COUNT(*) FROM Exams UNION ALL SELECT N'ExamResults', COUNT(*) FROM ExamResults UNION ALL SELECT N'ExamResultAnswers', COUNT(*) FROM ExamResultAnswers UNION ALL SELECT N'ExamSessions', COUNT(*) FROM ExamSessions UNION ALL SELECT N'GuestTrials', COUNT(*) FROM GuestTrials UNION ALL SELECT N'ContactRequests', COUNT(*) FROM ContactRequests"
echo Da cai dat xong CSDL OnThiDGNL_DB.
endlocal
