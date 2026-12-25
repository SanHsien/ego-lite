# ego-lite Windows maintenance fork

[繁體中文](README.md) · [Maintenance](FORK.md) · [Roadmap](ROADMAP.md)

This repository maintains the ego-browser tools and agent skills for Windows 11. The browser itself is provided separately by the vendor and its source is not included.

Select Download on the [ego(lite) website](https://lite.ego.app/) to install the Windows browser. You can skip the build steps if you only need the browser.

## Repository contents

- `package/ego-browser/`: tool source and build scripts.
- `skills/ego-browser/`: agent skills and instructions.
- `plugins/ego/`: agent plugin package.
- `tools/`: Windows maintenance checks and upstream tracking.

## Windows development

Install PowerShell 7, Git, GitHub CLI and Node.js 22 or newer. From the repository root:

```powershell
pwsh -NoProfile -File tools/dev_check.ps1
Set-Location package/ego-browser
npm ci
npm run build
```

Build output is in `package/ego-browser/dist/out/`. Connecting requires the separately installed Windows browser to be running.

If Git checks out skill links as text files on Windows, copy the skill from `skills/ego-browser/` to the skill directory used by your agent.

## Daily use with Codex and Claude Code

Start the installed Windows browser. After building, return to the repository root. The router requires the Windows .NET Framework 4 compiler. Put `%USERPROFILE%\.local\bin` before the vendor CLI on your user PATH.

```powershell
pwsh -NoProfile -File tools/test-ego-sdk.ps1
pwsh -NoProfile -File tools/ego-sdk.ps1 Install
(Get-Command ego-browser).Source
ego-browser --fork-status
```

Ask either agent to use ego-browser to open https://example.com, report its title and close only the page it created. The router adds the installed SDK to ordinary `ego-browser nodejs` calls. Explicit `--sdk-path` overrides it. The vendor handles other commands. Absolute vendor paths, MCP and the browser UI bypass the router.

In Claude Code's Git Bash, run `command -v ego-browser` and `ego-browser --fork-status`. Both agents should resolve the router under `.local/bin` and the same `ego-lite-sdk/<SHA256>/index.js`. Run these commands in each agent to check the SDK guard without opening a site.

```bash
ego-browser skill
ego-browser nodejs -e 'try { await cdp(null) } catch (e) { console.log(e.message.includes("A public CDP call cannot access profile") ? "fork guard active" : "guard unavailable") }'
```

Expect `fork guard active`. If the guard is unavailable, check PATH, aliases and absolute paths, then restart the agent. The skill guide alone does not verify SDK selection.

To update, sync trusted main and run `npm ci` and `npm test` in package/ego-browser. From the repository root run `pwsh -NoProfile -File tools/ego-sdk.ps1 Update`. Use `Restore` instead to remove the router from command lookup and retain previous files. The vendor CLI remains at `%USERPROFILE%\.local\share\ego\active_version_dir\ego-browser.exe`. Existing sessions may retain their previous SDK.

## Maintenance and source

- [Upstream synchronization](docs/fork/UPSTREAM.md)
- [Architecture decisions](docs/fork/DECISIONS.md)
- [Attribution and licensing](NOTICE.md)

This repository is derived from [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite). The code is under the [MIT License](LICENSE).
