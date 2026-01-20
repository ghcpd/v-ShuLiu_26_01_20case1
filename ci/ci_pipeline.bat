@echo off
setlocal

echo [CI] Installing dependencies...
pip install -r ..\requirements.txt || goto fail

echo [CI] Syntax check only (no tests)...
python -m py_compile ..\app\main.py || goto fail

echo CI passed.
exit /b 0

:fail
echo CI failed.
exit /b 1
