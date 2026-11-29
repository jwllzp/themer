if vim.g.loaded_themer then
	return
end
vim.g.loaded_themer = true

vim.api.nvim_create_user_command("ThemerCompile", function()
	require("themer").compile()
	if vim.g.colors_name == "themer" then
		require("themer").load()
	end
	vim.notify("themer: compiled")
end, { desc = "Rebuild the themer highlight cache" })

vim.api.nvim_create_user_command("ThemerClearCache", function()
	vim.fn.delete(require("themer.utils").cache_dir, "rf")
	vim.notify("themer: cache cleared")
end, { desc = "Delete the themer highlight cache" })

vim.api.nvim_create_user_command("ThemerRestart", function()
	vim.fn.delete(require("themer.utils").cache_dir, "rf")
	require("themer").compile()
	if vim.fn.exists(":restart") == 2 then
		vim.cmd("restart")
	else
		-- No :restart before Neovim 0.12: reapply the scheme in place instead.
		if vim.g.colors_name == "themer" then
			require("themer").load()
		end
		vim.notify("themer: cache rebuilt (:restart needs Neovim 0.12+)", vim.log.levels.WARN)
	end
end, { desc = "Clear the themer cache, recompile it and restart Neovim" })
