# OmaRPN launcher for Omarchy

Click the stack and return arrow in your bar to open [OmaRPN](https://github.com/echothreellc/omarchy-omarpn), a scientific RPN calculator by Echo Three, LLC. The widget follows the bar foreground color and starts no background process.

![The OmaRPN button highlighted in a sample bar beside the calculator](preview.png)

## Requirements

Use Omarchy 4.5 or 4.6 with its Qt Quick shell. [Install the desktop calculator](https://github.com/echothreellc/omarchy-omarpn#install-on-omarchy) separately. Run `command -v omarpn` to check that the executable is on your PATH. The widget only runs `omarpn` when activated.

## Installation

```sh
omarchy plugin add https://github.com/echothreellc/omarchy-omarpn-plugin --enable
```

The plugin ID is `echothreellc.omarpn-launcher`. If you still have the earlier widget from the calculator repository, disable `echothreellc.omarpn` before enabling this one to avoid duplicate buttons.

## Update or remove

```sh
omarchy plugin update echothreellc.omarpn-launcher
```

To remove the button, run the following command. The calculator and its saved session stay in place.

```sh
omarchy plugin remove echothreellc.omarpn-launcher
```

## Development

Run `.github/check-plugin` from a Git checkout with Bash, Git, tar, curl, jq, Node.js 22.14+ and Qt 6 tools. Stage new files before testing. The check copies tracked files under `build/`, verifies pinned Omarchy and Marketplace validators, lints the QML and tests the launch command offscreen.

## Releases

Set the launcher version in `manifest.json` and push the change to `main`. After CI passes, tag that commit with `v` followed by the exact version, for example `v1.0.0`. Run `.github/check-tag v1.0.0` locally to check the name before pushing the tag.

The tag push reruns validation and publishes an immutable GitHub release on success. Use a new version for corrections. The desktop app has its own release cycle. Marketplace submission is separate.

[MIT license](LICENSE). This widget originated in the [OmaRPN calculator repository](https://github.com/echothreellc/omarchy-omarpn/tree/acf3ba5a1c3bbf08282a9b507d005e2bb55d2979).
