# Issue 評估紀錄（2026-12-25）

本次 614 筆，前批見 [決策紀錄](DECISIONS.md)。依公開清單與目前 Windows 版篩選，未逐筆實機重現。已含指合併提交在歷史中，後續仍可能有變更。

## 第 1 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#84](https://github.com/citrolabs/ego-lite/issues/84) | help() returns &quot;Unknown helper&quot; for all helpers | 保留已安裝版本的指南與 help-runtime.ts，舊版執行檔問題需以相同版本重現。 |
| [#87](https://github.com/citrolabs/ego-lite/issues/87) | Let ego-browser CLI target a specific browser instance (per-instance proxy / multi-workspace) | 維持現有工作區和設定檔介面，不新增瀏覽器執行個體或無痕模式。 |
| [#88](https://github.com/citrolabs/ego-lite/issues/88) | Task-space cleanup doesn&#x27;t reap renderer processes — orphaned windows accumulate with no visibility or safe recovery | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#92](https://github.com/citrolabs/ego-lite/issues/92) | Feature Request: MCP Server Support | 不引進額外常駐服務或平行執行模型，維持目前 Skill 與 nodejs 入口。 |
| [#104](https://github.com/citrolabs/ego-lite/issues/104) | 关于 macos 27 窗口圆角 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#105](https://github.com/citrolabs/ego-lite/issues/105) | Feature Request: should be available on Ubuntu | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#109](https://github.com/citrolabs/ego-lite/issues/109) | New tab photo background settings are difficult to discover | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#110](https://github.com/citrolabs/ego-lite/issues/110) | Spaces overview: cards for running agent Spaces render square, thumbnail bottom is clipped | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#111](https://github.com/citrolabs/ego-lite/issues/111) | Ego Lite App/CLI 0.4.4.17 exposes legacy API while ego-lite 1.2.5 plugin documents Playwright-style API | 保留已安裝版本的指南與 help-runtime.ts，舊版執行檔問題需以相同版本重現。 |
| [#113](https://github.com/citrolabs/ego-lite/issues/113) | Feature Request: 添加 issue 模版 | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#119](https://github.com/citrolabs/ego-lite/issues/119) | &#91;Feature&#93;: Expose chrome://flags (or ego://flags) to support Vertical Tabs | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#120](https://github.com/citrolabs/ego-lite/issues/120) | &#91;Feature&#93;: Add an option to disable the mouse highlight animation (laggy over remote desktop) | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#126](https://github.com/citrolabs/ego-lite/issues/126) | &#91;Bug&#93;: LAN addresses fail with ERR_ADDRESS_UNREACHABLE on macOS 27; no Local Network permission prompt | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#127](https://github.com/citrolabs/ego-lite/issues/127) | Security: shell script injection via github.head_ref in Main PR Source workflow | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#130](https://github.com/citrolabs/ego-lite/issues/130) | Security: path traversal in download facade via server-controlled suggestedFilename (arbitrary local file read) | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#135](https://github.com/citrolabs/ego-lite/issues/135) | &#91;Feature&#93;: | 回報元件為瀏覽器本體，未提供可獨立套用的 SDK 修正。 |
| [#136](https://github.com/citrolabs/ego-lite/issues/136) | &#91;Feature&#93;: Supports space-level proxies. | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#139](https://github.com/citrolabs/ego-lite/issues/139) | &#91;Bug&#93;: Discord server invite not working https://discord.com/invite/5eGZVvHbTq | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#140](https://github.com/citrolabs/ego-lite/issues/140) | &#91;Feature&#93;: add a version for linux | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#143](https://github.com/citrolabs/ego-lite/issues/143) | &#91;Bug&#93;: YouTube fullscreen leaves a black bar at the top edge in app-mode (&quot;Open in app&quot;) windows | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#144](https://github.com/citrolabs/ego-lite/issues/144) | &#91;Bug&#93;: Chrome profile import fails permanently after first interruption — stale .ego_data_import_stage files never cleaned up | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#149](https://github.com/citrolabs/ego-lite/issues/149) | Bug: Cannot copy current page URL from address bar (Cmd+L / Cmd+C broken) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#150](https://github.com/citrolabs/ego-lite/issues/150) | &#91;Bug&#93;: Named ego-browser services are not registered for independent instances | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#159](https://github.com/citrolabs/ego-lite/issues/159) | &#91;Bug&#93;: Fix sidebar persistence across profile switches and window reopen | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#163](https://github.com/citrolabs/ego-lite/issues/163) | &#91;Bug&#93;: captureScreenshot() returns a blank frame whenever the page is scrolled (scrollY != 0) | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |

## 第 2 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#165](https://github.com/citrolabs/ego-lite/issues/165) | &#91;Bug&#93;: Fix browser freeze when creating a new window | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#166](https://github.com/citrolabs/ego-lite/issues/166) | &#91;Bug&#93;: Background Agent Spaces pause rendering frames and leave animated UI stuck | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#168](https://github.com/citrolabs/ego-lite/issues/168) | ego 0.4.5.5: space deletion confirmation loops and blocks browser commands | 保留使用者接管即停與目前任務生命週期，不自動重取或刪除其他工作區。 |
| [#169](https://github.com/citrolabs/ego-lite/issues/169) | &#91;Feature&#93;: 建议增加运行录屏功能 | 保留現有錄製工具，不新增瀏覽器原生錄製介面。 |
| [#171](https://github.com/citrolabs/ego-lite/issues/171) | docs(ego-browser): document that takeOverTaskSpace returns void | helpers.ts 指定名稱或 ID 時會回傳工作區，無參數才無回傳值，不採一律 void。 |
| [#173](https://github.com/citrolabs/ego-lite/issues/173) | Add resource budgets and lifecycle safeguards for concurrent agent task spaces | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#174](https://github.com/citrolabs/ego-lite/issues/174) | &#91;Feature&#93;: Support Task Space-level custom request headers (swimlane mode) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#175](https://github.com/citrolabs/ego-lite/issues/175) | &#91;Bug&#93;: Selected browser tab is difficult to distinguish from inactive tabs | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#176](https://github.com/citrolabs/ego-lite/issues/176) | &#91;Feature&#93;: 开启 space 的时候，可以多一个参数 profile 这样可以隔离不一样的用户 登录多个账号 | 現行 createTaskSpace 可指定 profileId，保留本版介面。 |
| [#177](https://github.com/citrolabs/ego-lite/issues/177) | Native dialogs are not surfaced and cause observation helpers to time out | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#181](https://github.com/citrolabs/ego-lite/issues/181) | &#91;Bug&#93;: egoliteapp 官网的多语言适配不彻底 | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#182](https://github.com/citrolabs/ego-lite/issues/182) | &#91;Feature&#93;: Add different browsers import possibility | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#183](https://github.com/citrolabs/ego-lite/issues/183) | &#91;Bug&#93;: Page.captureScreenshot consistently times out on a fresh unscrolled page | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#184](https://github.com/citrolabs/ego-lite/issues/184) | &#91;Feature&#93;: First-class primitives for developing and testing a Chrome extension inside agent Task Spaces | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#186](https://github.com/citrolabs/ego-lite/issues/186) | Feature request: optional Arc-style vertical tabs in left sidebar | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#187](https://github.com/citrolabs/ego-lite/issues/187) | &#91;Bug&#93;: macOS display scaling changes CDP viewport and screenshot dimensions | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#188](https://github.com/citrolabs/ego-lite/issues/188) | &#91;Bug&#93; ego-browser CLI hangs on connection in sandboxed environments (v0.4.5.8) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#189](https://github.com/citrolabs/ego-lite/issues/189) | &#91;Bug&#93;: waitForResponse() response body is never readable — Network.disable fires before the caller can call .json()/.text() | 暫緩調整 CDP 路由及回應生命週期，需多會話對照。 |
| [#192](https://github.com/citrolabs/ego-lite/issues/192) | &#91;Bug&#93;: ego-browser skill triggers too broadly for static web and API lookups | 已縮短並同步兩份技能描述，尊重指定的瀏覽器、設定檔與分頁。 |
| [#195](https://github.com/citrolabs/ego-lite/issues/195) | &#91;Bug&#93;: Onboarding profile dropdown is not scrollable — later Chrome profiles unreachable via UI | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#196](https://github.com/citrolabs/ego-lite/issues/196) | &#91;Bug&#93;: Multi-profile Chrome import fails entirely instead of skipping failed profiles (failure_reason 7) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#197](https://github.com/citrolabs/ego-lite/issues/197) | Any plans to open-source the browser engine (custom Chromium) + native CLI bridge? | 原始碼公開與瀏覽器發行、更新方式由廠商決定。 |
| [#199](https://github.com/citrolabs/ego-lite/issues/199) | &#91;Bug&#93;: cdp() silently routes to the page session when sessionId is passed inside params | 暫緩調整 CDP 路由及回應生命週期，需多會話對照。 |
| [#201](https://github.com/citrolabs/ego-lite/issues/201) | macOS reports embedded Python.framework is damaged when Ego helper launches | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#203](https://github.com/citrolabs/ego-lite/issues/203) | &#91;Feature&#93;: Add Windows support for ego lite | Windows 支援由本 fork 的 Windows CI 與套件設定維護。 |

## 第 3 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#204](https://github.com/citrolabs/ego-lite/issues/204) | &#91;Bug&#93;: page event waiters accept events from other CDP sessions | 頁面事件與工作區彈窗的作用域不同，未將 #1011 視為通用解法。待多會話案例。 |
| [#206](https://github.com/citrolabs/ego-lite/issues/206) | &#91;Bug&#93;: Tab close button is intermittently unavailable regardless of tab count | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#209](https://github.com/citrolabs/ego-lite/issues/209) | &#91;Feature&#93;: Pinned Spaces | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#210](https://github.com/citrolabs/ego-lite/issues/210) | &#91;Bug&#93;: Profile switching targets the previous window | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#211](https://github.com/citrolabs/ego-lite/issues/211) | &#91;Bug&#93;: Memory Saver never discards any tab — all discards_* counters stay at 0 | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#213](https://github.com/citrolabs/ego-lite/issues/213) | &#91;Feature&#93;: Per-taskspace CDP channel isolation to avoid global CDP state races | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#215](https://github.com/citrolabs/ego-lite/issues/215) | &#91;Bug&#93;: Site learnings unreachable — agent workspace falls back to /skills/ego-browser (filesystem root) in the bundled CLI | 舊版站點學習目錄已被移除，不恢復。 |
| [#225](https://github.com/citrolabs/ego-lite/issues/225) | &#91;Feature&#93;: Accept a script file or inline -e code as CLI input (heredoc-free invocation for Windows shells) | 維持既有標準輸入與腳本執行方式，避免改變位置參數語意。 |
| [#227](https://github.com/citrolabs/ego-lite/issues/227) | &#91;Feature&#93;: Windows host preview — run the ego-browser runtime on stock Edge/Chrome until native Windows ego lite ships | 不新增 Edge 替代主機，維持 ego lite 配套運行環境。 |
| [#229](https://github.com/citrolabs/ego-lite/issues/229) | &#91;Bug&#93;: click({ button: &quot;right&quot; }) synthesizes an extra left click — the input-probe fallback is button-blind | 待實機驗證命中位置、遮罩與跨框架事件，避免重送點擊。#965 與現有動作測試有衝突。 |
| [#232](https://github.com/citrolabs/ego-lite/issues/232) | &#91;Bug&#93;: Current Apple Silicon DMG cannot be mounted on macOS 14.6.1; need compatible build or minimum OS docs | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#237](https://github.com/citrolabs/ego-lite/issues/237) | &#91;Bug&#93;: | 回報元件為瀏覽器本體，未提供可獨立套用的 SDK 修正。 |
| [#238](https://github.com/citrolabs/ego-lite/issues/238) | Out of Memory (OOM) | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#242](https://github.com/citrolabs/ego-lite/issues/242) | &#91;Bug&#93;: Agent Space 缩略图正常，但运行中放大白屏，终止任务后恢复 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#246](https://github.com/citrolabs/ego-lite/issues/246) | &#91;Bug&#93;: When will theme switching be supported | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#253](https://github.com/citrolabs/ego-lite/issues/253) | Want to add your plugin to awesome-ai-plugins? | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#254](https://github.com/citrolabs/ego-lite/issues/254) | &#91;Site&#93;: | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#256](https://github.com/citrolabs/ego-lite/issues/256) | &#91;Bug&#93;: Chrome import leaves ego Default profile empty instead of selecting the imported primary profile | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#258](https://github.com/citrolabs/ego-lite/issues/258) | &#91;Feature&#93;: Option to make Space web content fill the window edge-to-edge (remove ~13pt inner frame padding) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#259](https://github.com/citrolabs/ego-lite/issues/259) | &#91;Bug&#93;: Chrome 151 profile import always fails with failure_reason 62 — all data types except history, deterministic, fresh-profile repro | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#260](https://github.com/citrolabs/ego-lite/issues/260) | &#91;Docs&#93;: Align keyboard helper discovery and task-space completion examples | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#262](https://github.com/citrolabs/ego-lite/issues/262) | &#91;Feature&#93;: Load an unpacked extension into one Task Space only | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#263](https://github.com/citrolabs/ego-lite/issues/263) | &#91;Feature&#93;: Provide a supported macOS Node-API addon loading path | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#264](https://github.com/citrolabs/ego-lite/issues/264) | &#91;Bug&#93;: 1Password demands the account password on every unlock in ego lite (bundle ID not on 1Password&#x27;s supported-browser list) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#266](https://github.com/citrolabs/ego-lite/issues/266) | &#91;Bug&#93;: Crash Report Ego Lite v0.4.6.13 | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |

## 第 4 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#267](https://github.com/citrolabs/ego-lite/issues/267) | &#91;Bug&#93;: F12 in one Space opens DevTools in a different Space | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#270](https://github.com/citrolabs/ego-lite/issues/270) | Idle agent task spaces are never reclaimed — renderer processes and swap pile up across sessions | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#273](https://github.com/citrolabs/ego-lite/issues/273) | &#91;Bug&#93;: App-bundled ego-browser skill lags the repo (1.2.3 vs 1.2.6) and omits agents/ + assets/ | 保留已安裝版本的指南與 help-runtime.ts，舊版執行檔問題需以相同版本重現。 |
| [#275](https://github.com/citrolabs/ego-lite/issues/275) | ego-browser hangs and unstable locators on antd-heavy pages (Vite dev server, macOS) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#277](https://github.com/citrolabs/ego-lite/issues/277) | &#91;Feature&#93;: Add vertical tab functionality | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#278](https://github.com/citrolabs/ego-lite/issues/278) | Feature request: allow Manifest V2 extensions (e.g. uBlock Origin) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#284](https://github.com/citrolabs/ego-lite/issues/284) | ego-browser cold-start activates ego(lite) via LaunchServices — Agent bootstrap steals foreground focus (macOS) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#285](https://github.com/citrolabs/ego-lite/issues/285) | &#91;Feature&#93;: Can the CDP port be allowed in the settings? | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#287](https://github.com/citrolabs/ego-lite/issues/287) | &#91;Bug&#93;: help() still returns &quot;Unknown helper&quot; for every helper on ego lite 0.4.6.14 | 保留已安裝版本的指南與 help-runtime.ts，舊版執行檔問題需以相同版本重現。 |
| [#288](https://github.com/citrolabs/ego-lite/issues/288) | &#91;Bug&#93;: About page can show 0.4.6.15 as latest, then recheck to &quot;already latest 0.4.6.14&quot; | 原始碼公開與瀏覽器發行、更新方式由廠商決定。 |
| [#292](https://github.com/citrolabs/ego-lite/issues/292) | &#91;Security&#93;: Official macOS builds since at least 0.4.1.7 fail signature verification while installer removes quarantine | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#293](https://github.com/citrolabs/ego-lite/issues/293) | captureScreenshot hangs with CDP timeout when ego lite window is occluded/backgrounded | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#294](https://github.com/citrolabs/ego-lite/issues/294) | Onboarding setup window spawns offscreen at degenerate 53x107 size (headless/display-asleep first launch) — CLI permanently gated | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#295](https://github.com/citrolabs/ego-lite/issues/295) | &#91;Feature&#93;: Add a recording mode to hide Agent control overlays | 保留現有錄製工具，不新增瀏覽器原生錄製介面。 |
| [#299](https://github.com/citrolabs/ego-lite/issues/299) | &#91;Bug&#93;: Crash on macOS (SIGSEGV / null pointer) when triggering a menu key equivalent in ego lite v0.4.6.14 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#300](https://github.com/citrolabs/ego-lite/issues/300) | &#91;Feature&#93;: Support a dedicated proxy for one TaskSpace | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#301](https://github.com/citrolabs/ego-lite/issues/301) | &#91;Bug&#93;: iCloud Passwords is blocked by Apple’s browser launch allowlist | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#302](https://github.com/citrolabs/ego-lite/issues/302) | &#91;Bug&#93;: confirm() dialogs unexpectedly transferring task ownership | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#303](https://github.com/citrolabs/ego-lite/issues/303) | &#91;Bug&#93;: Network.clearBrowserCookies from a Task Space clears the main Space login session | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#304](https://github.com/citrolabs/ego-lite/issues/304) | &#91;Feature&#93;: Please support turning off animation effects in Agent takeover mode | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#306](https://github.com/citrolabs/ego-lite/issues/306) | &#91;Bug&#93;: Killing the ego-browser runtime deadlocks all task-space operations permanently (survives app restart) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#307](https://github.com/citrolabs/ego-lite/issues/307) | ego-browser nodejs: stdout buffered until exit, silent indefinite hang with no log path, and fresh invocations start with no task space selected | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#308](https://github.com/citrolabs/ego-lite/issues/308) | &#91;Bug&#93;: 垂直标签栏，在标签组内移动标签页，这个页面会自动变成一个新 space | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#309](https://github.com/citrolabs/ego-lite/issues/309) | &#91;Docs&#93;: Recommended practices for safe usage on sensitive sites (social media, etc.)? | 保留使用者指定的瀏覽器與設定檔，不代替使用者決定資料移轉。 |
| [#310](https://github.com/citrolabs/ego-lite/issues/310) | &#91;Feature&#93;: Copy URL action on tabs (context menu item and keyboard shortcut) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 5 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#311](https://github.com/citrolabs/ego-lite/issues/311) | &#91;Feature&#93;: Allow re-running browser data migration (login state / cookies) after onboarding | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#312](https://github.com/citrolabs/ego-lite/issues/312) | &#91;Bug&#93;: npm test cannot pass on a Windows checkout of 2.0.0-beta-dev (api-docs gate blocks, then 3 tests fail) | 已由 Windows CI 覆蓋，路徑、連結與測試環境採 fork 版。 |
| [#313](https://github.com/citrolabs/ego-lite/issues/313) | &#91;Bug&#93;: Show in Finder button in Downloads does nothing on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#314](https://github.com/citrolabs/ego-lite/issues/314) | Misleading &quot;user has taken control&quot; error when navigation silently flips ownership to &#96;agentDelegatedToUser&#96; | 保留使用者接管即停與目前任務生命週期，不自動重取或刪除其他工作區。 |
| [#315](https://github.com/citrolabs/ego-lite/issues/315) | &#91;Security&#93;: Raw browser credential access is exposed to model-generated scripts | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#316](https://github.com/citrolabs/ego-lite/issues/316) | &#91;Feature&#93;: 你的项目很好，但是没有中文说明文档我很不开心 | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#318](https://github.com/citrolabs/ego-lite/issues/318) | &#91;Bug&#93;: Hardcoded Option+S shortcut conflicts with typing &quot;ś&quot; on Polish (and other intl) keyboard layouts | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#319](https://github.com/citrolabs/ego-lite/issues/319) | &#91;Bug&#93;: Storage.getCookies/setCookies from a Task Space leak across browser profiles | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#320](https://github.com/citrolabs/ego-lite/issues/320) | &#91;Feature&#93;: Ephemeral isolated storage for a Task Space (in-memory context fork with inherited session) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#321](https://github.com/citrolabs/ego-lite/issues/321) | &#91;Bug&#93;: User GUI windows unexpectedly destroyed by idle_timeout when ego lite is previously initialized via background agent service | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#322](https://github.com/citrolabs/ego-lite/issues/322) | &#91;Bug&#93;: &quot;+&quot; (new tab) button missing from the right side of the tab strip | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#329](https://github.com/citrolabs/ego-lite/issues/329) | &#91;Bug&#93;: ego-browser remote connection drops intermittently after sustained use (&quot;remote end closed connection without response&quot;) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#331](https://github.com/citrolabs/ego-lite/issues/331) | &#91;Feature&#93;: 想增加一个功能知道现在是哪个 agent 在调用着哪个 space | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#336](https://github.com/citrolabs/ego-lite/issues/336) | GPU process crash on macOS 13 + Intel dual GPU (switchable graphics): FATAL: GPU process isn&#x27;t usable. Goodbye. | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#337](https://github.com/citrolabs/ego-lite/issues/337) | &#91;Feature&#93;: custom shortcut settings | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#338](https://github.com/citrolabs/ego-lite/issues/338) | &#91;Bug&#93;: child_process in the embedded nodejs runtime can return an empty process table with exit 0 (state-dependent, silent) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#339](https://github.com/citrolabs/ego-lite/issues/339) | &#91;Perf&#93;: Agent task-space windows are composited by WindowServer even when offscreen — 64 leaked spaces drove WindowServer to 120% CPU | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#341](https://github.com/citrolabs/ego-lite/issues/341) | An interim solution for the orphaned agent task-space problem in #271: an external reaper | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#342](https://github.com/citrolabs/ego-lite/issues/342) | SSO test | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#343](https://github.com/citrolabs/ego-lite/issues/343) | &#91;Feature/Bug&#93;: Unbounded memory growth (20GB+ RAM) during multi-tab batch automation — proposal for phase-based concurrency &amp; tab recycling | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#344](https://github.com/citrolabs/ego-lite/issues/344) | &#91;Bug&#93;: Right-docked DevTools has an excessively large minimum width | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#345](https://github.com/citrolabs/ego-lite/issues/345) | &#91;Feature&#93;: 尽快发布/完善 Windows 版本支持 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#346](https://github.com/citrolabs/ego-lite/issues/346) | &#91;Bug&#93;: Restoring a minimized window via Dock app icon shows no animation (window appears instantly) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#347](https://github.com/citrolabs/ego-lite/issues/347) | &#91;Bug&#93;: Dock activation opens a fresh regular Space instead of revealing existing Task Spaces | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#348](https://github.com/citrolabs/ego-lite/issues/348) | &#91;Feature&#93;: Paseo browser-host bridge for ego lite Task Spaces | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |

## 第 6 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#349](https://github.com/citrolabs/ego-lite/issues/349) | &#91;Bug&#93;: click() cannot open Radix-style popovers — the delivered input has no pointer events | 待實機驗證命中位置、遮罩與跨框架事件，避免重送點擊。#965 與現有動作測試有衝突。 |
| [#350](https://github.com/citrolabs/ego-lite/issues/350) | &#91;Bug&#93;: click(selector) silently misses when the element&#x27;s center is outside the viewport | 待實機驗證命中位置、遮罩與跨框架事件，避免重送點擊。#965 與現有動作測試有衝突。 |
| [#351](https://github.com/citrolabs/ego-lite/issues/351) | &#91;Feature&#93;: allow external contributors to open PRs (add rome-xi as collaborator) | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#352](https://github.com/citrolabs/ego-lite/issues/352) | How to uninstall ego-lite and clean up its application data? | 廠商安裝與更新流程，未改動發行檔。 |
| [#354](https://github.com/citrolabs/ego-lite/issues/354) | Video playback broken on LINETV and other streaming sites after update; YouTube still works | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#355](https://github.com/citrolabs/ego-lite/issues/355) | &#91;Feature&#93;: I would like to request support for launching with CDP enabled by default, as many local history tools rely on CDP to access login cookies for performing browser API operations. | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#357](https://github.com/citrolabs/ego-lite/issues/357) | &#91;Bug&#93;: Passkey always falls back to QR code (Hybrid) instead of Touch ID / iCloud Keychain – missing com.apple.developer.web-browser.public-key-credential entitlement | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#360](https://github.com/citrolabs/ego-lite/issues/360) | &#91;Bug&#93;: Chrome 152 import — source detected but profile list empty (&#96;import list&#96; shows &#96;profiles:&#91;&#93;&#96;); explicit import fails &#96;failure_reason: 4&#96; | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#361](https://github.com/citrolabs/ego-lite/issues/361) | &#91;Bug&#93;: Option+S Space shortcut does nothing on macOS while the Space button works | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#362](https://github.com/citrolabs/ego-lite/issues/362) | # &#91;macOS&#93; iCloud Passwords autofill is structurally unavailable — PasswordManagerBrowserExtensionHelper killed by AMFI (missing &#96;com.apple.developer.browser&#96;) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#363](https://github.com/citrolabs/ego-lite/issues/363) | &#91;Feature&#93;: agent执行完任务之后，自动释放空间 | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#365](https://github.com/citrolabs/ego-lite/issues/365) | &#91;Bug&#93;: Widevine CDM cannot load on macOS (CreateCdmFunc not available) — ego Helper.app signed with library-validation, CDM is Google-signed | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#366](https://github.com/citrolabs/ego-lite/issues/366) | &#91;Feature&#93;: Notify the user when an Ego Space needs action | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#367](https://github.com/citrolabs/ego-lite/issues/367) | &#91;Bug&#93;: Closing a Space&#x27;s only tab dismisses the window while another Space still has tabs (macOS 0.4.7.4) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#368](https://github.com/citrolabs/ego-lite/issues/368) | &#91;Bug&#93;: snapshotText assigns no ref to listener-bearing elements without an interactive role | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#369](https://github.com/citrolabs/ego-lite/issues/369) | docs(ego-browser): SKILL.md steers agents to captureScreenshot for canvas UIs without noting its failure mode | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#370](https://github.com/citrolabs/ego-lite/issues/370) | docs(skill): Agents frequently hang/timeout due to wait() time-unit ambiguity and heavy operations | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#371](https://github.com/citrolabs/ego-lite/issues/371) | &#91;Bug&#93;: Nested function returns make evaluate()/js() silently return null | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#372](https://github.com/citrolabs/ego-lite/issues/372) | docs(skill): Clarify Node 24 ESM imports, captureScreenshot signature, and asset cache invalidation | 維持既有標準輸入與腳本執行方式，避免改變位置參數語意。 |
| [#373](https://github.com/citrolabs/ego-lite/issues/373) | &#91;Feature&#93;: Switch tabs in the vertical left sidebar via custom keyboard shortcuts | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#374](https://github.com/citrolabs/ego-lite/issues/374) | &#91;Feature&#93;: Support Windows-hosted ego lite from WSL2 agents | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#376](https://github.com/citrolabs/ego-lite/issues/376) | &#91;Site&#93;: Instagram | 不恢復舊版站點學習機制與範例，維持目前技能目錄。 |
| [#381](https://github.com/citrolabs/ego-lite/issues/381) | &#91;Bug&#93;: turning gpu acceleration off breaks the bowser | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#382](https://github.com/citrolabs/ego-lite/issues/382) | &#91;Bug&#93;: UI and Space transition animations stutter on MacBook Pro M5 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#387](https://github.com/citrolabs/ego-lite/issues/387) | macOS 12.7.6 cannot run the latest version 0.5.0.28 | 略過 macOS 專屬行為，未引入跨平台變更。 |

## 第 7 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#388](https://github.com/citrolabs/ego-lite/issues/388) | &#91;Feature&#93;: Support vertical tabs | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#390](https://github.com/citrolabs/ego-lite/issues/390) | &#91;Bug&#93;: Selecting a Space in one window switches a different window | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#393](https://github.com/citrolabs/ego-lite/issues/393) | Pi Agent upgrade issue where skills cannot match after ego update | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#394](https://github.com/citrolabs/ego-lite/issues/394) | iCloud Passwords extension not working: native messaging host launched without extension-origin argument | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#396](https://github.com/citrolabs/ego-lite/issues/396) | &#91;Bug&#93;: README.zh-CN.md and README.ja.md dropped from dev/main after v2 promotion | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#398](https://github.com/citrolabs/ego-lite/issues/398) | mac 全屏后地址栏隐藏看不到了 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#399](https://github.com/citrolabs/ego-lite/issues/399) | &#96;taskSpace(undefined)&#96; falls through to the create-space path and surfaces a native &#96;createTaskSpace&#96; error | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#400](https://github.com/citrolabs/ego-lite/issues/400) | &#91;Bug&#93;: Normal browser window has a much wider minimum width than Chrome on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#401](https://github.com/citrolabs/ego-lite/issues/401) | &#91;Feature&#93;: Detect &quot;page is waiting for user input&quot; so agents don&#x27;t poll or wait blindly | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#403](https://github.com/citrolabs/ego-lite/issues/403) | &#91;Bug&#93;: ego.deleteSpaces() hangs indefinitely with correct shape — undocumented binding, zero output, no timeout | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#405](https://github.com/citrolabs/ego-lite/issues/405) | &#91;RFC&#93;: Robust Agent Task Space lifecycle: Daemon-side heartbeat leases, concurrency hard caps, and RAII auto-cleanup (#270) | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#411](https://github.com/citrolabs/ego-lite/issues/411) | &#91;Feature&#93;: Secure remote access to agent Task Spaces from a second device (phone/laptop) | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#412](https://github.com/citrolabs/ego-lite/issues/412) | Being able to sponsor this project | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#414](https://github.com/citrolabs/ego-lite/issues/414) | &#91;Bug&#93;: Widevine CDM never loads on macOS — library validation rejects it, all DRM video stalls silently | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#416](https://github.com/citrolabs/ego-lite/issues/416) | docs(ego-browser): SKILL.md gates Task Space cleanup on the success path, so error and interrupted rounds leave spaces open | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#417](https://github.com/citrolabs/ego-lite/issues/417) | &#91;Bug&#93;: Clicking the upper part of a horizontal tab does not switch tabs | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#418](https://github.com/citrolabs/ego-lite/issues/418) | &#91;Bug&#93;: Closing an agent task window in macOS Split View leaves a persistent black fullscreen Space | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#422](https://github.com/citrolabs/ego-lite/issues/422) | Proposal: first-class support for Jev-style typed-choice browser agents | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#426](https://github.com/citrolabs/ego-lite/issues/426) | 能不能不要像流氓软件一样，强制添加这么多我没有安装的 Agent skill？ | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#427](https://github.com/citrolabs/ego-lite/issues/427) | 有个小小的问题，不知道是不是我使用的问题请官方或者各位大佬解惑 | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#428](https://github.com/citrolabs/ego-lite/issues/428) | Skill deployment: make target harnesses selectable à la carte, and add an opt-out for users with a central skill manager (follow-up to #426) | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#430](https://github.com/citrolabs/ego-lite/issues/430) | &#91;Bug&#93;: Live Caption always shows &quot;temporarily unavailable&quot; on macOS; Live Translate API key has Cloud Translation disabled | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#431](https://github.com/citrolabs/ego-lite/issues/431) | &#91;Bug&#93;: &quot;Agent is controlling&quot; state stays on indefinitely after the agent&#x27;s task ends — no fallback or staleness signal | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#432](https://github.com/citrolabs/ego-lite/issues/432) | &#91;Bug&#93;: What&#x27;s new page keeps GPU busy while idle | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#433](https://github.com/citrolabs/ego-lite/issues/433) | &#91;Bug&#93;: Repeated EXC_BREAKPOINT/SIGTRAP crashes in CrBrowserMain on macOS 27.0 (Golden Gate) | 略過 macOS 專屬行為，未引入跨平台變更。 |

## 第 8 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#434](https://github.com/citrolabs/ego-lite/issues/434) | &#91;Bug&#93;: External open of a local .html file (Finder / &#96;open&#96;) is received as a GURL AppleEvent but silently dropped — no tab is created | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#435](https://github.com/citrolabs/ego-lite/issues/435) | docs: two gaps causing agent API misuse (from 14-day production log review) | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#436](https://github.com/citrolabs/ego-lite/issues/436) | &#91;RFC&#93;: Configurable action timeout (3000ms default causes premature ElementResolutionError on dynamic SPAs) and TaskSpace.finish() ergonomics | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#437](https://github.com/citrolabs/ego-lite/issues/437) | docs: document two embedded-runtime limits (static built-in import, loopback) — patch ready | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#438](https://github.com/citrolabs/ego-lite/issues/438) | Any updates on the Windows release? | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#439](https://github.com/citrolabs/ego-lite/issues/439) | Clarify Space-scoped agent access | 保留目前 TaskSpace 的名稱、ID、profileId 與交接介面，避免沿用舊版範例。 |
| [#440](https://github.com/citrolabs/ego-lite/issues/440) | &#91;Bug&#93;: ego-browser launched by Codex registers as com.openai.codex Foreground app; duplicate Dock icons and inconsistent badges | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#442](https://github.com/citrolabs/ego-lite/issues/442) | &#91;Bug&#93;: ego lite silently downloads Chrome&#x27;s 2.7 GB on-device AI model (OptGuideOnDeviceModel) with no way to turn it off | 原始碼公開與瀏覽器發行、更新方式由廠商決定。 |
| [#444](https://github.com/citrolabs/ego-lite/issues/444) | Clicking the tab search arrow button sometimes crashes Ego Browser | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#445](https://github.com/citrolabs/ego-lite/issues/445) | &#91;Bug&#93;: Headless UA token &#x27;HeadlessChrome&#x27; gets HTTP 403 on x.com; tiny default headless viewport | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#446](https://github.com/citrolabs/ego-lite/issues/446) | &#91;Bug&#93;: Headless shared instance lifecycle — finish() on last page exits the browser, stdout/env, slow shutdown | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#447](https://github.com/citrolabs/ego-lite/issues/447) | &#91;Feature&#93;: Give each Space its own logins | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#448](https://github.com/citrolabs/ego-lite/issues/448) | fix: sigsegv null deref on CrBrowserMain in a CFRunLoop timer callback after ~53h uptime (0.5.1.13) | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#451](https://github.com/citrolabs/ego-lite/issues/451) | &#91;Feature&#93;: Explicitly attach an existing regular tab to an Agent task without reloading or losing unsaved form state | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#454](https://github.com/citrolabs/ego-lite/issues/454) | &#91;Feature&#93;: Let an agent on a remote host (over SSH) drive ego lite on my Mac | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#455](https://github.com/citrolabs/ego-lite/issues/455) | Chrome import fails with failure_reason 86 (safe_storage_decrypt_failed) on 0.5.1.13, although the keychain key decrypts the data locally | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#456](https://github.com/citrolabs/ego-lite/issues/456) | &#91;Bug&#93;: Crash on quit every time (SIGSEGV, CrBrowserMain) - ego lite 0.5.1.13 | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#458](https://github.com/citrolabs/ego-lite/issues/458) | &#91;Feature&#93;: Consider enabling the built-in Gemini in Chrome side panel (glic) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#459](https://github.com/citrolabs/ego-lite/issues/459) | &#91;Bug&#93;: UAF in the AppKit mouse-event path — same root cause produces both &#96;Detected dangling raw_ptr&#96; FATAL and a 0xEF-poisoned SIGSEGV (0.5.1.13, macOS 26.7) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#460](https://github.com/citrolabs/ego-lite/issues/460) | &#91;Feature&#93;: Lease-scoped background execution for agent-owned pages (macOS display sleep and lock screen) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#461](https://github.com/citrolabs/ego-lite/issues/461) | &#91;Feature&#93;: Opt-in, task-owned declarative resource policies for extraction performance without CDP request-pause deadlocks | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#462](https://github.com/citrolabs/ego-lite/issues/462) | ChatGPT freezes for 3–6 seconds when typing after a response completes | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#463](https://github.com/citrolabs/ego-lite/issues/463) | deleteSpaces reports a deleted ID but the completed Space remains (macOS 0.5.1.13) | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#464](https://github.com/citrolabs/ego-lite/issues/464) | &#91;Security&#93;: Confirm CVE-2026-102322 fix status in bundled Chromium | 嵌入元件版本由瀏覽器供應商管理，此 fork 無法更新該執行檔。 |
| [#465](https://github.com/citrolabs/ego-lite/issues/465) | &#91;Bug&#93;: An idle Space cannot be brought forward from the other window | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |

## 第 9 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#467](https://github.com/citrolabs/ego-lite/issues/467) | &#91;Feature&#93;: Import browser data into a selected existing profile | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#468](https://github.com/citrolabs/ego-lite/issues/468) | AudioWorklet stays paused in agent-controlled tabs: OOPIF_AUTO_ATTACH_PARAMS filter excludes &quot;worklet&quot; targets | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#470](https://github.com/citrolabs/ego-lite/issues/470) | page view bug | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#471](https://github.com/citrolabs/ego-lite/issues/471) | can&#x27;t install | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#476](https://github.com/citrolabs/ego-lite/issues/476) | &#91;Bug&#93;: Idle agent Task Space keeps ~40% GPU (+WindowServer) busy and halves WebGL frame rate in other windows (M4, 0.5.1.13) | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#482](https://github.com/citrolabs/ego-lite/issues/482) | &#91;Bug&#93;: Screenshot while the ego lite window is hidden leaves a &quot;Capturing&quot; display-sleep assertion held, so the display never sleeps | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#483](https://github.com/citrolabs/ego-lite/issues/483) | Stage Manager enabled: window switching animation stutters / drops frames when switching to ego, other apps unaffected | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#484](https://github.com/citrolabs/ego-lite/issues/484) | &#91;Bug&#93;: Default screenshot paths collide across concurrent runs in the shared Node process | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#485](https://github.com/citrolabs/ego-lite/issues/485) | &#91;Bug&#93;: Google Workspace SSO fails with Microsoft Entra error 530003 on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#488](https://github.com/citrolabs/ego-lite/issues/488) | &#91;Feature&#93;: Attach ego-browser to Android Chrome/WebView CDP targets via adb | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#490](https://github.com/citrolabs/ego-lite/issues/490) | &#91;Bug&#93;: Solutions link on Korean use-cases page switches to English | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#491](https://github.com/citrolabs/ego-lite/issues/491) | &#91;Feature&#93;: Windows offline installation in a restricted corporate network — a few questions | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#493](https://github.com/citrolabs/ego-lite/issues/493) | &#91;Bug&#93;: Windows 版窗口最大化后仍保留内边距和内层圆角 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#495](https://github.com/citrolabs/ego-lite/issues/495) | windows（bate）安装被卡巴斯基拦截，认定为木马 | 廠商安裝與更新流程，未改動發行檔。 |
| [#496](https://github.com/citrolabs/ego-lite/issues/496) | TaskSpace pages draw at about 1 frame a second while visible; idle spaces close after about 30 min without saying so | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#498](https://github.com/citrolabs/ego-lite/issues/498) | &#91;Bug&#93;: Web Audio inaudible in agent-controlled ego on macOS while Edge and system audio are audible | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#499](https://github.com/citrolabs/ego-lite/issues/499) | &#91;Bug&#93;: Chrome 155 import fails on Windows — failure_code 111 app_bound_key_missing (step=find_app_bound_key_pref) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#500](https://github.com/citrolabs/ego-lite/issues/500) | How can I synchronize multiple devices | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#501](https://github.com/citrolabs/ego-lite/issues/501) | &#91;Bug&#93;: ego-browser exits with code 9 when started from an elevated terminal on Windows (even when ego lite runs as admin) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#502](https://github.com/citrolabs/ego-lite/issues/502) | &#91;Feature&#93;: a Windows path for the ego-browser install script (patch ready) | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#503](https://github.com/citrolabs/ego-lite/issues/503) | &#91;Bug&#93;: Page.captureScreenshot always times out on Windows while the page renders normally (144 fps rAF, WebGL and printToPDF both work) | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#504](https://github.com/citrolabs/ego-lite/issues/504) | &#91;Bug&#93;: Creating a new agent task space takes keyboard focus from the user&#x27;s page on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#505](https://github.com/citrolabs/ego-lite/issues/505) | &#91;Bug&#93;: Settings → Shortcuts: custom &quot;Open and switch Space&quot; shortcut is never saved, always reverts to ⌥S | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#506](https://github.com/citrolabs/ego-lite/issues/506) | Add Chinese language support and mouse gestures | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#507](https://github.com/citrolabs/ego-lite/issues/507) | &#91;Feature&#93;: Intuitive drag-and-drop ordering for Spaces | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |

## 第 10 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#509](https://github.com/citrolabs/ego-lite/issues/509) | &#91;Feature&#93;: 跨设备同步「分组」（Saved Tab Groups），不是标签页 / Sync tab groups across devices | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#512](https://github.com/citrolabs/ego-lite/issues/512) | # &#91;Bug&#93; &quot;Settings → Startup page → Open a new tab page&quot; has no effect on Windows — the last opened page is always restored on relaunch | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#513](https://github.com/citrolabs/ego-lite/issues/513) | &#91;Feature&#93;: Switch to the already-open tab when clicking a tab entry in the bookmarks bar (like Chrome), instead of moving it into the current window | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#514](https://github.com/citrolabs/ego-lite/issues/514) | &#91;Bug&#93;: Edge 150 import fails on Windows — failure_code 96 safe_storage_unknown_ciphertext_version | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#515](https://github.com/citrolabs/ego-lite/issues/515) | &#91;Bug&#93;: Ego Lite page stutters when its window fills an external 5K display | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#516](https://github.com/citrolabs/ego-lite/issues/516) | Session is always restored on startup because &#96;profile.exit_type&#96; is never written as &#96;Normal&#96; | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#517](https://github.com/citrolabs/ego-lite/issues/517) | &#91;Bug&#93;: &#96;page.screenshot()&#96; fails on Windows with an explicit minimized-window error — root cause and patch ready | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#519](https://github.com/citrolabs/ego-lite/issues/519) | &#91;Feature&#93;: Pin web apps to the sidebar for one-click access, Opera-style | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#520](https://github.com/citrolabs/ego-lite/issues/520) | High CPU usage on MacOS 27.0.1 (26A434) Silicon | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#521](https://github.com/citrolabs/ego-lite/issues/521) | &#91;Feature&#93;: Extend the tab strip hit area to the very top edge of the window (top-edge clicks miss the tab) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#522](https://github.com/citrolabs/ego-lite/issues/522) | 鼠标停留在浏览器边框时无法使用滚轮滚动页面 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#523](https://github.com/citrolabs/ego-lite/issues/523) | Windows11上安装时提示：更新检查错误：此卷太碎，不能完成这个操作。。 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#524](https://github.com/citrolabs/ego-lite/issues/524) | &#91;bug&#93;win11系统安装问题 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#525](https://github.com/citrolabs/ego-lite/issues/525) | &#91;Bug&#93; Edge 155 import fails with safe_storage_unknown_ciphertext_version (code 96) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#527](https://github.com/citrolabs/ego-lite/issues/527) | 浏览器语言无法设置中文 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#528](https://github.com/citrolabs/ego-lite/issues/528) | 无法自定义软件安装目录 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#529](https://github.com/citrolabs/ego-lite/issues/529) | 软件安装界面未支持中文 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#530](https://github.com/citrolabs/ego-lite/issues/530) | 从其他浏览器导入数据时，无法正常同步扩展数据 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#533](https://github.com/citrolabs/ego-lite/issues/533) | 无法触发Space空间创建 | 維持現有工作區和設定檔介面，不新增瀏覽器執行個體或無痕模式。 |
| [#535](https://github.com/citrolabs/ego-lite/issues/535) | 一些体验反馈 | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#536](https://github.com/citrolabs/ego-lite/issues/536) | &#91;Feature&#93;: Create an empty profile without importing from another browser | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#537](https://github.com/citrolabs/ego-lite/issues/537) | Fullscreen Mode Does Not Fully Cover the Screen | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#538](https://github.com/citrolabs/ego-lite/issues/538) | add some ai-agnet install tips | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#539](https://github.com/citrolabs/ego-lite/issues/539) | &#91;Feature&#93;: Quick profile switching from the sidebar — configurable profiles at the bottom of the sidebar (Arc-style) + number shortcuts | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#540](https://github.com/citrolabs/ego-lite/issues/540) | &#91;Feature&#93;: task.groupTabs — group a TaskSpace&#x27;s tabs by domain/subdomain/keyword/activity/opener or explicit rule groups (patch ready) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |

## 第 11 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#541](https://github.com/citrolabs/ego-lite/issues/541) | &#91;Bug&#93; Windows 安装器下载阶段报错：代码段不可大于或等于 64K（额外代码 0x80072ee2） | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#542](https://github.com/citrolabs/ego-lite/issues/542) | &#91;Security&#93;: Update embedded Node.js v24.21.0 (reproducible TLS hostname-validation regression) | 嵌入元件版本由瀏覽器供應商管理，此 fork 無法更新該執行檔。 |
| [#544](https://github.com/citrolabs/ego-lite/issues/544) | &#91;Bug&#93;: Windows 11 — all external URL launches silently dropped by an instance started via updater relaunch (--restart); a full restart fixes it | 廠商安裝與更新流程，未改動發行檔。 |
| [#545](https://github.com/citrolabs/ego-lite/issues/545) | &#91;Feature&#93;: Switching profile inside a Space should open a new tab instead of rewriting the current one | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#546](https://github.com/citrolabs/ego-lite/issues/546) | &#91;Bug&#93;: Chrome 156 import fails with source_database_web_data_too_new on Windows | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#547](https://github.com/citrolabs/ego-lite/issues/547) | &#91;Bug&#93;: ego-browser still fails on Windows with UAC disabled (EnableLUA=0) — medium-integrity relay has no anchor, exit 10 | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#548](https://github.com/citrolabs/ego-lite/issues/548) | &#91;Bug&#93;: ego lite silently downloads Chrome&#x27;s 2.7 GB on-device AI model (OptGuideOnDeviceModel) with no way to turn it off | 原始碼公開與瀏覽器發行、更新方式由廠商決定。 |
| [#549](https://github.com/citrolabs/ego-lite/issues/549) | &#91;Feature&#93;: Allow custom profile avatars from a local image | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#550](https://github.com/citrolabs/ego-lite/issues/550) | &#91;Feature&#93;: Native remote tabs in ego clients with cross-device handoff | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#551](https://github.com/citrolabs/ego-lite/issues/551) | &#91;Bug&#93;: Edge import fails with safe_storage_unknown_ciphertext_version (failure_code 96, App-Bound Encryption) on Windows | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#552](https://github.com/citrolabs/ego-lite/issues/552) | &#91;Bug&#93;: Can&#x27;t customize toolbar | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#553](https://github.com/citrolabs/ego-lite/issues/553) | &#91;Feature&#93;: Deny permission requests by default in agent-owned Spaces (no takeover) | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#554](https://github.com/citrolabs/ego-lite/issues/554) | page.waitForFunction resolves to true, never to the predicate&#x27;s value; neither the guide nor help() says so | 維持等待成功回傳布林值，需取值時另外 evaluate。 |
| [#555](https://github.com/citrolabs/ego-lite/issues/555) | &#91;Bug&#93;: Two identical CrBrowserMain SIGTRAP crashes on macOS arm64 in ego lite 0.6.1.9 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#556](https://github.com/citrolabs/ego-lite/issues/556) | &#91;Bug&#93;: Windows 0.6.1.9: ego-browser upgrade fails with error 9 while elevated updater succeeds | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#557](https://github.com/citrolabs/ego-lite/issues/557) | &#91;Feature Request&#93; Option to disable the full-screen dot-matrix overlay while keeping the border glow and input lock | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#558](https://github.com/citrolabs/ego-lite/issues/558) | &#91;Bug&#93;: Windows 0.6.1.9: &#96;page.snapshot({ scope: &quot;full_page&quot; })&#96; on openai.com/news crashes the browser process | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#559](https://github.com/citrolabs/ego-lite/issues/559) | &#91;Bug&#93;: Windows 0.6.1.9: elevated caller makes ego-browser flash a visible console window (relay child allocated without CREATE_NO_WINDOW) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#560](https://github.com/citrolabs/ego-lite/issues/560) | &#91;需求&#93;支持更多的Chrome内核的第三方浏览器 | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#561](https://github.com/citrolabs/ego-lite/issues/561) | &#91;Feature&#93;: Auto-archive idle tabs (Arc-style) for heavy tab users | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#562](https://github.com/citrolabs/ego-lite/issues/562) | &#91;Feature&#93;: Per-site Boosts — native custom CSS/JS with import/export (Arc-style) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#563](https://github.com/citrolabs/ego-lite/issues/563) | Add a History button to the customizable toolbar | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#564](https://github.com/citrolabs/ego-lite/issues/564) | &#91;Windows&#93; No discoverable way to reopen toolbar customization after closing the panel | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#566](https://github.com/citrolabs/ego-lite/issues/566) | &#91;Feature&#93;: Setting to open bookmarks in a new tab (foreground / background) / 书签单击默认在新标签页打开（可配置前台/后台） | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#567](https://github.com/citrolabs/ego-lite/issues/567) | &#91;BUG&#93;ego lite出错之后无法卸载 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |

## 第 12 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#568](https://github.com/citrolabs/ego-lite/issues/568) | &#91;Feature&#93;建议加入离线版安装包/Suggest adding an offline installer &#91;zh-cn/en&#93; | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#569](https://github.com/citrolabs/ego-lite/issues/569) | &#91;Windows&#93; GPU / network service child processes keep crashing on Windows 11 26H2 Insider (build 26300.9711) | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#570](https://github.com/citrolabs/ego-lite/issues/570) | &#91;Feature&#93; Close a tab by double-clicking it | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#571](https://github.com/citrolabs/ego-lite/issues/571) | &#91;Feature&#93;: Attach ego-browser to external Electron apps via CDP | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#573](https://github.com/citrolabs/ego-lite/issues/573) | &#91;Windows&#93; Intermittent screenshot timeouts after window restoration; background-safe recovery and skill guidance | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#574](https://github.com/citrolabs/ego-lite/issues/574) | &#91;Bug&#93;: Agent-created task space opens as a detached top-level window on Windows 0.6.1.11 (regression vs 0.6.1.9) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#577](https://github.com/citrolabs/ego-lite/issues/577) | &#91;Bug&#93;: Windows 用户级安装后，Edge 密码导入在提权服务注册阶段失败 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#578](https://github.com/citrolabs/ego-lite/issues/578) | &#91;Feature&#93;: 支持通过快捷键直接切换上一个 / 下一个 Space，无需打开 Space 管理页 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#579](https://github.com/citrolabs/ego-lite/issues/579) | cannot download the Windows version | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#580](https://github.com/citrolabs/ego-lite/issues/580) | &#91;Bug&#93; 卡巴斯基报毒 | 廠商安裝與更新流程，未改動發行檔。 |
| [#581](https://github.com/citrolabs/ego-lite/issues/581) | &#91;Bug&#93;: Windows 下 Agent 操作 Teams 时 ego.exe 出现 0x80000003 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#582](https://github.com/citrolabs/ego-lite/issues/582) | &#91;Feature&#93;: Keyboard shortcut to show/hide the vertical tab sidebar (Arc-style ⌘S) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#583](https://github.com/citrolabs/ego-lite/issues/583) | &#91;Bug&#93;: AUDIO_RENDERER_ERROR: any &lt;audio&gt; playback fails in agent-controlled tabs on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#586](https://github.com/citrolabs/ego-lite/issues/586) | Supported TaskSpace-scoped OOPIF request interception before first subresource (Windows 0.6.1.13) | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#590](https://github.com/citrolabs/ego-lite/issues/590) | Feature Request: Support for Headless Browsers on Linux | 不新增遠端控制或替代瀏覽器主機，維持本機 ego lite 連線範圍。 |
| [#591](https://github.com/citrolabs/ego-lite/issues/591) | &#91;Bug&#93;: Windows settings protection resets manually installed extensions; extensions disappear (0.6.1.13) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#592](https://github.com/citrolabs/ego-lite/issues/592) | &#91;Bug&#93;: Windows updater repeatedly blocked by 360 in changing temporary directories (browser and updater installers) | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#593](https://github.com/citrolabs/ego-lite/issues/593) | &#91;Bug&#93;: macOS: a focused password field keeps Secure Input on after ego lite goes to the background, blocking global hotkeys and input methods | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#594](https://github.com/citrolabs/ego-lite/issues/594) | Windows: previously created TaskSpace later absent from SDK listing and UI; native lifecycle and bridge visibility contract | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#598](https://github.com/citrolabs/ego-lite/issues/598) | &#91;Bug&#93;&#91;Windows&#93; 普通窗口复制的正文和网址可以 Ctrl+V，但不进入 Win+V 剪贴板历史 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#599](https://github.com/citrolabs/ego-lite/issues/599) | &#91;Bug&#93;: Chrome extension Search Bookmarks (cofpegce…) click does not open or switch tabs in ego lite (works in Chrome) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#600](https://github.com/citrolabs/ego-lite/issues/600) | Windows 10: ego lite 0.6.1.13 child installer launch fails with 0x80070005 after successful CRX verification and extraction | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#608](https://github.com/citrolabs/ego-lite/issues/608) | install error | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#609](https://github.com/citrolabs/ego-lite/issues/609) | &#91;Bug&#93;: Agent-controlled page cannot use browser-saved login credentials (Windows) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#610](https://github.com/citrolabs/ego-lite/issues/610) | When I chose to import data from Chrome, almost all of my browser history was deleted. | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |

## 第 13 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#613](https://github.com/citrolabs/ego-lite/issues/613) | &#91;Bug&#93;: No audio output stream is ever created in an agent-created Space, even after taking control and unmuting (macOS 0.6.2.5) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#616](https://github.com/citrolabs/ego-lite/issues/616) | &#91;Bug&#93;: Windows upgrade leaves active_version_dir pointing at the removed old version, breaking ego-browser and the skill | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#617](https://github.com/citrolabs/ego-lite/issues/617) | macOS点击链接不能自动打开ego-lite页面 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#618](https://github.com/citrolabs/ego-lite/issues/618) | network里的payload展开不生效，只有切换后再切回来才能生效 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#619](https://github.com/citrolabs/ego-lite/issues/619) | &#91;enhancement&#93;:Allow the agent to have commands that can transfer login credentials | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#620](https://github.com/citrolabs/ego-lite/issues/620) | &#91;Bug&#93;: page.screenshot() still intermittently times out on 0.6.2.5 when the ego lite window has never been shown since launch | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#621](https://github.com/citrolabs/ego-lite/issues/621) | &#91;Bug&#93;: Page freezes after leaving an agent Space and returning to a normal tab (Windows) | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#622](https://github.com/citrolabs/ego-lite/issues/622) | Windows Chrome 157 import fails: error 112 unsupported_payload_flag=4 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#623](https://github.com/citrolabs/ego-lite/issues/623) | &#91;Bug&#93;: &quot;Bookmarks bar: Only show on New Tab page&quot; is ignored when an extension overrides the new tab page | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#624](https://github.com/citrolabs/ego-lite/issues/624) | &#91;Bug&#93;: &quot;Pick a theme colour&quot; only tints toolbar icons; tab strip, toolbar and address bar don&#x27;t change (0.6.2.5, macOS) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#625](https://github.com/citrolabs/ego-lite/issues/625) | &#91;Bug&#93;: Built-in right-button drag (Back/Forward) cannot be disabled and blocks MV3 mouse-gesture extensions (Windows, 0.6.2.5) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#626](https://github.com/citrolabs/ego-lite/issues/626) | &#91;Bug&#93;: Dragging a hyperlink from the page onto another application window does nothing (Windows, 0.6.2.5) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#627](https://github.com/citrolabs/ego-lite/issues/627) | &#91;Feature&#93;: A supported way to show an agent&#x27;s task space in ego&#x27;s window while it runs | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#628](https://github.com/citrolabs/ego-lite/issues/628) | &#91;Feature&#93;: Setting to quit ego lite completely when the last window is closed / 关闭最后一个窗口即彻底退出（含托盘与本地 daemon） | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#642](https://github.com/citrolabs/ego-lite/issues/642) | 云端windows电脑无法安装 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#643](https://github.com/citrolabs/ego-lite/issues/643) | &#91;Bug&#93; ChatGPT replies repeatedly fail to load in Ego Lite | 未定位到可獨立修正的 Windows SDK 程式碼，保留上游追蹤。 |
| [#644](https://github.com/citrolabs/ego-lite/issues/644) | &#91;Security&#93; Kaspersky flags ego.exe 0.6.2.5 as PDM:Trojan.Win32.Generic (BSS:Trojan.Win32.Generic) on Windows 11 | 廠商安裝與更新流程，未改動發行檔。 |
| [#646](https://github.com/citrolabs/ego-lite/issues/646) | &#91;Bug&#93;: ERR_SSL_VERSION_OR_CIPHER_MISMATCH under NetworkExtension TUN proxy — --disable-quic / Local State enable-quic@2 both ignored | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#647](https://github.com/citrolabs/ego-lite/issues/647) | &#91;Question&#93; Where is the &quot;Keep browser data up to date&quot; option in v0.6.2.5? | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#648](https://github.com/citrolabs/ego-lite/issues/648) | can not import from chrome | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#651](https://github.com/citrolabs/ego-lite/issues/651) | &#91;Bug&#93;: Imported Chrome profile avatar reverts to default after restarting Ego Lite, despite valid local avatar file | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#652](https://github.com/citrolabs/ego-lite/issues/652) | &#91;Bug&#93;: Logins lost after ego-browser upgrade restart (macOS, 0.6.2.5 -&gt; 0.6.2.7) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#653](https://github.com/citrolabs/ego-lite/issues/653) | &#91;Feature&#93;: Drag a URL / hyperlink onto the top bar (tab strip / toolbar) to open it | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#654](https://github.com/citrolabs/ego-lite/issues/654) | windows端ego lite使用优化 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#655](https://github.com/citrolabs/ego-lite/issues/655) | 当前页面标签能否改成亮色，而未打开页面标签能否改成暗色？ | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 14 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#657](https://github.com/citrolabs/ego-lite/issues/657) | 无法上网环境能否支持安装 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#658](https://github.com/citrolabs/ego-lite/issues/658) | &#91;Bug&#93;&#91;Windows&#93; IME helper window (MSCTFIME UI) stays visible after minimizing ego lite and blocks all desktop clicks underneath | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#659](https://github.com/citrolabs/ego-lite/issues/659) | &#91;Bug&#93;: CDP virtual WebAuthn fails in Agent Spaces | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#662](https://github.com/citrolabs/ego-lite/issues/662) | &#91;Feature&#93;: Add &quot;Show icon only&quot; to the bookmark button right-click menu (fit more bookmarks on the bar) / 북마크 바 단추 우클릭 &#x27;아이콘만 표시&#x27; | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#663](https://github.com/citrolabs/ego-lite/issues/663) | &#91;Bug&#93;&#91;Windows&#93; WeChat quick login fails to detect desktop WeChat: check-login returns 10057 while 360 succeeds | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#664](https://github.com/citrolabs/ego-lite/issues/664) | Collapsing the vertical tab sidebar hides the macOS window controls | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#665](https://github.com/citrolabs/ego-lite/issues/665) | Feature request: favicon-only collapsed mode for the vertical tab sidebar | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#666](https://github.com/citrolabs/ego-lite/issues/666) | &#91;BUG&#93; 死循环了 | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#667](https://github.com/citrolabs/ego-lite/issues/667) | &#91;Feature&#93; Windows: let the Space ring pass pointer input to the page | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#668](https://github.com/citrolabs/ego-lite/issues/668) | &#91;Feature&#93;: Tab-level agent control in a shared window to reduce Space switching | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#669](https://github.com/citrolabs/ego-lite/issues/669) | Feature request: let agents reveal/focus a task space on the user&#x27;s screen (multi-monitor) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#670](https://github.com/citrolabs/ego-lite/issues/670) | 能不能换个名称，太丑了 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#671](https://github.com/citrolabs/ego-lite/issues/671) | &#91;Bug&#93; 0.6.2.7 Windows：天猫跨进程素材 iframe 原生上传点击后，waitForFileChooser 未取得事件 | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#675](https://github.com/citrolabs/ego-lite/issues/675) | 导入夸克浏览器 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#676](https://github.com/citrolabs/ego-lite/issues/676) | Windows installer fails with HTTP 504 during update check (v0.6.2.8) | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#677](https://github.com/citrolabs/ego-lite/issues/677) | &#91;Feature&#93;支持 Bing 翻译，并让首页/新标签页跟随默认搜索引擎/Support Bing Translator and make Homepage/New Tab follow the default search engine | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#678](https://github.com/citrolabs/ego-lite/issues/678) | &#91;Security&#93; macOS: Kaspersky flags ego Framework 0.6.2.8 as HEUR:Backdoor.OSX.GhostProfile.a and quarantines it (false positive) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#680](https://github.com/citrolabs/ego-lite/issues/680) | &#91;Bug&#93;: On macOS 0.6.2.8, agent page operations (snapshot/click/goto/close) activate the app and steal focus from the user&#x27;s active application | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#681](https://github.com/citrolabs/ego-lite/issues/681) | &#91;Feature&#93; 恢复 Google Lens / Image Search 的浮层入口：工具栏按钮与右键“用镜头搜索”均已消失，只剩旧版以图搜图跳新标签页 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#682](https://github.com/citrolabs/ego-lite/issues/682) | 强烈要求支持大模型网页翻译 | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#683](https://github.com/citrolabs/ego-lite/issues/683) | Support offline installation （支持离线版安装） | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#684](https://github.com/citrolabs/ego-lite/issues/684) | &#91;Bug&#93;: Windows + NVIDIA D3D11 - pages render as white/black polygon garbage and every page.screenshot() is blank white (Skia Graphite / GraphiteDawnD3D11) | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#685](https://github.com/citrolabs/ego-lite/issues/685) | windows版本浏览器有异常退出的提示。 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#686](https://github.com/citrolabs/ego-lite/issues/686) | &#91;Bug&#93;: Completed download temporary files survive CLI round disposal (0.6.2.9) | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#687](https://github.com/citrolabs/ego-lite/issues/687) | &#91;Bug&#93;: Initial Page.fill() prepends code in MDN editor instead of replacing it | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |

## 第 15 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#689](https://github.com/citrolabs/ego-lite/issues/689) | &#91;Bug&#93; 新标签页附件已落盘，但原页面下载等待超时 / target=&quot;_blank&quot; download wait times out (Windows 0.6.2.8) | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#690](https://github.com/citrolabs/ego-lite/issues/690) | &#91;Bug&#93;: Windows ego-browser works via WSL interop but the command is missing for WSL agents | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#691](https://github.com/citrolabs/ego-lite/issues/691) | &#91;Security/Docs&#93;: Make Chrome migration opt-in until credential isolation is verified | 保留使用者指定的瀏覽器與設定檔，不代替使用者決定資料移轉。 |
| [#692](https://github.com/citrolabs/ego-lite/issues/692) | &#91;Feature&#93; Edge-style vertical tabs: auto-collapse to favicon-only and expand on hover (Windows) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#693](https://github.com/citrolabs/ego-lite/issues/693) | 【BUG】浏览器界面偶发置顶前端 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#695](https://github.com/citrolabs/ego-lite/issues/695) | &#91;Bugs&#93;: reduce computer resource consumption. | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#696](https://github.com/citrolabs/ego-lite/issues/696) | 建议竖版标签页支持不挤压右侧空间同时支持透明度 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#697](https://github.com/citrolabs/ego-lite/issues/697) | 建议开放创建工作区，删除工作区的能力，这样可以更好的去并发全自动隔离执行，现在并行去搞同一个系统的话，还需要手动创建工作区，比较麻烦 | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#702](https://github.com/citrolabs/ego-lite/issues/702) | 使用 ego-browers skill 操作 程序崩溃 版本： ego 已是最新版本 版本 0.6.2.9（正式版本）lite (arm64) | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#704](https://github.com/citrolabs/ego-lite/issues/704) | 多开无痕窗口会沿用普通窗口的 cookie | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#705](https://github.com/citrolabs/ego-lite/issues/705) | دمياط | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#706](https://github.com/citrolabs/ego-lite/issues/706) | &#91;Feature&#93;: Built-in video recording of Agent-driven browser sessions | 保留現有錄製工具，不新增瀏覽器原生錄製介面。 |
| [#707](https://github.com/citrolabs/ego-lite/issues/707) | &#91;Windows&#93; Kaspersky System Watcher terminates ego 0.6.2.8 installer chain (0x80070005) | 廠商安裝與更新流程，未改動發行檔。 |
| [#709](https://github.com/citrolabs/ego-lite/issues/709) | &#91;Feature&#93; 支持独立 Space：仅共享密码库，隔离会话与设备环境，用于多设备登录测试 | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#710](https://github.com/citrolabs/ego-lite/issues/710) | &#91;Bug&#93; Every ego lite launch kills all running Claude Code processes ~4s after startup (macOS) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#711](https://github.com/citrolabs/ego-lite/issues/711) | &#91;Bug&#93;: Right-edge scrollbar is unreachable, and the Space ring / vertical tabs drag the window | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#712](https://github.com/citrolabs/ego-lite/issues/712) | &#91;Feature Request:&#93; Allow AI Agent to Use Only a Selected Browser Profile | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#713](https://github.com/citrolabs/ego-lite/issues/713) | &#91;Feature&#93;: History does not record visit provenance: agent-Space visits are indistinguishable from user browsing, and agent navigations are stored as &#96;typed&#96; | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#715](https://github.com/citrolabs/ego-lite/issues/715) | &#91;Feature&#93;: 区分显示器熄屏与系统休眠：Agent 保持运行不应默认保持屏幕常亮 | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#716](https://github.com/citrolabs/ego-lite/issues/716) | &#91;Security&#93;: Confirm CVE-2026-125350 (actively exploited) fix status in bundled Chromium | 嵌入元件版本由瀏覽器供應商管理，此 fork 無法更新該執行檔。 |
| [#717](https://github.com/citrolabs/ego-lite/issues/717) | &#91;Bug&#93; Chromium 156 在 macOS 上无法访问 /23 子网下半部分的 IP (ERR_ADDRESS_UNREACHABLE) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#718](https://github.com/citrolabs/ego-lite/issues/718) | &#91;Bug&#93;: Permission prompt (Notifications) Block/Allow clicks are ignored on macOS; bubble never goes away and decision is not saved (0.6.2.9) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#719](https://github.com/citrolabs/ego-lite/issues/719) | Windows: all Spaces overview thumbnails are blank, but pages render normally | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#721](https://github.com/citrolabs/ego-lite/issues/721) | &#91;Bug&#93;: macOS restart creates a second Ego Dock icon: new launch reaches Dock before old app termination | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#723](https://github.com/citrolabs/ego-lite/issues/723) | &#91;Feature&#93; Please add the split screen function applied to Google Chrome. | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |

## 第 16 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#724](https://github.com/citrolabs/ego-lite/issues/724) | &#91;Feature&#93; Add an option to reset tabs after closing a window | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#725](https://github.com/citrolabs/ego-lite/issues/725) | &#91;Bug&#93;&#91;Windows&#93;: Agent Task Space is white while page screenshots work (Graphite disabled, missing shared images) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#728](https://github.com/citrolabs/ego-lite/issues/728) | &#91;Bug&#93; Password autofill does nothing when &quot;Use screen lock when filling passwords&quot; is enabled (macOS) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#729](https://github.com/citrolabs/ego-lite/issues/729) | &#91;Feature&#93;: Native Windows on ARM (arm64) build of ego lite and ego-browser | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#730](https://github.com/citrolabs/ego-lite/issues/730) | &#91;Bug&#93;&#91;Windows&#93; Page rendering and 60 fps video presentation capped at ~30 fps in 0.6.2.10 (smooth in 0.6.2.7) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#732](https://github.com/citrolabs/ego-lite/issues/732) | &#91;Bug&#93;&#91;Windows&#93;: GPU process crashes with STATUS_INVALID_HANDLE in an NVIDIA D3D11 driver thread (0.6.2.7) | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#733](https://github.com/citrolabs/ego-lite/issues/733) | &#91;Bug&#93;&#91;macOS&#93;: Shift+Cmd+C is hardcoded to &quot;Copy URL&quot;, overriding standard DevTools &quot;Inspect Element&quot; | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#735](https://github.com/citrolabs/ego-lite/issues/735) | &#91;Feature&#93;: Drag selected text onto the tab bar to search in a new tab (Chrome-like) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#736](https://github.com/citrolabs/ego-lite/issues/736) | &#91;Feature&#93;: Windows 标题栏右键菜单支持“置于顶层”（兼容 PowerToys Always On Top） | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#737](https://github.com/citrolabs/ego-lite/issues/737) | &#91;Bug&#93;: Windows 第一个 Space 反复 Alt+S 切换后快捷键整体失灵，鼠标操作可恢复 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#738](https://github.com/citrolabs/ego-lite/issues/738) | &#91;Bug&#93;: Windows 新版主页/起始页按钮缺失，外观设置也无恢复入口 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#741](https://github.com/citrolabs/ego-lite/issues/741) | &#91;Bug&#93;: Epic Games rejects completed hCaptcha in ego lite 0.6.3.14 (Chrome works); Rockstar sign-in also affected | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#742](https://github.com/citrolabs/ego-lite/issues/742) | &#91;Feature Request&#93; Allow disabling/customizing the agent action animation / highlight effect | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#743](https://github.com/citrolabs/ego-lite/issues/743) | &#91;Feature&#93;: Keyboard shortcuts to jump directly to a specific Space (e.g. ⌃1–⌃9) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#744](https://github.com/citrolabs/ego-lite/issues/744) | docs(ego-browser): snapshot cost budget, hidden file inputs, and framework click recipes | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#745](https://github.com/citrolabs/ego-lite/issues/745) | &#91;Bug&#93;: ego-browser skill ignores CLAUDE_CONFIG_DIR, installed only into default ~/.claude/skills | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#746](https://github.com/citrolabs/ego-lite/issues/746) | Does the Windows version of ego-lite support custom installation directories? It should not behave like Chrome, which is really inconvenient. | 廠商安裝與更新流程，未改動發行檔。 |
| [#748](https://github.com/citrolabs/ego-lite/issues/748) | Why is the Google account I’m signed in with not being displayed? What is the reasoning behind this? | 保留使用者指定的瀏覽器與設定檔，不代替使用者決定資料移轉。 |
| [#749](https://github.com/citrolabs/ego-lite/issues/749) | &#91;Feature Request&#93; Show profile picker on every startup (Windows) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#752](https://github.com/citrolabs/ego-lite/issues/752) | &#91;Bug&#93;&#91;Windows&#93;: Antigravity fails to discover ego-browser skill deployed as a multi-hop Windows Junction | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#753](https://github.com/citrolabs/ego-lite/issues/753) | &#91;Bug&#93;: macOS 0.6.3.14 — ego Helper (Node) crashes with SIGTRAP, ego-capture PreToolUse hook blocks every agent tool call | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#759](https://github.com/citrolabs/ego-lite/issues/759) | Windows: &quot;Update password&quot; bubble does not write to the password store (Login Data never written), while chrome://password-manager edits work | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#760](https://github.com/citrolabs/ego-lite/issues/760) | &#91;Bug&#93;: Extension keyboard shortcut (_execute_action) runs in a different Space on macOS while the toolbar icon works | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#761](https://github.com/citrolabs/ego-lite/issues/761) | Feature Request: Add Native Linux Support Description | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#762](https://github.com/citrolabs/ego-lite/issues/762) | &#91;Bug&#93;&#91;Windows beta&#93;: Cannot regain mouse control after ChatGPT Work finishes a browser task | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 17 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#763](https://github.com/citrolabs/ego-lite/issues/763) | &#91;Feature parity&#93;&#91;Windows beta&#93;: Make macOS-style single-window AI multi-page workflows accessible | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#764](https://github.com/citrolabs/ego-lite/issues/764) | &#91;Bug&#93;&#91;Windows beta&#93;: YouTube video disappears but audio continues after returning from the AI task view | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#765](https://github.com/citrolabs/ego-lite/issues/765) | &#91;Bug&#93; Profile Picker Add and existing profile cards are unresponsive on Windows 10 (0.6.3.14) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#766](https://github.com/citrolabs/ego-lite/issues/766) | &#91;Feature&#93;: Respect macOS Reduce Motion in Space Overview | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#767](https://github.com/citrolabs/ego-lite/issues/767) | Add Chrome-style colored indicators for tab groups | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#768](https://github.com/citrolabs/ego-lite/issues/768) | &#91;Bug&#93;: ScienceDirect PDF asset domain stuck in Cloudflare verification on macOS / ego lite 0.6.3.14; Edge downloads successfully | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#769](https://github.com/citrolabs/ego-lite/issues/769) | Windows 当AI调用时，点击space进入AI调用的那个界面后，再切换回原本的页面，点击刷新，但是原来的页面会刷新不出来 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#771](https://github.com/citrolabs/ego-lite/issues/771) | sooooo slow | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#774](https://github.com/citrolabs/ego-lite/issues/774) | Login cookies (app-bound v20) are mass-deleted on relaunch when egoliteElevationService never starts (Windows) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#775](https://github.com/citrolabs/ego-lite/issues/775) | &#91;Feature&#93;: Auto-hide top toolbar with hover-reveal (like vertical tab strip) and hide it in F11 fullscreen | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#776](https://github.com/citrolabs/ego-lite/issues/776) | &#91;Bug&#93;: page.click/fill/hover fail with &quot;element is not visible in the viewport&quot; when wheel input is acknowledged slowly — the scroll fallback never runs (root cause and patch ready) | 待實機驗證命中位置、遮罩與跨框架事件，避免重送點擊。#965 與現有動作測試有衝突。 |
| [#777](https://github.com/citrolabs/ego-lite/issues/777) | &#91;Bug&#93;&#91;Windows&#93;: TaskSpace 命名注册表仅存进程内存——ego 宿主进程回收后所有空间名丢失，listTaskSpaces() 返回空 (0.6.3.17) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#778](https://github.com/citrolabs/ego-lite/issues/778) | &#91;Feature&#93;: TaskSpace 支持自定义归属元数据（label/description/owner），listTaskSpaces() 透出 (0.6.3.17) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#779](https://github.com/citrolabs/ego-lite/issues/779) | &#91;Bug&#93;: macOS Command+A fails to select edited address-bar text; Chrome comparison succeeds | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#780](https://github.com/citrolabs/ego-lite/issues/780) | &#91;Feature Request&#93; Add TOTP, passkeys, and custom fields to the built-in password manager | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#781](https://github.com/citrolabs/ego-lite/issues/781) | &#91;Feature&#93;: Switch to previous/next Space with mouse back/forward buttons while hovering the vertical tab sidebar (Windows) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#782](https://github.com/citrolabs/ego-lite/issues/782) | &#91;Bug&#93;&#91;Windows&#93; 网页在回车 keydown 时打开新标签后，整个浏览器的回车不再产生 keypress，表单无法回车提交 | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#783](https://github.com/citrolabs/ego-lite/issues/783) | &#91;Bug&#93;: Google sign-in blocked with “This browser or app may not be secure” on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#784](https://github.com/citrolabs/ego-lite/issues/784) | &#91;Bug&#93;&#91;macOS&#93; Microphone access fails — NSMicrophoneUsageDescription missing | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#786](https://github.com/citrolabs/ego-lite/issues/786) | &#91;Feature Request&#93; Option to disable window dragging on left, right, and bottom borders (Windows) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#788](https://github.com/citrolabs/ego-lite/issues/788) | &#91;Bug&#93;&#91;macOS&#93; Session windows not restored when first launch after OS reboot is triggered by Agent (TaskSpace API) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#789](https://github.com/citrolabs/ego-lite/issues/789) | &#91;Compatibility&#93; Muse desktop app cannot discover the Muse extension running in ego lite (works in Chrome; works in ego&#x27;s own web session) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#791](https://github.com/citrolabs/ego-lite/issues/791) | &#91;Bug&#93;: macOS Microsoft SSO BrowserCore rejects ego lite parent identity (teamIdMatch/bundleIdMatch false) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#794](https://github.com/citrolabs/ego-lite/issues/794) | &#91;Bug&#93;&#91;macOS&#93; Local Network permission prompt is unresponsive and new windows never open after an in-place update | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#795](https://github.com/citrolabs/ego-lite/issues/795) | &#91;Bug&#93;&#91;Windows&#93;: PWA taskbar badge updates but does not clear | 廠商安裝與更新流程，未改動發行檔。 |

## 第 18 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#796](https://github.com/citrolabs/ego-lite/issues/796) | &#91;Bug&#93;: Google sign-in blocked on macOS — accounts.google.com UA switches to iPad Safari 16.6 on Chromium 156 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#797](https://github.com/citrolabs/ego-lite/issues/797) | &#91;Bug&#93;&#91;macOS&#93; Page rendering capped at ~30 fps after auto-update to 0.6.3.17 (Chrome on same Mac: 60 fps) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#798](https://github.com/citrolabs/ego-lite/issues/798) | &#91;Bug&#93;&#91;Windows&#93; click() silently &quot;succeeds&quot; when the target is inside an iframe but covered by an overlay in the parent document | 待實機驗證命中位置、遮罩與跨框架事件，避免重送點擊。#965 與現有動作測試有衝突。 |
| [#799](https://github.com/citrolabs/ego-lite/issues/799) | Windows: per-invocation cancellation and completion for ego-browser nodejs | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#800](https://github.com/citrolabs/ego-lite/issues/800) | waitForSelector reports a zero-sized button as visible while click rejects its empty bounding box | 引進 #970，零面積元素不算可見。 |
| [#801](https://github.com/citrolabs/ego-lite/issues/801) | &#91;Bug&#93;&#91;Windows&#93;: Browser data import dialog stays blank and ego-browser import list / import hangs indefinitely (0.6.3.17, Chrome 158 / Edge 158) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#802](https://github.com/citrolabs/ego-lite/issues/802) | Feature request: Apply profile theme color to the browser frame / tab strip | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#803](https://github.com/citrolabs/ego-lite/issues/803) | Trigger sidebar auto-expand on mouse hover even when the browser window is unfocused | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#804](https://github.com/citrolabs/ego-lite/issues/804) | &#91;Bug&#93;: Huifu merchant dashboard returns HTTP 405 in ego(lite) on macOS | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#805](https://github.com/citrolabs/ego-lite/issues/805) | &#91;Bug&#93;: Random repeated crashes on macOS in ego lite 0.6.3.17 — ViewBridge / EXC_BREAKPOINT / SIGTRAP | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#806](https://github.com/citrolabs/ego-lite/issues/806) | &#91;Ego Lite&#93;&#91;CDP&#93; PUT /json/new 创建标签固定为前台标签，会激活应用窗口，在 macOS Spaces 下触发强制切换虚拟桌面，干扰用户 | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#815](https://github.com/citrolabs/ego-lite/issues/815) | Bundle the Pi agent adapter so Pi can be used from the chat sidebar | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#816](https://github.com/citrolabs/ego-lite/issues/816) | Windows 0.6.3.17: supported lifecycle and network observability for dedicated named instances | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#817](https://github.com/citrolabs/ego-lite/issues/817) | &#91;Feature&#93;: Archive pinned Spaces — park a Space on disk and restore it on demand | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#818](https://github.com/citrolabs/ego-lite/issues/818) | &#91;Feature&#93;: Archive pinned Spaces — park a Space on disk and restore it on demand | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#819](https://github.com/citrolabs/ego-lite/issues/819) | &#91;Bug&#93;: ego lite 0.6.3.17 crashes with EXC_BREAKPOINT (SIGTRAP) on restart after ego-browser import --clear-existing-profiles | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#820](https://github.com/citrolabs/ego-lite/issues/820) | Feature request: one-time user-initiated evidence export for the current page on Windows | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#821](https://github.com/citrolabs/ego-lite/issues/821) | Feature request: let the user message the agent from the task-space control bar | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#822](https://github.com/citrolabs/ego-lite/issues/822) | &#91;Bug&#93;: Injected global &#96;browser&#96; object makes WebExtensions misdetect Firefox; MV3 background fails to register | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#823](https://github.com/citrolabs/ego-lite/issues/823) | &#91;Feature&#93;: Middle-click a thumbnail to close its tab in Spaces overview | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#824](https://github.com/citrolabs/ego-lite/issues/824) | Similar to the itab startup page extension: once enabled, it cannot display the bookmarks bar on top (the setting is set to show only on the start page). | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#825](https://github.com/citrolabs/ego-lite/issues/825) | WSL2 support is small and overdue: please ship it | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#826](https://github.com/citrolabs/ego-lite/issues/826) | &#91;Feature&#93; Allow ego-browser to be used as a generic browser backend by third-party tools | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#828](https://github.com/citrolabs/ego-lite/issues/828) | I need Linux build for Arch and Debian | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#829](https://github.com/citrolabs/ego-lite/issues/829) | &#91;Feature&#93;: Pin AI Task Spaces to a dedicated browser window | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 19 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#830](https://github.com/citrolabs/ego-lite/issues/830) | &#91;Bug&#93;: Google pages stay blank after ERR_DICTIONARY_LOAD_FAILED until the network service restarts | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#831](https://github.com/citrolabs/ego-lite/issues/831) | &#91;Bug&#93;: Page is freezing when switch space. | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#832](https://github.com/citrolabs/ego-lite/issues/832) | ego lite windows never paint: every page shows a blank white window (Windows 11 26H2) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#833](https://github.com/citrolabs/ego-lite/issues/833) | &#91;Docs&#93; DeepSeek Harness skill path, two coexisting API surfaces, and loc=css: rejecting :has-text() | 保留版本配套指南。個別宿主、範例或開發版指令不直接套用到穩定版。 |
| [#838](https://github.com/citrolabs/ego-lite/issues/838) | &#91;Bug&#93;: Right-clicking a tab and clicking Reload moves the tab to a new Space (TabMenuModel / MoveToSpaceSubmenuModel command ID collision) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#839](https://github.com/citrolabs/ego-lite/issues/839) | &#91;Bug&#93;: Plugin packaging fails on Windows with spawnSync npm ENOENT | 已在 plugins/scripts/package-plugins.mjs 透過 Node 執行 npm，十種封裝由外掛測試驗收。 |
| [#840](https://github.com/citrolabs/ego-lite/issues/840) | &#91;Feature&#93;: Agent-facing tab reorder (task.moveTab + native ego.moveTab binding) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#841](https://github.com/citrolabs/ego-lite/issues/841) | &#91;Bug&#93; &quot;Don&#x27;t ask again&quot; checkbox does not persist when deleting a tab group | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#842](https://github.com/citrolabs/ego-lite/issues/842) | &#91;Bug&#93;&#91;macOS&#93; B 站视频全屏后偶尔仍显示书签栏，重启浏览器后恢复 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#843](https://github.com/citrolabs/ego-lite/issues/843) | &#91;Bug&#93;: API-created TaskSpaces never open a visible window — missing activation API (ego lite 0.6.4.23 macOS) | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#844](https://github.com/citrolabs/ego-lite/issues/844) | &#91;Feature&#93; The blue dot animation when the Agent operates in Space is too distracting | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#845](https://github.com/citrolabs/ego-lite/issues/845) | &#91;Bug&#93;: Chrome 158 password import fails on Windows with code 507 (app_bound_system_dpapi_failed) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#846](https://github.com/citrolabs/ego-lite/issues/846) | &#91;Bug&#93;&#91;Windows&#93; OAuth login popups (Meta Business Suite / Google) lose window.opener and stall on blank callback | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#847](https://github.com/citrolabs/ego-lite/issues/847) | fix(ego-browser): stop the script when the nodejs client exits | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#848](https://github.com/citrolabs/ego-lite/issues/848) | fix(ego-browser): keep method, code and data in CDP command errors | 引進 #969，保留 CDP 方法、錯誤碼及資料。 |
| [#849](https://github.com/citrolabs/ego-lite/issues/849) | &#91;Feature&#93;: Compare before-and-after screenshots with a pixel diff | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#850](https://github.com/citrolabs/ego-lite/issues/850) | &#91;Feature&#93;&#91;Security&#93;: Enable functional Safe Browsing protection (or clearly indicate status) for daily-driver usage | 列入防護追蹤，不移植未驗證的權限或資料存取變更。需先確認受影響版本與模組。 |
| [#851](https://github.com/citrolabs/ego-lite/issues/851) | &#91;Performance&#93;&#91;macOS&#93;: Disable --subproc-heap-profiling and --start-stack-profiler by default in release builds | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#852](https://github.com/citrolabs/ego-lite/issues/852) | &#91;Bug&#93; Unpacked extension new tab and static resources intermittently fail to load on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#853](https://github.com/citrolabs/ego-lite/issues/853) | &#91;Bug&#93;: windows install error. | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#854](https://github.com/citrolabs/ego-lite/issues/854) | &#91;Security&#93;: Node CDP bridge exposes other extensions&#x27; targets (e.g. password managers) — block by default like cookie reads | 不直接移植舊版處理程式。列入資料邊界複查，未認定問題已消失。 |
| [#855](https://github.com/citrolabs/ego-lite/issues/855) | &#91;Bug&#93;: page.snapshot() does not show the checked state of checkboxes and radios, or names that come from a &lt;label&gt; | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#856](https://github.com/citrolabs/ego-lite/issues/856) | &#91;Feature&#93;: Allow customizing tab names (rename tabs) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#857](https://github.com/citrolabs/ego-lite/issues/857) | &#91;Bug&#93;: Script rounds stop ending; every later &#96;ego-browser nodejs&#96; round, even &#96;profiles()&#96;, hangs until restart (0.6.4.23 and 0.6.4.28, Windows) | 保留顯式完成與清理機制，不因閒置或客戶端中斷自動刪除使用者資料。 |
| [#858](https://github.com/citrolabs/ego-lite/issues/858) | &#91;Feature&#93;: Arc/Dia-style layout — move address bar and toolbar into the vertical tab sidebar | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 20 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#859](https://github.com/citrolabs/ego-lite/issues/859) | &#91;Bug&#93;&#91;macOS&#93;: Website permission prompt is unclickable when the sidebar is collapsed (0.6.4.28) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#861](https://github.com/citrolabs/ego-lite/issues/861) | &#91;Bug&#93;&#91;macOS&#93;: 100% reproducible SIGSEGV on launch (ego lite 0.6.4.28, macOS 27.2.1 / arm64) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#864](https://github.com/citrolabs/ego-lite/issues/864) | &#91;Bug&#93;&#91;macOS&#93;: Aperitif renderer processes spin at 20-99% CPU each and hang the whole Mac (0.6.4.28, macOS 26.6.2 arm64) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#865](https://github.com/citrolabs/ego-lite/issues/865) | &#91;Bug&#93;&#91;macOS&#93;: ego lite AudioService busy-loops and drags down coreaudiod + audio system daemons (0.6.4.28, macOS 26.6.2 arm64) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#870](https://github.com/citrolabs/ego-lite/issues/870) | &#91;Feature&#93;: Arc/Dia-style Peek — native link preview overlay | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#872](https://github.com/citrolabs/ego-lite/issues/872) | &#91;Bug&#93;&#91;Windows&#93; Edge extensions disappear after import due to incompatible creation_flags (0.6.4.28) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#874](https://github.com/citrolabs/ego-lite/issues/874) | &#91;Feature&#93;: Web-first assertions (expect/toXxx) with auto-retry and one-round multi-check | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#875](https://github.com/citrolabs/ego-lite/issues/875) | &#91;Feature&#93;: Reusable, chainable locators (page.locator / getByRole / getByTestId) that survive re-renders | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#876](https://github.com/citrolabs/ego-lite/issues/876) | &#91;Feature&#93;: Aria-snapshot assertions (page.ariaSnapshot + toMatchAriaSnapshot) for agent-legible UI regression | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#877](https://github.com/citrolabs/ego-lite/issues/877) | &#91;Feature&#93;: Record a human session into a replayable ego-browser script (agent-facing codegen) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#879](https://github.com/citrolabs/ego-lite/issues/879) | &#91;Bug&#93; Window leaves a small gap on all four edges - does not fill the screen | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#880](https://github.com/citrolabs/ego-lite/issues/880) | &#91;Bug&#93; ego-browser upgrade reports &quot;Update installed&quot; but nothing is downloaded or applied (Windows) | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#881](https://github.com/citrolabs/ego-lite/issues/881) | Windows: CLI intermittently omits existing profile and TaskSpace | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#882](https://github.com/citrolabs/ego-lite/issues/882) | &#91;Docs&#93; SKILL.md description is 610 chars and ends with the &quot;prefer ego-browser&quot; line — truncating harnesses never see it | 已縮短並同步兩份技能描述，尊重指定的瀏覽器、設定檔與分頁。 |
| [#883](https://github.com/citrolabs/ego-lite/issues/883) | &#91;Bug&#93; Windows 11: taskbar button shows blank document icon (WM_GETICON returns 0) in 0.6.4.31 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#884](https://github.com/citrolabs/ego-lite/issues/884) | Windows: taskbar button for every ego window shows the generic blank-document icon instead of the ego logo | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#885](https://github.com/citrolabs/ego-lite/issues/885) | page.screenshot() flashes a semi-transparent white overlay over the page for ~150 ms on every call (0.6.4.31, Windows) | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#886](https://github.com/citrolabs/ego-lite/issues/886) | &#91;Bug&#93;&#91;Windows&#93;: 3 unit tests fail in package/ego-browser on Windows (dev) | 已由 Windows CI 覆蓋，路徑、連結與測試環境採 fork 版。 |
| [#887](https://github.com/citrolabs/ego-lite/issues/887) | &#91;Feature&#93;: Auto-drop privileges to Medium integrity (windowless) when ego-browser.exe is invoked from an elevated Windows/WSL2 process | 原生程序的權限管理由 Windows 啟動器負責。 |
| [#888](https://github.com/citrolabs/ego-lite/issues/888) | fix(ego-browser): show disabled controls in Page snapshots | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#889](https://github.com/citrolabs/ego-lite/issues/889) | &#91;Bug&#93;: Windows 启动后任务栏出现两个 Ego 浏览器图标 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#893](https://github.com/citrolabs/ego-lite/issues/893) | &#91;Bug&#93; &quot;Copy tab&quot; always opens the new tab in the 2nd window when multiple windows are open | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#895](https://github.com/citrolabs/ego-lite/issues/895) | Windows option for left-aligned window controls | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#896](https://github.com/citrolabs/ego-lite/issues/896) | &#91;Windows&#93; ego.exe raises 0x80000003 when invoked from a Codex sandbox | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#897](https://github.com/citrolabs/ego-lite/issues/897) | Windows EGO 0.6.4.31: Dual-instance CLI connection issues and missing Task Space 3 | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |

## 第 21 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#898](https://github.com/citrolabs/ego-lite/issues/898) | &#91;Feature&#93; Vertical tab strip: option to auto-hide and expand on hover (Chrome/Firefox/Edge style) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#899](https://github.com/citrolabs/ego-lite/issues/899) | Update failed: @ego-lite/dsh-plugin@1.0.1 | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#900](https://github.com/citrolabs/ego-lite/issues/900) | 无痕空间可不可以考虑下 | 維持現有工作區和設定檔介面，不新增瀏覽器執行個體或無痕模式。 |
| [#901](https://github.com/citrolabs/ego-lite/issues/901) | &#91;Bug&#93;: macOS cold start stalls in Keychain initialization when the browser inherits an isolated HOME | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#902](https://github.com/citrolabs/ego-lite/issues/902) | &#91;Bug&#93;&#91;macOS&#93; ego-browser succeeds in Terminal but fails in ChatGPT Work (0.6.4.33) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#903](https://github.com/citrolabs/ego-lite/issues/903) | Feature request: Let each Space have its own theme color | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#904](https://github.com/citrolabs/ego-lite/issues/904) | Feature Are there any plans to support Linux? | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#905](https://github.com/citrolabs/ego-lite/issues/905) | &#91;Feature&#93;: Add a setting that allows exiting all tabs in the current window and deleting the current window&#x27;s space when closing the window. | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#906](https://github.com/citrolabs/ego-lite/issues/906) | &#91;Bug&#93;: macOS: a single cancelled Keychain prompt at launch (key unchanged) resets protected prefs, uninstalls all extensions and deletes all cookies — 0.6.4.33 / macOS 27.2.1 | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#907](https://github.com/citrolabs/ego-lite/issues/907) | &#91;Bug&#93;: Every web page fail | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#908](https://github.com/citrolabs/ego-lite/issues/908) | standalone Windows installer that can be installed without network access. | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#909](https://github.com/citrolabs/ego-lite/issues/909) | feat(ego-browser): accept require() in scripts that use top-level await (patch ready) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#910](https://github.com/citrolabs/ego-lite/issues/910) | &#91;Feature&#93;: let &#96;ego-browser nodejs&#96; pass inputs (args / cwd) to the script | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#911](https://github.com/citrolabs/ego-lite/issues/911) | &#91;Bug&#93;: Windows 0.6.4.33 - 0xC000001D on every launch when the profile carries an Edge-imported session (chrome.dll+0x2EE1691) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#912](https://github.com/citrolabs/ego-lite/issues/912) | &#91;Feature&#93;: Use Pretendard as the Korean font (app UI, default web font, lite.ego.app/ko) | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#913](https://github.com/citrolabs/ego-lite/issues/913) | &#91;Bug&#93;: Windows taskbar displays Brave icon for ego (lite) and fails to group with pinned shortcut due to AppUserModelID conflict | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#914](https://github.com/citrolabs/ego-lite/issues/914) | &#91;Bug&#93;: ego-browser cannot navigate the initial TaskSpace tab when daily.dev overrides New Tab | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#915](https://github.com/citrolabs/ego-lite/issues/915) | &#91;Bug&#93;: Multi-space background popup discovery hijacks the global space gate and detaches active sessions (patch ready) | 採 #1011，其他工作區的彈窗先排除，延遲通知測試等候寫入後再同步。 |
| [#916](https://github.com/citrolabs/ego-lite/issues/916) | &#91;Bug&#93;: page.fill() silently skips React onChange on date/time/range/color inputs and rejects uppercase #RRGGBB colors (patch ready) | 引進 #1010，修正直接指定表單值與色碼處理。 |
| [#917](https://github.com/citrolabs/ego-lite/issues/917) | &#91;Bug&#93;: Separate task.page(label) handles crash waitForFileChooser() and race waitForEvent(&#x27;download&#x27;) (patch ready) | 引進 #1014，同頁不同物件共用檔案選擇與下載等待。 |
| [#918](https://github.com/citrolabs/ego-lite/issues/918) | &#91;Feature&#93;: Snapshot diff mode (page.snapshot({ diff: true })) to cut multi-round token usage (patch ready) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#919](https://github.com/citrolabs/ego-lite/issues/919) | &#91;Feature&#93;: Easier profile management — reorder, and create/configure profiles from ego-browser | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#920](https://github.com/citrolabs/ego-lite/issues/920) | &#91;Bug&#93;&#91;Windows&#93;&#91;0.6.4.33&#93; Ego Lite 在后台运行时反复弹到前台 | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#921](https://github.com/citrolabs/ego-lite/issues/921) | &#91;Bug&#93;&#91;macOS&#93;: &quot;Close this space? This active task will stop.&quot; modal from hidden agent Spaces floats on-screen and is unclickable (0.6.4.33) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#922](https://github.com/citrolabs/ego-lite/issues/922) | &#91;Feature&#93; Add a separator between tabs | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 22 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#923](https://github.com/citrolabs/ego-lite/issues/923) | &#91;Bug&#93;: Windows 11: right and bottom window edges show the resize cursor only for an instant and cannot be dragged to resize | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#924](https://github.com/citrolabs/ego-lite/issues/924) | &#91;Bug&#93;: macOS 27.2.1 / 0.6.5.26: repeated SIGTRAP in CrBrowserMain (ego Framework +0xafece1c) around Profile switching after Chrome + Edge import; persists after full data wipe and re-import | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#925](https://github.com/citrolabs/ego-lite/issues/925) | &#91;Feature&#93;: Make the TaskSpace &#x27;Return to agent&#x27; button round-aware (or wake up waiting agents) instead of silently flipping ownership when no agent is listening | 涉及瀏覽器端工作區、權限或會話管理。保留目前的原生介面契約。 |
| [#926](https://github.com/citrolabs/ego-lite/issues/926) | &#91;Bug&#93;&#91;macOS&#93; Custom URL scheme links (e.g. mirasim://) silently dropped - no &quot;Open app?&quot; dialog, no launch (works in Safari) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#927](https://github.com/citrolabs/ego-lite/issues/927) | &#91;Bug&#93;: Intermittent browsing stutter while a live stream plays on Windows (0.6.4.33) | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#928](https://github.com/citrolabs/ego-lite/issues/928) | &#91;Bug&#93;: &#96;ego-browser nodejs &lt;file&gt;&#96; evaluates the file path as JavaScript | 維持既有標準輸入與腳本執行方式，避免改變位置參數語意。 |
| [#929](https://github.com/citrolabs/ego-lite/issues/929) | &#91;Bug&#93; page.click times out when only the center of a button is covered, even with both sides exposed | 暫緩。需在穩定版以對應輸入確認 API 行為，避免直接覆寫現行實作。 |
| [#930](https://github.com/citrolabs/ego-lite/issues/930) | &#91;Feature&#93; Mark nested scroll containers with more content in viewport snapshots | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#931](https://github.com/citrolabs/ego-lite/issues/931) | &#91;Bug&#93; page.goto(&#x27;ego://flags/&#x27;) fails with ERR_UNKNOWN_URL_SCHEME while chrome://flags/ loads | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#932](https://github.com/citrolabs/ego-lite/issues/932) | &#91;Feature&#93; Reduce repeated context in ego-browser rounds with a compact guide and optional task-scoped state | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#933](https://github.com/citrolabs/ego-lite/issues/933) | &#91;Bug&#93;: Windows 0.6.4.33 bootstrap fails from Codex restricted account at Medium Integrity | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#934](https://github.com/citrolabs/ego-lite/issues/934) | &#91;Bug&#93;: in windows 11 , report “This volume is too fragmented.” | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#935](https://github.com/citrolabs/ego-lite/issues/935) | &#91;Bug&#93;: Rounded sidebar clips Chinese text in the Chrome Extensions skill tip on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#937](https://github.com/citrolabs/ego-lite/issues/937) | &#91;Windows&#93; Ego Lite Beta 0.6.4.33 browser crash at chrome.dll+0x22434b9 followed by incomplete TaskSpace visibility | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#939](https://github.com/citrolabs/ego-lite/issues/939) | &#91;Bug&#93;&#91;Windows&#93;: 在抖音播放页、Web VNC 等网页中 Ctrl+Tab / Ctrl+PageDown 无法切换标签页 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#940](https://github.com/citrolabs/ego-lite/issues/940) | &#91;Bug&#93;&#91;Windows 0.6.5.30&#93;: Cold-started ego.exe exits when ego-browser nodejs round finishes, losing TaskSpace and flashing window | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#941](https://github.com/citrolabs/ego-lite/issues/941) | &#91;Bug&#93; Windows: page becomes unresponsive after switching away and back in a Space, requires opening+closing a new tab to recover | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#942](https://github.com/citrolabs/ego-lite/issues/942) | &#91;Bug&#93;&#91;macOS&#93; Window controls (traffic lights) stay visible in full-screen mode | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#943](https://github.com/citrolabs/ego-lite/issues/943) | &#91;Docs&#93; SKILL.md truncation check (&quot;end of guide&quot;) fails on middle-truncating harnesses (e.g. Antigravity) | 已補中段缺漏檢查，不能只依結尾判斷指南完整。 |
| [#945](https://github.com/citrolabs/ego-lite/issues/945) | Installer modifies &#96;~/.zshrc&#96; without user consent | 廠商安裝與更新流程，未改動發行檔。 |
| [#946](https://github.com/citrolabs/ego-lite/issues/946) | &#91;Bug&#93;: 一直更新都是0.6.4.33版本？没法更新到 0.6.5.30 | 廠商安裝與更新流程，未改動發行檔。 |
| [#947](https://github.com/citrolabs/ego-lite/issues/947) | 多用户导入问题 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#948](https://github.com/citrolabs/ego-lite/issues/948) | &#91;Bug&#93;: 浏览器：ego-browser 默认标签页（chrome://newtab）上的所有操作都报 “Not allowed”，改用同一任务空间里的 about:blank 标签页就正常了。⌘+点击是在页面里派发带 metaKey 的点击事件做的，因为 ego 的 click 不支持组合键参数 | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#949](https://github.com/citrolabs/ego-lite/issues/949) | &#91;Bug&#93;&#91;Windows&#93;: Antigravity ego-capture plugin uses unquoted ego.exe (browser binary) instead of Node.js, failing hooks and opening browser windows | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#951](https://github.com/citrolabs/ego-lite/issues/951) | Benchmark against lightpanda | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |

## 第 23 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#952](https://github.com/citrolabs/ego-lite/issues/952) | &#91;Bug&#93; macOS: password autofill suggestions never appear on any site — saving works, settings reveal works, disabling screen-lock-for-fill doesn&#x27;t help (0.6.4.33) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#954](https://github.com/citrolabs/ego-lite/issues/954) | The current software has too many bugs - please fix them with GPT-6.3 and refactor the codebase with GPT-6.3 | 資料不足，缺少可在此倉庫執行的重現步驟。 |
| [#955](https://github.com/citrolabs/ego-lite/issues/955) | &#91;功能建议&#93; 提供 Chrome 原生风格选项：页面铺满、标签页高亮更清晰 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#956](https://github.com/citrolabs/ego-lite/issues/956) | &#91;Bug&#93;: &quot;Return to agent&quot; top toast remains in English when UI language is Simplified Chinese | 由廠商應用程式負責介面、視窗與顯示設定，SDK 沒有對應元件。 |
| [#957](https://github.com/citrolabs/ego-lite/issues/957) | &#91;Bug&#93;&#91;Windows&#93; ChatGPT freezes after switching Spaces with Alt+S from fullscreen YouTube | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#958](https://github.com/citrolabs/ego-lite/issues/958) | &#91;Bug&#93;&#91;Windows&#93; Every navigation hangs: DNS and TCP succeed but the HTTP request is never sent (network service stuck) | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#959](https://github.com/citrolabs/ego-lite/issues/959) | &#91;Feature&#93;: AI-powered New Tab Page (like Dia or Tabbit) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#960](https://github.com/citrolabs/ego-lite/issues/960) | &#91;Feature&#93;增加新开标签网页自动加入已有分组的功能 | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#961](https://github.com/citrolabs/ego-lite/issues/961) | 希望可以选择，自己来安装skill | 代理安裝位置與宿主版本相關，保留手動技能目錄與現行外掛，不覆寫全域設定。 |
| [#962](https://github.com/citrolabs/ego-lite/issues/962) | &#91;Feature&#93;: Remember PDF reading position and resume where I left off | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#963](https://github.com/citrolabs/ego-lite/issues/963) | &#91;Bug&#93;&#91;macOS&#93; Spaces are not restored when the previous exit was not clean (killed process / system shutdown), regardless of who launches | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#971](https://github.com/citrolabs/ego-lite/issues/971) | &#91;Bug&#93;&#91;Windows&#93; Launching pinned ego(lite) opens a second taskbar icon | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#973](https://github.com/citrolabs/ego-lite/issues/973) | &#91;Feature&#93;: Bookmark sync with Edge &amp; Safari (two-way or bookmarks-only sync) / 支持与 Edge、Safari 打通书签同步 | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#974](https://github.com/citrolabs/ego-lite/issues/974) | &#91;Bug&#93;&#91;Windows&#93;: Cannot install Chrome Web Store extensions (&quot;Image decode failed&quot;, 0.6.5.30) | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#975](https://github.com/citrolabs/ego-lite/issues/975) | &#91;Bug&#93;: Gmail attachment download button saves the file twice (name.pdf + name (1).pdf) for attachments on my sent/draft messages (macOS, 0.6.5.30) | 需跨程序框架或彈窗實機案例。共享等待修正不代表所有子框架都已涵蓋。 |
| [#976](https://github.com/citrolabs/ego-lite/issues/976) | &#91;Bug&#93;: With vertical tabs, the Feishu screen-share indicator overlaps the sidebar collapse button, so the tabs can&#x27;t be collapsed while sharing | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#977](https://github.com/citrolabs/ego-lite/issues/977) | &#91;Call-out&#93; Stop fobbing supporters off with a bot! 374 open issues and a pile of real bugs — is the team turning a blind eye, or do they just not give a damn? | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#978](https://github.com/citrolabs/ego-lite/issues/978) | macOS: page.screenshot() times out when ego window is fullscreen on another Space (0.6.5.30) | 截圖結果依視窗、縮放與渲染狀態而異，待實機對照，不全域調高逾時。 |
| [#979](https://github.com/citrolabs/ego-lite/issues/979) | &#91;Bug&#93;: macOS: Noticeable UI stutter when entering and exiting video fullscreen | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#982](https://github.com/citrolabs/ego-lite/issues/982) | Linux version | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#983](https://github.com/citrolabs/ego-lite/issues/983) | &#91;Bug&#93;: Cannot interact with Oracle EBS Forms running under CheerpJ Applet Runner | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#985](https://github.com/citrolabs/ego-lite/issues/985) | &#91;Bug&#93;&#91;macOS&#93; 0.6.5.32 lost code signing / passkey entitlements — iCloud Keychain passkeys no longer available, QR-only fallback | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#987](https://github.com/citrolabs/ego-lite/issues/987) | &#91;Feature Request&#93;: Option to hide &quot;Pin&quot; or restore tab context menu order | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#988](https://github.com/citrolabs/ego-lite/issues/988) | Video presentation judder on Douyin feed (60fps HEVC) — Bilibili &amp; Edge fine on same stream | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#989](https://github.com/citrolabs/ego-lite/issues/989) | &#91;Feature Request&#93;: Rename tabs and pinned tabs, like Arc | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |

## 第 24 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#990](https://github.com/citrolabs/ego-lite/issues/990) | &#91;Bug&#93;: Frequent EXC_BAD_ACCESS (SIGSEGV) main-thread crash in webRequest API → absl::StrFormat on launch (0.6.5.32, macOS x86_64) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#993](https://github.com/citrolabs/ego-lite/issues/993) | &#91;Feature&#93;: Let side-panel chat threads run in a user-chosen workspace (Project UI or configurable Studio root) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#994](https://github.com/citrolabs/ego-lite/issues/994) | &#91;Bug&#93;: Repeated renderer STATUS_ACCESS_VIOLATION on Lumno New Tab (Chromium 158.0.8127.89) | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#995](https://github.com/citrolabs/ego-lite/issues/995) | &#91;Bug&#93;: 扩展安全检查中“全部移除”导致浏览器意外退出 | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#996](https://github.com/citrolabs/ego-lite/issues/996) | &#91;Bug&#93;: Letters cannot be typed in Korean card-payment password field protected by AhnLab Safe Transaction (numbers work); same page works in Chrome | 需特定頁面或事件序列才能判斷 SDK 與瀏覽器責任，保留待重現。 |
| [#997](https://github.com/citrolabs/ego-lite/issues/997) | &#91;Feature&#93;: Declare tool permissions in the ego-browser skill manifest (skills ship OS-level install scripts but no permissions declaration) | 暫不擴張公開介面，需先訂出舊版相容性與錯誤行為。 |
| [#998](https://github.com/citrolabs/ego-lite/issues/998) | &#91;Bug&#93;&#91;Windows&#93; Installer exits silently with 0x80072EFE - payload served from unreachable CloudFront host | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#999](https://github.com/citrolabs/ego-lite/issues/999) | &#91;Bug&#93;: 1Password Universal Autofill shortcut not working in ego lite | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#1000](https://github.com/citrolabs/ego-lite/issues/1000) | &#91;Bug&#93;: PageLedgerStore snapshot cache returns stale ledger on Linux when recreated or same-size file reuses inode within one timestamp tick | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#1001](https://github.com/citrolabs/ego-lite/issues/1001) | 希望能添加指纹浏览器功能 | 不擴充本版功能範圍，保留 Windows 工具與技能維護定位。 |
| [#1002](https://github.com/citrolabs/ego-lite/issues/1002) | &#91;Bug&#93;: After I modify auth.json, ego.exe replaces it again | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#1003](https://github.com/citrolabs/ego-lite/issues/1003) | 希望能在隔离环境+无管理员权限下安装 | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#1004](https://github.com/citrolabs/ego-lite/issues/1004) | &#91;Bug&#93;: Saved password suggestion popup does not appear on automated click (ego-browser) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#1005](https://github.com/citrolabs/ego-lite/issues/1005) | &#91;Feature&#93;: Close all user-opened tabs when the window X is clicked, while keeping agent Spaces and the app resident | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#1007](https://github.com/citrolabs/ego-lite/issues/1007) | &#91;Bug&#93;: EU Login (European Commission) sign-in loops back to the login page after MFA – EUDAMED opens in Chrome but not in ego lite (Windows) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#1015](https://github.com/citrolabs/ego-lite/issues/1015) | &#91;Bug&#93;: windows download error | Windows 安裝或更新由廠商提供，保留官方下載入口，不重包安裝檔。 |
| [#1019](https://github.com/citrolabs/ego-lite/issues/1019) | docs: Arabic README (README.ar.md) ready on a fork branch | 不引進宣傳、社群或其他語系內容，維持繁中與英文維護文件。 |
| [#1020](https://github.com/citrolabs/ego-lite/issues/1020) | &#91;Bug&#93;&#91;macOS&#93;: Main-thread infinite recursion hang &amp; SIGSEGV crash on WebAuthn tab-modal dialog (ShelfController &lt;-&gt; ActiveBrowserChanged &lt;-&gt; makeAnyDialogKey / authenticator_request_dialog_view) | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#1021](https://github.com/citrolabs/ego-lite/issues/1021) | &#91;Bug&#93;: El CAPTCHA de Discord impide completar el registro en ego lite | 需原生瀏覽器、網站或網路環境配合，不改寫網站驗證或瀏覽器身分。 |
| [#1022](https://github.com/citrolabs/ego-lite/issues/1022) | Skill wording: respect the browser or tab the user has chosen | 已縮短並同步兩份技能描述，尊重指定的瀏覽器、設定檔與分頁。 |
| [#1023](https://github.com/citrolabs/ego-lite/issues/1023) | hCaptcha flags console method stubbing as automation — Epic Games login loops on interactive challenges (console.log/debug replaced with empty functions) | 瀏覽器帳戶、匯入或同步功能由廠商維護，未變更使用者資料。 |
| [#1024](https://github.com/citrolabs/ego-lite/issues/1024) | &#91;Feature&#93;: Mobile version of ego (lite) for iOS / Android | 略過，平台或架構不在目前 Windows x64 驗收範圍。 |
| [#1026](https://github.com/citrolabs/ego-lite/issues/1026) | &#91;Bug&#93;: ego lite 0.6.5.39 (beta, Windows x64) 内存耗尽三连：0xE0000008 OOM 弹窗 + crashpad-handler 崩溃 + 此前 AV/栈溢出（commit exhaustion, system freeze） | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#1029](https://github.com/citrolabs/ego-lite/issues/1029) | &#91;Bug&#93;: Browser main process SIGSEGV crash when calling chrome.developerPrivate.loadDirectory() with CDP-synthesized drag DirectoryEntry | 瀏覽器效能或崩潰回報，需實機版本及程序紀錄，未認定 SDK 可修。 |
| [#1030](https://github.com/citrolabs/ego-lite/issues/1030) | &#91;Bug&#93;&#91;macOS&#93;: Imported Chrome profile shows blue &quot;錯誤&quot; (Error) pill on toolbar profile button with no error details in menu, settings, or sync-internals | 略過 macOS 專屬行為，未引入跨平台變更。 |

## 第 25 組

| 編號 | 上游摘要 | 裁決 |
| --- | --- | --- |
| [#1031](https://github.com/citrolabs/ego-lite/issues/1031) | Omnibox bookmark suggestion flashes then disappears when remote search suggestions load | 屬應用程式視窗、分頁或桌面互動，公開倉庫未提供該介面實作。 |
| [#1033](https://github.com/citrolabs/ego-lite/issues/1033) | macOS arm64 0.6.5.39 fails strict codesign verification on nested components | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#1035](https://github.com/citrolabs/ego-lite/issues/1035) | &#91;Bug&#93;&#91;macOS&#93; White title bar covers horizontal tabs when the pointer reaches the top edge in full screen | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#1036](https://github.com/citrolabs/ego-lite/issues/1036) | &#91;Bug&#93;&#91;Windows&#93;: GPU process crashes (context lost) when refreshing Reddit during background YouTube playback | 與 #69 一併進行 Windows GPU、記憶體及版本對照。瀏覽器核心另行提供。 |
| [#1038](https://github.com/citrolabs/ego-lite/issues/1038) | 每次agent调用都会打开一次欢迎页能取消吗 | 需搭配指定版本 Windows 應用程式及啟動環境重現，未更改原生啟動器。 |
| [#1039](https://github.com/citrolabs/ego-lite/issues/1039) | &#91;Feature&#93;: 支持安装 Microsoft Edge 扩展（Edge 加载项商店 / Edge 专用扩展） | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
| [#1040](https://github.com/citrolabs/ego-lite/issues/1040) | &#91;Bug&#93;: CLUT Option+W fails with “In ego” scope but works with “Global” on macOS | 略過 macOS 專屬行為，未引入跨平台變更。 |
| [#1041](https://github.com/citrolabs/ego-lite/issues/1041) | &#91;Bug&#93;: page.fill() permanently fails on contenteditable elements inside open Shadow DOM (patch ready) | 優先取得編輯元素所屬根節點的選取範圍。 |
| [#1042](https://github.com/citrolabs/ego-lite/issues/1042) | &#91;Bug&#93;: Hardcoded 1,000ms fileChooserGuard disarms native OS file-picker suppression mid-action and prepareFileChooser() leaks an orphaned timer (patch ready) | 動作結束才解除選檔攔截，已釋放或已收到事件時不建立計時器。 |
| [#1043](https://github.com/citrolabs/ego-lite/issues/1043) | &#91;Bug&#93;: waitForSelector({ state: hidden &#124; detached }) falsely succeeds while target is visible when an unrelated same-process iframe fails Page.createIsolatedWorld (patch ready) | 暫時性框架錯誤不算元素消失，繼續輪詢。未變更多框架選取順序。 |
| [#1044](https://github.com/citrolabs/ego-lite/issues/1044) | &#91;Bug&#93;: Stale Target.detachedFromTarget wipes newer live CDP session on same target and ensureSession() returns null / clobbers defaultTargetId with OOPIFs (patch ready) | 舊會話斷線不清除新連線，建立期間重查連線，已知子框架不覆寫預設分頁。 |
| [#1045](https://github.com/citrolabs/ego-lite/issues/1045) | &#91;Bug&#93;: Site plugins parseThirdPartyOrigin()/bundleFromOrigin() allow github: subdir traversal (../) outside cloned repo and omit git clone -- option separator (patch ready) | 現有 main 不含 dev 的網站外掛商店。引進 #757 前必須先檢查來源及子目錄限制。 |
| [#1046](https://github.com/citrolabs/ego-lite/issues/1046) | &#91;Bug&#93;: PageKeyboardController doubles Enter on Windows CRLF, sends uppercase V in paste(), and leaks modifier state on failed down() (patch ready) | 修正 CRLF 重複送出、貼上鍵值及按鍵失敗回復。 |
| [#1048](https://github.com/citrolabs/ego-lite/issues/1048) | &#91;Bug&#93; uBlock Origin Lite cosmetic filtering not working (ads still visible despite block count increasing) | 擴充套件或影音支援取決於瀏覽器隨附元件，不在 SDK 封裝內。 |
