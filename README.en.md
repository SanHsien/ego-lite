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

## Maintenance and source

- [Upstream synchronization](docs/fork/UPSTREAM.md)
- [Architecture decisions](docs/fork/DECISIONS.md)
- [Attribution and licensing](NOTICE.md)

This repository is derived from [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite). The code is under the [MIT License](LICENSE).
