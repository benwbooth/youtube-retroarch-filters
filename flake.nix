{
  description = "Development tools for RetroTube Shaders";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/8110df5ad7abf5d4c0f6fb0f8f978390e77f9685";

  outputs = { self, nixpkgs }:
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
