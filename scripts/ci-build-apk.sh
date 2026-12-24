#!/usr/bin/env bash
# 国王的勇士2 手机版：从仓库源码构建签名 APK（GitHub Actions 与本地通用）
#
# 依赖：
#   - JDK 17+（javac --release 8）
#   - Android SDK：platforms/android-34、build-tools（需含 d8/aapt2、zipalign、apksigner）
#   - Python 3、unzip、sha256sum
#
# 用法：
#   ANDROID_SDK_ROOT=/path/to/sdk VERSION_CODE=10001 VERSION_NAME=1.0.1 \
#     bash scripts/ci-build-apk.sh
#
# 可选环境变量：
#   D8_DIR / SIGN_DIR   指定 build-tools 目录（默认自动选版本最高的）
#   ANDROID_JAR         指定 android.jar
#   FFDEC_DIR           指定 FFDec 解压目录（默认 re/gwd2/build/ffdec）
#   KEYSTORE / KEYSTORE_PASSWORD / KEY_ALIAS / KEY_PASSWORD
#                       正式签名；未提供则生成一次性临时密钥
#
# 输出：
#   dist/国王的勇士2-手机版-<VERSION_NAME>.apk
#   dist/build-info.env   （APK_FILE / APK_SHA256 / APK_SIZE / VERSION_* 供 CI 读取）
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GWD2="$ROOT/re/gwd2"
APK="$GWD2/apk"
DIST="$ROOT/dist"
WWW="$APK/app/src/main/assets/www"

VERSION_CODE="${VERSION_CODE:-1}"
VERSION_NAME="${VERSION_NAME:-1.0}"

SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}"
if [ -z "$SDK" ]; then
  echo "错误：未设置 ANDROID_SDK_ROOT 或 ANDROID_HOME" >&2
  exit 1
fi
PLATFORM_JAR="${ANDROID_JAR:-$SDK/platforms/android-34/android.jar}"

# 版本号从高到低列出 build-tools 目录
list_build_tools() {
  [ -d "$SDK/build-tools" ] || return 0
  ls -1 "$SDK/build-tools" | sort -rV
}

# 在 build-tools 目录里找可执行文件（Linux 无后缀，Windows 有 .exe/.bat）
tool_in() { # 目录 工具名
  local dir="$1" name="$2" c
  for c in "$dir/$name" "$dir/$name.exe" "$dir/$name.bat"; do
    [ -f "$c" ] && { printf '%s' "$c"; return 0; }
  done
  return 1
}

# d8 / apksigner 统一走 jar，避免 Windows 的 .bat 与 Linux 脚本差异
D8_JAR=""
D8_DIR="${D8_DIR:-}"
if [ -n "$D8_DIR" ]; then
  D8_JAR="$D8_DIR/lib/d8.jar"
else
  while read -r v; do
    if [ -f "$SDK/build-tools/$v/lib/d8.jar" ]; then
      D8_DIR="$SDK/build-tools/$v"
      D8_JAR="$D8_DIR/lib/d8.jar"
      break
    fi
  done < <(list_build_tools)
fi

AAPT2=""
ZIPALIGN=""
APKSIGNER_JAR=""
SIGN_DIR="${SIGN_DIR:-}"
if [ -n "$SIGN_DIR" ]; then
  ZIPALIGN="$(tool_in "$SIGN_DIR" zipalign || true)"
  APKSIGNER_JAR="$SIGN_DIR/lib/apksigner.jar"
else
  while read -r v; do
    d="$SDK/build-tools/$v"
    [ -n "$ZIPALIGN" ] || ZIPALIGN="$(tool_in "$d" zipalign || true)"
    if [ -z "$APKSIGNER_JAR" ] && [ -f "$d/lib/apksigner.jar" ]; then
      APKSIGNER_JAR="$d/lib/apksigner.jar"
    fi
    if [ -n "$ZIPALIGN" ] && [ -n "$APKSIGNER_JAR" ]; then
      SIGN_DIR="$d"
      break
    fi
  done < <(list_build_tools)
fi
if [ -n "$D8_DIR" ]; then
  AAPT2="$(tool_in "$D8_DIR" aapt2 || true)"
fi
if [ -z "$AAPT2" ] && [ -n "$SIGN_DIR" ]; then
  AAPT2="$(tool_in "$SIGN_DIR" aapt2 || true)"
fi

