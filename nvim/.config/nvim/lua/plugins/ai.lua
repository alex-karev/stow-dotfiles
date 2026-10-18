return {
	{
		"olimorris/codecompanion.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		opts = {
			prompt_library = {
				markdown = {
					dirs = {
						vim.fn.getcwd() .. "/.prompts",
					},
				},
			},

			adapters = {
				show_defaults = false,

				http = {
					gemini = function()
						return require("codecompanion.adapters").extend("gemini", {
							env = {
								api_key = vim.env.GEMINI_API_KEY,
							},
						})
					end,

					custom = function()
						return require("codecompanion.adapters").extend("openai_compatible", {
							env = {
								url = vim.env.OPENAI_BASE_URL or "http://localhost:3042",
								api_key = vim.env.OPENAI_API_KEY or "nokey",
								chat_url = "/v1/chat/completions",
							},

							schema = {
								model = {
									default = vim.env.OPENAI_MODEL or "codecompanion",
								},
							},
						})
					end,

					custom_inline = function()
						return require("codecompanion.adapters").extend("openai_compatible", {
							env = {
								url = vim.env.OPENAI_BASE_URL or "http://localhost:3042",
								api_key = vim.env.OPENAI_API_KEY or "nokey",
								chat_url = "/v1/chat/completions",
							},

							schema = {
								model = {
									default = vim.env.OPENAI_MODEL or "codecompanion",
								},
							},
						})
					end,
				},
			},

			display = {
				chat = {
					intro_message = "Hi, what's up? ✌️ Press ? to see options",
				},
			},

			strategies = {
				chat = {
					adapter = "custom",

					roles = {
						llm = function(adapter)
							local model = adapter.schema.model.default

							if type(model) == "function" then
								model = model()
							end

							return "AI (" .. model .. ")"
						end,
					},
				},

				inline = {
					adapter = "custom_inline",
				},

				cmd = {
					adapter = "custom_inline",
				},
			},
		},
	},

	{
		"milanglacier/minuet-ai.nvim",

		opts = {
			provider = "openai_compatible",

			cmp = {
				enable_auto_complete = false,
			},

			blink = {
				enable_auto_complete = false,
			},

			virtualtext = {
				keymap = {
					next = "<A-c>",
					accept = "<A-a>",
					dismiss = "<A-e>",
				},
			},

			provider_options = {
				openai_compatible = {
					api_key = function()
						return vim.env.OPENAI_API_KEY or "nokey"
					end,

					end_point = (vim.env.OPENAI_BASE_URL or "http://localhost:3042") .. "/v1/chat/completions",

					model = vim.env.OPENAI_MODEL or "cmp",

					name = "custom",
					stream = true,
				},
			},
		},
	},
}
