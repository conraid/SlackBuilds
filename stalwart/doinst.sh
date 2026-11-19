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

perms etc/rc.d/rc.stalwart.new
config etc/stalwart/config.env.new

# Add group
if ! grep -q '^stalwart:' etc/group; then
  if ! grep -q '^[^:]*:[^:]*:503:' etc/group; then
    chroot . /usr/sbin/groupadd -g 503 stalwart
  else
    chroot . /usr/sbin/groupadd stalwart
  fi
fi

# Add user
if ! grep -q '^stalwart:' etc/passwd; then
  if ! grep -q '^[^:]*:[^:]*:503:' etc/passwd; then
    chroot . /usr/sbin/useradd -u 503 -d /dev/null -s /bin/false -c "Stalwart" -g stalwart stalwart
  else
    chroot . /usr/sbin/useradd -d /dev/null -s /bin/false -c "Stalwart" -g stalwart stalwart
  fi
fi

if command -v setcap > /dev/null 2>&1; then
  chroot . setcap cap_net_bind_service=+ep usr/bin/stalwart
fi
