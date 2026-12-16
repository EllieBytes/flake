{ lib, ... }:

{
  programs.starship = {
    enable = lib.mkDefault true;

    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    settings = {
      "$schema" = "https://starship.rs/config-schema.json";

      format = "$username$hostname$localip$shlvl$singularity$kubernetes$nats$directory[$vcsh$fossil_branch$fossil_metrics$git_branch$git_commit$git_state$git_metrics$git_status$hg_branch$hg_state$pijul_channel]()$docker_context$package[$bun$c$cobol$cpp$daml$dart$deno$dotnet$elixir$elm$erlang$fennel$fortran$gleam$golang$haskell$haxe$java$julia$kotlin$lua$mojo$nim$nodejs$ocaml$odin$perl$php$purescript$python$quarto$raku$rlang$red$ruby$rust$scala$solidity$swift$typst$vlang$zig$crystal]()[$cmake$gradle$maven$vagrant$xmake$buf$meson$spack]()$helm$opa$pulumi$terraform$guix_shell$nix_shell$conda$pixi$memory_usage$aws$gcloud$openstack$azure$direnv$env_var$mise$custom$sudo$cmd_duration$line_break$jobs$battery$time$status$container$netns$os$shell$character";

      aws.style = "bold #ffb86c";

      character = {
        error_symbol = "[λ](bold #ff5555)";
        success_symbol = "[λ](bold #50fa7b)";
      };

      cmd_duration.style = "bold #f1fa8c";

      cpp.disabled = false;

      directory.style = "bold #50fa7b";

      git_branch.style = "bold #ff79c6";

      git_status.style = "bold #ff5555";

      hostname.style = "bold #bd93f9";

      username = {
        format = "[$user]($style) on ";
        style_user = "bold #8be9fd";
        show_always = true;
      };

      os.disabled = false;
    };
  };
}
