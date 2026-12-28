-- NUMBERS
vim.opt.number = true
vim.opt.relativenumber = true

-- INDENTATION
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.expandtab = true

-- STATUSLINE
vim.opt.showmode = false -- Hides default "-- INSERT --" below the bar

local function custom_statusline()
    local modes = {
        n      = "NORMAL",
        no     = "N-PENDING",
        v      = "VISUAL",
        V      = "V-LINE",
        ["\22"] = "V-BLOCK",
        s      = "SELECT",
        S      = "S-LINE",
        ["\19"] = "S-BLOCK",
        i      = "INSERT",
        ic     = "INSERT",
        R      = "REPLACE",
        Rv     = "V-REPLACE",
        c      = "COMMAND",
        cv     = "EX",
        ce     = "EX",
        r      = "PROMPT",
        rm     = "MORE",
        ["r?"] = "CONFIRM",
        ["!"]  = "SHELL",
        t      = "TERMINAL",
    }

    local current_mode = vim.api.nvim_get_mode().mode
    local label = modes[current_mode] or current_mode

    return table.concat({
        "%#ModeMsg# " .. label .. " %#StatusLine#", -- Left: Kanagawa gold mode text
        "%=",                                        -- Center spacer
        "%f %m%r",                                   -- Center: Filename, modified, readonly
        "%=",                                        -- Right spacer
        "%l:%c  %p%% ",                              -- Right: Line:Col and Percentage
    })
end

_G.custom_statusline = custom_statusline
vim.opt.statusline = "%!v:lua.custom_statusline()"

-- SEARCH
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true

-- UI
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.colorcolumn = "90"
vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#1c1b19" })
vim.opt.scrolloff = 8

-- CLIPBOARD
vim.opt.clipboard:append("unnamedplus")
vim.opt.backspace = "indent,eol,start"

-- SPLITS
vim.opt.splitbelow = true
vim.opt.splitright = true

-- WORDS
vim.opt.iskeyword:append("-")

-- FILES
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
vim.opt.undofile = true

vim.fn.mkdir(vim.fn.expand("~/.vim/undodir"), "p")

-- PERFORMANCE
vim.opt.updatetime = 50
