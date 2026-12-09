-- Bit Vim - LSP Configuration --

local inlay_hints = {
	enabled = true,
	exclude = {
		help = true,
		markdown = true,
	},
}

-- Diagnostics
vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰌵 ",
		},
	},

	virtual_text = {
		source = "if_many",
		spacing = 2,
	},

	underline = true,
	update_in_insert = false,
	severity_sort = { reverse = true },

	float = {
		border = "rounded",
		source = "if_many",
		header = "Diagnostics",
	},
})

-- LSP attachment
local function on_attach(event)
	local client = vim.lsp.get_client_by_id(event.data.client_id)

	if not client then
		return
	end

	local bufnr = event.buf

	-- Capability-aware, buffer-local mappings.
	local function map(method, mode, lhs, rhs, desc)
		if client:supports_method(method, bufnr) then
			vim.keymap.set(mode, lhs, rhs, {
				buffer = bufnr,
				desc = "LSP: " .. desc,
			})
		end
	end

	-- Navigation
	map("textDocument/definition", "n", "gd", vim.lsp.buf.definition, "Go to definition")

	map("textDocument/declaration", "n", "gD", vim.lsp.buf.declaration, "Go to declaration")

	map("textDocument/typeDefinition", "n", "gT", vim.lsp.buf.type_definition, "Go to type definition")

	map("textDocument/implementation", "n", "gI", vim.lsp.buf.implementation, "Go to implementation")

	map("textDocument/references", "n", "<leader>lr", function()
		vim.lsp.buf.references({ include_declaration = false })
	end, "Find references")

	map("workspace/symbol", "n", "<leader>ls", vim.lsp.buf.workspace_symbol, "Workspace symbols")

	-- Actions
	map("textDocument/codeAction", { "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")

	map("textDocument/rename", "n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")

	map("textDocument/signatureHelp", "n", "<leader>ch", vim.lsp.buf.signature_help, "Signature help")

	-- Diagnostics
	vim.keymap.set("n", "<leader>ld", function()
		vim.diagnostic.open_float({
			bufnr = bufnr,
			scope = "line",
			focusable = true,
		})
	end, {
		buffer = bufnr,
		desc = "LSP: Show diagnostic",
	})

	-- Inlay hints
	if
		inlay_hints.enabled
		and not inlay_hints.exclude[vim.bo[bufnr].filetype]
		and client:supports_method("textDocument/inlayHint", bufnr)
	then
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })

		vim.keymap.set("n", "<leader>th", function()
			local enabled = vim.lsp.inlay_hint.is_enabled({
				bufnr = bufnr,
			})

			vim.lsp.inlay_hint.enable(not enabled, {
				bufnr = bufnr,
			})
		end, {
			buffer = bufnr,
			desc = "LSP: Toggle inlay hints",
		})
	end
end

-- Register LSP attachment behavior.
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("BitVimLsp", {
		clear = true,
	}),
	callback = on_attach,
})
