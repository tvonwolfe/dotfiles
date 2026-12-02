#!/usr/bin/sh

swaymsg "[title=task-tui] scratchpad show" || ghostty --env=EDITOR=nvim --title=task-tui -e taskwarrior-tui

