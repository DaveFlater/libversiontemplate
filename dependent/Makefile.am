# Example use of libversiontemplate version checks by a dependent
# © 2026 David Flater; MIT License.

ACLOCAL_AMFLAGS = -I m4
AM_CFLAGS = $(LIBVERSIONTEMPLATE_CFLAGS)
LDADD     = $(LIBVERSIONTEMPLATE_LIBS)
bin_PROGRAMS = dependent
dependent_SOURCES = dependent.c
