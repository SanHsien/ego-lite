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

### Codex, Claude Code, Antigravity and Hermes

Ask any Windows desktop agent to use ego-browser to open https://example.com, report the title and close only the page it created. The agent needs a local terminal. All four can use the installed SDK through the same launcher.

- Codex and Claude Code load skills from their user directories or plugins.
- Antigravity reads `~/.gemini/config/skills/ego-browser` and `~/.agents/skills/ego-browser`.
- Native Windows Hermes uses `%LOCALAPPDATA%/hermes/skills/ego-browser` by default. On this computer it links to the shared skill. Other installations may use a different HERMES_HOME.

Run these commands in each agent's local terminal. Use `(Get-Command ego-browser).Source` in PowerShell or `command -v ego-browser` in Git Bash to check the path.

~~~text
ego-browser --fork-status
ego-browser nodejs -e "console.log(typeof ego)"
~~~

The first command should show a file under `.local/bin/ego-lite-sdk/<SHA256>/index.js`, and the second should print `object`. Restart the desktop agent if it cannot find the command, then check PATH. Cloud, remote and WSL sessions cannot directly use this Windows launcher. Built-in browser tools and MCP use their own entry points.

### Desktop manual updates

Run once from the local repo root to create `ego-lite 更新.cmd` on the Windows desktop. PowerShell 7, a signed-in GitHub CLI and the vendor ego lite installation are required. Installation removes the old scheduled task if it belongs to this updater.

~~~powershell
pwsh -NoProfile -File tools/ego-repo-update.ps1 Install
~~~

Double-click the desktop file when you want to update. It checks the latest `main` commit and downloads the SDK for that commit only after Windows CI, CodeQL and the other triggered checks succeed. The upstream-only CI is skipped on this fork. Pending or failed checks, expired artifacts and failed downloads leave the installed SDK in place. No periodic checks run.

When the SDK bytes match the installed version, the updater records the verified commit and leaves the launcher in place. If main or CI changes during download, it asks you to run it again later. Run `Install` once from the updated checkout to refresh an older desktop updater.

~~~powershell
pwsh -NoProfile -File tools/ego-repo-update.ps1 Check
pwsh -NoProfile -File tools/ego-repo-update.ps1 Run
pwsh -NoProfile -File tools/ego-repo-update.ps1 Status
pwsh -NoProfile -File tools/ego-repo-update.ps1 Remove
~~~

Check only reports status. Run checks and updates when ready. Status shows the launcher and last updated commit. Remove moves the desktop file aside and retains the SDK. The log is at `~/.local/share/ego-lite-updater/update.log`. Start a new agent session after updating. If the updater itself changes, sync the repo and run Install again. CI artifacts expire after 90 days; use the manual build procedure if needed.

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
