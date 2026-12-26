{ config, lib, ... }:
let
  agentDir = "pi/agent";
  cfg = config.wb.pi;
  doSecrets = config.wb.secrets.enable;
in
{
  options.wb.pi.disable =
    let
      inherit (lib) types;
    in
    lib.mkOption {
      type = types.bool;
      default = false;
      example = true;
      description = "Whether to disable pi-coding-agent";
    };

  config = lib.mkIf (!cfg.disable) {
    programs.pi-coding-agent = {
      enable = true;
      configDir = "${config.xdg.configHome}/${agentDir}";
      settings = {
        defaultProvider = "anthropic";
        defaultModel = "claude-sonnet-5-6";
        tuiMode = "regular";
      };
      models = lib.mkIf doSecrets {
        providers = {
          anthropic.apiKey = ''!cat "${config.age.secrets.anthropic.path}"'';
          openrouter.apiKey = ''!cat "${config.age.secrets.openrouter.path}"'';
        };
      };
    };

    programs.tmux.extraConfig = ''
      set -g extended-keys on
      set -g extended-keys-format csi-u
    '';

    age.secrets = lib.mkIf doSecrets {
      anthropic.file = ../secrets/anthropic.key.age;
      openrouter.file = ../secrets/openrouter.key.age;
    };
  };
}
