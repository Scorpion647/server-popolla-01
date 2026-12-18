@echo on
cd /d "%~dp0"
set "JAVA=%~dp0..\runtime\jdk-21.0.13.1+2-jre\bin\java.exe"
echo JAVA=[%JAVA%]
if exist "%JAVA%" (echo EXISTE) else (echo NO EXISTE)
"%JAVA%" -version
pause
