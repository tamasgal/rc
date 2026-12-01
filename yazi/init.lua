require("bunny"):setup({
  hops = {
    { key = "/",          path = "/",                                    },
    { key = "t",          path = "~/tmp",                                },
    { key = "~",          path = "~",               desc = "Home"         },
    { key = "d",          path = "~/Desktop",       desc = "Desktop"      },
    { key = "D",          path = "~/Documents",     desc = "Documents"    },
    { key = "c",          path = "~/Library/Mobile Documents/com~apple~CloudDocs", desc = "iCloud" },
    { key = "n",          path = "~/NextCloud",     desc = "NextCloud"       },
    { key = "p",          path = "~/NextCloud/PhD", desc = "PhD"         },
    { key = "P",          path = "~/Dev", desc = "Dev Projects"          },
    { key = { "l", "s" }, path = "~/.local/share",  desc = "Local share"  },
    { key = { "l", "b" }, path = "~/.local/bin",    desc = "Local bin"    },
    { key = { "l", "t" }, path = "~/.local/state",  desc = "Local state"  },
    -- key and path attributes are required, desc is optional
  },
  desc_strategy = "path", -- If desc isn't present, use "path" or "filename", default is "path"
  ephemeral = true, -- Enable ephemeral hops, default is true
  tabs = true, -- Enable tab hops, default is true
  notify = false, -- Notify after hopping, default is false
  fuzzy_cmd = "fzf", -- Fuzzy searching command, default is "fzf"
})
