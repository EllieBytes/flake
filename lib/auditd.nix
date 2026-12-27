_:

{
  audit = {
    mkRules = builtins.foldl' (rules: r: if builtins.isList r then rules ++ r else rules ++ [ r ]) [ ];

    ruleByArchDependence =
      plat: f:
      let
        reg = {
          "x86_64-linux" = "b64";
          "aarch64-linux" = "aarch64";
        };
      in
      if reg ? "${plat}" then
        f reg."${plat}"
      else
        builtins.warn "(lib.audit.ruleByArchDependence) no match for arch ${plat}, using b64" (f "b64");

    mkTypeGroup = type: frules: map (f: f type) frules;
    mkWatchRule = file: type: "-w ${file} -p wa -k ${type}";
  };
}
