# Buena Mac bootstrap

Setting up a new Mac at Buena? Open **Terminal** (⌘-Space → type "Terminal") and run:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/dougburnett/buena-bootstrap/main/go.sh)"
```

It installs [Homebrew](https://brew.sh) and the [GitHub CLI](https://cli.github.com), signs you into GitHub in your browser, then downloads and runs the Buena setup (a private repo — your GitHub account needs access; ask Doug).

Tip: also sign into the **App Store** app first — a couple of apps install through it.

This repo is intentionally public and contains only this generic bootstrap script.
