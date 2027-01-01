# OmaRPN launcher for Omarchy

**One calculator. Three interfaces. One click.**

Launch [OmaRPN](https://github.com/echothreellc/omarchy-omarpn) from your Omarchy bar. Left-click the stack and return arrow to open your preferred interface. Right-click to choose another.

![OmaRPN calculator beside a sample Omarchy bar and the open launcher. The Launch and Default rows offer Desktop, TUI and CLI, with Desktop selected.](preview.png)

## Choose an interface

| Interface | What opens |
| --- | --- |
| **Desktop** | A graphical scientific calculator with an interactive keypad. |
| **TUI** | A full-screen terminal calculator with searchable history and stack inspection. |
| **CLI** | An interactive command line for calculations, expressions and programming. |

All three use the same high-precision calculator engine. The terminal clients support RPN, algebraic and functional input, complex matrices, unit conversions and programming.

Right-click the icon to open two rows of buttons.

- **Launch** opens an interface once and closes the popup. Your default stays the same.
- **Default** sets the interface for future left-clicks without launching anything. The selected button lights up and the popup stays open. Desktop is the initial default.

The popup follows your Omarchy language setting and supports Danish, English, French, German and Spanish. Other languages fall back to English.

Click outside or right-click the icon again to dismiss the popup. Your preference is stored in `$XDG_CONFIG_HOME/echothreellc.omarpn-launcher.ini`, normally under `~/.config/`.

Each launch requests a new window. Additional desktop windows use temporary sessions. The TUI and CLI share saved sessions, and only one window can use a given session at a time. Choose another session or `--fresh` when prompted.

## Requirements

**[Install OmaRPN separately](https://github.com/echothreellc/omarchy-omarpn#install-on-omarchy).** The launcher follows your bar colors and starts no background process. It uses Omarchy’s native popup controls and `omarchy-launch-tui` to open either terminal client in your configured terminal. Tested on Omarchy 4.6.3 with OmaRPN 0.11.0.

Check that all three clients and the terminal launcher are on your PATH.

```sh
command -v omarpn omarpn-tui omarpn-cli omarchy-launch-tui
```

## Installation

```sh
omarchy plugin add https://github.com/echothreellc/omarchy-omarpn-plugin --enable
```

The plugin ID is `echothreellc.omarpn-launcher`. If you still have the earlier widget from the calculator repository, disable `echothreellc.omarpn` before enabling this one to avoid duplicate buttons.

## Update or remove

```sh
omarchy plugin update echothreellc.omarpn-launcher
```

If the old button still appears or right-click does nothing after updating, run `omarchy restart shell` to clear cached widget code. The bar disappears briefly while the shell restarts.

To remove the button, run the following command. The calculator and its saved session stay in place.

```sh
omarchy plugin remove echothreellc.omarpn-launcher
```

## Development

Run `.github/check-plugin` from a Git checkout with Bash, Git, tar, curl, jq, Node.js 22.14+ and Qt 6 tools. Stage new files before testing. The check copies tracked files under `build/`, verifies pinned Omarchy and Marketplace validators, lints the QML and tests both rows offscreen with a temporary configuration directory. The QtTest substitutes in `tests/qs/` stand in for shell controls. Check the native popup on Omarchy before releasing.

## Releases

Set the launcher version in `manifest.json` and push the change to `main`. After CI passes, tag that commit with `v` followed by the exact version, for example `v1.0.0`. Run `.github/check-tag v1.0.0` locally to check the name before pushing the tag.

The tag push reruns validation and publishes an immutable GitHub release on success. Use a new version for corrections. The desktop app has its own release cycle. Marketplace submission is separate.

[MIT license](LICENSE). This widget originated in the [OmaRPN calculator repository](https://github.com/echothreellc/omarchy-omarpn/tree/acf3ba5a1c3bbf08282a9b507d005e2bb55d2979).
