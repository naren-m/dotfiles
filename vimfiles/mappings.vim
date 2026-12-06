" Mappings
    " Toggle fold at current position.
        nnoremap <s-tab> za

    " Quicker window movement
        nnoremap <C-j> <C-w>j
        nnoremap <C-k> <C-w>k
        nnoremap <C-h> <C-w>h
        nnoremap <C-l> <C-w>l

    " Cycle between buffers
        nnoremap <Tab> :bnext<CR>
        nnoremap <leader>bp :bprevious<CR>


    " Window Splitting
        nmap <silent> <leader>hs :split<CR>
        nmap <silent> <leader>vs :vsplit<CR>
        nmap <silent> <leader>sc :close<CR>

    " Remove trailing whitespace
    nnoremap <leader>w :%s/\s\+$//g<CR>:nohlsearch<CR>

    " Nerd tree
    nnoremap <leader>n :NERDTreeFocus<CR>
    nnoremap <leader>t :NERDTreeToggle<CR>
    nnoremap <leader>nf :NERDTreeFind<CR>

    let g:gtm_plugin_status_enabled = 1


" For GUI
    if has("gui_running")
      vmap <C-S-x> "+x
      vmap <C-S-c> "+y
      imap <C-S-v> <Esc>"+gP
    endif

" Plugin mappings

    " Mappings
    "
    " vim-easy-align
        " Start interactive EasyAlign in visual mode (e.g. vipga)
        xmap ga <Plug>(EasyAlign)

        " Start interactive EasyAlign for a motion/text object (e.g. gaip)
        nmap ga <Plug>(EasyAlign)

    " Ag.vim
       if isdirectory("/ws/nmudivar-sjc/software/bin")
           let g:ag_prg="/ws/nmudivar-sjc/software/bin/ag --column"
       endif
       nnoremap <leader>k :exe 'Ag!' expand('<cword>')<cr>

    " fzf.vim
        function! s:buflist()
          redir => ls
          silent ls
          redir END
          return split(ls, '\n')
        endfunction

        function! s:bufopen(e)
          execute 'buffer' matchstr(a:e, '^[ 0-9]*')
        endfunction

        nnoremap <C-p>      : Files<cr>
        nnoremap <leader>f  : Files<cr>
        nnoremap <leader>h  : History<cr>
        nnoremap <leader>bt : BTags<cr>
        nnoremap <leader>bl : BLines<cr>
        nnoremap <leader>tt : Tags<cr>
        nnoremap <leader>b  : Buffers<cr>
        nnoremap <leader>c  : Colors<cr>

    " Commentary.vim
        let g:commentary_map_backslash = 0
        nmap <Leader>ci <Plug>CommentaryLine
        xmap <Leader>ci <Plug>Commentary

        nmap <Leader>/ <Plug>CommentaryLine
        xmap <Leader>/ <Plug>Commentary

    " Undotree
        nnoremap <leader>u :UndotreeToggle<CR>

    " Tagbar - code outline
        nnoremap <leader>o :TagbarToggle<CR>

    " Fuzzy search in current buffer
        nnoremap <leader>s :BLines<CR>

    " Fuzzy grep across project with preview
        nnoremap <leader>rg :Rg<CR>

    " Preview current markdown file with glow in a terminal split
        nnoremap <leader>md :!glow -p %<CR>

    " vim-table-mode: use markdown-compatible tables (| separators)
        let g:table_mode_corner='|'
        let g:table_mode_disable_tableize_mappings = 1

    " Format markdown table under cursor using Tabularize
        nnoremap <leader>tf :Tabularize /\|<CR>
        vnoremap <leader>tf :Tabularize /\|<CR>

    " Show all custom keybindings (,? to open)
        function! s:show_mappings()
            let l:mappings = [
                \ ',?        Show this help',
                \ ',s        Fuzzy search in current buffer',
                \ ',f        Fuzzy find files',
                \ ',rg       Fuzzy grep across project',
                \ ',b        Fuzzy switch buffer',
                \ ',h        File history',
                \ ',bt       Buffer tags (functions/structs)',
                \ ',bl       Buffer lines',
                \ ',tt       All tags',
                \ ',c        Switch colorscheme',
                \ ',k        Ag search word under cursor',
                \ ',t        Toggle NERDTree',
                \ ',n        Focus NERDTree',
                \ ',nf       Find current file in NERDTree',
                \ ',o        Toggle code outline (tagbar)',
                \ ',u        Toggle undo tree',
                \ ',tm       Toggle table mode (auto-format as you type)',
                \ ',tf       Format markdown table under cursor',
                \ ',/        Toggle comment',
                \ ',ci       Toggle comment',
                \ ',hs       Horizontal split',
                \ ',vs       Vertical split',
                \ ',sc       Close split',
                \ ',bp       Previous buffer',
                \ ',1-9      Jump to buffer N',
                \ 'Tab       Next buffer',
                \ 'S-Tab     Toggle fold',
                \ 'Ctrl-p    Fuzzy find files',
                \ 'Ctrl-hjkl Move between splits',
                \ 'cs"''     Change surround " to ''',
                \ 'ds"       Delete surrounding "',
                \ 'ysiw]     Surround word with []',
                \ ]
            return l:mappings
        endfunction

        command! ShowMappings call fzf#run(fzf#wrap({
            \ 'source': s:show_mappings(),
            \ 'options': '--prompt="Keybindings> " --header="Leader is comma (,)"'
            \ }))
        nnoremap <leader>? :ShowMappings<CR>

    " lightline-bufferline
        nmap <Leader>1 <Plug>lightline#bufferline#go(1)
        nmap <Leader>2 <Plug>lightline#bufferline#go(2)
        nmap <Leader>3 <Plug>lightline#bufferline#go(3)
        nmap <Leader>4 <Plug>lightline#bufferline#go(4)
        nmap <Leader>5 <Plug>lightline#bufferline#go(5)
        nmap <Leader>6 <Plug>lightline#bufferline#go(6)
        nmap <Leader>7 <Plug>lightline#bufferline#go(7)
        nmap <Leader>8 <Plug>lightline#bufferline#go(8)
        nmap <Leader>9 <Plug>lightline#bufferline#go(9)
        nmap <Leader>0 <Plug>lightline#bufferline#go(10)
