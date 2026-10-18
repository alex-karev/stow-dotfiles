#!/bin/bash
layouts=("keyboard-us" "keyboard-ru" "pinyin")
case "$1" in
  -s|--status)
    fcitx5-remote -n | awk '{
      if ($0=="keyboard-us") print "en";
      else if ($0=="keyboard-ru") print "ru";
      else if ($0=="pinyin") print "cn";
      else print "?"
    }'
    ;;
  "" )
    current=$(fcitx5-remote -n)
    next_index=0
    for i in "${!layouts[@]}"; do
      if [[ "${layouts[$i]}" == "$current" ]]; then
        next_index=$(( (i + 1) % ${#layouts[@]} ))
        break
      fi
    done
    fcitx5-remote -s "${layouts[$next_index]}"
    ;;
  * )
    echo "Unknown option: $1"
    echo "Use -s (--status) or empty"
    exit 1
    ;;
esac
