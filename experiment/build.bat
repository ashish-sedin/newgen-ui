@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
set "JAVA_HOME=C:\Program Files\Java\jdk-11"

if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: JAVA_HOME does not point to a valid JDK installation: "%JAVA_HOME%"
    exit /b 1
)

echo Using JAVA_HOME=%JAVA_HOME%
set "PATH=%JAVA_HOME%\bin;%PATH%"

set "MAVEN_VERSION=3.9.6"
set "TOOLS_DIR=%SCRIPT_DIR%tools"
set "MAVEN_DIR=%TOOLS_DIR%\apache-maven-%MAVEN_VERSION%"

if not exist "%MAVEN_DIR%" (
    echo Apache Maven %MAVEN_VERSION% not found locally. Downloading...
    powershell -NoLogo -NoProfile -ExecutionPolicy Bypass -Command ^
        "$ErrorActionPreference = 'Stop';" ^
        "$tools = '%TOOLS_DIR%';" ^
        "New-Item -ItemType Directory -Force -Path $tools | Out-Null;" ^
        "$version = '%MAVEN_VERSION%';" ^
        "$zipName = 'apache-maven-' + $version + '-bin.zip';" ^
        "$zipPath = Join-Path $tools $zipName;" ^
        "if (-Not (Test-Path $zipPath)) {" ^
        "  $uri = 'https://archive.apache.org/dist/maven/maven-3/' + $version + '/binaries/' + $zipName;" ^
        "  Invoke-WebRequest -Uri $uri -OutFile $zipPath;" ^
        "}" ^
        "Expand-Archive -LiteralPath $zipPath -DestinationPath $tools -Force;"
    if errorlevel 1 (
        echo ERROR: Failed to download or extract Apache Maven %MAVEN_VERSION%.
        exit /b 1
    )
)

echo Building project with Maven %MAVEN_VERSION%...
"%MAVEN_DIR%\bin\mvn.cmd" -f "%SCRIPT_DIR%pom.xml" clean package
if errorlevel 1 (
    echo ERROR: Maven build failed.
    exit /b 1
)

echo Build completed. WAR available under "%SCRIPT_DIR%target\binary-viewer.war"

endlocal & exit /b 0
