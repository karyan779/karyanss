# karyanss — Clean Distribution

This repository is a clean distribution that does **not** include or install the proprietary Channel404 Manager binary. It has no embedded serial key, external license-validation call, license bypass, or replacement of an existing `/usr/local/bin/menu`.

## Installation

Run as root:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/karyan779/karyanss/main/install.sh)
```

The installer creates only:

- `/usr/local/bin/karyanss`
- `/usr/local/lib/karyanss/README.txt`

Check the installation with:

```bash
karyanss info
karyanss status
```

## Intentionally excluded

The following proprietary components are intentionally not included:

- Channel404 Manager binaries
- Channel404 release downloads
- Serial-key prompts and license API calls
- `/usr/local/bin/menu` replacement
- Bundled UDP binaries from the upstream repository

This repository is an installer shell only; it does not claim to reproduce the upstream Channel404 Manager features. A feature-complete replacement requires an independently licensed or newly written implementation.
