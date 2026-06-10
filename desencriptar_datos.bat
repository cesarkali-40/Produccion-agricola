@echo off
echo ==========================================================
echo   Desencriptar datos de REGISTRO 2025.csv.enc
echo ==========================================================
echo.
set /p PASSWORD="Introduce la contrasena de desencriptacion: "
if "%PASSWORD%"=="" (
    echo Error: Debes introducir una contrasena.
    pause
    exit /b
)
echo.
echo Desencriptando...
openssl enc -aes-256-cbc -d -in "REGISTRO 2025.csv.enc" -out "REGISTRO 2025.csv" -pass pass:"%PASSWORD%" -pbkdf2
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Exito: Se ha generado "REGISTRO 2025.csv" correctamente.
) else (
    echo.
    echo Error: No se pudo desencriptar el archivo.
    echo Asegurate de que la contrasena sea correcta y de que OpenSSL este instalado en tu sistema.
)
echo.
pause
