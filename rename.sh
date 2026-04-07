#!/bin/bash
# libversiontemplate:  Expose a semantic version number at configuration,
# preprocessing, compile, link, and run times using GNU Autotools
# © 2026 David Flater; MIT License.

set -e
if [ $# != 1 ]; then
  echo 'Usage: rename.sh identifier'
  exit
fi
if [ -z "$1" ]; then
  echo 'Identifier may not be a zero-length string'
  exit
fi
if [[ "$1" != lib* ]]; then
  echo 'Identifier must be of the form lib…'
  exit
fi
if [[ "$1" == *[[:space:]]* ]]; then
  echo 'Identifier must not contain spaces'
  exit
fi
if [[ "$1" == *[\!\@\#\$\%\^\&\*\(\)\[\]\/\\\?]* ]]; then
  echo 'Identifier must not contain special characters'
  exit
fi
LC="$1"
UC="${1^^}"
sed -i \
    -e "s/libversiontemplate/$LC/g" \
    -e "s/LIBVERSIONTEMPLATE/$UC/g" \
    -e "s/-lversiontemplate/-l${LC:3}/g" \
    Makefile.am configure.ac libversiontemplate.c.in libversiontemplate.h.in \
    libversiontemplate.pc.in
mv libversiontemplate.c.in $1.c.in
mv libversiontemplate.h.in $1.h.in
mv libversiontemplate.pc.in $1.pc.in
rm -f libversiontemplate*
autoreconf -i
