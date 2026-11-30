@echo off
setlocal
cd /d "%~dp0"
set "PYTHON=py -3"
py -3 --version >nul 2>&1
if errorlevel 1 (
    set "PYTHON=python"
    python --version >nul 2>&1
    if errorlevel 1 (
        echo Instale o Python para Windows: https://www.python.org/downloads/windows/
        pause
        exit /b 1
    )
)
if not exist ".venv\Scripts\python.exe" (
    %PYTHON% -m venv .venv
    if errorlevel 1 goto falha
)
".venv\Scripts\python.exe" -c "import PIL" >nul 2>&1
if errorlevel 1 (
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 goto falha
)
".venv\Scripts\python.exe" chamado.py
if errorlevel 1 goto falha
exit /b 0

:falha
echo Nao foi possivel iniciar o gerador. Veja o erro acima.
pause
exit /b 1