missing=""
[ -f "$PLATFORM_JAR" ] || missing="$missing $PLATFORM_JAR"
if [ -z "$D8_JAR" ] || [ ! -f "$D8_JAR" ]; then missing="$missing d8.jar"; fi
[ -n "$AAPT2" ] || missing="$missing aapt2"
[ -n "$ZIPALIGN" ] || missing="$missing zipalign"
if [ -z "$APKSIGNER_JAR" ] || [ ! -f "$APKSIGNER_JAR" ]; then missing="$missing apksigner.jar"; fi
if [ -n "$missing" ]; then
  echo "错误：缺少构建工具:$missing" >&2
  echo '  提示：sdkmanager "platforms;android-34" "build-tools;34.0.0" "build-tools;36.0.0"' >&2
  exit 1
fi

echo "工具链："
echo "  android.jar : $PLATFORM_JAR"
echo "  d8          : $D8_JAR"
echo "  aapt2       : $AAPT2"
echo "  zipalign    : $ZIPALIGN"
echo "  apksigner   : $APKSIGNER_JAR"

step() { printf '\n==> %s\n' "$1"; }

step "0/8 清理构建目录"
rm -rf "$APK/build/classes" "$APK/build/dex" "$APK/app/src/main/assets" "$DIST"
mkdir -p "$APK/build/classes" "$APK/build/dex" "$DIST" "$GWD2/build/www/assets"

step "1/8 从 4399 外壳 SWF 提取内嵌游戏本体（mod_game.swf）"
python3 "$GWD2/scripts/extract_embedded.py" \
  "$ROOT/百分百橙装2.0.swf" \
  "$GWD2/build/www/mod_game.swf" \
  --sha256 f03c8b0f7e8025ac4fb7ae62bd66201d17ad2df864943e9ed56f817ebd2c30a3

step "2/8 准备 FFDec（vendor/tools/ffdec.zip，22.0.0）"
FFDEC_DIR="${FFDEC_DIR:-$GWD2/build/ffdec}"
if [ ! -f "$FFDEC_DIR/ffdec-cli.jar" ]; then
  rm -rf "$FFDEC_DIR"
  mkdir -p "$FFDEC_DIR"
  unzip -q "$ROOT/vendor/tools/ffdec.zip" -d "$FFDEC_DIR"
fi

step "3/8 用补丁后的 AS2 源码重编译 game.swf / menu.swf"
java -Djava.awt.headless=true -Xmx3g -jar "$FFDEC_DIR/ffdec-cli.jar" \
  -importScript "$GWD2/build/www/mod_game.swf" "$GWD2/build/www/game.swf" "$GWD2/build/import_clean/scripts"
java -Djava.awt.headless=true -Xmx3g -jar "$FFDEC_DIR/ffdec-cli.jar" \
  -importScript "$ROOT/vendor/swf/assets_menu_orig.swf" "$GWD2/build/www/assets/menu.swf" "$GWD2/unpacked/menu_patch"

check_sha() { # 文件 期望哈希 名称
  local got
  got="$(sha256sum "$1" | cut -d' ' -f1)"
  if [ "$got" = "$2" ]; then
    echo "    = $3 复现校验通过（$got）"
  else
    echo "    ! $3 哈希与记录值不同：$got（期望 $2）——换了 FFDec 版本属正常，构建继续"
  fi
}
check_sha "$GWD2/build/www/game.swf" 6e6ed14006e6924b1bd39252fb9f896620648c9a319e068910af66a20963276f "game.swf"
check_sha "$GWD2/build/www/assets/menu.swf" c1f99293f268626943e0423436d40d51e2f6dc36ef4ffb77a0129a576295be07 "menu.swf"

step "4/8 组装 APK assets/www"
mkdir -p "$WWW/assets" "$WWW/fonts"
cp "$GWD2/build/www/index.html" "$GWD2/build/www/boot.js" "$WWW/"
cp "$GWD2/build/www/game.swf" "$WWW/"
cp "$GWD2/build/www/assets/menu.swf" "$WWW/assets/"
for n in enemy horse image pame pet ranger soldier voice; do
  cp "$ROOT/vendor/swf/assets/$n.swf" "$WWW/assets/"
