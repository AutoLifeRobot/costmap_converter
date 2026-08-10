{
  description = "ROS 2 costmap conversion plugins for Nix";

  nixConfig = {
    extra-substituters = [ "https://ros.cachix.org" ];
    extra-trusted-public-keys = [
      "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo="
    ];
  };

  inputs = {
    nix-ros-overlay.url = "github:lopsided98/nix-ros-overlay/master";
    nixpkgs.follows = "nix-ros-overlay/nixpkgs";
  };

  outputs =
    { nixpkgs, nix-ros-overlay, ... }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      pkgsFor =
        system:
        import nixpkgs {
          inherit system;
          overlays = [ nix-ros-overlay.overlays.default ];
        };
      packagesFor =
        pkgs:
        let
          ros = pkgs.rosPackages.jazzy;
          costmapConverterMsgs = ros.callPackage ./nix/costmap-converter-msgs.nix { };
          costmapConverter = ros.callPackage ./nix/costmap-converter.nix {
            costmap-converter-msgs = costmapConverterMsgs;
          };
        in
        {
          costmap-converter-msgs = costmapConverterMsgs;
          costmap-converter = costmapConverter;
          default = costmapConverter;
        };
    in
    {
      packages = forAllSystems (system: packagesFor (pkgsFor system));
      checks = forAllSystems (system: packagesFor (pkgsFor system));

      devShells = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
          packages = packagesFor pkgs;
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.colcon
              pkgs.cmake-format
              (pkgs.rosPackages.jazzy.buildEnv {
                paths = [
                  packages.costmap-converter-msgs
                  packages.costmap-converter
                ];
              })
            ];
          };
        }
      );

      formatter = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
        in
        pkgs.nixfmt
      );

      overlays.default = final: _prev: packagesFor final;
    };
}
