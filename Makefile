links:
	ln -sf ~/Projects/repos/dotfiles/bashrc		~/.bashrc
	ln -sf ~/Projects/repos/dotfiles/nvim		~/.config/
	ln -sf ~/Projects/repos/dotfiles/foot		~/.config/
	ln -sf ~/Projects/repos/dotfiles/btop 		~/.config/
	ln -sf ~/Projects/repos/dotfiles/fastfetch	~/.config/

unlink:
	rm -rf ~/.bashrc
	rm -rf ~/.config/nvim
	rm -rf ~/.config/foot
	rm -rf ~/.config/fastfetch
	rm -rf ~/.config/btop
