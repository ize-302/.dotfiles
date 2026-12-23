-- snacks.nvim (loaded in snacks.lua) sets vim.notify via its notifier module
vim.keymap.set("n", "<leader>un", function()
	if _G.Snacks then
		Snacks.notifier.hide()
	end
end, { desc = "Dismiss All Notifications" })
