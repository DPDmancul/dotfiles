{ config, pkgs, lib, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "DPDmancul";
        email = "davide.peressoni@tuta.io";
        signingkey = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      };
      gpg.format = "ssh";
      commit.gpgsign = true;
      tag.gpgSign = true;
      alias = {
        co = "checkout";
        cb = "checkout -b";
        br = "branch";
        ci = "commit";
        st = "status";
        sw = "switch";
        sc = "switch -c";
        rb = "rebase";
      };
      core.autocrlf = "input";
      init.defaultBranch = "main";
      status.showUntrackedFiles = "all";
      fetch = {
        prune = true;
        pruneTags = true;
      };
      pull = {
        ff = "only";
      };
      push = {
        autoSetupRemote = true;
      };
      rerere.enabled = true;
      protocol.version = 2;
    };
    lfs.enable = true;
    ignores = [
      ".ccls-cache/"
      ".directory"
      "docker-compose.override.yml"
      "**/.claude/settings.local.json"
      "__pycache__"
      ".pytest_cache"
      ".owncloudsync.log"
      "._sync_*.db*"
      "id_rsa"
      "id_rsa_*"
      "id_dsa"
      "id_dsa_*"
      "id_ed25519"
      "id_ed25519_*"
      "id_mldsa44"
      "id_mldsa44_*"
      "*.key"
      "*.pem"
      "*.pk"
      "*.ppk"
    ];
    attributes = [
      "*.c     diff=cpp"
      "*.h     diff=cpp"
      "*.c++   diff=cpp"
      "*.h++   diff=cpp"
      "*.cpp   diff=cpp"
      "*.hpp   diff=cpp"
      "*.cc    diff=cpp"
      "*.hh    diff=cpp"
      "*.cs    diff=csharp"
      "*.css   diff=css"
      "*.html  diff=html"
      "*.xhtml diff=html"
      "*.ex    diff=elixir"
      "*.exs   diff=elixir"
      "*.go    diff=golang"
      "*.php   diff=php"
      "*.pl    diff=perl"
      "*.py    diff=python"
      "*.md    diff=markdown"
      "*.rb    diff=ruby"
      "*.rake  diff=ruby"
      "*.rs    diff=rust"
      "*.lisp  diff=lisp"
      "*.el    diff=lisp"
    ];
  };

  home.packages = with pkgs; [
    git-filter-repo
  ];

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      features = "interactive";
      wrap-max-lines = "unlimited";
      max-line-length = 2048;
      syntax-theme = "jb-light";
      light = true;
    };
  };
  programs.lazygit = {
    enable = true;
    settings = {
      gui = {
        theme = {
          # jb.nvim
          selectedLineBgColor = [ "#D7E1FC" ];
          selectedRangeBgColor = [ "#D7E1FC" ];
        };
        showIcons = true;
      };
      git.diffRenderers = [
        { command = "delta --paging=never"; }
      ];
    };
  };
}
