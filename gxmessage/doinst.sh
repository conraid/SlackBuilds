# Update the desktop database:
if [ -x /usr/bin/update-desktop-database ]; then
  /usr/bin/update-desktop-database -q usr/share/applications > /dev/null 2>&1
fi

# Update the mime database:
if [ -x /usr/bin/update-mime-database ]; then
  /usr/bin/update-mime-database usr/share/mime > /dev/null 2>&1
fi

# Update icon cache if one exists
if [ -e usr/share/icons/hicolor/icon-theme.cache ]; then
  if [ -x /usr/bin/gtk-update-icon-cache ]; then
    /usr/bin/gtk-update-icon-cache -t -f -q usr/share/icons/hicolor > /dev/null 2>&1
  fi
fi

if [ -x /usr/bin/install-info -a -d usr/info ]; then
  (
    cd usr/info
    rm -f dir
    for file in *.info*; do
      /usr/bin/install-info "$file" dir 2> /dev/null
    done
  )
fi
