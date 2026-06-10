@echo off
echo ==========================================================
echo   Iniciando servidor local para el Dashboard Agricola
echo ==========================================================
echo.
echo Por favor, abre en tu navegador la siguiente direccion:
echo.
echo   http://localhost:8000
echo.
echo ==========================================================
echo Presiona Ctrl+C para detener el servidor.
echo.
python -m http.server 8000
