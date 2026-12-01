#!/bin/sh
set -e
echo "=== autoreconf-msys.sh running ==="
echo "old ACLOCAL_PATH=$ACLOCAL_PATH"
unset ACLOCAL ACLOCAL_PATH

MPREFIX="$(cygpath -u "${MINGW_PREFIX:?MINGW_PREFIX is not set}")"
export ACLOCAL_PATH="$MPREFIX/share/aclocal"
echo "new ACLOCAL_PATH=$ACLOCAL_PATH"

for f in "$MPREFIX/share/aclocal/pkg.m4" \
         /usr/share/aclocal/ax_c_float_words_bigendian.m4; do
  if [ ! -f "$f" ]; then
    echo "ERROR: missing $f"
    exit 1
  fi
  echo "found $f"
done

autoreconf -vfi
