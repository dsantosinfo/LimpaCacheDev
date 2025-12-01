@echo off
setlocal enabledelayedexpansion

:: Verificar privilégios administrativos
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Este script requer privilegios administrativos.
    echo Executando como administrador...
    powershell -Command "Start-Process cmd -ArgumentList '/c \"%~f0\" && pause' -Verb RunAs"
    exit /b
)

set "logfile=%~dp0limpeza_cache.log"
echo [%date% %time%] Iniciando limpeza de cache > "%logfile%"

:menu
cls
echo ==============================================
echo     LIMPADOR DE CACHE PARA DESENVOLVEDORES
echo ==============================================
echo.
echo Escolha os caches para limpar:
echo [1] Node.js
echo [2] Python
echo [3] NuGet (.NET)
echo [4] Visual Studio
echo [5] VS Code
echo [6] Arquivos temporarios
echo [7] TODOS
echo [0] Sair
echo.
set /p "opcao=Digite sua opcao (0-7): "

if "%opcao%"=="0" goto :sair
if "%opcao%"=="1" goto :node
if "%opcao%"=="2" goto :py
if "%opcao%"=="3" goto :net
if "%opcao%"=="4" goto :vs
if "%opcao%"=="5" goto :code
if "%opcao%"=="6" goto :tmp
if "%opcao%"=="7" goto :all
goto :menu

:all
echo.
echo [TODOS] Executando limpeza completa...
echo.

echo [Node.js] Verificando instalacao...
where npm >nul 2>&1
if %errorlevel% equ 0 (
    echo [Node.js] Limpando cache...
    npm cache clean --force >nul 2>&1
    echo [Node.js] Cache limpo!
    echo [%date% %time%] Node.js cache limpo >> "%logfile%"
)

echo [Python] Verificando instalacao...
python --version >nul 2>&1 || py --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [Python] Limpando cache...
    if exist "%LOCALAPPDATA%\pip\cache" rd /s /q "%LOCALAPPDATA%\pip\cache" >nul 2>&1
    for /r . %%d in (__pycache__) do if exist "%%d" rd /s /q "%%d" >nul 2>&1
    del /s /q *.pyc >nul 2>&1
    del /s /q *.pyo >nul 2>&1
    echo [Python] Cache limpo!
    echo [%date% %time%] Python cache limpo >> "%logfile%"
)

echo [NuGet] Verificando instalacao...
dotnet --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [NuGet] Limpando cache...
    dotnet nuget locals all --clear >nul 2>&1
    echo [NuGet] Cache limpo!
    echo [%date% %time%] NuGet cache limpo >> "%logfile%"
)

echo [Visual Studio] Limpando cache...
if exist "%LOCALAPPDATA%\Microsoft\VisualStudio" (
    for /d %%i in ("%LOCALAPPDATA%\Microsoft\VisualStudio\*") do (
        if exist "%%i\ComponentModelCache" rd /s /q "%%i\ComponentModelCache" >nul 2>&1
        if exist "%%i\Extensions" rd /s /q "%%i\Extensions" >nul 2>&1
    )
    echo [Visual Studio] Cache limpo!
    echo [%date% %time%] Visual Studio cache limpo >> "%logfile%"
)

echo [VS Code] Limpando cache...
if exist "%APPDATA%\Code\User\workspaceStorage" (
    rd /s /q "%APPDATA%\Code\User\workspaceStorage" >nul 2>&1
    echo [VS Code] Cache limpo!
    echo [%date% %time%] VS Code cache limpo >> "%logfile%"
)

echo [Temp] Limpando arquivos temporarios...
del /s /q "%TEMP%\*" >nul 2>&1
for /d %%i in ("%TEMP%\*") do rd /s /q "%%i" >nul 2>&1
echo [Temp] Arquivos temporarios limpos!
echo [%date% %time%] Arquivos temp limpos >> "%logfile%"

