#!/usr/bin/env bash
set -euo pipefail

: "${APKTOOL_JAR:?Укажи путь к apktool.jar}"
: "${ANDROID_JAR:?Укажи путь к Android SDK platform android.jar}"
: "${ANDROID_BUILD_TOOLS:?Укажи каталог Android SDK Build Tools}"

project=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work"/{stubs,classes,dex,framework}

# Only signatures are needed to compile against the existing Smali classes.
cat > "$work/stubs/Existing.java" <<'JAVA'
package ru.fokus.tetrad;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;
import java.util.List;
class Store {
    SharedPreferences prefs() { return null; }
    boolean aiReady() { return false; }
}
class AiClient {
    static class AiException extends Exception { AiException(String message) { super(message); } }
    static List<String[]> one(String prompt) { return null; }
    static String complete(Context context, Store store, String system,
        List<String[]> messages, List<File> images, int maxTokens) throws AiException { return null; }
}
class Ui {
    static int FG, MUTED, RED, OK;
    static final int PRIMARY = 0, SECONDARY = 1;
    static Typeface BODY;
    static LinearLayout card(Context context) { return null; }
    static LinearLayout.LayoutParams matchWrap() { return null; }
    static EditText edit(Context context, String hint, boolean secret) { return null; }
    static TextView title(Context context, String title) { return null; }
    static TextView label(Context context, String label) { return null; }
    static TextView text(Context context, CharSequence text, float size, int color, Typeface face) { return null; }
    static TextView button(Context context, String text, int style, boolean small) { return null; }
    static void setEnabled(View view, boolean enabled) {}
}
JAVA

source_file="$project/java/ru/fokus/tetrad/ScheduleOllama.java"
if [[ -n "${ECJ_JAR:-}" ]]; then
    core_modules="$(dirname "$ANDROID_JAR")/core-for-system-modules.jar"
    java -jar "$ECJ_JAR" -proc:none -8 -encoding UTF-8 -nowarn \
        -bootclasspath "$core_modules:$ANDROID_JAR" -d "$work/classes" \
        "$work/stubs/Existing.java" "$source_file"
else
    javac -source 8 -target 8 -encoding UTF-8 -cp "$ANDROID_JAR" -d "$work/classes" \
        "$work/stubs/Existing.java" "$source_file"
fi

(
    cd "$work/classes"
    zip -q "$work/stubs.jar" ru/fokus/tetrad/{Store,AiClient,AiClient\$AiException,Ui}.class
)
"$ANDROID_BUILD_TOOLS/d8" --lib "$ANDROID_JAR" --classpath "$work/stubs.jar" \
    --min-api 24 --output "$work/dex" "$work"/classes/ru/fokus/tetrad/ScheduleOllama*.class
zip -q -j "$work/compiled.apk" "$work/dex/classes.dex"
java -jar "$APKTOOL_JAR" d -q -r -p "$work/framework" -o "$work/decoded" "$work/compiled.apk"
test -s "$work/decoded/smali/ru/fokus/tetrad/ScheduleOllama.smali"
find "$project/smali/ru/fokus/tetrad" -maxdepth 1 -name 'ScheduleOllama*.smali' -delete
cp "$work"/decoded/smali/ru/fokus/tetrad/ScheduleOllama*.smali "$project/smali/ru/fokus/tetrad/"
