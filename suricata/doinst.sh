config() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ ! -r $OLD ]; then
    mv $NEW $OLD
  elif [ "$(cat $OLD | md5sum)" = "$(cat $NEW | md5sum)" ]; then
    rm $NEW
  fi
}
perms() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ -e $OLD ]; then
    cp -a $OLD $NEW.incoming
    cat $NEW > $NEW.incoming
    mv $NEW.incoming $NEW
  fi
  config $NEW
}

for NEW in etc/suricata/*.new; do
  config $NEW
done
perms etc/rc.d/rc.suricata.new

# Add user and group (uid=501 and gid=501)
if ! grep -q "^suricata:" etc/group; then
  if ! grep -q ":501:" etc/group; then
    chroot . groupadd -g 501 -r suricata &> /dev/null
  else
    chroot . groupadd -r suricata &> /dev/null
  fi
fi
if ! grep -q "^suricata:" etc/passwd; then
  if ! grep -q ":501:" etc/passwd; then
    chroot . useradd -u 501 -r -d /dev/null -s /bin/false -g suricata suricata &> /dev/null
  else
    chroot . useradd -r -d /dev/null -s /bin/false -g suricata suricata &> /dev/null
  fi
fi

chroot . chown -R suricata:suricata var/log/suricata &> /dev/null
chroot . chown -R suricata:suricata var/lib/suricata &> /dev/null

if [ -d run/suricata ]; then
  chroot . chown -R suricata:suricata run/suricata &> /dev/null
fi
