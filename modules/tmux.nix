{ pkgs, ... }:
{
	programs.tmux = {
		enable = true;
		mouse = true;
		prefix = "C-Space";
		baseIndex = 1;
		terminal = "xterm-256color";
		
		extraConfig = ''
			set -as terminal-features ",*:RGB"
			set -g default-terminal "tmux-256color"
			
			# Status bar on bottom
			set-option -g status-position bottom
			
			# Unbind default prefix
			unbind C-b
			bind C-Space send-prefix
			
			# Start panes at 1
			set -g pane-base-index 1
			set-window-option -g pane-base-index 1
			set-option -g renumber-windows on

			# Start sessions at 1
			set -g base-index 1

			# Use Alt-arrow keys without prefix key to switch panes
			bind -n M-Left select-pane -L
			bind -n M-Right select-pane -R
			bind -n M-Up select-pane -U
			bind -n M-Down select-pane -D
			
			# Shift arrow to switch windows
			bind -n S-Left  previous-window
			bind -n S-Right next-window
			
			# Shift Alt vim keys to switch windows
			bind -n M-h previous-window
			bind -n M-l next-window

			bind -n M-& select-window -t 1 
			bind -n M-é select-window -t 2
			bind -n M-\" select-window -t 3
			bind -n M-\' select-window -t 4
			bind -n M-( select-window -t 5
			bind -n M-\- select-window -t 6
			bind -n M-è select-window -t 7
			bind -n M-_ select-window -t 8
			bind -n M-ç select-window -t 9

			# Renumbering windows after closing one
			set -g renumber-windows on

			# Moving windows
			bind -r < swap-window -t -1
			bind -r > swap-window -t +1

			bind '$' command-prompt -p "(rename-session '#S')" "rename-session '%%'"
			bind , command-prompt -p "(rename-window '#W')" "rename-window '%%'"

			
			# Resizing panes with Prefix + Alt h/j/k/l 
			bind -r M-h resize-pane -L 5
			bind -r M-j resize-pane -D 5
			bind -r M-k resize-pane -U 5
			bind -r M-l resize-pane -R 5

			
			# Set vi-mode
			set-window-option -g mode-keys vi
			
			# Vi-mode keybindings
			bind-key -T copy-mode-vi v send-keys -X begin-selection
			bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
			bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
			
			# Split windows in current path
			bind '"' split-window -v -c "#{pane_current_path}"
			bind % split-window -h -c "#{pane_current_path}"

			# bind-key C-f run-shell -b "${pkgs.tmux-sessionizer}/bin/tms switch"
			# bind-key C-l display-popup -E -w 80% -h 80% "${pkgs.tmux-sessionizer}/bin/tms"

			unbind-key x
			bind-key x kill-pane
			bind r source-file ~/.tmux.conf \; display "Configuration reloaded."

		'';

	plugins = with pkgs.tmuxPlugins; [
		sensible
		yank
		vim-tmux-navigator
# tmux-fzf
				{
					plugin = tmux-fzf;
					extraConfig = ''
						TMUX_FZF_LAUNCH_KEY="C-f"
						bind-key -n "M-z" run-shell -b "${pkgs.tmuxPlugins.tmux-fzf}/share/tmux-plugins/tmux-fzf/scripts/session.sh switch"
						bind-key -n "M-v" run-shell -b "${pkgs.tmuxPlugins.tmux-fzf}/share/tmux-plugins/tmux-fzf/scripts/window.sh switch"
						'';
				}
		{
			plugin = rose-pine;
			extraConfig = ''
				set -g @rose_pine_variant 'main'
				set -g @rose_pine_date_time '%d/%m/%Y %H:%M'
				set -g @rose_pine_directory 'on'
				'';
		}
		# {
		# 	plugin = tmux-sessionizer;
		# 	extraConfig = ''
		# 	bind-key C-f run-shell -b "${pkgs.tmuxPlugins.tmux-sessionizer}"
		# 	'';
		#
		# }
		];
	};
}
