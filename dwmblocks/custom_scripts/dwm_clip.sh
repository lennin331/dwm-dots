#!/usr/bin/env bash

HISTFILE="$HOME/.dwm_clip"

current=$(xclip -out -selection clipboard 2>/dev/null) #get the current selection

if [ -n "$current" ]; then

    grep -Fvx "$current" "$HISTFILE" > "$HISTFILE.tmp" 2>/dev/null
    echo "$current" | cat - "$HISTFILE.tmp" > "$HISTFILE"
    rm -f "$HISTFILE.tmp"
fi

# Limit history to 50 lines
head -n 50 "$HISTFILE" > "$HISTFILE.tmp" && mv "$HISTFILE.tmp" "$HISTFILE"

# Interactive selection using fzf inside a square terminal layout
selected=$(cat "$HISTFILE" | fzf --prompt="clip > " \
                                --height=100% \
                                --layout=reverse \
                                --border=rounded)

# If an item was selected, copy it back to clipboard and primary selections
if [ -n "$selected" ]; then
    printf '%s' "$selected" | setsid -f xclip -selection clipboard -in >/dev/null 2>&1
    printf '%s' "$selected" | setsid -f xclip -selection primary -in >/dev/null 2>&1
fi

# In monocle or stack mode the clip history adapts the current mode attributes and treated as a terminal window
# Requires manual exit or killactive bind to close the clip history


#Github: lennin331
