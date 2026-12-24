---
name: ego-browser
description: Use ego-browser for website navigation, form filling, screenshots, page data extraction and web app testing in ego lite. Respect the user's choice of browser, profile and tab. If the requested tab belongs to another browser, use that browser instead.
metadata:
  version: "2.3.0"
  date: "2026-10-16"
  bootstrap: "true"
---

# ego-browser

Before any browser task, run:

```bash
ego-browser skill
```

and follow its output. It prints the usage guide that matches the installed
ego lite version. Run it again after `ego-browser upgrade`, after the
conversation is summarized or compacted, or when any output says to.

Check for the final marker `[ego-browser:skill] end of guide` and for
omission notices or gaps in the middle. If any part is missing, save the
guide to a temporary file and read it in smaller sections.

## References

- [Install or upgrade ego lite](references/install.md) — read when
  `ego-browser` is not found, or `skill` is an unknown command. It links to
  the steps for your operating system:
  [macOS](references/install-macos.md) or
  [Windows](references/install-windows.md).
- [Clearing cookies, cache, and storage](references/clearing-state.md) — read
  before clearing any cookie, cache, or storage; some clears reach the whole
  browser profile.
