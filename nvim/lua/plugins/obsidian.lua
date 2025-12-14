return {
  -- =========================================================================
  -- 1. VISUAL RENDERING (Obsidian Look)
  -- =========================================================================
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      file_types = { "markdown", "Avante" },
      -- Code block visualization
      code = {
        sign = false,
        width = "block",
        right_pad = 1,
      },
      -- Heading icons instead of # symbols
      heading = {
        sign = false,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " }, -- Fancy icons for H1-H6
      },
      checkbox = {
        enabled = true,
      },
      -- IMAGE RENDERING CONFIGURATION
      -- Note: This depends heavily on your terminal emulator's capabilities.
      images = {
        enabled = true,
        -- How to align the image inside the buffer
        align = "center",
        -- Add a padding around the image
        padding = { top = 1, bottom = 1 },
      },
    },
    ft = { "markdown", "norg", "rmd", "org" },
    config = function(_, opts)
      require("render-markdown").setup(opts)
      -- Extra settings for "Conceal" (Hiding markdown symbols like ** or [])
      vim.cmd([[
            set conceallevel=2
        ]])
    end,
  },

  -- =========================================================================
  -- 2. OBSIDIAN FUNCTIONALITY (Vault, Links, Templates)
  -- =========================================================================
  {
    "epwalsh/obsidian.nvim",
    version = "*", -- Use the latest stable version
    lazy = true,
    -- Loaded only when opening a Markdown file
    ft = "markdown",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      workspaces = {
        {
          name = "MainVault",
          -- IMPORTANT: Adjust the path to your real Windows Vault!
          -- Example: "~/Documents/Obsidian Vault" or "C:/Users/YOURUSER/Documents/MyVault"
          path = "~/Documents/Obsidian Vault",
        },
      },

      -- Settings for opening [[WikiLinks]]
      mappings = {
        -- 'gd' (Go to Definition) will follow the link to the note under cursor
        ["gd"] = {
          action = function()
            return require("obsidian").util.gf_passthrough()
          end,
          opts = { noremap = false, expr = true, buffer = true },
        },
        -- Toggle checkbox state with <leader>ch
        ["<leader>ch"] = {
          action = function()
            return require("obsidian").util.toggle_checkbox()
          end,
          opts = { buffer = true },
        },
      },

      -- UI tweaks for links and checkboxes within the obsidian plugin itself
      ui = {
        enable = true,
        update_debounce = 200,
        checkboxes = {
          -- Overrides standard checkbox definitions for better icons
          [" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
          ["x"] = { char = "", hl_group = "ObsidianDone" },
        },
      },
    },
  },
}
