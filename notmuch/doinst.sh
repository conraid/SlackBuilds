if [ -x /usr/bin/update-desktop-database ]; then
  /usr/bin/update-desktop-database -q usr/share/applications > /dev/null 2>&1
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
