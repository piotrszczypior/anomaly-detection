{
  description = "Flake for Anomaly Datection Project";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          python312
          rclone

          (pkgs.python312.withPackages (ps: with ps; [
            ruff
            tkinter
            pandas
            gdown
            ps."scikit-learn"
            matplotlib
          ]))
        ];

        shellHook = ''
          chmod +x ./scripts/sync-notebooks.sh
          alias sync-notebooks="./scripts/sync-notebooks.sh"
        '';
      };
    };
}
