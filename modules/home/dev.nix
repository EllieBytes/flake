{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.elliebytes.dev.enable = lib.mkEnableOption "development";

  config = lib.mkIf config.elliebytes.dev.enable {
    home.packages = with pkgs; [
      direnv
      git
      lazygit
      delta
      gh
    ];

    programs.gh = {
      enable = lib.mkDefault true;
      settings = {
        editor = "nvim";
        git_protocol = "ssh";
      };
    };

    programs.git = {
      enable = true;
      settings.credential.helper = "gh";
    };

    programs.lazygit = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
    };

    programs.direnv = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      nix-direnv.enable = true;
    };

    programs.zed-editor = {
      enable = lib.mkDefault true;

      extensions = [
        "assembly"
        "blackfox"
        "elixir"
        "git-firefly"
        "haskell"
        "java"
        "make"
        "neocmake"
        "nix"
        "php"
        "ron"
        "toml"
        "vue"
        "bearded-icon-theme"
        "elisp"
        "gleam"
        "html"
        "just"
        "nickel"
        "nvim-nightfox"
        "qml"
        "statix"
        "catppuccin-icons"
      ];

      userSettings = {
        vim_mode = true;
        auto_update = false;
        ui_font_size = 15.00;
        buffer_font_size = 14.00;
        terminal = {
          dock = "bottom";
          shell = "system";
        };

        icon_theme = "Catppuccin Latte";
        theme = {
          mode = "system";
          dark = "Nightfox - opaque";
          light = "Dayfox - opaque";
        };
      };

      userKeymaps = [
        {
          context = "Editor && vim_mode == normal";
          bindings = {
            "space f m" = "editor::Format";
          };
        }
      ];
    };

    services.ssh-agent.enable = true;
  };
}
