return {
	{
		"saghen/blink.cmp",

		version = "^1",
		event = "InsertEnter",

		dependencies = {
			"onsails/lspkind.nvim",
			"echasnovski/mini.icons",
			"xzbdmw/colorful-menu.nvim",
		},

		opts = {
			-- Appearance.
			appearance = {
				use_nvim_cmp_as_default = false,
				nerd_font_variant = "mono",
			},

			-- Completion behavior.
			completion = {
				accept = {
					auto_brackets = {
						enabled = true,
					},
				},

				keyword = {
					range = "prefix",
				},

				list = {
					selection = {
						preselect = false,
						auto_insert = true,
					},
				},

				-- Completion menu.
				menu = {
					border = "rounded",
					max_height = 10,

					draw = {
						padding = { 1, 1 },
						gap = 1,
						cursorline_priority = 0,

						treesitter = {
							"lsp",
						},

						columns = {
							{ "label", gap = 1 },
							{ "kind_icon" },
							{ "kind" },
						},

						components = {
							-- Completion icons.
							kind_icon = {
								text = function(ctx)
									local icon = require("lspkind").symbol_map[ctx.kind]

									return (icon or ctx.kind_icon or "") .. (ctx.icon_gap or "")
								end,

								highlight = function(ctx)
									return ctx.kind_hl
								end,
							},

							-- Completion kind.
							kind = {
								highlight = function(ctx)
									local _, highlight = require("mini.icons").get("lsp", ctx.kind)

									return highlight or ctx.kind_hl
								end,
							},

							-- Colorful completion labels (with fuzzy-match highlighting).
							label = {
								width = {
									fill = true,
									max = 60,
								},

								text = function(ctx)
									local highlights_info = require("colorful-menu").blink_highlights(ctx)

									if highlights_info ~= nil then
										return highlights_info.label
									end

									return ctx.label
								end,

								highlight = function(ctx)
									local highlights = {}
									local highlights_info = require("colorful-menu").blink_highlights(ctx)

									if highlights_info ~= nil then
										highlights = highlights_info.highlights
									end

									for _, idx in ipairs(ctx.label_matched_indices) do
										table.insert(highlights, { idx, idx + 1, group = "BlinkCmpLabelMatch" })
									end

									return highlights
								end,
							},
						},
					},
				},

				-- Documentation window.
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					treesitter_highlighting = true,

					window = {
						border = "rounded",
					},
				},

				-- Inline completion preview.
				ghost_text = {
					enabled = true,
				},
			},

			-- Completion sources.
			sources = {
				default = {
					"lsp",
					"path",
					"buffer",
				},
			},

			-- Command-line completion.
			cmdline = {
				enabled = false,
			},

			-- Signature help.
			signature = {
				enabled = true,

				window = {
					border = "rounded",
				},
			},

			-- Keymaps.
			keymap = {
				preset = "none",

				["<C-n>"] = {
					"select_next",
					"fallback",
				},

				["<C-p>"] = {
					"select_prev",
					"fallback",
				},

				["<C-d>"] = {
					"scroll_documentation_down",
					"fallback",
				},

				["<C-u>"] = {
					"scroll_documentation_up",
					"fallback",
				},

				["<C-k>"] = {
					"show_signature",
					"hide_signature",
					"fallback",
				},

				["<C-Space>"] = {
					"show",
					"show_documentation",
					"hide_documentation",
				},

				["<C-e>"] = {
					"cancel",
					"fallback",
				},

				["<C-y>"] = {
					"select_and_accept",
					"fallback",
				},

				["<Tab>"] = {
					function(cmp)
						if cmp.is_visible() then
							local items = cmp.get_items()

							if #items == 1 then
								return cmp.select_and_accept()
							end

							return cmp.select_next()
						end
					end,

					"fallback",
				},

				["<S-Tab>"] = {
					function(cmp)
						if cmp.is_visible() then
							return cmp.select_prev()
						end
					end,

					"fallback",
				},

				["<CR>"] = {
					function(cmp)
						if cmp.is_visible() and cmp.get_selected_item() then
							return cmp.accept()
						end
					end,

					"fallback",
				},
			},
		},
	},
}
