-- Renders markdown in-buffer: headings, code blocks, tables, callouts.
-- LSP hover floats are markdown buffers too, so `K` docs get the same treatment
-- (the built-in `buftype = nofile` override tunes padding/signs for floats),
-- and blink.cmp's documentation popup is wired in via its filetype override.
-- obsidian.nvim detects this plugin and hands its UI over to it.
return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "blink-cmp-documentation" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	init = function()
		-- Parse blink.cmp's documentation float with the markdown treesitter parser.
		vim.treesitter.language.register("markdown", "blink-cmp-documentation")
	end,
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {
		heading = { sign = false, width = "block", left_pad = 1, right_pad = 1 },
		code = { sign = false, width = "block", left_pad = 1, right_pad = 1 },
		overrides = {
			filetype = {
				-- Completion doc floats are tightly sized by blink.cmp's raw line lengths:
				-- avoid extra left/right pad that would force wrapping, hide code fences so
				-- the top signature reads as a compact card, and align headings inline.
				["blink-cmp-documentation"] = {
					heading = { position = "inline", width = "full", left_pad = 0, right_pad = 0 },
					code = { width = "full", language = false, border = "hide", left_pad = 0, right_pad = 0 },
					win_options = { concealcursor = { rendered = "nvic" } },
				},
			},
		},
		on = {
			render = function(ctx)
				if vim.bo[ctx.buf].filetype ~= "blink-cmp-documentation" then
					return
				end
				-- Hiding fence lines shrinks the rendered height; re-snap blink's float once per update.
				local tick = vim.api.nvim_buf_get_changedtick(ctx.buf)
				if vim.b[ctx.buf].blink_rm_resized_tick == tick then
					return
				end
				vim.b[ctx.buf].blink_rm_resized_tick = tick
				local ok, docs = pcall(require, "blink.cmp.completion.windows.documentation")
				if ok and docs.win:is_open() and docs.win:get_buf() == ctx.buf then
					docs.update_position()
				end
			end,
		},
	},
}
