" ============================================================================
" Neovim config
"
" Plugins are managed by vim-plug (autoload/plug.vim) and installed to
" ~/.local/share/nvim/plugged. Run :PlugInstall after adding one, :PlugClean
" after removing one, and :PlugUpdate to update them all.
" ============================================================================

" Leader key. Set it before any mapping that uses <leader>.
let mapleader = ","


" ----------------------------------------------------------------------------
" Plugins
" ----------------------------------------------------------------------------
call plug#begin('~/.local/share/nvim/plugged')

" Catpuccin theme
Plug 'catppuccin/nvim', { 'as': 'catppuccin' }

" Syntax highlighting based on a real parser instead of regexes. Parsers live
" in plugged/nvim-treesitter/parser (go, javascript, typescript, tsx). Add more
" with :TSInstall <language>.
Plug 'nvim-treesitter/nvim-treesitter'

" Ready-made settings for language servers, so vim.lsp.enable('ts_ls') below
" knows how to start the TypeScript server.
Plug 'neovim/nvim-lspconfig'

Plug 'windwp/nvim-autopairs'

Plug 'ray-x/lsp_signature.nvim'

call plug#end()

" Fuzzy file opening. Homebrew's fzf comes with a small Vim plugin that adds
" the :FZF command, so it doesn't need to be installed through vim-plug.
" Mapped to ,f below.
set runtimepath+=/opt/homebrew/opt/fzf


" ----------------------------------------------------------------------------
" Appearance
" ----------------------------------------------------------------------------
" Matches Rex's Neon Arcade theme (see colors/neon-arcade.lua). The background
" is transparent, so Neovim uses the terminal's background.
colorscheme catppuccin-mocha

set number            " show line numbers...
set relativenumber    " ...counting from the cursor line, which helps with 5j, 3dd
set colorcolumn=81    " show a guide at column 81 to keep lines under 80
set scrolloff=2       " keep 2 lines visible above and below the cursor
set showmatch         " briefly jump to the matching bracket when typing one


" ----------------------------------------------------------------------------
" Indentation
" ----------------------------------------------------------------------------
" Default: indent with 2 spaces. File types that differ are set further down.
set expandtab         " insert spaces instead of tab characters
set tabstop=2         " a tab character displays as 2 columns
set shiftwidth=2      " >>, << and auto-indent move by 2 columns
set softtabstop=2     " <Tab> and <BS> work in steps of 2 spaces


" ----------------------------------------------------------------------------
" Command line
" ----------------------------------------------------------------------------
" Pressing <Tab> on the : command line lists every match and completes as much
" as they share, instead of cycling through matches one at a time.
set wildmode=list:longest


" ----------------------------------------------------------------------------
" Completion
" ----------------------------------------------------------------------------
" Show the completion menu automatically as you type (Neovim 0.12+). Outside
" of LSP-enabled files, suggestions come only from words in the current
" buffer ('.').
set autocomplete
set complete=.,o

" menuone:  show the menu even when there's only one match
" noselect: don't preselect a match, so typing keeps going uninterrupted
" popup:    show extra details for the selected item in a popup
set completeopt=menuone,noselect,popup

" <Tab> / <S-Tab> move through the completion menu when it's open, and insert
" a normal tab otherwise.
inoremap <silent><expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"


" ----------------------------------------------------------------------------
" Treesitter, LSP and diagnostics (Lua)
" ----------------------------------------------------------------------------
lua << EOF
-- Use Neovim's Markdown injection query: the legacy plugin's fenced-code
-- directive expects a single node, but Neovim 0.12 passes a list of nodes.
local markdown_injections = vim.env.VIMRUNTIME .. '/queries/markdown/injections.scm'
vim.treesitter.query.set('markdown', 'injections',
  table.concat(vim.fn.readfile(markdown_injections), '\n'))

-- Turn on treesitter highlighting for languages that have a parser installed.
require('nvim-treesitter.configs').setup({ highlight = { enable = true } })

-- When a language server attaches to a buffer, use its completions and show
-- them automatically as you type.
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
    if client.name == 'gopls' or client.name == 'roslyn_ls' then
      require('lsp_signature').on_attach({
        floating_window = true,
        hint_enable = false,
      }, ev.buf)
    end
  end,
})

-- <C-Space> in insert mode: ask the language server for completions now.
vim.keymap.set('i', '<C-Space>', function() vim.lsp.completion.get() end)

-- Errors and warnings: underline the problem and mark it in the sign column.
-- Show the full message below the line only for the line the cursor is on,
-- instead of at the end of every line with a problem.
vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { current_line = true },
  underline = true,
  signs = true,
})

require('nvim-autopairs').setup({})

-- Start the TypeScript/JavaScript language server (typescript-language-server,
-- installed with Homebrew) for JS/TS files.
vim.lsp.enable('ts_ls')

-- Start the Go language server (gopls)
vim.lsp.enable('gopls')

-- C# (Microsoft's Roslyn server). Finds the .sln/.slnx/.csproj automatically.
vim.lsp.enable('roslyn_ls')

-- Razor views, static HTML/CSS in wwwroot, appsettings.json / launchSettings.json
vim.lsp.enable({ 'html', 'cssls', 'jsonls' })

vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = { '*.go', '*.cs' },
  callback = function(ev)
    vim.lsp.buf.format({
      bufnr = ev.buf,
      async = false,
      filter = function(c) return c.name == 'gopls' or c.name == 'roslyn_ls' end
    })
  end
})
EOF


" ----------------------------------------------------------------------------
" File types
" ----------------------------------------------------------------------------
augroup filetype_settings
  autocmd!
  " Go's formatter (gofmt) uses real tabs, so don't convert them to spaces.
  autocmd FileType go        setlocal noexpandtab shiftwidth=8
  " HTML indents with 4 spaces.
  autocmd FileType html      setlocal tabstop=4 shiftwidth=4 softtabstop=4
  " Plain text wraps at 78 columns.
  autocmd FileType text      setlocal textwidth=78
  " Commit messages: spell check, and wrap at 72 (the git convention).
  autocmd FileType gitcommit setlocal spell textwidth=72
  " C# indents with 4 spaces.
  autocmd FileType cs,razor  setlocal tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType cs        compiler dotnet
augroup END


" ----------------------------------------------------------------------------
" Editing behavior
" ----------------------------------------------------------------------------
augroup editing
  autocmd!
  " Remove trailing whitespace on every save. The 'e' flag keeps it from
  " showing an error when there's none.
  autocmd BufWritePre * :%s/\s\+$//e

  " When reopening a file, put the cursor back where it was last time.
  autocmd BufReadPost *
        \ if line("'\"") > 0 && line("'\"") <= line("$") |
        \   exe "normal! g`\"" |
        \ endif
augroup END


" ----------------------------------------------------------------------------
" Key mappings
" ----------------------------------------------------------------------------
" ,<space>: clear search highlighting.
nnoremap <leader><space> :nohlsearch<CR>
" ,f: fuzzy-find a file under the current directory and open it.
nnoremap <leader>f :FZF<CR>
" ,ev: open this config file in a new tab.
nnoremap <leader>ev :tabedit $MYVIMRC<CR>
