#!/usr/bin/env bash
set -euo pipefail

GRADLE_VERSION="8.8"

echo "-> Generating Gradle Wrapper (gradlew) with Gradle $GRADLE_VERSION"

if command -v gradle >/dev/null 2>&1; then
  echo "Found local gradle. Running: gradle wrapper --gradle-version $GRADLE_VERSION"
  gradle wrapper --gradle-version "$GRADLE_VERSION"
elif command -v docker >/dev/null 2>&1; then
  echo "Local gradle not found. Using Docker image gradle:$GRADLE_VERSION-jdk17"
  docker run --rm -v "$PWD":/home/gradle/project -w /home/gradle/project gradle:$GRADLE_VERSION-jdk17 gradle wrapper --gradle-version "$GRADLE_VERSION"
else
  echo "ERROR: Neither Gradle nor Docker is available on this machine."
  echo "Please install one of them and re-run this script."
  exit 1
fi

# Ensure wrapper points to the chosen version
mkdir -p gradle/wrapper
PROP_FILE="gradle/wrapper/gradle-wrapper.properties"
if [ -f "$PROP_FILE" ]; then
  # macOS/BSD sed requires backup extension; GNU sed works with -i
  if sed --version >/dev/null 2>&1; then
    sed -i "s#^distributionUrl=.*#distributionUrl=https\://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip#g" "$PROP_FILE"
  else
    sed -i '' "s#^distributionUrl=.*#distributionUrl=https\://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip#g" "$PROP_FILE"
  fi
fi

chmod +x ./gradlew || true

echo "-> Done. Try: ./gradlew --version && ./gradlew bootRun"