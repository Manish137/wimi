#!/usr/bin/env bash
# Build the Women's Psychology Android APK from the exported self-contained
# HTML file (assets/index.html). Manual pipeline: aapt2 -> javac -> d8 ->
# zipalign -> apksigner. No Gradle, no network.
set -euo pipefail

TOOLING="$HOME/workspace/android-tooling"
export JAVA_HOME="$TOOLING/jdk"
export PATH="$JAVA_HOME/bin:$TOOLING/sdk/build-tools/34.0.0:$PATH"
ANDROID_JAR="$TOOLING/sdk/platforms/android-34/android.jar"
BT="$TOOLING/sdk/build-tools/34.0.0"

HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/out"
rm -rf "$OUT"
mkdir -p "$OUT/gen" "$OUT/classes" "$OUT/dex"

# 1. Compile + link resources (manifest + icons) into a base APK
aapt2 compile --dir "$HERE/res" -o "$OUT/res.zip"
aapt2 link -o "$OUT/app-unsigned.apk" \
    -I "$ANDROID_JAR" \
    --manifest "$HERE/AndroidManifest.xml" \
    --java "$OUT/gen" \
    -A "$HERE/assets" \
    "$OUT/res.zip"

# 2. Compile the wrapper activity
javac -source 17 -target 17 -classpath "$ANDROID_JAR" -d "$OUT/classes" \
    "$HERE/src/org/evidence/womenspsychology/MainActivity.java" \
    "$OUT/gen/org/evidence/womenspsychology/R.java"

# 3. Dex
"$BT/d8" --lib "$ANDROID_JAR" --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')

# 4. Add classes.dex to the APK
cd "$OUT"
zip -q app-unsigned.apk dex/classes.dex
cd - > /dev/null

# 5. Align + sign (debug keystore, generated once)
"$BT/zipalign" -f 4 "$OUT/app-unsigned.apk" "$OUT/app-aligned.apk"
if [ ! -f "$HERE/debug.keystore" ]; then
    keytool -genkeypair -keystore "$HERE/debug.keystore" -storepass android \
        -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 \
        -validity 10950 -dname "CN=Manish Personal Build,O=Personal,C=US" > /dev/null 2>&1
fi
"$BT/apksigner" sign --ks "$HERE/debug.keystore" --ks-pass pass:android \
    --key-pass pass:android --out "$HERE/womens-psychology.apk" "$OUT/app-aligned.apk"

# 6. Verify
"$BT/apksigner" verify --print-certs "$HERE/womens-psychology.apk" | head -3
ls -la "$HERE/womens-psychology.apk"
echo "APK_BUILD_OK"
