return {
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--header-insertion=never",
		"--completion-style=detailed",
		"--function-arg-placeholders=0",
		"--fallback-style=none",
	},

	filetypes = {
		"c",
		"cpp",
		"objc",
		"objcpp",
		"cuda",
		"proto",
	},

	root_markers = {
		"compile_commands.json",
		"compile_flags.txt",
		".clangd",
		"Makefile",
		"CMakeLists.txt",
		".git",
	},
}
