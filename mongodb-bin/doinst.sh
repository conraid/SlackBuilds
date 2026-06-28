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

config etc/logrotate.d/mongodb.new
config etc/mongod.conf.new
config etc/mongos.conf.new
perms etc/rc.d/rc.mongodb.new

# Add user and group (uid and gid are SBo suggests)
if ! grep -q "^mongo:" etc/group; then
  if ! grep -q ":285:" etc/group; then
    chroot . groupadd -g 285 mongo &> /dev/null
  else
    chroot . groupadd mongo &> /dev/null
  fi
fi

if ! grep -q "^mongo:" etc/passwd; then
  if ! grep -q ":285:" etc/passwd; then
    chroot . useradd -u 285 -d /var/lib/mongodb -s /bin/false -c "MongoDB" -g mongo mongo &> /dev/null
  else
    chroot . useradd -d /var/lib/mongodb -s /bin/false -c "MongoDB" -g mongo mongo &> /dev/null
  fi
fi

# Now that the user definitely exists (with ID 285 or dynamic),
# we fix the ownership of the directories
if [ -d var/lib/mongodb ]; then
  chown -R mongo:mongo var/lib/mongodb &> /dev/null
fi
if [ -d var/log/mongodb ]; then
  chown -R mongo:mongo var/log/mongodb &> /dev/null
fi
