@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

set "BASE_DIR=C:\Users\yosab\Desktop\定期業務\漢詩"
set "TXT_DIR=%BASE_DIR%\txtファイル"
set "SITE_DIR=%BASE_DIR%\kansi-site"

echo === 漢詩フォルダ作成・表記ゆれ整理 ===
echo 対象: "%BASE_DIR%"
echo.

REM 1. フォルダ作成
if not exist "%TXT_DIR%" (
    mkdir "%TXT_DIR%"
    echo [作成] "%TXT_DIR%"
) else (
    echo [既存] "%TXT_DIR%"
)

if not exist "%SITE_DIR%" (
    mkdir "%SITE_DIR%"
    echo [作成] "%SITE_DIR%"
) else (
    echo [既存] "%SITE_DIR%"
)

echo.
echo === 王維_001_0020 系の表記ゆれチェック ===

REM 王維_001_0020（拡張子なし）が BASE_DIR または TXT_DIR にあれば移動＆リネーム
for %%P in ("%BASE_DIR%" "%TXT_DIR%") do (
    if exist "%%P\王維_001_0020" (
        if exist "%TXT_DIR%\王維_001-020.txt" (
            echo [注意] 移動先に既に 王維_001-020.txt があります: "%%P\王維_001_0020"
        ) else (
            move /Y "%%P\王維_001_0020" "%TXT_DIR%\王維_001-020.txt" >nul
            echo [統一] "%%P\王維_001_0020" -> "%TXT_DIR%\王維_001-020.txt"
        )
    )
    if exist "%%P\王維_001_0020.txt" (
        if exist "%TXT_DIR%\王維_001-020.txt" (
            echo [注意] 移動先に既に 王維_001-020.txt があります: "%%P\王維_001_0020.txt"
        ) else (
            move /Y "%%P\王維_001_0020.txt" "%TXT_DIR%\王維_001-020.txt" >nul
            echo [統一] "%%P\王維_001_0020.txt" -> "%TXT_DIR%\王維_001-020.txt"
        )
    )
)

REM BASE_DIR 直下に置かれた 杜甫_* / 李白_* / 王維_* の .txt を txtファイル へ集約
for %%F in ("%BASE_DIR%\杜甫_*.txt" "%BASE_DIR%\李白_*.txt" "%BASE_DIR%\王維_*.txt") do (
    if exist "%%~fF" (
        if exist "%TXT_DIR%\%%~nxF" (
            echo [注意] 重複のためスキップ: "%%~fF"
        ) else (
            move /Y "%%~fF" "%TXT_DIR%\" >nul
            echo [移動] "%%~nxF" -> txtファイル\
        )
    )
)

echo.
echo === 現在の txtファイル 一覧 ===
dir /b "%TXT_DIR%" 2>nul

echo.
echo 完了しました。何かキーを押すと終了します。
pause >nul