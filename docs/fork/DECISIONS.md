# 架構決策

## ADR-001　Windows 維護範圍

2026-12-06　此 fork 以 Windows 11 為支援與驗收平台。套件與建置限定 Windows，產物預設使用 Windows 指南。保留上游跨平台原始碼，降低同步衝突。上游的議題管理、審查及發版流程不在 fork 執行。

## ADR-002　來源與起始水位

2026-12-06　以 `98d33c9de9d3a3d5dcfe1fe9cea64c8cf0feb29f` 作為 fork 起始快照。公開工具與技能採 MIT 授權。瀏覽器本體另由廠商提供。歷史 PR 與議題尚未逐筆審查，水位設為 0。

## ADR-003　語言與版本保留

2026-12-24　README 以繁體中文為主，另提供英文。移除宣傳內容與其他語言的 README。fork 僅保留最高版本 tag 與最新 release；不建立尚不存在的 release。
