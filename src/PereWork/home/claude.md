# Claude

```nix PereWork/home/claude.nix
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
      <<<PereWork/home/claude-settings>>>
    };
    <<<PereWork/home/claude-config>>>
  };

  <<<PereWork/home/claude>>>
}
```

Get up to date claude via an overlay

```nix overlays/claude-code.nix
final: prev: {
  claude-code =
    let
      manifest = prev.lib.importJSON ../assets/claude-code.json;
      noOverride = prev.lib.versionAtLeast prev.claude-code.version manifest.version;
    in
      prev.lib.warnIf noOverride "claude-code from nixpkgs is newer than override" (
        if noOverride then prev.claude-code
        else prev.claude-code.override { inherit manifest; }
      );
}
```

## Merge with claude code settings

Claude code writes often to the settings file, even to set session settings (don't know why, maybe a bug).
So we cannot use a readonly config file.
Instead we merge our config to the one of claude code.

```nix "PereWork/home/claude" +=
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
```

## Base settings

```nix "PereWork/home/claude-settings" +=
autoMemoryEnabled = false;
preferredNotifChannel = "notifications_disabled";
```

## Status line

```nix "PereWork/home/claude-settings" +=
statusLine = {
  type = "command";
  command = pkgs.writeShellScript "claude-status-line.sh" (builtins.readFile ./claude-status-line.sh);
};
```

```sh PereWork/home/claude-status-line.sh
#! /user/bin/env bash

# Read JSON input from stdin
input=$(cat)

# Extract rate limit data
five_hour_used=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
five_hour_resets_at=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')
weekly_used=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
weekly_resets_at=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')

# Extract model and workspace info
model=$(echo "$input" | jq -r '.model.display_name // "Claude"')
effort=$(echo "$input" | jq -r '.effort.level // empty')
workspace=$(echo "$input" | jq -r '.workspace.current_dir // ""')
context_usage=$(echo "$input" | jq -r '.context_window.used_percentage // ""')

# Build status line parts
parts=()

# Add model name
if [ -n "$effort" ]; then
    parts+=("$model $effort")
else
  parts+=("$model")
fi

# Add workspace (show directory name if available)
if [ -n "$workspace" ]; then
    dir_name=$(basename "$workspace")
    parts+=("$dir_name")
fi

# Add rate limits if available
# Format: 5h: X% | 7d: Y%
if [ -n "$five_hour_used" ]; then
    part="5h: ${five_hour_used}%"

    if [ -n "five_hour_resets_at" ]; then
      part="$part ($(date -d @"$five_hour_resets_at" +%H:%M))"
    fi

    parts+=("$part")
fi
if [ -n "$weekly_used" ]; then
    part="7d: ${weekly_used}%"

    if [ -n "weekly_resets_at" ]; then
      part="$part ($(date -d @"$weekly_resets_at" '+%a %d/%m %H:%m'))"
    fi

    parts+=("$part")
fi

if [ -n "$context_usage" ]; then
  parts+=("Ctx: $context_usage%")
fi

# Join parts with " | "
status=""
for i in "${!parts[@]}"; do
    if [ "$i" -eq 0 ]; then
        status="${parts[$i]}"
    else
        status="$status | ${parts[$i]}"
    fi
done

echo "$status"
```

## Context

```nix "PereWork/home/claude-config" +=
context = ''
  <<<PereWork/home/claude-context>>>
'';
```

### NixOs

```md "PereWork/home/claude-context" +=
# Environment: NixOS

The system is NixOS. Python (and other tooling) is NOT installed globally, and I do not use pip, uv, pipx, poetry, or other language-level package managers: Nix manages everything.

- Never conclude "python is not installed" or "uv is not installed" and give up or suggest installing via pip/uv/apt.
- When Python is needed, run it through Nix, e.g. `nix-shell -p python3 --run "python3 script.py"`.
- For Python packages, add them to the same shell: `nix-shell -p "python3.withPackages (ps: [ ps.requests ps.pyyaml ])" --run "python3 script.py"`.
- The same applies to any other missing tool: use `nix-shell -p <package> --run "<cmd>"` instead of installing it.

```

### No backslashes in paths

```md "PereWork/home/claude-context" +=
# No backslashes in paths

Never create files or folders whose name contains a backslash (e.g. `bin\Debug`): this is Linux, `/` is the separator.
Some .NET tools (notably `dotnet ef`) join paths with `\` and leave such folders behind. After running any `dotnet ef`
(or other .NET tool) command, run `find . -name '*\\*' -not -path './.git/*'` and delete what it reports, before
doing anything else.

```

## Plugins

```nix "PereWork/home/claude-settings" +=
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
```

The Vidim plugins are not enabled by default: they activate only in projects enabling them.

```nix "PereWork/home/claude-settings" +=
enabledPlugins."vidim-common@vidim" = false;
enabledPlugins."vidim-be@vidim" = false;
```

```nix "PereWork/home/claude" +=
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
```
