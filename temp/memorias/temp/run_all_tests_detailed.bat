@echo off
REM Script para executar TODOS os testes e capturar resultados detalhados
REM Uso: run_all_tests_detailed.bat

setlocal

set "UE_PATH=C:\Program Files\Epic Games\UE_5.7"
set "PROJECT_PATH=F:\UNREAL GAME\MyProject2\MyProject2.uproject"
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a%%b)
set "LOG_FILE=%~dp0TestResults_%mydate%_%mytime%.log"
set "LOG_FILE=%LOG_FILE: =0%"

echo.
echo ========================================
echo Executando TODOS os Testes MyProject2
echo ========================================
echo.
echo Log será salvo em: %LOG_FILE%
echo.

REM Executar testes e salvar log completo
"%UE_PATH%\Engine\Binaries\Win64\UnrealEditor-Cmd.exe" "%PROJECT_PATH%" ^
    -ExecCmds="Automation RunTests MyProject2" ^
    -unattended ^
    -nopause ^
    -nullrhi ^
    -NoSound ^
    -NoSplash ^
    -testexit="Automation Test Queue Empty" ^
    -log ^
    -stdout > "%LOG_FILE%" 2>&1

echo.
echo ========================================
echo Extraindo Resultados dos Testes
echo ========================================
echo.

REM Extrair resultados do log
findstr /C:"Test" /C:"PASS" /C:"FAIL" /C:"Error" /C:"Warning" /C:"Running" /C:"Completed" "%LOG_FILE%" | findstr /V /C:"LogTexture" /C:"LogShader" /C:"LogStreaming" /C:"LogDerivedDataCache" /C:"LogZenService" /C:"LogTargetPlatform" /C:"LogConfig" /C:"LogAssetRegistry" /C:"LogDeviceProfile" /C:"LogCsvProfiler" /C:"LogUdpMessaging" /C:"LogMetaSound" /C:"LogAudio" /C:"LogWorldPartition" /C:"LogMeshReduction" /C:"LogVirtualization" /C:"LogSlate" /C:"LogHAL" /C:"LogWindowsTouchpad" /C:"LogObj" /C:"LogTextureFormat" /C:"LogRendererCore" /C:"LogUbaHorde" /C:"LogShaderCompilers" /C:"LogEditorDomain" /C:"LogTextureEncoding" /C:"LogExit" /C:"LogDemo" /C:"LogUObjectArray" /C:"LogChaosDD" /C:"LogNFORDenoise" /C:"LogEOSShared" /C:"LogXGEController" /C:"LogPakFile" /C:"LogInit" /C:"LogCore" /C:"LogTrace" /C:"LogCsvProfiler" /C:"LogAudioDebug" /C:"LogNNERuntimeORT" /C:"LogNiagaraDebuggerClient" /C:"LogTcpMessaging" /C:"LogStaticMesh" /C:"Log file closed"

echo.
echo ========================================
echo Log completo salvo em: %LOG_FILE%
echo ========================================
echo.

if %ERRORLEVEL% EQU 0 (
    echo ✅ Testes executados com sucesso!
    echo.
    echo Verifique o log para detalhes completos.
) else (
    echo ❌ Alguns testes falharam!
    echo.
    echo Verifique o log para detalhes: %LOG_FILE%
)

exit /b %ERRORLEVEL%
