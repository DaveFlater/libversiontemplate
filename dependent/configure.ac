# Example use of libversiontemplate version checks by a dependent
# © 2026 David Flater; MIT License.

AC_INIT([dependent], [1.0])
AC_CONFIG_SRCDIR([Makefile.am])
AC_CONFIG_MACRO_DIR([m4])
AC_CONFIG_HEADERS([dependent_config.h])
AM_INIT_AUTOMAKE([foreign dist-xz no-dist-gzip subdir-objects -Wall -Werror])

AC_LANG([C])
AC_PROG_CC
AC_REQUIRE_CPP

# Configure time:  find libversiontemplate version 1 or greater
PKG_CHECK_MODULES(LIBVERSIONTEMPLATE, [libversiontemplate >= 1])

# Cheat to avoid complaining about LDFLAGS on AC_CHECK_LIB
SAVED_LDFLAGS="${LDFLAGS}"
LDFLAGS="`pkg-config --libs-only-L libversiontemplate` ${LDFLAGS}"

# Link time:  find libversiontemplate version 1.x
# This is redundant after PKG_CHECK_MODULES has succeeded, but both are shown
# here for demonstration purposes.
AC_CHECK_LIB([versiontemplate],
             [libversiontemplate_version_major_1],
	     [],
             [AC_MSG_ERROR([cannot find libversiontemplate 1.x; try setting -L path in LDFLAGS.])])

LDFLAGS="${SAVED_LDFLAGS}"

AC_CONFIG_FILES([Makefile])
AC_OUTPUT
