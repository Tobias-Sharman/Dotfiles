return {
	cmd = { "asm-lsp" },

	filetypes = {
		"asm",
		"nasm",
		"vmasm",
	},

	root_markers = {
		".asm-lsp.toml",
		"compile_commands.json",
		"compile_flags.txt",
		".git",
	},
}
