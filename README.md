# Rex Personal Configuration

> [!NOTE]
> This repository is archived. The agent launcher now lives in
> [rex-agent-launcher](https://github.com/ryanjayleyva/rex-agent-launcher).

Personal config for testing, tweaking, and exploring
[Rex beta](https://www.superlogical.com/rex/docs/installation).

Read more: [Will Rex replace my WezTerm and Herdr terminal workflow?](https://rjleyva.com/posts/rex/will-rex-replace-my-wezterm-and-herdr-terminal-workflow/)

![Rex preview](assets/rex-config-overview.png)

## Interface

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

The prefix is `ctrl+b` (tmux-style). Chords are written `ctrl+b>key`. The agent
launchers live under a separate `ctrl+a` prefix.

| Area     | Binding                                  | Action                                      |
| -------- | ---------------------------------------- | ------------------------------------------- |
| Sessions | `ctrl+b>shift+;` (`:`)                   | new                                         |
| Sessions | `ctrl+b>s`                               | switch                                      |
| Sessions | `ctrl+b>n` `ctrl+b>p`                    | next, previous                              |
| Sessions | `ctrl+b>shift+4` (`$`) `ctrl+b>d`        | rename, close                               |
| Windows  | `ctrl+b>shift+n` `shift+x` `f`           | new, close, toggle fullscreen               |
| Tabs     | `ctrl+b>c` `ctrl+b>shift+m`              | new, move to new window                     |
| Panes    | `ctrl+b>shift+5` (`%`) `shift+'` (`"`)   | split right, split down                     |
| Panes    | `ctrl+b>h` `j` `k` `l`                   | focus left, down, up, right                 |
| Panes    | `ctrl+b>x` `ctrl+b>z`                    | close, toggle zoom                          |
| Panes    | `ctrl+b>ctrl+b`                          | send a literal `ctrl+b` to the pane         |
| Resize   | `ctrl+b>r`, then `h` `j` `k` `l`         | enter resize mode, resize                   |
| Agents   | `ctrl+a>shift+u`                         | agent picker as a popup                     |
| Agents   | `ctrl+a>shift+y`                         | agent picker in a right pane                |
| Agents   | `ctrl+a>shift+b`                         | agent session browser                       |

Thank you to Superlogical for the
[Rex](https://www.superlogical.com/rex/docs/installation) beta access.
