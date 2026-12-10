-- Built-in Neovim 0.13 directory explorer (dir.lua)

vim.keymap.set("n", "<leader>e", function()
	local buf = vim.api.nvim_get_current_buf()

	-- Close directory buffer if already open
	if vim.bo[buf].filetype == "dir" then
		vim.cmd("bprevious")
		vim.cmd("bdelete #")
		return
	end

	-- Open current working directory
	vim.cmd("edit " .. vim.fn.getcwd())
end, {
	desc = "Toggle Directory Explorer",
})