done
# 游戏按职业/形态加载 magicer.swf（内容与 soldier.swf 相同，保持与原 APK 一致）
cp "$ROOT/vendor/swf/assets/soldier.swf" "$WWW/assets/magicer.swf"
cp "$ROOT/vendor/fonts/simhei.ttf" "$ROOT/vendor/fonts/simsun.ttf" "$WWW/fonts/"
cp "$ROOT/vendor/ruffle/ruffle.js" "$ROOT"/vendor/ruffle/*.wasm "$WWW/"
cp "$ROOT/百分百橙装2.0.swf" "$WWW/"
echo "    assets/www: $(find "$WWW" -type f | wc -l) 个文件，$(du -sh "$WWW" | cut -f1)"

step "5/8 javac --release 8 → d8"
javac -encoding UTF-8 --release 8 -cp "$PLATFORM_JAR" -d "$APK/build/classes" \
  "$APK"/app/src/main/java/com/gwd2/player/*.java
rm -f "$APK/build/dex/classes.dex"
java -Xmx2g -cp "$D8_JAR" com.android.tools.r8.D8 \
  --lib "$PLATFORM_JAR" --min-api 24 --output "$APK/build/dex" \
  "$APK"/build/classes/com/gwd2/player/*.class

step "6/8 aapt2 编译资源并链接（versionCode=$VERSION_CODE, versionName=$VERSION_NAME）"
"$AAPT2" compile --dir "$APK/app/src/main/res" -o "$APK/build/res.zip"
"$AAPT2" link -o "$APK/build/app-res.apk" -I "$PLATFORM_JAR" \
  --manifest "$APK/app/src/main/AndroidManifest.xml" -R "$APK/build/res.zip" \
  --min-sdk-version 24 --target-sdk-version 33 \
  --version-code "$VERSION_CODE" --version-name "$VERSION_NAME" --replace-version

step "7/8 打包 + 对齐"
( cd "$APK" && python3 pack.py )
"$ZIPALIGN" -f -p 4 "$APK/build/app-full.apk" "$APK/build/app-aligned.apk"

step "8/8 签名"
if [ -n "${KEYSTORE:-}" ]; then
  : "${KEYSTORE_PASSWORD:?设置了 KEYSTORE 但没有 KEYSTORE_PASSWORD}"
  ALIAS="${KEY_ALIAS:-gwd2}"
  KPASS="${KEY_PASSWORD:-$KEYSTORE_PASSWORD}"
  echo "    使用提供的签名密钥：$KEYSTORE（别名 $ALIAS）"
else
  KEYSTORE="$APK/build/ci-ephemeral.keystore"
  KEYSTORE_PASSWORD="gwd2-ci-ephemeral"
  ALIAS="gwd2"
  KPASS="$KEYSTORE_PASSWORD"
  rm -f "$KEYSTORE"
  keytool -genkeypair -keystore "$KEYSTORE" -storetype JKS \
    -storepass "$KEYSTORE_PASSWORD" -keypass "$KPASS" \
    -alias "$ALIAS" -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=GWD2 CI" >/dev/null 2>&1
  echo "    未提供签名密钥，已生成临时密钥（与旧版本签名不同，覆盖安装需先卸载）"
fi

java -Xmx1g -jar "$APKSIGNER_JAR" sign \
  --ks "$KEYSTORE" --ks-pass "pass:$KEYSTORE_PASSWORD" \
  --ks-key-alias "$ALIAS" --key-pass "pass:$KPASS" \
  --out "$APK/build/gwd2-signed.apk" "$APK/build/app-aligned.apk"
java -Xmx1g -jar "$APKSIGNER_JAR" verify --print-certs "$APK/build/gwd2-signed.apk" >/dev/null

OUT="$DIST/国王的勇士2-手机版-${VERSION_NAME}.apk"
cp "$APK/build/gwd2-signed.apk" "$OUT"

SHA="$(sha256sum "$OUT" | cut -d' ' -f1)"
SIZE="$(wc -c < "$OUT" | tr -d ' ')"
MB="$(awk "BEGIN{printf \"%.1f\", $SIZE/1048576}")"

{
  echo "APK_FILE=$(basename "$OUT")"
  echo "APK_SHA256=$SHA"
  echo "APK_SIZE=$SIZE"
  echo "APK_SIZE_MB=$MB"
  echo "VERSION_CODE=$VERSION_CODE"
  echo "VERSION_NAME=$VERSION_NAME"
} > "$DIST/build-info.env"

printf '\n构建完成\n  文件: %s\n  大小: %s 字节 (%s MB)\n  SHA-256: %s\n  versionCode=%s versionName=%s\n' \
  "$OUT" "$SIZE" "$MB" "$SHA" "$VERSION_CODE" "$VERSION_NAME"

if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  {
    echo "## 国王的勇士2 手机版 ${VERSION_NAME}"
    echo
    echo "| 项目 | 值 |"
    echo "|---|---|"
    echo "| 文件 | \`$(basename "$OUT")\` |"
    echo "| 大小 | $SIZE 字节（$MB MB） |"
    echo "| SHA-256 | \`$SHA\` |"
    echo "| versionCode / versionName | $VERSION_CODE / $VERSION_NAME |"
  } >> "$GITHUB_STEP_SUMMARY"
fi
