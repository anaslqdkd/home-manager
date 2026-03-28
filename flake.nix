# flake.nix
{
	description = "My Home Manager configuration";

	inputs = {
		nixos-config.url = "path:/home/ash/nixos-config";
		nixpkgs.follows = "nixos-config/nixpkgs";
		nixpkgs-unstable.follows = "nixos-config/nixpkgs-unstable";
		home-manager.follows = "nixos-config/home-manager";

		zen-browser = {
			url = "github:0xc000022070/zen-browser-flake";
			inputs.nixpkgs.follows = "nixpkgs";
			inputs.home-manager.follows = "home-manager";
		};
		nkfrf = {
			url = "github:anaslqdkd/nkfrf";
			inputs.nixpkgs.follows = "nixpkgs";
		};

	};

	outputs = { nixpkgs, nixpkgs-unstable, home-manager, zen-browser, nkfrf, ... }:
		let
		lib = nixpkgs.lib;
	system = "x86_64-linux";
	pkgs = import nixpkgs { inherit system; };
	pkgs-unstable = import nixpkgs-unstable { inherit system; };
	mkHome = hostname: home-manager.lib.homeManagerConfiguration {
		inherit pkgs;
		modules = [
			./home.nix
				./hosts/${hostname}.nix
		];
		extraSpecialArgs = {
			zen = zen-browser.packages.${system}.default;
			nkfrf = nkfrf.packages.${system}.default;
			inherit pkgs-unstable;
		};
	};
	in {
		homeConfigurations = {
			"ash@nixos" = mkHome "nixos";
			# "ash@laptop" = mkHome "laptop";
			"ash@server" = mkHome "server";
		};
	};
}
