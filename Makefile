.PHONY = install $(HOME)/.bashrc deps
.SHELL = /bin/bash
.DEFAULT = install

define link_file
	mkdir -p "$@"
	stow --target="$@" $<
endef

$(HOME)/.local/bin: bin
	$(link_file)

$(HOME)/.local/lib: lib
	$(link_file)

$(HOME)/.config: etc
	$(link_file)

$(HOME)/.bashrc:
	touch $@
	grep -qxF 'source $$HOME/.config/L.sh/settings.sh' $@ || echo 'source $$HOME/.config/L.sh/settings.sh' >> $@

$(HOME)/.config/L.sh/settings.sh: etc/L.sh/settings.sh.sample
	touch '$@'
	grep -qxF 'source $$HOME/.config/L.sh/settings.sh.sample' $@ || sed -i '3i source $$HOME/.config/L.sh/settings.sh.sample' '$@'

.git/hooks/post-merge:
	echo -e '#!/bin/bash\nmake install' > $@
	chmod +x "$@"

deps:
	pacman -S parallel findutils stow bemenu-wayland bemenu fzf curl jq mpv awk grep sed

install: $(HOME)/.local/lib $(HOME)/.local/bin $(HOME)/.config $(HOME)/.bashrc $(HOME)/.config/L.sh/settings.sh .git/hooks/post-merge
