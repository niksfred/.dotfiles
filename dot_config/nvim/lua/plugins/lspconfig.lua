return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          cmd = {
            vim.fn.expand("~/.nvm/versions/node/v22.16.0/bin/node"),
            vim.fn.expand("~/.local/share/nvim/mason/packages/vtsls/node_modules/@vtsls/language-server/dist/main.js"),
            "--stdio",
          },
        },

        vue_ls = {
          cmd = {
            vim.fn.expand("~/.nvm/versions/node/v22.16.0/bin/node"),
            vim.fn.expand(
              "~/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/language-server/bin/vue-language-server.js"
            ),
            "--stdio",
          },
          filetypes = { "vue" },
        },
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.g.node_host_prog = vim.fn.expand("~/.nvm/versions/node/v22.16.0/bin/neovim-node-host")
    end,
  },
}
