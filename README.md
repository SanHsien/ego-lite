# ego-lite Windows 維護版

[English](README.en.md) · [維護說明](FORK.md) · [路線圖](ROADMAP.md)

本倉庫維護 Windows 11 使用的 ego-browser 工具與代理技能。瀏覽器本體由廠商另行提供，本倉庫不含其原始碼。

請到 [ego(lite) 官網](https://lite.ego.app/) 選擇 Download，下載並安裝 Windows 版。只用瀏覽器可略過下方建置步驟。

## 倉庫內容

- `package/ego-browser/`：工具原始碼與建置程式。
- `skills/ego-browser/`：代理技能與使用說明。
- `plugins/ego/`：代理外掛套件。
- `tools/`：Windows 維護檢查與上游追蹤工具。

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

## 維護與來源

- [上游同步](docs/fork/UPSTREAM.md)
- [架構決策](docs/fork/DECISIONS.md)
- [授權與出處](NOTICE.md)

本倉庫源自 [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite)，程式碼採 [MIT 授權](LICENSE)。
