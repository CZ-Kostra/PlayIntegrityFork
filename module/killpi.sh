#!/system/bin/sh
# killpi.sh by osm0sis @ xda-developers
#
# Kill the Google Play services DroidGuard and Play Store processes
# (com.google.android.gms.unstable and com.android.vending)

if [ "$USER" != "root" -a "$(whoami 2>/dev/null)" != "root" ]; then
  echo "killpi: need root permissions";
  exit 1;
fi;

PACKAGES="com.google.android.gms com.android.vending";

if [ "$1" = "-s" ]; then
  for pkg in $PACKAGES; do
    am force-stop "$pkg" && echo "Stopped $pkg" || echo "$pkg failed to stop";
  done;
else
  for pkg in $PACKAGES; do
    if [ "$pkg" = "com.google.android.gms" ]; then
      killall -v "${pkg}.unstable";
    else
      killall -v "$pkg";
    fi;
  done;
fi;
