@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Perbarui Generator Prompt LKPD SMK Umum di GitHub
echo ==================================================
echo  Perbarui situs yang SUDAH ADA di GitHub
echo ==================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git belum terpasang. Unduh di https://git-scm.com/download/win
  pause
  exit /b 1
)
if not exist "index.template.html" (
  echo [ERROR] index.template.html tidak ditemukan. Jalankan file ini dari folder hasil ekstrak zip.
  pause
  exit /b 1
)

set "GHUSER="
set /p GHUSER=Username GitHub: 
if "%GHUSER%"=="" (
  echo Username tidak boleh kosong.
  pause
  exit /b 1
)
set "REPO="
set /p REPO=Nama repository yang sudah ada [worksheet-prompt-generator]: 
if "%REPO%"=="" set "REPO=worksheet-prompt-generator"
set "BR="
set /p BR=Nama branch [main]: 
if "%BR%"=="" set "BR=main"

set "GN="
for /f "delims=" %%A in ('git config user.name 2^>nul') do set "GN=%%A"
if "%GN%"=="" set /p GN=Nama untuk git commit: 
if not "%GN%"=="" git config --global user.name "%GN%"
set "GE="
for /f "delims=" %%A in ('git config user.email 2^>nul') do set "GE=%%A"
if "%GE%"=="" set /p GE=Email GitHub kamu: 
if not "%GE%"=="" git config --global user.email "%GE%"

set "SITE=https://%GHUSER%.github.io/%REPO%/"
if /i "%REPO%"=="%GHUSER%.github.io" set "SITE=https://%GHUSER%.github.io/"

set "SRC=%~dp0"
set "WORK=%TEMP%\gh-update-%RANDOM%%RANDOM%"
echo.
echo Mengunduh repository https://github.com/%GHUSER%/%REPO% ...
git clone --branch "%BR%" "https://github.com/%GHUSER%/%REPO%.git" "%WORK%"
if errorlevel 1 (
  echo.
  echo [ERROR] Gagal mengunduh repository. Periksa username, nama repository, branch, dan login GitHub.
  echo Jika repository belum ada, pakai deploy-github.bat.
  pause
  exit /b 1
)

echo.
echo Menyalin file terbaru ...
copy /y "%SRC%index.template.html" "%WORK%\index.template.html" >nul
if exist "%SRC%Mafaza_GP.png" copy /y "%SRC%Mafaza_GP.png" "%WORK%\Mafaza_GP.png" >nul
if exist "%SRC%README.txt" copy /y "%SRC%README.txt" "%WORK%\README.txt" >nul
if exist "%SRC%deploy-github.bat" copy /y "%SRC%deploy-github.bat" "%WORK%\deploy-github.bat" >nul
if exist "%SRC%update-github.bat" copy /y "%SRC%update-github.bat" "%WORK%\update-github.bat" >nul
if not exist "%WORK%\.nojekyll" type nul > "%WORK%\.nojekyll"

powershell -NoProfile -Command "$t=[IO.File]::ReadAllText('%WORK%\index.template.html');$t=$t.Replace('__SITE_URL__','%SITE%');[IO.File]::WriteAllText('%WORK%\index.html',$t,(New-Object Text.UTF8Encoding($false)))"
if errorlevel 1 (
  echo [PERINGATAN] Gagal membuat index.html lewat PowerShell. Memakai index.html dari zip.
  copy /y "%SRC%index.html" "%WORK%\index.html" >nul
)

cd /d "%WORK%"
git add -A
git diff --cached --quiet
if not errorlevel 1 (
  echo.
  echo Tidak ada perubahan. Isi GitHub sudah sama dengan file ini.
  cd /d "%SRC%"
  rmdir /s /q "%WORK%" >nul 2>nul
  pause
  exit /b 0
)
git commit -m "Perbarui generator prompt LKPD SMK Umum"
git push origin "%BR%"
if errorlevel 1 (
  echo.
  echo [ERROR] Push gagal. Periksa login GitHub kamu atau hak akses ke repository.
  echo File kerja ada di: %WORK%
  pause
  exit /b 1
)

cd /d "%SRC%"
rmdir /s /q "%WORK%" >nul 2>nul
echo.
echo ==================================================
echo  Selesai. Perubahan aktif dalam 1-3 menit di:
echo  %SITE%
echo ==================================================
echo.
echo Jika tampilan belum berubah, tekan Ctrl+F5 di browser.
pause
endlocal
