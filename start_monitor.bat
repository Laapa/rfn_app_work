@echo off
rem Запуск монитора ВЧ2.
rem При первом запуске создаёт окружение venv на Python 3.8 и ставит зависимости,
rem дальше просто запускает программу из venv.
chcp 65001 >nul
cd /d "%~dp0"

if exist "venv\Scripts\rfn-mon.exe" goto run

echo Первый запуск: создаю окружение venv и ставлю зависимости, это займёт пару минут...
if not exist "venv\Scripts\python.exe" (
    py -3.8 -m venv venv
    if errorlevel 1 goto no_python
)
venv\Scripts\python.exe -m pip install --upgrade pip
venv\Scripts\python.exe -m pip install .
if errorlevel 1 goto pip_failed
echo.
echo Готово, запускаю программу.

:run
venv\Scripts\python.exe -m rfn_mon %*
if errorlevel 1 (
    echo.
    echo Программа завершилась с ошибкой, текст ошибки выше.
    pause
)
exit /b

:no_python
echo.
echo Не найден Python 3.8. Установите его с python.org:
echo https://www.python.org/ftp/python/3.8.10/python-3.8.10-amd64.exe
echo и запустите start_monitor.bat ещё раз.
pause
exit /b 1

:pip_failed
echo.
echo Не удалось установить зависимости, текст ошибки выше.
echo Частая причина: нет доступа к интернету для pip.
echo После исправления запустите start_monitor.bat ещё раз.
pause
exit /b 1
