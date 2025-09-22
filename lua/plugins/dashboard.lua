return {
	"nvimdev/dashboard-nvim",
	event = "VimEnter",
	config = function()
		require("dashboard").setup({
			theme = "doom",
			config = {
				header = {
					"",
					"████     ██                  ██      ██ ██            ",
					"░██░██   ░██                 ░██     ░██░░             ",
					"░██░░██  ░██  █████   ██████ ░██     ░██ ██ ██████████ ",
					"░██ ░░██ ░██ ██░░░██ ██░░░░██░░██    ██ ░██░░██░░██░░██",
					"░██  ░░██░██░███████░██   ░██ ░░██  ██  ░██ ░██ ░██ ░██",
					"░██   ░░████░██░░░░ ░██   ░██  ░░████   ░██ ░██ ░██ ░██",
					"░██    ░░███░░██████░░██████    ░░██    ░██ ███ ░██ ░██",
					"░░      ░░░  ░░░░░░  ░░░░░░      ░░     ░░ ░░░  ░░  ░░ ",
					"",
					"",
					"",
					"",
					"",
				}, --your header
				center = {
					{
						icon = " ",
						icon_hl = "Title",
						desc = "Find File           ",
						desc_hl = "String",
						key = "p",
						keymap = "Ctrl +",
						key_hl = "Number",
						key_format = " %s", -- remove default surrounding `[]`
						action = "lua print(2)",
					},
					{
						icon = "󰈞 ",
						desc = "Live Grep",
						key = "g",
						keymap = "Ctrl +",
						key_format = " %s", -- remove default surrounding `[]`
						action = "lua print(3)",
					},
					{
						icon = " ",
						desc = "Left Bar",
						desc_hl = "String",
						key = "b",
						keymap = "Ctrl +",
						key_hl = "Number",
						key_format = " %s", -- remove default surrounding `[]`
						action = "lua print(2)",
					},
					{
						icon = " ",
						desc = "GO to",
						key = "g + d",
						keymap = "Ctrl +",
						key_format = " %s", -- remove default surrounding `[]`
						action = "lua print(3)",
					},
				},
				footer = {
					"",
					"H3r3 w3 G0 :)"
				}, --your footer
			},
		})
	end,
	dependencies = { { "nvim-tree/nvim-web-devicons" } },
}
