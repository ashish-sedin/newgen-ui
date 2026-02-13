@echo off
setlocal

echo Creating WAR file for JBoss EAP 7.4...

REM --- Configuration: Set JAVA_HOME ---
set "JAVA_HOME=C:\Program Files\Java\jdk-11"

REM Sanitize JAVA_HOME by removing quotes and trailing backslashes, which cause errors.
set "JAVA_HOME=%JAVA_HOME:"=%%"
if "%JAVA_HOME:~-1%"=="\" set "JAVA_HOME=%JAVA_HOME:~0,-1%"

set "JAVAC="%JAVA_HOME%\bin\javac.exe""
set "JAR="%JAVA_HOME%\bin\jar.exe""
set "BUILD_DIR=build_temp"

REM Compile Java files
echo Compiling Java files...
REM Create a temporary file with a list of all java sources to compile
dir /s /B WEB-INF\classes\*.java > sources.txt
%JAVAC% -d %BUILD_DIR%\classes -cp "WEB-INF\lib\*" @sources.txt
if %errorlevel% neq 0 (
    echo COMPILATION FAILED.
    del sources.txt
    exit /b 1
)
del sources.txt

REM Create temporary directory structure
if exist %BUILD_DIR%\war rmdir /S /Q %BUILD_DIR%\war
mkdir %BUILD_DIR%\war
mkdir %BUILD_DIR%\war\WEB-INF
mkdir %BUILD_DIR%\war\WEB-INF\classes
mkdir %BUILD_DIR%\war\WEB-INF\lib
mkdir %BUILD_DIR%\war\META-INF
mkdir %BUILD_DIR%\war\images

REM Copy files
echo Assembling WAR file contents...
xcopy /Y *.jsp %BUILD_DIR%\war\ > nul
xcopy /Y WEB-INF\web.xml %BUILD_DIR%\war\WEB-INF\ > nul
xcopy /Y WEB-INF\jboss-*.xml %BUILD_DIR%\war\WEB-INF\ > nul
xcopy /Y %BUILD_DIR%\classes\* %BUILD_DIR%\war\WEB-INF\classes\ /S /I > nul
xcopy /Y WEB-INF\lib\*.jar %BUILD_DIR%\war\WEB-INF\lib\ > nul

REM Create jboss-deployment-structure.xml with exclusions
(
echo ^<?xml version="1.0" encoding="UTF-8"?^>
echo ^<jboss-deployment-structure^>
echo     ^<deployment^>
echo         ^<exclusions^>
echo             ^<module name="javax.api"/^>
echo             ^<module name="javax.servlet.api"/^>
echo             ^<module name="org.jboss.as.jdbc-driver"/^>
echo         ^</exclusions^>
echo     ^</deployment^>
echo ^</jboss-deployment-structure^>
) > %BUILD_DIR%\war\WEB-INF\jboss-deployment-structure.xml
xcopy /Y /I /E images\*.* %BUILD_DIR%\war\images\ > nul

REM Copy config.properties to classes directory
copy /Y WEB-INF\config.properties %BUILD_DIR%\war\WEB-INF\classes\ > nul

REM Create manifest file
echo Manifest-Version: 1.0> %BUILD_DIR%\war\META-INF\MANIFEST.MF
echo Built-By: Gemini Code Assist>> %BUILD_DIR%\war\META-INF\MANIFEST.MF

REM Create WAR file
echo Creating employee.war...
pushd %BUILD_DIR%\war
%JAR% --create --file ..\..\employee.war . > nul
popd

REM Clean up
rmdir /S /Q %BUILD_DIR%

echo WAR file created successfully as employee.war
echo You can now deploy employee.war to your JBoss server.