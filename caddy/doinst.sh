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

perms etc/rc.d/rc.caddy.new

# Add user and group (usually uid and gid are SBo suggests)
if ! grep -q "caddy" etc/group; then
  if ! grep -q "398" etc/group; then
    chroot . groupadd -g 398 caddy &> /dev/null
  else
    chroot . groupadd caddy &> /dev/null
  fi
fi

if ! grep -q "caddy" etc/passwd; then
  if ! grep -q "398" etc/passwd; then
    chroot . useradd -u 398 -d /dev/null -s /bin/false -c "caddy" -g caddy caddy &> /dev/null
  else
    chroot . useradd -d /dev/null -s /bin/false -c "caddy" -g caddy caddy &> /dev/null
  fi
fi
