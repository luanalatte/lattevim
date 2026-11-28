-- order matters
require("lattevim.config.options")
require("lattevim.config.keymaps")
require("lattevim.config.autocmds")
require("lattevim.config.lsp")
require("lattevim.config.sessions")

require("lz.n").load("lattevim.plugins")

require("lattevim.health").loaded = true
