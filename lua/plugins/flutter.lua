-- Run, hot reload, and debug Flutter apps. flutter-tools owns dartls: its
-- ftplugin starts the server, so it cannot be lazy-loaded and dartls must not
-- also be enabled through lspconfig.
return {
	{
		"nvim-flutter/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"mfussenegger/nvim-dap",
		},
		opts = {
			debugger = { enabled = true },
		},
	},
}
