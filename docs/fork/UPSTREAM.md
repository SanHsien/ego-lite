# 上游同步

## 倉庫

- `origin` 是 `SanHsien/ego-lite`，`upstream` 是 `citrolabs/ego-lite`。
- `gh repo set-default --view` 應回報 `SanHsien/ego-lite`。
- 從最新 `origin/main` 建立工作樹與分支。完成後合回 main，只推送 origin。

## 追蹤水位

`tools/upstream_baseline.json` 記錄起始上游快照與後續裁決水位。起始提交是本次 fork 的上游快照，歷史提交未逐筆審查。PR 與議題水位從 0 開始，既有項目尚待裁決。

每週 Windows 工作流程產出上游報告。也可在本機執行：

```powershell
python tools/check_upstream_updates.py --strict
```

結束碼 0 表示無待審項目，1 表示有待審項目，2 表示檢查未完成。先將採用、延後或略過的理由寫入 [決策紀錄](DECISIONS.md)，再推進相應水位。檢查器與艦隊正本保持一致。

## 合併

先比較上游差異，保留 Windows CI、fork 文件與維護工具。上游跨平台檔案依原有內容同步。合併後執行 `pwsh -NoProfile -File tools/dev_check.ps1`，再查看 Windows CI。

取得上游分支時使用 `git fetch --no-tags upstream`，避免把舊 tag 帶回本機。fork 的 tag 與 release 保留方式見 [FORK.md](../../FORK.md)。
