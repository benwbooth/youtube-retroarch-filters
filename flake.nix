{
  description = "Development tools for RetroTube Shaders";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685";

  outputs = inputs@{ self, nixpkgs }:
    let
      # NVIDIA's final Cg toolkit is only distributed for x86 Linux.
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in {
          default = pkgs.mkShell {
            FLAKE_INPUTS = builtins.concatStringsSep ":" (
              map (input: input.outPath) (
                builtins.attrValues (builtins.removeAttrs inputs [ "self" ])
              )
            );

            packages = with pkgs; [
              nodejs
              glslang
              spirv-cross
              nvidia_cg_toolkit
            ];
          };
        });
    };
}
