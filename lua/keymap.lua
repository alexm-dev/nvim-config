vim.g.mapleader = " "
vim.g.maplocalleader = ","

local picker = Snacks.picker

local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

-- Save and Quit
map("n", "<leader>w", "<CMD>update<CR>", "Save")
map("n", "<c-s>", "<CMD>update<CR>", "Save")
map("n", "<leader>xw", "<CMD>x<CR>", "Save and Quit")

map("n", "<leader>q", "<CMD>q<CR>", "Quit")
map("n", "<leader>Q", "<CMD>q!<CR>", "Quit Force")

-- File Browser
map("n", "<leader>e", function() picker.explorer() end, "File Explorer")
map("n", "<leader>f", function() picker.files() end, "Picker")

-- Buffers
map("n", "<leader>bf", function() picker.buffers() end, "Buffers")
map("n", "<leader>bb", "<CMD>bnext<CR>", "Next Buffer")
map("n", "<leader>bd", "<CMD>bnext | bd#<CR>", "Close buffer")
map("n", "<leader>bD", "<CMD>bd!<CR>", "Force close buffer")

-- Search
map("n", "<leader>hs", "<CMD>nohlsearch<CR>", "Clear search")

--- Grep / Git
map("n", "<leader>gg", function() picker.grep() end, "Grep")
map({ "n", "x" }, "<leader>gt", function() picker.grep_word() end, "Grep Text")
map("n", "<leader>gn", "<cmd>Neogit<cr>", "Show Neogit UI")

-- Window Split
map("n", "<leader>sv", "<CMD>vs<CR>", "Vertical split")
map("n", "<leader>sh", "<CMD>sp<CR>", "Horizontal split")
map("n", "<leader>sx", "<CMD>close<CR>", "Close split")
map("n", "<leader>se", "<C-w>=", "Equal splits")

map("n", "<C-h>", "<C-w>h", "Go left")
map("n", "<C-j>", "<C-w>j", "Go down")
map("n", "<C-k>", "<C-w>k", "Go up")
map("n", "<C-l>", "<C-w>l", "Go right")
map("n", "<C-Up>", "<CMD>resize +2<CR>", "Resize up")
map("n", "<C-Down>", "<CMD>resize -2<CR>", "Resize down")
map("n", "<C-Left>", "<CMD>vertical resize -2<CR>", "Resize left")
map("n", "<C-Right>", "<CMD>vertical resize +2<CR>", "Resize right")

map("n", "<leader>t", function() Snacks.terminal() end, "Terminal")

-- LSP Diagnostics
map({ "n", "x" }, "<leader>la", vim.lsp.buf.code_action, "Code action")
map("n", "<leader>lR", vim.lsp.buf.rename, "Rename symbol")
map("n", "<leader>ld", function() picker.diagnostics() end, "Diagnostics (picker)")
map("n", "<leader>lD", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
map("n", "<leader>lK", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous diagnostic")
map("n", "<leader>ls", function() picker.lsp_symbols() end, "Workspace Symbols")
map("n", "<leader>lS", function() picker.lsp_symbols({ tree = true }) end, "Document Symbols")
map("n", "<leader>gd", function() picker.lsp_definitions() end, "Go to Definition")
map("n", "<leader>lr", function() picker.lsp_references() end, "References")
map("n", "<leader>lm", function() picker.lsp_implementations() end, "Implementations")
map("n", "<leader>li", function() picker.lsp_incoming_calls() end, "Incoming Calls")
map("n", "<leader>lo", function() picker.lsp_outgoing_calls() end, "Outgoing Calls")
map("n", "<leader>lt", function() picker.lsp_type_definitions() end, "Type Definitions")
map("n", "<leader>la", function() picker.lsp_code_actions() end, "Code Actions")
map("n", "<leader>lf", function() picker.lsp_definitions() end, "LSP Locations")

map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", "Diagnostics (Trouble)")
map("n", "<leader>xX", "<cmd>Trouble diagnostics tggle filter.buf=0<cr>", "Buffer Diagnostics (Trouble)")
map("n", "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", "Symbols (Trouble)")
map("n", "<leader>xl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", "LSP")
map("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", "Location List")
map("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", "Quickfix List")

-- DAP debugging
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, "Breakpoint" )
map("n", "<leader>dc", function() require("dap").continue() end, "Continue / start")
map("n", "<leader>dn", function() require("dap").step_over() end, "Step over" )
map("n", "<leader>di", function() require("dap").step_into() end, "Step into" )
map("n", "<leader>do", function() require("dap").step_out() end, "Step out" )
map("n", "<leader>dt", function() require("dap").terminate() end, "Terminate" )
map("n", "<leader>dr", function() require("dap").repl.toggle() end, "REPL" )
map({ "n", "v" }, "<leader>dh", function() require("dap.ui.widgets").hover() end, "DAP hover" )

map("n", "<leader>?", function() require("which-key").show({ global = false }) end, "Buffer Local Keymaps")

map("n", "<leader>rn", function()
    local is_rel = vim.wo.relativenumber
    if is_rel then
        vim.wo.relativenumber = false
        vim.wo.number = true
        print("Line Numbers: Absolute")
    else
        vim.wo.relativenumber = true
        vim.wo.number = true
        print("Line Numbers: Hybrid")
    end
end, "Toggle Relative Lines")

map("v", "<leader>f", function() 
    require("conform").format({
	    lsp_format = "fallback",
	    timeout_ms = 5000,
	})
	end,
"Format selected lines" )

require("which-key").add({
    { "<leader>l", group = "LSP" },
    { "<leader>x", group = "Trouble" },
    { "<leader>d", group = "Debug" },
    { "<leader>b", group = "Buffers" },
    { "<leader>s", group = "Splits" },
    { "<leader>g", group = "Git / Grep" },
})
