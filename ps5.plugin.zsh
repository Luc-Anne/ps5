# https://github.com/Luc-Anne/ps5

_ps5_colorize_ps5() {
	if [ -n "$PS5_STYLE" ]; then
		if [ -n "$PS5" ]; then
			region_highlight=("P 0 $#PS5 $PS5_STYLE")
		else
			region_highlight=()
		fi
	fi
}

_ps5_keep_ps5_in_buffer() {
	if [ -n "$PS5" ]; then
		if case $BUFFER in "$PS5"*) false;; *) true;; esac; then
			BUFFER=$PS5
			CURSOR=$#BUFFER
		fi
	fi
	_ps5_colorize_ps5
}

_ps5_toogle_ps5() {
	if [ -n "$PS5" ]; then
		PS5=''
	else
		PS5=${BUFFER:0:$CURSOR}
	fi
	_ps5_colorize_ps5
}

_ps5() {
	# Connect plugin to zsh
	autoload -Uz add-zle-hook-widget
	zle -N _ps5_toogle_ps5

	# Data
	(( ! ${+PS5} )) &&
	builtin typeset -g PS5=''

	(( ! ${+PS5_STYLE} )) &&
	builtin typeset -g PS5_STYLE='underline'

	# Events
	add-zle-hook-widget line-init _ps5_keep_ps5_in_buffer
	add-zle-hook-widget line-pre-redraw _ps5_keep_ps5_in_buffer
	bindkey '^J' _ps5_toogle_ps5
}

_ps5
