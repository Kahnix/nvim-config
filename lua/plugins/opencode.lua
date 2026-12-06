-- OpenCode integration: editor-aware prompts via the OpenCode API.
-- `main` targets OpenCode v2; stable releases still target v1.
return {
	"NickvanDyke/opencode.nvim",
	init = function()
		---@type opencode.Opts
		vim.g.opencode_opts = {
			server = {
				-- Start the TUI in a Snacks terminal instead of the default vsplit.
				start = function()
					require("snacks.terminal").open("opencode", {
						win = { position = "right", enter = false },
					})
				end,
			},
		}
	end,
	keys = {
		{
			"<C-a>",
			function()
				require("opencode").ask("@this: ")
			end,
			mode = { "n", "x" },
			desc = "Ask OpenCode…",
		},
		{
			"<C-x>",
			function()
				require("opencode").select()
			end,
			mode = { "n", "x" },
			desc = "Select OpenCode…",
		},
		{
			"go",
			function()
				return require("opencode").operator("@this")
			end,
			mode = { "n", "x" },
			expr = true,
			desc = "Send range to OpenCode",
		},
		{
			"goo",
			function()
				return require("opencode").operator("@this") .. "_"
			end,
			mode = "n",
			expr = true,
			desc = "Send line to OpenCode",
		},
		{
			"<C-.>",
			function()
				require("snacks.terminal").toggle("opencode", {
					win = { position = "right", enter = false },
				})
			end,
			mode = { "n", "t" },
			desc = "Toggle OpenCode",
		},
	},
}
