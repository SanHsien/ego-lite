# Fork 維護說明

本倉庫是 [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) 的個人 fork，由 [SanHsien](https://github.com/SanHsien/ego-lite) 維護。

## 維護範圍

- 支援 Windows 11 原生開發與驗收。持續整合使用 Windows runner。
- 上游公開的是 MIT 授權的 ego-browser 工具與技能。ego(lite) 瀏覽器本體由廠商另行提供，本倉庫不含其原始碼。
- 保留上游的跨平台原始碼與文件，方便同步。套件標記 Windows，建置僅產生 Windows 使用指南。
- 本倉庫不自動發布上游套件或執行上游的議題與審查自動化。

## 維護文件

- [繁體中文入口](README.md)
- [English](README.en.md)
- [上游同步](docs/fork/UPSTREAM.md)
- [架構決策](docs/fork/DECISIONS.md)
- [路線圖](ROADMAP.md)
- [授權與出處](NOTICE.md)

## 工作方式

`origin` 指向 `SanHsien/ego-lite`，`upstream` 指向 `citrolabs/ego-lite`。推送、PR 與發版只指向個人 fork。回貢上游須由維護者另行明確同意。

在 Windows PowerShell 執行 `pwsh -NoProfile -File tools/dev_check.ps1` 檢查 fork 文件及本機倉庫設定。上游程式需要 Node.js 22 以上；其既有套件檢查由 Windows CI 執行。

## 版本保留

fork 只保留版本號最高的 tag 與最新 release。若尚未建立 release，不另行建立。更新版本後先核對目標，再清理 fork 的舊版本；上游版本不受影響。
