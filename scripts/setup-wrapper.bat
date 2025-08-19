@echo off
setlocal enabledelayedexpansion
set GRADLE_VERSION=8.8

echo Generating Gradle Wrapper (gradlew) with Gradle %GRADLE_VERSION%

where gradle >nul 2>nul
if %ERRORLEVEL%==0 (
  echo Found local gradle. Running: gradle wrapper --gradle-version %GRADLE_VERSION%
  gradle wrapper --gradle-version %GRADLE_VERSION%
) else (
  echo Local gradle not found.
  echo If you have Docker Desktop, you can run the UNIX script: scripts\setup-wrapper.sh using WSL or Git Bash.
  echo Otherwise, please install Gradle from https://gradle.org/install/ and re-run this script.
)

echo Updating distributionUrl in gradle\wrapper\gradle-wrapper.properties (if present)
if exist gradle\wrapper\gradle-wrapper.properties (
  powershell -Command "(Get-Content gradle\wrapper\gradle-wrapper.properties) -replace '^distributionUrl=.*', 'distributionUrl=https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' | Set-Content gradle\wrapper\gradle-wrapper.properties"
)

echo Done. Try: gradlew.bat --version