config() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  # If there's no config file by that name, mv it over:
  if [ ! -r $OLD ]; then
    mv $NEW $OLD
  elif [ "$(cat $OLD | md5sum)" = "$(cat $NEW | md5sum)" ]; then
    # toss the redundant copy
    rm $NEW
  fi
  # Otherwise, we leave the .new copy for the admin to consider...
}

if [ -x /usr/bin/install-info -a -d usr/info ]; then
  (
    cd usr/info
    rm -f dir
    for file in *.info*; do
      /usr/bin/install-info "$file" dir 2> /dev/null
    done
  )
fi

for NEW in etc/freeipmi/*.new; do
  config $NEW
done
config etc/rc.d/rc.bmc-watchdog.new
config etc/rc.d/rc.ipmidetectd.new
config etc/rc.d/rc.ipmiseld.new
config etc/sysconfig/bmc-watchdog.new
