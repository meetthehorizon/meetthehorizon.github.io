{
  description = "Developer Profile v2 — SvelteKit + shadcn-svelte";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
  outputs = {
    self,
    nixpkgs,
  }: {
    devShells.x86_64-linux.default = let
      pkgs = import nixpkgs {system = "x86_64-linux";};
    in
      pkgs.mkShell {
        packages = with pkgs; [
          nodejs_22
          pnpm
          git
        ];

        shellHook = ''
          echo "󰑣 Welcome to your Svelte learning environment!"
          echo "  Node.js: $(node --version)"
          echo "  pnpm:    $(pnpm --version)"
          echo ""
        '';
      };
  };
}
