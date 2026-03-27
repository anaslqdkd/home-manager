{ lib, pkgs, zen, nkfrf, ... }:
{
	  imports =
    [
	./modules/packages.nix
	./modules/alacritty.nix
	./modules/zsh.nix
	./modules/gtk.nix
	./modules/tmux.nix
	./modules/ranger.nix
	./modules/zathura.nix
	./modules/neovim.nix

    ];
	programs.direnv.enable = true;

  home = {
    username = "ash";
    homeDirectory = "/home/ash";
    stateVersion = "25.05";
	# sessionVariables = {
	# 	XCURSOR_THEME = "banana-cursor";
	# 	XCURSOR_SIZE  = "40";
	# 	ICON_PATH     = "${pkgs.banana-cursor}/share/icons";
	# };
	# pointerCursor = {
	# 	gtk.enable = true;
	# 	x11.enable = true;
	# 	package = pkgs.banana-cursor;
	# 	name = "Banana";
	# 	size = 40;
	# };
  };
  fonts.fontconfig.enable = true;
  services.mpd = {
    enable = true;
    musicDirectory = "~/music";
    dataDir = "/home/ash/.local/share/mpd";
    extraConfig = ''
      bind_to_address "/tmp/mpd_socket"
      
      input_cache {
        size "1 GB"
      }
      
      audio_output {
        type "pipewire"
        name "PipeWire Sound Server"
      }
      
      input {
        plugin "curl"
      }
    '';
  };
  systemd.user.services.wlsunset = {
	  Unit = {
		  Description = "wlsunset - Day/night gamma adjustment";
		  After = [ "graphical-session.target" ];
		  PartOf = [ "graphical-session.target" ];
	  };

	  Service = {
		  ExecStart = "${pkgs.wlsunset}/bin/wlsunset -l 48 -L 2 -t 4000 -T 6500";
		  Restart = "on-failure";
	  };

	  Install = {
		  WantedBy = [ "graphical-session.target" ];
	  };
  };
}


# TODO: add git config
# TODO: add power management
