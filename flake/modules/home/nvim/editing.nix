{ config, pkgs, lib, ... }:
{
  programs.neovim = {
    extraConfig = ''
      set whichwrap=b,s,h,l,<,>,[,] " Allow moving along lines when the start/end is reached
      set clipboard=unnamedplus     " Sync yank register with system clipboard
      set inccommand=nosplit        " incremental substitute preview
      set expandtab     " Convert tabs to spaces
      set tabstop=2     " Display 2 spaces for a tab
      set shiftwidth=2  " Use this number of spaces for indentation
      set smartindent   " Make indenting smart
      set autoindent    " Use auto indent
      set breakindent   " Indent wrapped lines to match line start
      set virtualedit=block
      packadd! nvim.undotree
      set formatlistpat=^\\s*\\w\\+[.\)]\\s\\+\\\\|^\\s*[\\-\\+\\*]\\+\\s\\+
      set foldmethod=indent  " Set 'indent' folding method
      set nofoldenable       " Start with folds opened
      inoremap <A-d> <c-r>=strftime('%Y-%m-%d')<cr>
      nnoremap <A-d> "=strftime('%Y-%m-%d')<cr>p
      inoremap <A-u> <c-r>=trim(system('uuidgen'))<cr>
      nnoremap <A-u> "=trim(system('uuidgen'))<cr>p
    '';
    plugins = with pkgs; with vimPlugins; [
      vim-sleuth
      {
        plugin = camelcasemotion;
        config = "let g:camelcasemotion_key = '\\'";
        type = "viml";
      }
      {
        plugin = flash-nvim;
        type = "lua";
        config = "require'flash'.setup{}";
      }
      {
        plugin = vim-suda;
        config = "let g:suda_smart_edit = 1";
        type = "viml";
      }
      {
        plugin = nvim-autopairs;
        type = "lua";
        config = ''
          require"nvim-autopairs".setup{}
        '';
      }
      unfree.vimPlugins.vim-table-mode
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("AutoTreesitter", { clear = true }),
            callback = function(args)
              pcall(vim.treesitter.start, args.buf)
            end,
          })
        '';
      }
      {
        plugin = rainbow-delimiters-nvim;
      }
      {
        plugin = nvim-colorizer-lua;
        type = "lua";
        config = ''require"colorizer".setup{}'';
      }
      # {
      #   plugin = vimPlugins.nvim-FeMaco-lua;
      #   type = "lua";
      #   config = ''require"femaco".setup()'';
      # }
      (vimUtils.buildVimPlugin rec {
        name = "vim-xsampa";
        src = fetchFromGitHub {
          owner = "DPDmancul";
          repo = name;
          rev = "2a7ccb69c508e49126b541625e990b03a90e262f";
          sha256 = "te8pq/TxDepG/Lz4+rxfDa32K0sSWCFLcxlR3H79Wdg=";
        };
      })
    ];
  };

}
