if [ -x /usr/bin/install-info -a -d usr/info ]; then
  (
    cd usr/info
    rm -f dir
    for file in *.info*; do
      /usr/bin/install-info "$file" dir 2> /dev/null
    done
  )
fi
