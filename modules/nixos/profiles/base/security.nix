{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (builtins) foldl' isList;

  mkRules = foldl' (rules: r: if isList r then rules ++ r else rules ++ [ r ]) [ ];
  ruleByArchDependence =
    f:
    let
      reg = {
        "x86_64-linux" = "b64";
        "aarch64-linux" = "aarch64";
      };
    in
    if reg ? "${config.nixpkgs.hostPlatform.system}" then
      f reg."${config.nixpkgs.hostPlatform.system}"
    else
      builtins.warn "(audit) no match for arch ${config.nixpkgs.hostPlatform.system}. using `b64'" (
        f "b64"
      );

  mkTypeGroup = type: frules: map (f: f type) frules;
  mkWatchRule = file: type: "-w ${file} -p wa -k ${type}";
in
{
  config = lib.mkIf config.profiles.base.enable {
    boot.kernelParams = [ "audit=1" ];

    security.apparmor.enable = lib.mkDefault true;
    security.apparmor.enableCache = lib.mkDefault true;
    security.apparmor.packages = [ pkgs.apparmor-profiles ];

    nix-mineral = {
      enable = lib.mkDefault true;
      filesystems.enable = false;
      preset = lib.mkDefault [
        "compatibility"
        "performance"
      ];
    };

    security.auditd = {
      enable = true;
      settings = {
        max_log_file = 50; # MB
        num_logs = 5;
        max_log_file_action = "ROTATE";
        space_left = 500; # MB
        space_left_action = "SYSLOG";
        disk_full_action = "SUSPEND";
        disk_error_action = "SUSPEND";
      };
    };

    security.audit = {
      enable = true;
      backlogLimit = 8192;

      rules = lib.mkBefore (mkRules [
        (mkTypeGroup "auth_identity" [
          (mkWatchRule "/etc/passwd")
          (mkWatchRule "/etc/shadow")
          (mkWatchRule "/etc/group")
        ])

        (mkWatchRule "/etc/sudoers" "priv_esc")
        (mkWatchRule "/var/log/lastlog" "logins")
        (mkWatchRule "/etc/nixos" "nixos_config")
        (mkWatchRule "/etc/hosts" "network_config")

        (ruleByArchDependence (arch: [
          "-a always,exit -F arch=${arch} -S finit_module -S init_module -S delete_module -F auid!=-1 -k modules"
          "-a always,exit -F arch=${arch} -S open,openat,creat,truncate,ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access_denied"
          "-a always,exit -F arch=${arch} -S open,openat,creat,truncate,ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access_denied"
        ] ++ (if arch == "b64" then [
          "-a always,exit -F arch=b32 -S open,openat,creat,truncate,ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access_denied"
          "-a always,exit -F arch=b32 -S open,openat,creat,truncate,ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access_denied"
        ] else [])))
      ]);
    };
  };
}
