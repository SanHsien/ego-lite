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

## 維護與來源

- [上游同步](docs/fork/UPSTREAM.md)
- [架構決策](docs/fork/DECISIONS.md)
- [授權與出處](NOTICE.md)

本倉庫源自 [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite)，程式碼採 [MIT 授權](LICENSE)。
