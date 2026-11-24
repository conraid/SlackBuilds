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

perms etc/rc.d/rc.stalwart-proxy.new
config etc/stalwart/proxy/config.env.new
config etc/stalwart/proxy/config.toml.new
config etc/stalwart/proxy/mappings/mappings.tsv.new

if command -v setcap > /dev/null 2>&1; then
  chroot . setcap cap_net_bind_service=+ep usr/bin/stalwart-proxy
fi

# Add user and group
if ! grep -q "stalwart" etc/group; then
  if ! grep -q "503" etc/group; then
    chroot . groupadd -g YYY stalwart &> /dev/null
  else
    chroot . groupadd stalwart &> /dev/null
  fi
fi

if ! grep -q "stalwart" etc/passwd; then
  if ! grep -q "503" etc/passwd; then
    chroot . useradd -u 503 -d /dev/null -s /bin/false -c "NAME" -g stalwart stalwart &> /dev/null
  else
    chroot . useradd -d /dev/null -s /bin/false -c "NAME" -g stalwart stalwart &> /dev/null
  fi
fi
