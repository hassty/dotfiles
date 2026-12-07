return {
	filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "hpp" },
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--header-insertion=never",
		"--completion-style=detailed",
		"--function-arg-placeholders=0",
		"--fallback-style=llvm",
	},
}
