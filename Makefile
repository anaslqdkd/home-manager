.PHONY: update
update:
	home-manager switch --flake .#ash

# TODO: change the makefile to do something like that
# home-manager switch --flake ~/home-manager#ash@nixos

.PHONY: clean
clean:
	nix-collect-garbage -d
