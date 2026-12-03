#!/data/data/com.termux/files/usr/bin/bash
set -e

# Run from the wifi-setup repository directory.
pkg update -y
pkg install -y git openjdk-17 wget unzip gradle

mkdir -p "$HOME/android-sdk/cmdline-tools"
cd "$HOME/android-sdk/cmdline-tools"

if [ ! -x "$HOME/android-sdk/cmdline-tools/latest/bin/sdkmanager" ]; then
  wget -O commandlinetools.zip "https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"
  rm -rf latest
  unzip -q commandlinetools.zip
  mv cmdline-tools latest
  rm commandlinetools.zip
fi

export ANDROID_SDK_ROOT="$HOME/android-sdk"
export ANDROID_HOME="$ANDROID_SDK_ROOT"
export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$ANDROID_SDK_ROOT/platform-tools:$PATH"

yes | sdkmanager --licenses >/dev/null 2>&1 || true
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.4"

cd "$(dirname "$0")/.." 2>/dev/null || cd "$HOME/wifi-setup"
chmod +x gradlew 2>/dev/null || true
./gradlew assembleDebug --stacktrace 2>/dev/null || gradle assembleDebug --stacktrace
