{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkEnableOption
    mkIf
    mkOption
    types
    ;

  inherit (types) nullOr enum listOf;

  cfg = config.elliebytes.net.tailscale;

  isMode = mode: cfg.mode == mode;
in
{
  options.elliebytes.net.tailscale = {
    enable = mkEnableOption "Tailscale";

    keyFile = mkOption {
      type = nullOr types.path;
      default = null;
    };

    extraExtraUpFlags = mkOption {
      type = listOf types.str;
      default = [ ];
      example = [ "--advertise-tags=tag:server" ];
    };

    mode = mkOption {
      type = enum [
        "client"
        "server"
        "exit-node"
        "other"
      ];

      default = "client";
    };
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.tailscale
    ];

    services.tailscale = {
      enable = true;
      authKeyFile = lib.mkDefault cfg.keyFile;

      useRoutingFeatures = lib.mkDefault (
        if isMode "client" then
          "client"
        else if (isMode "server") || (isMode "exit-node") then
          "server"
        else
          "none"
      );

      extraUpFlags = lib.mkDefault (
        lib.unique (
          lib.concatLists [
            (if isMode "exit-node" then [ "--advertise-exit-node" ] else [ ])
            (
              if isMode "server" || isMode "exit-node" then
                [
                  "--ssh"
                ]
              else
                [ ]
            )
            cfg.extraExtraUpFlags
          ]
        )
      );
    };
  };
}
