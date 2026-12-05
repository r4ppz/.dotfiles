return {
  "andymass/vim-matchup",
  event = "VeryLazy",
  config = function()
    vim.g.matchup_matchparen_offscreen = {}
    vim.g.matchup_matchparen_deferred = 1
    vim.g.matchup_delim_noskips = 1
    vim.g.matchup_treesitter_disable_virtual_text = true
    vim.g.matchup_treesitter_enable = 1

    vim.keymap.set({ "n", "x", "o" }, { "~", "M", "%" }, "<Plug>(matchup-%)", {
      desc = "Jump to matching pair",
    })
  end,
}
