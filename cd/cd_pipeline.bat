@echo off
setlocal

echo [CD] Running application...
python ..\app\main.py || goto fail

echo CD passed.
exit /b 0

:fail
echo CD failed.
exit /b 1
