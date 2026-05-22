inputs: {
	config,
	wlib,
	lib,
	pkgs,
	...
}: let
	inherit (config) nvim-lib;

	plgs = let
		prefix = "plugins-";
		is-plugin = input: _: lib.hasPrefix prefix input;
		mk-plugin = input: v: let
			name = lib.removePrefix prefix input;
			value = nvim-lib.mkPlugin name v;
		in {
			inherit name value;
		};
	in
		inputs # -
		|> lib.filterAttrs is-plugin
		|> lib.mapAttrs' mk-plugin
		|> (p: pkgs.vimPlugins // p);
in {
	imports = [wlib.wrapperModules.neovim];
	settings.config_directory = ./.;
	runtimePkgs = [pkgs.rust-analyzer];
	specs = {
		inherit
			(plgs)
			lze
			lzextras
			nvim-lspconfig
			rustaceanvim
			;
	};
}
