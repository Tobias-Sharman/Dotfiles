return {
	cmd = { "rust-analyzer" },

	filetypes = {
		"rust",
	},

	-- Cargo.lock sits at the workspace root, so prefer it over a member crate's
	-- Cargo.toml to avoid spawning one server per crate.
	root_markers = {
		{ "Cargo.lock", "rust-project.json" },
		"Cargo.toml",
		".git",
	},

	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy",
			},

			procMacro = {
				enable = true,
			},

			inlayHints = {
				bindingModeHints = {
					enable = true,
				},
				closureReturnTypeHints = {
					enable = "with_block",
				},
				lifetimeElisionHints = {
					enable = "skip_trivial",
				},
			},

			hover = {
				memoryLayout = {
					enable = true,
					size = "both",
					alignment = "both",
					offset = "both",
					padding = "both",
				},
			},
		},
	},
}
