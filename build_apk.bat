@echo off
title Build Flutter APK - Release

echo.
echo ==========================================================
echo            BUILD TRILHA UNIVERSAL - RELEASE
echo ==========================================================

echo.
echo Iniciando processo...
set STARTTIME=%TIME%

echo.
echo [1/3] Limpando projeto...
for /f "delims=" %%i in ('flutter clean 2^>^&1') do echo     %%i

echo.
echo [2/3] Restaurando dependencias...
for /f "delims=" %%i in ('flutter pub get 2^>^&1') do echo     %%i

echo.
echo [3/3] Gerando APK otimizado...
for /f "delims=" %%i in ('flutter build apk --release --target-platform=android-arm64 --split-per-abi --tree-shake-icons 2^>^&1') do echo     %%i

echo.
echo ==========================================================
echo ***************  BUILD FINALIZADO COM SUCESSO  ***********
echo ==========================================================

echo.
echo APK gerado em:
echo     %CD%\build\app\outputs\flutter-apk\

echo.
echo Tempo total:
echo     Inicio: %STARTTIME%
echo     Fim:    %TIME%
echo.
pause