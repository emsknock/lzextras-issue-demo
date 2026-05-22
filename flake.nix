{
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
		nixwrps.url = "github:birdeehub/nix-wrapper-modules";
		nixwrps.inputs.nixpkgs.follows = "nixpkgs";
		fenix.url = "github:nix-community/fenix";
		fenix.inputs.nixpkgs.follows = "nixpkgs";

		"plugins-lze".url = "github:birdeehub/lze";
		"plugins-lze".flake = false;
		"plugins-lzextras".url = "github:birdeehub/lzextras";
		"plugins-lzextras".flake = false;
	};
	outputs = inputs @ {
		self,
		nixpkgs,
		nixwrps,
		fenix,
		...
	}: let
		lib = nixpkgs.lib;
		wlib = nixwrps.lib;
		systems = ["x86_64-linux" "aarch64-linux"];
		module = lib.modules.importApply ./neovim.nix inputs;
	in {
		packages =
			lib.genAttrs systems (
				system: let
					pkgs = import nixpkgs {inherit system;};
					neovim = (wlib.evalModule module).config.wrap {inherit pkgs;};
				in {
					default = neovim;
					neovim = neovim;
				}
			);
		devShells =
			lib.genAttrs systems (
				system: let
					pkgs = import nixpkgs {inherit system;};
				in {
					default =
						pkgs.mkShell {
							packages = [fenix.packages.${system}.minimal.toolchain];
						};
				}
			);
	};
}
