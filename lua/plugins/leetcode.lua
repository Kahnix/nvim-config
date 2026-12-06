return {
	"kawre/leetcode.nvim",
	lazy = false,
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-telescope/telescope.nvim",
	},
	opts = {
		lang = "typescript",
		picker = { provider = "telescope" },
		plugins = { non_standalone = true },
		-- Injected outside the @leet markers so ts_ls knows these types; not submitted
		injector = {
			["typescript"] = {
				before = {
					"class ListNode {",
					"  val: number; next: ListNode | null;",
					"  constructor(val?: number, next?: ListNode | null) {",
					"    this.val = val === undefined ? 0 : val;",
					"    this.next = next === undefined ? null : next;",
					"  }",
					"}",
					"class TreeNode {",
					"  val: number; left: TreeNode | null; right: TreeNode | null;",
					"  constructor(val?: number, left?: TreeNode | null, right?: TreeNode | null) {",
					"    this.val = val === undefined ? 0 : val;",
					"    this.left = left === undefined ? null : left;",
					"    this.right = right === undefined ? null : right;",
					"  }",
					"}",
				},
			},
		},
	},
	keys = {
		{ "<leader>ll", "<cmd>Leet<cr>", desc = "LeetCode dashboard" },
		{ "<leader>lp", "<cmd>Leet list<cr>", desc = "LeetCode problems" },
		{ "<leader>ld", "<cmd>Leet daily<cr>", desc = "LeetCode daily problem" },
		{ "<leader>lr", "<cmd>Leet run<cr>", desc = "LeetCode run tests" },
		{ "<leader>ls", "<cmd>Leet submit<cr>", desc = "LeetCode submit" },
	},
}
