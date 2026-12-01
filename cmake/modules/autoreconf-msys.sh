#!/bin/sh
set -e
echo "=== autoreconf-msys.sh running ==="
echo "old ACLOCAL_PATH=$ACLOCAL_PATH"
unset ACLOCAL ACLOCAL_PATH

MPREFIX="$(cygpath -u "${MINGW_PREFIX:?MINGW_PREFIX is not set}")"
export ACLOCAL_PATH="$MPREFIX/share/aclocal"
echo "new ACLOCAL_PATH=$ACLOCAL_PATH"

which sh perl autoreconf aclocal
aclocal --print-ac-dir
ls -l /usr/share/aclocal/tcl.m4 || true

for f in pkg.m4 ax_c_float_words_bigendian.m4; do
  if [ ! -f "$MPREFIX/share/aclocal/$f" ]; then
    echo "ERROR: missing $MPREFIX/share/aclocal/$f"
    exit 1
  fi
done

autoreconf -vfi