echo.
echo [TODOS] Limpeza completa finalizada!
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:node
echo.
echo [Node.js] Verificando instalacao...
where npm >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Node.js/npm nao encontrado
    echo [%date% %time%] ERRO: npm nao encontrado >> "%logfile%"
) else (
    echo [Node.js] Limpando cache...
    npm cache clean --force
    if %errorlevel% equ 0 (
        echo [Node.js] Cache limpo com sucesso!
        echo [%date% %time%] Node.js cache limpo >> "%logfile%"
    ) else (
        echo [ERRO] Falha ao limpar cache do Node.js
        echo [%date% %time%] ERRO: Falha Node.js >> "%logfile%"
    )
)
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:py
echo.
echo [Python] Verificando instalacao...
python --version >nul 2>&1 || py --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Python nao encontrado
    echo [%date% %time%] ERRO: Python nao encontrado >> "%logfile%"
) else (
    echo [Python] Limpando cache...
    if exist "%LOCALAPPDATA%\pip\cache" (
        echo Removendo cache pip...
        rd /s /q "%LOCALAPPDATA%\pip\cache"
        echo Cache pip removido
    )
    echo Removendo arquivos __pycache__, .pyc e .pyo...
    for /r . %%d in (__pycache__) do if exist "%%d" (
        echo Removendo %%d
        rd /s /q "%%d"
    )
    del /s /q *.pyc 2>nul
    del /s /q *.pyo 2>nul
    echo [Python] Cache limpo com sucesso!
    echo [%date% %time%] Python cache limpo >> "%logfile%"
)
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:net
echo.
echo [NuGet] Verificando instalacao...
dotnet --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] .NET/dotnet nao encontrado
    echo [%date% %time%] ERRO: dotnet nao encontrado >> "%logfile%"
) else (
    echo [NuGet] Limpando cache...
    dotnet nuget locals all --clear
    if %errorlevel% equ 0 (
        echo [NuGet] Cache limpo com sucesso!
        echo [%date% %time%] NuGet cache limpo >> "%logfile%"
    ) else (
        echo [ERRO] Falha ao limpar cache do NuGet
        echo [%date% %time%] ERRO: Falha NuGet >> "%logfile%"
    )
)
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:vs
echo.
echo [Visual Studio] Limpando cache...
if exist "%LOCALAPPDATA%\Microsoft\VisualStudio" (
    for /d %%i in ("%LOCALAPPDATA%\Microsoft\VisualStudio\*") do (
        if exist "%%i\ComponentModelCache" (
            echo Removendo ComponentModelCache de %%~nxi
            rd /s /q "%%i\ComponentModelCache"
        )
        if exist "%%i\Extensions" (
            echo Removendo Extensions de %%~nxi
            rd /s /q "%%i\Extensions"
        )
    )
    echo [Visual Studio] Cache limpo com sucesso!
    echo [%date% %time%] Visual Studio cache limpo >> "%logfile%"
) else (
    echo [Visual Studio] Nao encontrado
)
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:code
echo.
echo [VS Code] Limpando cache...
if exist "%APPDATA%\Code\User\workspaceStorage" (
    echo Removendo workspaceStorage do VS Code...
    rd /s /q "%APPDATA%\Code\User\workspaceStorage"
    echo [VS Code] Cache limpo com sucesso!
    echo [%date% %time%] VS Code cache limpo >> "%logfile%"
) else (
    echo [VS Code] Nao encontrado
)
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:tmp
echo.
echo [Temp] Limpando arquivos temporarios...
echo Removendo arquivos da pasta TEMP...
del /s /q "%TEMP%\*" 2>nul
echo Removendo pastas da pasta TEMP...
for /d %%i in ("%TEMP%\*") do (
    echo Removendo %%~nxi
    rd /s /q "%%i" 2>nul
)
echo [Temp] Arquivos temporarios limpos!
echo [%date% %time%] Arquivos temp limpos >> "%logfile%"
echo.
echo Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:sair
echo.
echo ========================================
echo Limpeza finalizada! Log salvo em:
echo %logfile%
echo ========================================
echo [%date% %time%] Script finalizado >> "%logfile%"
echo.
echo Pressione qualquer tecla para sair...
pause >nul
exit /b
