# 全方位投資決策與現金流精算儀表板（Wealth Decision Dashboard v4.0）

一套**零外部框架依賴、純原生 HTML5 + CSS3 + Vanilla JavaScript + SVG** 的個人投資決策與現金流精算系統，支援 **GitHub Pages 線上版（iPhone Safari / MacBook 響應式自適應）** 與 **macOS 本地 `.app` 桌面應用程式**。

- 🌐 **線上使用（GitHub Pages）**：https://chenchienshan0621-rgb.github.io/wealth-dashboard/

---

## 七大核心功能模組

1. **資金面與風向儀表板（滿分 10 分）**：整合匯率（`TWD=X`）、M1B/M2 剪刀差、加權成交金額（TWSE `FMTQIK`）與 20 日均量比、加權指數（`^TWII`）均線位階、融資維持率與大盤 KD(9,3,3) 檢核；支援數值聯動評分、半圓 SVG 市場溫度計，以及一鍵同步建議現金水位至資產配置。
2. **雙軌資產配置 & 人生階段**：內建 6 種配置模型（`5:3:2`、`2:3:5`、`7:2:1`、`4:4:2`、`3:4:3`、`2:5:3`）、進階報酬／殖利率假設微調、10 年複利試算，並支援連動分頁 1 建議現金水位。
3. **高股息安全氣囊 & IRR 精算**：支援股息自動再投入複利試算、牛頓法＋二分法防發散年化 IRR、累積領息 SVG 安全氣囊視覺圖、回本年標記與領息後實質成本試算，並支援從分頁 7 一鍵帶入標的（含 0 配息累積型）。
4. **ETF「停利不停扣」優化策略回測模擬器**：支援 `0050`、`006208`、`00878`、`00919`、`0056`、`00713` 真實歷史月線走勢與離線備援劇本，整合部分停利減碼、3:5:2 分三批逆勢低接、保留現金停泊計息、半年線趨勢護城河、最大回撤（MDD）比較與完整交易明細表。
5. **自選股技術面雙策略掃描器**：4 檔並行加速掃描，計算 5/10/20/60 日均線多空排列、20 日量比、KD(9,3,3)、RSI(14) 與季線乖離率，提供分類計數、訊號篩選與 ETF 一鍵跳轉淨值組成分析。
6. **進場前決策「三步驟」紀律檢核**：即時嵌入分頁 1 大盤溫度計與分頁 7 估值摘要，支援本機狀態持久化與一鍵複製決策檢核紀錄。
7. **基金 / ETF 淨值組成分析與 13 欄比較表**：支援 TWSE `all_etf.txt`（`a1[].msgArray` 與 `a` 雙格式快取解析）、FinMind 配息頻率與 18 天去重、40+ 檔內建主動式／高息／市值／債券 ETF、搜尋／配息頻率篩選／多欄位排序、每批 4 檔並行更新與 UTF-8 BOM CSV 匯出。

---

## 專案檔案清單

- `index.html`：跨裝置響應式主頁（GitHub Pages 入口，iPhone 底部 7 格導覽列＋首欄鎖定 13 欄橫式表，桌面寬螢幕自動展開頂部 7 分頁）。
- `wealth_decision_dashboard.html`：macOS 桌面獨立版（雙擊即可離線／線上於瀏覽器執行）。
- `MASTER_PROMPT.md`：完整開發與維護規格提示詞。
- `build_mac_app_and_deploy.sh`：macOS 一鍵封裝桌面 `.app` 並同步推送至 GitHub Pages 的腳本。
- `.nojekyll` / `.gitignore`：GitHub Pages 靜態託管設定與專案忽略清單。

---

## 快速啟動方式

### 1. iPhone / iPad（Safari 加入主畫面）
1. 直接開啟：https://chenchienshan0621-rgb.github.io/wealth-dashboard/
2. 點擊 Safari 底部「分享」→「加入主畫面」，即可當作原生 App 使用。

### 2. MacBook（macOS / zsh）
- **免安裝直接開啟**：雙擊 `wealth_decision_dashboard.html`。
- **一鍵封裝桌面 `.app` 並同步更新 GitHub**：
  ```zsh
  chmod +x build_mac_app_and_deploy.sh
  ./build_mac_app_and_deploy.sh
  ```
