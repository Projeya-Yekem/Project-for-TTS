@echo off
echo === Building Kurmanji-TTS for Windows ===
cd /d "%~dp0.."

rem Project environment is .build-venv: it can load sherpa-onnx wheels.
set "PY=.build-venv\Scripts\python.exe"
set "FLET=.build-venv\Scripts\flet.exe"

if not exist "%PY%" (
  echo [ERROR] Virtual environment .build-venv not found. Run: py -3.13 -m venv .build-venv then pip install -r requirements-build.txt
  exit /b 1
)

"%PY%" -m pip install -r requirements-build.txt
if errorlevel 1 exit /b 1
rem Point urllib at certifi's CA bundle for reliable SSL downloads during build.
"%PY%" -c "import certifi;open('.certifi_path.tmp','w').write(certifi.where())"
set /p SSL_CERT_FILE=<.certifi_path.tmp
del /q .certifi_path.tmp
set "REQUESTS_CA_BUNDLE=%SSL_CERT_FILE%"

set "SHERPA_BINARIES="
if exist ".build-venv\Lib\site-packages\sherpa_onnx\lib" (
  set "SHERPA_BINARIES=--add-binary .build-venv\Lib\site-packages\sherpa_onnx\lib\*;sherpa_onnx\lib --hidden-import sherpa_onnx"
)

"%FLET%" pack main.py --name "Kurmanji-TTS" --add-data "THIRD-PARTY-LICENSES.md;." %SHERPA_BINARIES% -y
if errorlevel 1 exit /b 1
echo Copying runtime assets next to the executable...
xcopy /E /I /Y "models" "dist\models" >nul
xcopy /E /I /Y "piper" "dist\piper" >nul
copy /Y "THIRD-PARTY-LICENSES.md" "dist\" >nul
echo.
echo Build finished: dist\Kurmanji-TTS.exe
dir "dist\Kurmanji-TTS.exe"
if "%KURMANJI_NO_PAUSE%"=="" pause
