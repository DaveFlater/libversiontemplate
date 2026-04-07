# libversiontemplate:  Expose a semantic version number at configuration,
# preprocessing, compile, link, and run times using GNU Autotools
# © 2026 David Flater; MIT License.

# Update these numbers on every release
m4_define([LVT_VERSION_MAJOR], [1])
m4_define([LVT_VERSION_MINOR], [0])
m4_define([LVT_VERSION_PATCH], [1])

# -------
m4_define([LVT_VERSION], LVT_VERSION_MAJOR.LVT_VERSION_MINOR.LVT_VERSION_PATCH)
m4_define([LVT_VERSION_STR], \"LVT_VERSION\")

AC_INIT([libversiontemplate], m4_defn([LVT_VERSION]))
AC_CONFIG_SRCDIR([Makefile.am])
AC_CONFIG_MACRO_DIR([m4])
AC_CONFIG_HEADERS([libversiontemplate_config.h])
AM_INIT_AUTOMAKE([foreign dist-xz no-dist-gzip subdir-objects -Wall -Werror])

AC_LANG([C])
AC_PROG_CC
AM_PROG_AR
AC_REQUIRE_CPP
LT_INIT

AC_SUBST([LIBVERSIONTEMPLATE_VERSION_MAJOR], LVT_VERSION_MAJOR)
AC_SUBST([LIBVERSIONTEMPLATE_VERSION_MINOR], LVT_VERSION_MINOR)
AC_SUBST([LIBVERSIONTEMPLATE_VERSION_PATCH], LVT_VERSION_PATCH)
AC_SUBST([LIBVERSIONTEMPLATE_VERSION],       LVT_VERSION)
AC_SUBST([LIBVERSIONTEMPLATE_VERSION_STR],   LVT_VERSION_STR)

AC_SUBST([LIBVERSIONTEMPLATE_VERSION_MAJOR_FUNNAME],
  m4_format('libversiontemplate_version_major_%s', LVT_VERSION_MAJOR))
AC_SUBST([LIBVERSIONTEMPLATE_VERSION_MINOR_FUNNAME],
  m4_format('libversiontemplate_version_minor_%s', LVT_VERSION_MINOR))
AC_SUBST([LIBVERSIONTEMPLATE_VERSION_PATCH_FUNNAME],
  m4_format('libversiontemplate_version_patch_%s', LVT_VERSION_PATCH))

AC_CONFIG_FILES([Makefile libversiontemplate.h libversiontemplate.c
                libversiontemplate.pc])
AC_OUTPUT
