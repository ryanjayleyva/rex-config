require("config.keymaps")
require("config.actions.pi-launcher")
require("config.actions.claude-code-launcher")
require("config.actions.opencode-launcher")
require("rex-agent-launcher").setup({
	popup_key = "ctrl+a>shift+u",
	pane_key = "ctrl+a>shift+y",
	sessions_key = "ctrl+a>shift+b",
})
