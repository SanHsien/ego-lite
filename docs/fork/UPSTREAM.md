# 上游同步

## 倉庫

- `origin` 是 `SanHsien/ego-lite`，`upstream` 是 `citrolabs/ego-lite`。
- `gh repo set-default --view` 應回報 `SanHsien/ego-lite`。
- 從最新 `origin/main` 建立工作樹與分支。完成後合回 main，只推送 origin。

## 追蹤水位

`tools/upstream_baseline.json` 記錄起始快照與各類最後評估的編號。下次分別查大於該編號的 PR 與議題，依編號遞增。起始快照之前的提交未逐筆審查。

每週 Windows 工作流程產出上游報告。也可在本機執行：

```powershell
python tools/check_upstream_updates.py --strict
```

結束碼 0 表示無待審項目，1 表示有待審項目，2 表示檢查未完成。先將採用、延後或略過的理由寫入 [決策紀錄](DECISIONS.md)，再推進相應水位。檢查器與艦隊正本保持一致。

## 合併

先比較上游差異，保留 Windows CI、fork 文件與維護工具。上游跨平台檔案依原有內容同步。合併後執行 `pwsh -NoProfile -File tools/dev_check.ps1`，再查看 Windows CI。

取得上游分支時使用 `git fetch --no-tags upstream`，避免把舊 tag 帶回本機。fork 的 tag 與 release 保留方式見 [FORK.md](../../FORK.md)。

## 例行追蹤

依 [決策紀錄](DECISIONS.md) 從 PR > 1037、Issue > 1048 查新增項目，也比對舊項目更新與重新公開的編號。缺號不單獨輪詢。只處理 Windows 與共用 SDK，非 Windows 部分標記不處理。新證據足以重現時再開路線圖項目。
