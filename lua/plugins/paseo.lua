-- paseo.nvim: drive Paseo agents from Neovim (every agent a buffer, real splits, a rail
-- of workspaces/agents with nvim-tree keys). Talks to the running Paseo daemon through a
-- bun sidecar on @getpaseo/client, installed into the plugin's sidecar/ on first use.
-- :checkhealth paseo   :help paseo
--
-- Keys live under <leader>a next to CopilotChat (which only uses aa/ap/aq/ax).
-- Inside Paseo's own buffers: <C-b> rail, <C-p> settings/changes/usage panel,
-- <C-n> new session, g? on the rail for everything else.
return {
  "milindmadhukar/paseo.nvim",
  event = "VeryLazy",
  opts = {},
  keys = {
    -- normal mode only: mapping <C-\> in terminal mode would break <C-\><C-n>
    { "<C-\\>", "<Plug>(paseo-native)", desc = "Paseo: toggle" },
    { "<leader>ao", "<Plug>(paseo-native)", desc = "Paseo: toggle" },
    { "<leader>ab", "<Plug>(paseo-sidebar)", desc = "Paseo: chat beside code" },
    { "<leader>an", "<cmd>Paseo new<cr>", desc = "Paseo: new agent" },
    { "<leader>aw", "<cmd>Paseo workspaces<cr>", desc = "Paseo: workspaces (project)" },
    { "<leader>aW", "<cmd>Paseo workspaces all<cr>", desc = "Paseo: workspaces (all)" },
    { "<leader>af", "<cmd>Paseo search<cr>", desc = "Paseo: search (project)" },
    { "<leader>aF", "<cmd>Paseo search all<cr>", desc = "Paseo: search (all)" },
    { "<leader>ak", "<cmd>Paseo ask<cr>", desc = "Paseo: ask about hunk" },
    { "<leader>ak", "<cmd>Paseo ask visual<cr>", mode = "v", desc = "Paseo: ask about selection" },
    { "<leader>ae", "<cmd>Paseo explain<cr>", desc = "Paseo: explain hunk" },
    { "<leader>as", "<cmd>Paseo settings<cr>", desc = "Paseo: agent settings" },
  },
}
