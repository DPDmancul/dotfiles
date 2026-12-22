{ config, pkgs, lib, ... }:
let
  inherit (config.programs.claude-code) configDir;
  jsonSettings = "${configDir}/settings.json";
in
{
  programs.claude-code = {
    enable = true;
    enableMcpIntegration = true;
    package = pkgs.unfree.claude-code;
    settings = {
      autoMemoryEnabled = false;
      preferredNotifChannel = "notifications_disabled";
      statusLine = {
        type = "command";
        command = pkgs.writeShellScript "claude-status-line.sh" (builtins.readFile ./claude-status-line.sh);
      };
      enabledPlugins."superpowers@claude-plugins-official" = true;

      enabledPlugins."bmad-method@bmad" = true;
      extraKnownMarketplaces."bmad" = {
        source = {
          source = "github";
          repo = "bmad-code-org/bmad-plugins";
        };
      };

      enabledPlugins."i-have-adhd@i-have-adhd" = true;
      extraKnownMarketplaces."i-have-adhd" = {
        source = {
          source = "github";
          repo = "ayghri/i-have-adhd";
        };
      };
      enabledPlugins."vidim-common@vidim" = false;
      enabledPlugins."vidim-be@vidim" = false;
    };
    context = ''
      # Environment: NixOS

      The system is NixOS. Python (and other tooling) is NOT installed globally, and I do not use pip, uv, pipx, poetry, or other language-level package managers: Nix manages everything.

      - Never conclude "python is not installed" or "uv is not installed" and give up or suggest installing via pip/uv/apt.
      - When Python is needed, run it through Nix, e.g. `nix-shell -p python3 --run "python3 script.py"`.
      - For Python packages, add them to the same shell: `nix-shell -p "python3.withPackages (ps: [ ps.requests ps.pyyaml ])" --run "python3 script.py"`.
      - The same applies to any other missing tool: use `nix-shell -p <package> --run "<cmd>"` instead of installing it.

      # No backslashes in paths

      Never create files or folders whose name contains a backslash (e.g. `bin\Debug`): this is Linux, `/` is the separator.
      Some .NET tools (notably `dotnet ef`) join paths with `\` and leave such folders behind. After running any `dotnet ef`
      (or other .NET tool) command, run `find . -name '*\\*' -not -path './.git/*'` and delete what it reports, before
      doing anything else.

    '';
  };

  home.file.${jsonSettings}.enable = lib.mkForce false;
  home.activation.claudeSettings = let
      nixSettings = config.home.file.${jsonSettings}.source;
    in
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p "${configDir}"

      if [ -f "${jsonSettings}" ]; then
        ${pkgs.jq}/bin/jq -s '.[0] * .[1]' "${jsonSettings}" ${nixSettings} > "${jsonSettings}.tmp" \
          && mv "${jsonSettings}.tmp" "${jsonSettings}"
      else
        install -m 644 ${nixSettings} "${jsonSettings}"
      fi
    '';
  home.activation.claudeVidimPlugins = lib.hm.dag.entryBetween [ "claudeSettings" ] [ "writeBoundary" ] ''
    for plugin in vidim-common vidim-be; do
      ${pkgs.jq}/bin/jq -e --arg id "$plugin@vidim" \
        '.plugins[$id] // [] | any(.scope == "user")' \
        "${configDir}/plugins/installed_plugins.json" > /dev/null 2>&1 && continue

      PATH="${lib.makeBinPath [ pkgs.git pkgs.openssh ]}:$PATH" \
      GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=10" \
        ${pkgs.coreutils}/bin/timeout 60 ${lib.getExe config.programs.claude-code.finalPackage} \
        plugin install "$plugin" --scope user \
        --marketplace git@git.mvlabs.it:vidim/experimental/vidim-claude-plugins.git \
        < /dev/null || echo -e "\e[1;35mwarning:\e[0m Could not install $plugin, retry with a rebuild"
    done
  '';
}
