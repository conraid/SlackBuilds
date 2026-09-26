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

perms() {
  # Keep same perms on file
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ -e $OLD ]; then
    cp -a $OLD $NEW.incoming
    cat $NEW > $NEW.incoming
    mv $NEW.incoming $NEW
  fi
  config $NEW
}

perms etc/rc.d/rc.vaultwarden.new
config etc/vaultwarden/vaultwarden.env.new

# I use 502 for vaultwarden. Not used by SBo.
if ! grep -q "^vaultwarden:" etc/group; then
  if ! grep -q ":502:" etc/group; then
    chroot . groupadd -g 502 vaultwarden &> /dev/null
  else
    chroot . groupadd vaultwarden &> /dev/null
  fi
fi

if ! grep -q "^vaultwarden:" etc/passwd; then
  if ! grep -q ":502:" etc/passwd; then
    chroot . useradd -u 502 -d /dev/null -s /bin/false -c "NAME" -g vaultwarden vaultwarden &> /dev/null
  else
    chroot . useradd -d /dev/null -s /bin/false -c "NAME" -g vaultwarden vaultwarden &> /dev/null
  fi
fi
