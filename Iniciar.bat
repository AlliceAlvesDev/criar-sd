@echo off
setlocal
cd /d "%~dp0"
title Gerador de Chamados
set "GERADOR_CHAMADOS_SCRIPT=%~dp0Servidor-Chamados.ps1"
if not exist "%GERADOR_CHAMADOS_SCRIPT%" (
    echo Arquivos ausentes. Extraia todo o ZIP antes de iniciar.
    pause
    exit /b 1
)
where powershell.exe >nul 2>nul
if errorlevel 1 (
    echo O Windows PowerShell nao foi encontrado nesta maquina.
    pause
    exit /b 1
)
echo Iniciando Gerador de Chamados...
echo O navegador abrira automaticamente. Mantenha esta janela aberta.
powershell.exe -NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "try { Unblock-File -LiteralPath $env:GERADOR_CHAMADOS_SCRIPT -ErrorAction Stop; & $env:GERADOR_CHAMADOS_SCRIPT } catch { Write-Host ('Nao foi possivel iniciar: ' + $_.Exception.Message); Write-Host 'Se houver uma politica corporativa, solicite a autorizacao ou assinatura do script ao TI.'; exit 1 }"
set "GERADOR_CHAMADOS_EXIT=%ERRORLEVEL%"
if not "%GERADOR_CHAMADOS_EXIT%"=="0" pause
exit /b %GERADOR_CHAMADOS_EXIT%
