# ego-lite Windows maintenance fork

[繁體中文](README.md) · [Maintenance](FORK.md) · [Roadmap](ROADMAP.md)

This repository maintains the ego-browser tools and agent skills for Windows 11. The browser itself is provided separately by the vendor and its source is not included.

Select Download on the [ego(lite) website](https://lite.ego.app/) to install the Windows browser. You can skip the build steps if you only need the browser.

## Repository contents

- `package/ego-browser/`: tool source and build scripts.
- `skills/ego-browser/`: agent skills and instructions.
- `plugins/ego/`: agent plugin package.
- `tools/`: Windows maintenance checks and upstream tracking.

## First setup

Use a normal Windows account. Skip cloning if you already have this fork. The first two checks verify the vendor CLI and compiler. The last two check the per-user skills for Codex and Claude Code.

```powershell
git clone https://github.com/SanHsien/ego-lite.git
Set-Location ego-lite
# PowerShell 7
Test-Path "$HOME/.local/share/ego/active_version_dir/ego-browser.exe"
Test-Path "$env:windir/Microsoft.NET/Framework64/v4.0.30319/csc.exe"
Test-Path "$HOME/.codex/skills/ego-browser/SKILL.md"
Test-Path "$HOME/.claude/skills/ego-browser/SKILL.md"
```

See the [skill entry point](skills/ego-browser/SKILL.md) and [Windows setup](skills/ego-browser/references/install-windows.md) for missing skills. Preserve vendor-managed links. The router does not install agents or plugins. Edit the user Path in Windows Environment Variables, keep the vendor entry for recovery and restart the agents after changes.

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

## Updates, recovery and safety

Start at the repository root on a clean main tracking this fork. Verify the target commit passed Windows CI and CodeQL. The router test starts Node.js through the vendor CLI.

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

Repeat the agent checks after updating. Vendor updates, pulling changes and building alone do not switch the installed SDK. To return to a known fork commit, build and test in a separate worktree at that commit and run Update without pulling main.

| Symptom | Action |
| --- | --- |
| Wrong command | Check `Get-Command ego-browser -All` or `type -a ego-browser`. Correct PATH and restart the agent. |
| Missing vendor CLI | Repeat the first setup check. Start or repair the official installation. |
| Unrelated file at destination | Identify its owner before changing it. Preserve unknown executables. |
| Checksum mismatch | Run Restore and preserve the affected directory for investigation. After verifying the source, move the suspect directory outside ego-lite-sdk and rebuild. |
| Locked file | Wait for calls to finish, check `pwsh -NoProfile -File tools/ego-sdk.ps1 Status`, then retry. |
| Old SDK after Restore | Start a new session, check command resolution and remove explicit SDK overrides. Restore retains versions and backups. |

Agents may use signed-in sites. Run only trusted Node.js scripts. Confirm sends, deletions and payments. Never include personal data or credentials in reports. Include versions, command resolution, redacted errors and reproduction steps. The CDP guard cannot isolate arbitrary JavaScript. CodeQL covers JavaScript and TypeScript. See the [review](REVIEW.md) for scope.

## Maintenance and source

- [Upstream synchronization](docs/fork/UPSTREAM.md)
- [Architecture decisions](docs/fork/DECISIONS.md)
- [Attribution and licensing](NOTICE.md)

This repository is derived from [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite). The code is under the [MIT License](LICENSE).
