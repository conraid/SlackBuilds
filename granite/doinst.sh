# Update icon cache if one exists
if [ -e usr/share/icons/hicolor/icon-theme.cache ]; then
  if [ -x /usr/bin/gtk-update-icon-cache ]; then
    /usr/bin/gtk-update-icon-cache -t -f -q usr/share/icons/hicolor > /dev/null 2>&1
  fi
fi
