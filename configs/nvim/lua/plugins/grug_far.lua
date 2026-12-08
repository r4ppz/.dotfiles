local function toggle_grug_far(resolve_prefills, goto_input)
  return function()
    require("utils.window").toggle_panel(function()
      local gf = require("grug-far")
      local name = "grug-far-main"

      local inst
      if gf.has_instance(name) then
        inst = gf.get_instance(name)
        if not inst then
          return
        end
        if inst:is_open() then
          inst:hide()
          return
        end
        -- Prefills are for creation only; re-opening preserves typed input.
        inst:open()
      else
        inst = gf.open({
          instanceName = name,
          prefills = resolve_prefills and resolve_prefills() or {},
        })
        if not inst then
          return
        end
      end

      if goto_input then
        inst:when_ready(function()
          inst:goto_input(goto_input)
        end)
      end
    end, "grug-far")
  end
end

return {
  "MagicDuck/grug-far.nvim",
  dev = true,
  opts = {
    centerOnNavigation = false,
    startInInsertMode = false,
    showCompactInputs = false,
    showInputsTopPadding = false,
    showInputsBottomPadding = false,
    showEngineInfo = false,
    helpLine = {
      enabled = false,
    },
    folding = {
      enabled = false,
    },
    windowCreationCommand = "vsplit | vertical resize " .. math.floor(vim.o.columns * 0.4),
    resultLocation = { showNumberLabel = false },
    engines = {
      ripgrep = { placeholders = { enabled = false } },
      astgrep = { placeholders = { enabled = false } },
      ["astgrep-rules"] = { placeholders = { enabled = false } },
    },
    keymaps = {
      applyNext = { n = "<localleader>j" },
      applyPrev = { n = "<localleader>k" },
      openNextLocation = { n = "<c-n>" },
      openPrevLocation = { n = "<c-p>" },
      close = false,
    },
  },
  config = function(_, opts)
    require("grug-far").setup(opts)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "grug-far",
      callback = function(ev)
        local map = vim.keymap.set

        local buf = ev.buf
        vim.bo[buf].buflisted = false

        map("n", "<c-j>", "<c-n>", {
          buffer = buf,
          remap = true,
          desc = "Grug Far: next location",
        })
        map("n", "<c-k>", "<c-p>", {
          buffer = buf,
          remap = true,
          desc = "Grug Far: prev location",
        })
        map("n", "o", "<enter>", {
          buffer = buf,
          remap = true,
          desc = "Grug Far: goto location",
        })
        -- grug-far's `close` deletes the buffer and kills the instance; q only hides.
        map("n", "q", function()
          require("grug-far").hide_instance(buf)
        end, {
          buffer = buf,
          desc = "Grug Far: hide panel (keep instance)",
        })
      end,
    })
  end,
  keys = {
    {
      "@",
      toggle_grug_far(),
      mode = { "v", "n" },
      desc = "Grug Far (global)",
    },
    {
      "<M-r>",
      toggle_grug_far(),
      mode = { "v", "n" },
      desc = "Grug Far (global)",
    },
    {
      "<leader>rr",
      toggle_grug_far(),
      mode = { "v", "n" },
      desc = "Grug Far (global)",
    },
    {
      "<leader>rf",
      toggle_grug_far(function()
        return {
          search = vim.fn.expand("<cword>"),
          paths = vim.fn.expand("%"),
        }
      end, "replacement"),
      mode = { "n", "v" },
      desc = "Grug Far (current file + prefills)",
    },
    {
      "<leader>/",
      toggle_grug_far(function()
        return {
          search = "",
          paths = vim.fn.expand("%"),
        }
      end),
      mode = { "n", "v" },
      desc = "Grug Far (current file)",
    },
    {
      "<leader>rw",
      toggle_grug_far(function()
        return { search = vim.fn.expand("<cword>") }
      end, "replacement"),
      mode = { "n", "v" },
      desc = "Grug Far (global + prefills)",
    },
    {
      "<leader>rc",
      function()
        local gf = require("grug-far")
        if gf.has_instance("grug-far-main") then
          pcall(function()
            gf.get_instance("grug-far-main"):close()
          end)
        end
      end,
      mode = { "n", "v" },
      desc = "Grug Far (destroy instance)",
    },
  },
}
