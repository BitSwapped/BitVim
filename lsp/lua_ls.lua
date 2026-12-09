return {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},

			diagnostics = {
				globals = {
					"vim",
				},
			},

			workspace = {
				checkThirdParty = false,

				library = {
					vim.env.VIMRUNTIME,
					"${3rd}/luv/library",
					vim.fn.stdpath("config"),
				},
			},

			completion = {
				callSnippet = "Replace",
			},

			hint = {
				enable = true,
				setType = true,
				paramName = "All",
				paramType = true,
				arrayReturnType = true,
				await = true,
				returnType = true,
			},

			telemetry = {
				enable = false,
			},
		},
	},
}
