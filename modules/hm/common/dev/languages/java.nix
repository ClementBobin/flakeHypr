{
  flake.modules.homeManager.common =
    { pkgs, lib, config, ... }:

    let
      cfg = config.modules.hm.dev.languages.java;

      # Function to resolve a JDK version (e.g. "21" -> pkgs.jdk21)
      jdkPackage = version:
        let
          jdkAttr = "jdk${version}";
        in
        if builtins.hasAttr jdkAttr pkgs
        then pkgs.${jdkAttr}
        else throw "JDK version ${version} not available in nixpkgs";

      buildToolPkg =
        if cfg.buildTool == null then
          null
        else {
          gradle = pkgs.gradle;
          maven = pkgs.maven;
          sbt = pkgs.sbt;
        }.${cfg.buildTool};

      allJavaPackages =
        (map jdkPackage cfg.versions)
        ++ lib.optional (buildToolPkg != null) buildToolPkg
        ++ (map (pkgName: lib.attrByPath (lib.splitString "." pkgName) (throw "Package ${pkgName} not found in nixpkgs") pkgs) cfg.extraPackages);

      # Pick the first configured JDK as JAVA_HOME when versions is non-empty
      primaryJdk =
        if cfg.versions != [ ]
        then jdkPackage (lib.head cfg.versions)
        else null;
    in
    {
      options.modules.hm.dev.languages.java = {
        enable = lib.mkEnableOption "Enable Java development environment";

        buildTool = lib.mkOption {
          type = lib.types.nullOr (lib.types.enum [ "gradle" "maven" "sbt" ]);
          default = "gradle";
          description = "Build tool to install for Java development (or null for none)";
        };

        versions = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ "21" ];
          description = "List of JDK versions to install (e.g. [ '17' '21' ])";
        };

        extraPackages = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Additional Java/JVM packages to install from nixpkgs (supports dotted paths like \"maven.packages.mvnd\")";
        };

        setJavaHome = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Whether to set JAVA_HOME to the first configured JDK version";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = allJavaPackages;

        home.sessionVariables = lib.mkIf (cfg.setJavaHome && primaryJdk != null) {
          JAVA_HOME = "${primaryJdk.home or primaryJdk}";
        };
      };
    };
}