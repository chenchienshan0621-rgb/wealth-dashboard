#!/bin/zsh
# 一鍵封裝 macOS 桌面 .app 應用程式，並同步完整專案至 ~/wealth-dashboard 與 GitHub Pages
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_DIR="$HOME/Desktop/投資決策精算儀表板.app"
REPO_DIR="$HOME/wealth-dashboard"

echo "🚀 正在封裝 macOS 桌面應用程式 (v4.0)..."
mkdir -p "$APP_DIR/Contents/MacOS" "$APP_DIR/Contents/Resources"
cp -f "$SCRIPT_DIR/wealth_decision_dashboard.html" "$APP_DIR/Contents/Resources/index.html"

cat << 'PLIST' > "$APP_DIR/Contents/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>launch.sh</string>
  <key>CFBundleIdentifier</key><string>com.chenjianshan.wealthdashboard</string>
  <key>CFBundleName</key><string>投資決策精算儀表板</string>
  <key>CFBundleVersion</key><string>4.0</string>
  <key>CFBundlePackageType</key><string>APPL</string>
</dict>
</plist>
PLIST

cat << 'LAUNCH' > "$APP_DIR/Contents/MacOS/launch.sh"
#!/bin/zsh
DIR="$(cd "$(dirname "$0")/../Resources" && pwd)"
open "$DIR/index.html"
LAUNCH
chmod +x "$APP_DIR/Contents/MacOS/launch.sh"
touch "$APP_DIR"
ditto -c -k --sequesterRsrc --keepParent "$APP_DIR" "$HOME/Desktop/投資決策精算儀表板.zip"
echo "✅ 已建立桌面 App：$APP_DIR"

if [ -d "$REPO_DIR/.git" ]; then
  echo "📱 正在同步完整專案與手機版至 GitHub Pages ($REPO_DIR)..."
  cp -f "$SCRIPT_DIR/index.html" "$REPO_DIR/index.html"
  cp -f "$SCRIPT_DIR/wealth_decision_dashboard.html" "$REPO_DIR/wealth_decision_dashboard.html"
  cp -f "$SCRIPT_DIR/README.md" "$REPO_DIR/README.md"
  cp -f "$SCRIPT_DIR/MASTER_PROMPT.md" "$REPO_DIR/MASTER_PROMPT.md"
  cp -f "$SCRIPT_DIR/build_mac_app_and_deploy.sh" "$REPO_DIR/build_mac_app_and_deploy.sh"
  cp -f "$SCRIPT_DIR/.gitignore" "$REPO_DIR/.gitignore"
  touch "$REPO_DIR/.nojekyll"
  cd "$REPO_DIR"
  git add index.html wealth_decision_dashboard.html README.md MASTER_PROMPT.md build_mac_app_and_deploy.sh .gitignore .nojekyll
  git commit -m "Deploy optimized v4.0 wealth decision dashboard" || true
  git push -u origin main || echo "⚠️ 請手動於終端機執行 git push 完成 GitHub 驗證"
fi

open "$APP_DIR/Contents/Resources/index.html"
echo "🎉 安裝與開啟完成！"
