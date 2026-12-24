@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo =====================================
echo   STARTING DECISION MODELS PROJECT
echo =====================================

if not exist ".venv312\Scripts\python.exe" (
    echo Creating Python environment...
    py -3.12 -m venv .venv312
    if errorlevel 1 goto error
)

echo Installing project requirements...
.venv312\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto error

echo Installing Jupyter kernel...
.venv312\Scripts\python.exe -m pip install ipykernel
if errorlevel 1 goto error

.venv312\Scripts\python.exe -m ipykernel install --user --name decision_models_project --display-name "Python (decision_models_project)"
if errorlevel 1 goto error

echo Opening project in VS Code...
where code >nul 2>nul
if errorlevel 1 (
    explorer .
) else (
    code .
)

echo.
echo PROJECT IS READY!
pause
exit /b 0

:error
echo.
echo ERROR! Check the messages above.
pause
exit /b 1
