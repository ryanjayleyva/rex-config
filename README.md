# Rex Personal Configuration

Personal config for testing, tweaking, and exploring
[Rex beta](https://www.superlogical.com/rex/docs/installation).

Read more: [Will Rex replace my WezTerm and Herdr terminal workflow?](https://rjleyva.com/posts/rex/will-rex-replace-my-wezterm-and-herdr-terminal-workflow/)

![Rex preview](assets/rex-preview.webp)

## Layout

```text
init.lua              # entry point, loads the modules under config/
config/keymaps.lua    # key bindings
config/actions/       # single-agent launchers (Pi, Claude Code, OpenCode)
rex-agent-launcher/   # git submodule: agent picker (popup or pane)
```

## Setup

The agent picker is a git submodule, so clone with `--recurse-submodules`:

```bash
git clone --recurse-submodules git@github.com:ryanjayleyva/rex-config.git
```

If you already cloned without it:

```bash
git submodule update --init
```

Then validate and reload (see [CLI Commands](#cli-commands)).

To update the picker to its latest version:

```bash
git submodule update --remote rex-agent-launcher
```

`rex-config` pins the picker to an exact commit, so commit the new pointer for
other clones to pick it up:

```bash
git add rex-agent-launcher
git commit -m "Update rex-agent-launcher to latest"
```

## iOS Settings

### Interface

- `Toolbar layout` = `Left`
- `Toolbar behavior` = `Hidden`
- **Customize tabs**
    - `Show tab icons` = `0`
- `Pane style` = `Compact`
- `Pane header behavior` = `hidden`
- **Customize panes**
    - `Fill with program colors` = `Off`
    - `Highlight active panes edges` = `Disable`
    - `Fade inactive panes` = `Content`
    - `Fade panes for inactive windows` = `Disable`
    - `Autobalance splits` = `Disable`
    - `Focus follow mouse` = `Disable`
    - `Minimize floating windows` = `Bottom Right`
- `Sidebar text size` = `15pt`
- `Preserve width when resizing sidebar` = `Disable`
- `Show back and forward buttons` = `Disable`
- `Use trackpad gesture` = `Disable`
- `Animation` = `Off`

### Themes

[kasumi.nvim](https://github.com/ryanjayleyva/kasumi.nvim/blob/main/extras/ghostty/kasumi)

Import the kasumi theme into Rex.

## Keybindings

The prefix is `ctrl+a`. Chords are written `ctrl+a>key`.

| Area     | Binding                                    | Action                                    |
| -------- | ------------------------------------------ | ----------------------------------------- |
| Sessions | `s` `]` `[`                                | new, next, previous                       |
| Sessions | `shift+r` `shift+q`                        | rename, close                             |
| Sessions | `cmd+k`                                    | switch (client default)                   |
| Windows  | `shift+n` `shift+x` `f`                    | new, close, toggle fullscreen             |
| Tabs     | `t` `n` `p` `shift+m`                      | new, next, previous, move to new window   |
| Panes    | `shift+\` (`\|`) `-`                       | split right, split down                   |
| Panes    | `ctrl+a` `ctrl+a`                          | send a literal `ctrl+a` to the pane       |
| Panes    | `ctrl+a>x`                                 | close the focused pane                    |
| Panes    | `ctrl+a>h` `ctrl+a>j` `ctrl+a>k` `ctrl+a>l`| focus left, down, up, right               |
| Resize   | `ctrl+a>r`, then `h` `j` `k` `l`, `ctrl+q` | enter resize mode, resize, exit mode      |
| Agents   | `ctrl+a>shift+p` `shift+c` `shift+o`       | launch Pi, Claude Code, OpenCode          |
| Agents   | `ctrl+a>shift+y` `ctrl+a>shift+u`          | agent picker as a popup, in a right pane  |

`ctrl+q` leaves only the current key mode, while `esc` leaves every mode.

The default client bindings `cmd+t`, `cmd+w`, `cmd+d`, `shift+cmd+d`, and
`cmd+n` are unbound. `cmd+k` is kept as the session switcher.

## CLI Commands

Validate the configuration with the CLI

```bash
rex config check
```

Reload the configuration with the CLI

```bash
rex config reload
```

Thank you to Superlogical for the
[Rex](https://www.superlogical.com/rex/docs/installation) beta access.
