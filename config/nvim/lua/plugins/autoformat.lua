vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	notify_on_error = false,
	formatters_by_ft = {
		javascript = { "biome", "prettierd", "prettier", stop_after_first = true },
		javascriptreact = { "biome", "prettierd", stop_after_first = true },
		typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
		typescriptreact = { "prettierd", "prettier", stop_after_first = true },
		css = { "prettier", "stylelint" },
		scss = { "prettierd", "stylelint" },
		json = { "biome", "prettierd", "prettier", stop_after_first = true },
		vue = { "biome", "prettierd", "prettier", stop_after_first = true },
		html = { "biome", "prettierd", "prettier", stop_after_first = true },
		cpp = { "clang_format" },
		c = { "clang_format" },
		lua = { "stylua" },
		zig = { "zigfmt" },
		markdown = { "prettier" },
		go = { "goimports", "gofumpt" },
		java = { "google-java-format", "spotless_gradle", "spotless_maven", stop_after_first = true },
		php = { "php_cs_fixer" },
		qml = { "qmlformat" },
	},
	format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
})

vim.keymap.set("", "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "[F]ormat buffer" })
