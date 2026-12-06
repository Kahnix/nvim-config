return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			go = { "golangcilint" },
			markdown = { "markdownlint" },
		}

		-- Toggle markdownlint (linting and fix-on-save) with <leader>tm or :MarkdownlintToggle.
		vim.g.markdownlint_enabled = true
		local function toggle_markdownlint()
			vim.g.markdownlint_enabled = not vim.g.markdownlint_enabled
			if not vim.g.markdownlint_enabled then
				vim.diagnostic.reset(lint.get_namespace("markdownlint"))
			else
				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == "markdown" then
						vim.api.nvim_buf_call(buf, lint.try_lint)
					end
				end
			end
			vim.notify("markdownlint " .. (vim.g.markdownlint_enabled and "enabled" or "disabled"))
		end
		vim.api.nvim_create_user_command("MarkdownlintToggle", toggle_markdownlint, {})
		vim.keymap.set("n", "<leader>tm", toggle_markdownlint, { desc = "[T]oggle [m]arkdownlint" })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = vim.api.nvim_create_augroup("lint", { clear = true }),
			callback = function(args)
				-- Skip read-only buffers such as LSP hover floats, which are markdown too.
				if not vim.bo[args.buf].modifiable then
					return
				end

				if vim.bo[args.buf].filetype == "markdown" and not vim.g.markdownlint_enabled then
					return
				end

				-- golangci-lint performs package-level analysis, so running it on
				-- every InsertLeave would make normal Go editing unnecessarily slow.
				if vim.bo[args.buf].filetype == "go" and args.event ~= "BufWritePost" then
					return
				end

				lint.try_lint()
			end,
		})
	end,
}
