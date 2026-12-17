config() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ ! -r $OLD ]; then
    mv $NEW $OLD
  elif [ "$(cat $OLD | md5sum)" = "$(cat $NEW | md5sum)" ]; then
    rm $NEW
  fi
}

if [ -d etc/slacker ]; then
  for NEW in etc/slacker/*.new; do
    [ -e "$NEW" ] && config $NEW
  done
fi
