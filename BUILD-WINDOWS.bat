@echo off
REM Builds dist\vlcscheduler.exe. Needs Python 3.10-3.13 from python.org
REM (tick "Add python.exe to PATH" when installing).
cd /d "%~dp0"
where py >nul 2>nul && (set PY=py -3) || (set PY=python)
if not exist venv (
    %PY% -m venv venv || goto :fail
)
call venv\Scripts\activate || goto :fail
python -m pip install --upgrade pip
python -m pip install -r requirements.pip || goto :fail
if exist dist\vlcscheduler.exe del dist\vlcscheduler.exe
pyinstaller --onefile --noconfirm --icon="res\win\Icon.ico" --paths src src\vlcscheduler.py || goto :fail
if exist vlcscheduler.yaml (
    copy /y vlcscheduler.yaml dist\ >nul
) else (
    if not exist dist\vlcscheduler.yaml copy /y docs\example-start-offset.yaml dist\vlcscheduler.yaml >nul
)
echo.
echo Done: dist\vlcscheduler.exe  (edit dist\vlcscheduler.yaml with your folder paths)
pause
exit /b 0
:fail
echo.
echo Build failed - see the messages above.
pause
exit /b 1
