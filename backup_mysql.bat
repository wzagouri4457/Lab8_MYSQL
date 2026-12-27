@echo off
set DIR=C:\Users\ACER\backups
if not exist "%DIR%" mkdir "%DIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set D=%%i
set F=%DIR%\shop_db_%D%.sql

mysqldump --login-path=backup --single-transaction shop_db > "%F%"
if errorlevel 1 (
    echo %D% Echec de la sauvegarde
    exit /b 1
)
powershell -NoProfile -Command "Compress-Archive '%F%' '%F%.zip'"
del "%F%"
echo %D% Sauvegarde reussie
forfiles /p "%DIR%" /m shop_db_*.zip /d -7 /c "cmd /c del @path" 2>nul
exit /b 0