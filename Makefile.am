# libversiontemplate:  Expose a semantic version number at configuration,
# preprocessing, compile, link, and run times using GNU Autotools
# © 2026 David Flater; MIT License.

ACLOCAL_AMFLAGS = -I m4
lib_LTLIBRARIES = libversiontemplate.la
nodist_libversiontemplate_la_SOURCES = libversiontemplate.c libversiontemplate_config.h
nodist_include_HEADERS = libversiontemplate.h
EXTRA_DIST = LICENSE README.md rename.sh dependent/Makefile.am dependent/configure.ac dependent/dependent.c

pkgconfigdir = $(libdir)/pkgconfig
pkgconfig_DATA = libversiontemplate.pc

# -version-info current:revision:age

# Shared library versions ARE NOT release versions.  See here:
# https://www.gnu.org/software/libtool/manual/html_node/Updating-version-info.html

# If the library source code has changed at all since the last update,
# then increment revision (c:r:a becomes c:r+1:a).

# If any interfaces have been added, removed, or changed since the
# last update, increment current, and set revision to 0.

# If any interfaces have been added since the last public release,
# then increment age.

# If any interfaces have been removed since the last public release,
# then set age to 0.

# Update shared library version info on every release
libversiontemplate_la_LDFLAGS = -version-info 0:0:0 -no-undefined
