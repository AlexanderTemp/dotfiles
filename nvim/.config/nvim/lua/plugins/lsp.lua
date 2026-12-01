return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "stylua",
        "prettier",
        "eslint_d",
        "tailwindcss-language-server",
        "vtsls",
        "css-lsp",
        "lua-language-server",
        "shellcheck",
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = {
          source = false,
          format = function(diagnostic)
            local origin = diagnostic.source
            if diagnostic.code then
              origin = (origin and origin .. ": " or "") .. diagnostic.code
            end
            return origin and ("%s (%s)"):format(diagnostic.message, origin) or diagnostic.message
          end,
        },
      },
      inlay_hints = {
        enabled = false,
      },

      servers = {

        vtsls = {
          settings = {
            typescript = {
              inlayHints = {
                parameterNames = {
                  enabled = "literals",
                },
                parameterTypes = {
                  enabled = true,
                },
                variableTypes = {
                  enabled = false,
                },
                propertyDeclarationTypes = {
                  enabled = true,
                },
                functionLikeReturnTypes = {
                  enabled = true,
                },
                enumMemberValues = {
                  enabled = true,
                },
              },
            },
          },
        },

        eslint = {
          settings = {
            workingDirectory = {
              mode = "location",
            },

            validate = "on",

            experimental = {
              useFlatConfig = false,
            },

            codeAction = {
              disableRuleComment = {
                enable = true,
                location = "separateLine",
              },

              showDocumentation = {
                enable = true,
              },
            },
          },

          filetypes = {
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "vue",
          },
        },

        cssls = {},

        tailwindcss = {},

        html = {},

        bashls = {},

        yamlls = {
          settings = {
            yaml = {
              keyOrdering = false,
            },
          },
        },

        lua_ls = {
          settings = {
            Lua = {
              workspace = {
                checkThirdParty = false,
              },

              completion = {
                callSnippet = "Both",
              },

              diagnostics = {
                disable = {
                  "trailing-space",
                },
              },

              hint = {
                enable = true,
              },

              format = {
                enable = false,
              },
            },
          },
        },
      },
    },
  },
}
