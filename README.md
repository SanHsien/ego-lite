# ego-lite Windows 維護版

[English](README.en.md) · [維護說明](FORK.md) · [路線圖](ROADMAP.md)

本倉庫維護 Windows 11 使用的 ego-browser 工具與代理技能。瀏覽器本體由廠商另行提供，本倉庫不含其原始碼。

請到 [ego(lite) 官網](https://lite.ego.app/) 選擇 Download，下載並安裝 Windows 版。只用瀏覽器可略過下方建置步驟。

## 倉庫內容

- `package/ego-browser/`：工具原始碼與建置程式。
- `skills/ego-browser/`：代理技能與使用說明。
- `plugins/ego/`：代理外掛套件。
- `tools/`：Windows 維護檢查與上游追蹤工具。

## 第一次設定

只用瀏覽器可直接使用官網安裝版。要讓代理使用本版，先準備下方開發工具，再以一般使用者身分執行。已有本機倉庫可略過 clone。

```powershell
git clone https://github.com/SanHsien/ego-lite.git
Set-Location ego-lite
# PowerShell 7
Test-Path "$HOME/.local/share/ego/active_version_dir/ego-browser.exe"
Test-Path "$env:windir/Microsoft.NET/Framework64/v4.0.30319/csc.exe"
Test-Path "$HOME/.codex/skills/ego-browser/SKILL.md"
Test-Path "$HOME/.claude/skills/ego-browser/SKILL.md"
```

前兩項應為 True。後兩項分別檢查 Codex 和 Claude Code 的使用者技能。若缺少技能，先看 [技能入口](skills/ego-browser/SKILL.md) 與 [Windows 安裝說明](skills/ego-browser/references/install-windows.md)。既有連結可能由原廠管理，請勿覆蓋。啟動器不會替你安裝代理或外掛。

在 Windows「編輯您帳戶的環境變數」中檢查使用者 Path。缺少時新增 `%USERPROFILE%\.local\bin`，移到原廠 CLI 前面，保留原廠項目以便回復。重新開啟代理後，依序完成下方建置、安裝與驗證。

## Windows 開發

需要 PowerShell 7、Git、GitHub CLI 與 Node.js 22 以上。在倉庫根目錄執行：

```powershell
pwsh -NoProfile -File tools/dev_check.ps1
Set-Location package/ego-browser
npm ci
npm run build
```

建置產物位於 `package/ego-browser/dist/out/`。瀏覽器連線需要另外安裝並啟動相應的 Windows 瀏覽器。

Windows 的 Git 若以一般文字檔簽出技能連結，請從 `skills/ego-browser/` 複製技能到所用代理的技能目錄。

## 日常使用 fork SDK

先安裝原廠 Windows 版、啟動瀏覽器並完成上方建置。從倉庫根目錄執行以下命令。使用 PowerShell 7，需有 Windows .NET Framework 4 編譯器。先確認使用者 PATH 中的 `%USERPROFILE%\.local\bin` 排在原廠 CLI 前面。

```powershell
pwsh -NoProfile -File tools/test-ego-sdk.ps1
pwsh -NoProfile -File tools/ego-sdk.ps1 Install
Get-Command ego-browser
ego-browser --fork-status
ego-browser nodejs -e "console.log(typeof ego)"
```

Codex 與 Claude Code 的共用技能透過 PATH 呼叫 `ego-browser nodejs` 時會自動載入已安裝的 SDK。啟動器驗證 index.js 的 SHA-256，再直接呼叫原廠 active_version_dir 下的 CLI。指定 `--sdk-path` 時沿用指定版本。skill、upgrade 與其他子命令仍由原廠處理。直接呼叫原廠絕對路徑、MCP 及瀏覽器介面不經啟動器。

更新時先同步可信任的 main，於 package/ego-browser 執行 `npm ci` 和 `npm test`，通過後在根目錄執行 `pwsh -NoProfile -File tools/ego-sdk.ps1 Update`。雜湊只檢查安裝後的完整性。此工具不會自動下載或信任新版本。

回復原廠請執行 `pwsh -NoProfile -File tools/ego-sdk.ps1 Restore`。啟動器會移至 ego-lite-sdk 目錄保留，SDK 版本也保留。若舊終端沒有原廠 PATH，重新開啟終端或直接執行 `& "$HOME/.local/share/ego/active_version_dir/ego-browser.exe" skill`。切換不會重啟已存在的瀏覽器或會話。

### Codex 與 Claude Code 的日常用法

安裝一次後，在任一代理裡直接說「請用 ego-browser 開啟 https://example.com，回報頁面標題，完成後只關閉這次建立的頁面」。不必每次建置、指定 SDK 路徑或另開瀏覽器。要確認代理真的使用這個入口，請它在自己的終端執行下列檢查。

```text
Codex / Claude Code
  -> ego-browser nodejs
  -> 使用者 .local/bin 中的啟動器
  -> 原廠 CLI + 本機 fork SDK
```

**Codex（PowerShell）** 查詢指令來源並比對目前建置的檔案。請從倉庫根目錄執行。

```powershell
(Get-Command ego-browser).Source
$sdk = ego-browser --fork-status
$sdk
(Get-FileHash $sdk).Hash -eq (Get-FileHash ./package/ego-browser/dist/out/index.js).Hash
```

**Claude Code（Git Bash）** 查詢實際執行檔與 SDK。

```bash
command -v ego-browser
ego-browser --fork-status
```

兩邊應找到使用者家目錄下的 `.local/bin/ego-browser.exe`（Git Bash 可能省略副檔名），並指向同一份 `ego-lite-sdk/<SHA256>/index.js`。若已重新建置而雜湊比對為 False，先確認版本，再依上方更新程序切換。

**兩邊各執行一次**。第一行讀取原廠操作指南。第二行用無效參數測試 fork 的防護，不會讀取 Cookie，也不需要開啟網站。

```bash
ego-browser skill
ego-browser nodejs -e 'try { await cdp(null) } catch (e) { console.log(e.message.includes("A public CDP call cannot access profile") ? "fork guard active" : "guard unavailable") }'
```

預期最後顯示 `fork guard active`。若只有指南正常，或顯示 `guard unavailable`，先檢查 PATH 順序、別名和是否使用原廠絕對路徑。修改 PATH 後重開代理。若沒安裝啟動器，請從本節開頭重新安裝。已經開啟的會話可能仍在使用舊版。

## 更新、故障排除與安全

**更新**。確認目前是乾淨的 main、origin 指向本 fork，且要安裝的提交已通過 [Windows CI](https://github.com/SanHsien/ego-lite/actions/workflows/windows-ci.yml) 和 [CodeQL](https://github.com/SanHsien/ego-lite/actions/workflows/codeql.yml)。在倉庫根目錄執行。測試會透過已安裝的 CLI 啟動 Node.js。

```powershell
git status --short --branch
git pull --ff-only origin main && pwsh -NoProfile -File tools/dev_check.ps1
if ($LASTEXITCODE) { throw 'Repository check failed' }
Push-Location package/ego-browser
try {
    npm ci && npm audit && npm test
    if ($LASTEXITCODE) { throw 'SDK checks failed' }
} finally { Pop-Location }
pwsh -NoProfile -File tools/test-ego-sdk.ps1 && pwsh -NoProfile -File tools/ego-sdk.ps1 Update
```

更新後在兩個代理重跑上方驗證。原廠更新不會同步 fork，單獨 git pull 或重新建置也不會替換已安裝的 SDK。要回到先前的 fork 版本，可從可信任的舊提交另建工作樹，在該處建置、測試並執行 Update，略過拉取 main。

| 現象 | 處理 |
| --- | --- |
| 找不到指令或載入原廠版本 | PowerShell 用 `Get-Command ego-browser -All`，Git Bash 用 `type -a ego-browser`。確認使用者目錄優先並重新啟動代理。 |
| 找不到原廠 CLI | 檢查第一次設定的第一項。確認官網版已安裝並啟動，必要時修復原廠安裝。 |
| 拒絕替換同名檔案 | 確認 `.local/bin/ego-browser.exe` 的來源。不要直接刪除未知執行檔。 |
| 雜湊不符 | 停用啟動器並保留異常檔案供調查。確認來源可信後，將異常版本目錄移出 ego-lite-sdk，再重新建置安裝。 |
| 更新遇到檔案鎖定 | 等目前的 CLI 呼叫結束，再用 `pwsh -NoProfile -File tools/ego-sdk.ps1 Status` 檢查舊版，然後重試。 |
| 回復後仍看到 fork | 開新會話，查指令來源並移除呼叫端自行指定的 `--sdk-path`。回復只停用啟動器，保留版本與備份。 |

**資料安全**。代理可能使用目前已登入的網站。只執行可信任的 Node.js 程式，避免把頁面內容、個人資料或憑證貼進紀錄。涉及發送、刪除或付款前先確認操作。SDK 限制部分 CDP 命令，無法隔離任意 JavaScript。CodeQL 覆蓋 JavaScript 與 TypeScript，詳見 [安全審查與實測範圍](REVIEW.md)。回報問題時附上版本、去識別化的錯誤文字、指令來源與重現步驟。

## 維護與來源

- [上游同步](docs/fork/UPSTREAM.md)
- [架構決策](docs/fork/DECISIONS.md)
- [授權與出處](NOTICE.md)

本倉庫源自 [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite)，程式碼採 [MIT 授權](LICENSE)。
