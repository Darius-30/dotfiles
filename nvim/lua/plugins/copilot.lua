return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        auto_trigger = true, -- Îți dă sugestii automat, nu trebuie să apeși nimic
        keymap = {
          accept = "<Tab>", -- Apeși Tab ca să accepți codul
        },
      },
      panel = { enabled = false },
    })
  end,
}
