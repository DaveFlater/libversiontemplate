# libversiontemplate:  Expose a semantic version number at configuration, preprocessing, compile, link, and run times using GNU Autotools

© 2026 David Flater; [MIT License](https://spdx.org/licenses/MIT.html).

GNU Autotools scripts included in release tarballs carry their own licenses.
Refer to their header comments for details.

- [Overview](#overview)
- [Version indicators provided](#indicators)
- [For library maintainers](#usetemplate)
- [For dependents](#checkversion)

## <a name="overview"> Overview

Libversiontemplate provides a starting point for a [semantically
versioned](https://semver.org/) shared library.  Using this template ensures
that the semantic version number will be checkable at configuration,
preprocessing, compile, link, and run times.

In following sections, "dependent" means the entity who needs to check the
version number of the library, i.e., an app or another library that has the
first library as a dependency, or the maintainer of such.

## <a name="indicators"> Version indicators provided

### pkg-config metadata

In libversiontemplate.pc:

    Name: libversiontemplate
    Version: 1.2.3

### Preprocessor macros

Defined in libversiontemplate.h:

    // Preprocessing or compile time (header version)
    #define LIBVERSIONTEMPLATE_VERSION_MAJOR 1
    #define LIBVERSIONTEMPLATE_VERSION_MINOR 2
    #define LIBVERSIONTEMPLATE_VERSION_PATCH 3
    #define LIBVERSIONTEMPLATE_VERSION       1.2.3
    #define LIBVERSIONTEMPLATE_VERSION_STR   "1.2.3"

Incidentally, autoconf defines the following in libversiontemplate_config.h:

    #define PACKAGE_STRING "libversiontemplate 1.2.3"
    #define PACKAGE_VERSION "1.2.3"
    #define VERSION "1.2.3"

However, a dependent would not normally include the config header, and it is
not normally installed when the library is installed.  These values are
exposed only if the library passes them through.

### Global functions with external linkage

Defined in libversiontemplate.c:

    // Link time (bin version)
    void libversiontemplate_version_major_1 () {}
    void libversiontemplate_version_minor_2 () {}
    void libversiontemplate_version_patch_3 () {}

### Const global variables with external linkage

Declared in libversiontemplate.h:

    // Run time (bin version)
    extern const uint16_t libversiontemplate_version_major,
                          libversiontemplate_version_minor,
                          libversiontemplate_version_patch;
    extern const char     libversiontemplate_version[];

Defined in libversiontemplate.c:

    // Run time (bin version)
    const uint16_t libversiontemplate_version_major = 1U,
                   libversiontemplate_version_minor = 2U,
                   libversiontemplate_version_patch = 3U;
    const char libversiontemplate_version[] = "1.2.3";

Although one can define constexpr global variables in libversiontemplate.h
for compile-time checking of the header version, they add little value over
the preprocessor macros that are already there.

### Grep-friendly embedded version string

Defined in libversiontemplate.c:

    // For strings | grep -F 'libversiontemplate version' (bin version)
    const char libversiontemplate_version_long[] =
      "libversiontemplate version " "1.2.3";

## <a name="usetemplate"> For library maintainers

### Autotools basics

You probably don't want to build and install libversiontemplate on your
system.  Libversiontemplate is a template in the sense that you use it as the
starting point for what you are building.  It does nothing on its own except
serve as an example.  But you do need to understand the basics of Autotools
for libversiontemplate to be of any use to you in your own project.

[Autotools introduction](https://www.gnu.org/software/automake/manual/html_node/Autotools-Introduction.html)

The precious source files in this case are Makefile.am, configure.ac,
libversiontemplate.c.in, libversiontemplate.h.in, and
libversiontemplate.pc.in.  If you are starting with sources from git, you'll
need to do `autoreconf -i` to generate all of the other files that are part
of the build system.  If you are using a release tarball instead, an initial
version of those generated files will be included, but you'll still have to
do `autoreconf -i` eventually to update them.

Once the build system is in place, the normal process to build and install a
library in the default location is `./configure && make && make install`.
Refer to `./configure --help` or [the Autoconf documentation](https://www.gnu.org/savannah-checkouts/gnu/autoconf/manual/autoconf-2.73/html_node/Running-configure-Scripts.html) for more options.

### Applying the template

1. Copy the following files into your project:  Makefile.am configure.ac libversiontemplate.c.in libversiontemplate.h.in libversiontemplate.pc.in
2. Replace every instance of "libversiontemplate" or "LIBVERSIONTEMPLATE" with the identifier of your project (library).
3. Replace the -lversiontemplate at the end of libversiontemplate.pc.in with the correspondinging -l… for your library (without the leading "lib").
4. Replace header comments and copyright notices with the appropriate text.

The script rename.sh can be used to complete the second and third steps
quickly, but back up your files first:  the transformation is one-way and
slightly risky.  rename.sh takes a single command-line argument, which is the
identifier of your project.  This identifier should begin with "lib" and
contain no spaces or special characters.  rename.sh will alter the
aforementioned files in the current directory, delete any remaining
libversiontemplate* files, and run autoreconf -i to propagate the changes.

### Incrementing the semantic version

The semantic version number needs to be updated in only one place:  at the
top of configure.ac.

    # Update these numbers on every release
    m4_define([LVT_VERSION_MAJOR], [1])
    m4_define([LVT_VERSION_MINOR], [2])
    m4_define([LVT_VERSION_PATCH], [3])

### Incrementing the shared library version

The shared library version is *completely separate from* the semantic
version.  It follows *different rules*.  There are *reasons* for this.  A
good explanation and a process for updating the shared library version are
provided by the [Libtool
documentation](https://www.gnu.org/software/libtool/manual/html_node/Updating-version-info.html).

The shared library version is updated by changing the colon-separated values
in the last line of Makefile.am:

    # Update shared library version info on every release
    libversiontemplate_la_LDFLAGS = -version-info 0:0:0 -no-undefined

### Applying the changes

After updating configure.ac and Makefile.am, run autoreconf to ensure that
the new numbers are propagated.

## <a name="checkversion"> For dependents

In subdirectory dependent is an example application that demonstrates the
following ways to check the version of the library.

### Configuration time (pkg-config)

In configure.ac:

    # Configure time:  find libversiontemplate version 1 or greater
    PKG_CHECK_MODULES(LIBVERSIONTEMPLATE, [libversiontemplate >= 1])

If a suitable version is found, PKG_CHECK_MODULES puts the applicable
compiler and linker switches into LIBVERSIONTEMPLATE_CFLAGS and
LIBVERSIONTEMPLATE_LIBS for use in Makefile.am:

    AM_CFLAGS = $(LIBVERSIONTEMPLATE_CFLAGS)
    LDADD     = $(LIBVERSIONTEMPLATE_LIBS)

### Preprocessing time

In any source file that includes libversiontemplate.h:

    // Preprocessing time (header version)
    #if LIBVERSIONTEMPLATE_VERSION_MAJOR != 1
    #error "This program requires version 1 of libversiontemplate."
    #endif

### Compile time

In any source file that includes libversiontemplate.h:

    // Compile time (header version)
    static_assert(LIBVERSIONTEMPLATE_VERSION_MAJOR == 1);

### Link time

In configure.ac:

    # Link time:  find libversiontemplate version 1.x
    # This is redundant after PKG_CHECK_MODULES has succeeded, but both are shown
    # here for demonstration purposes.
    AC_CHECK_LIB([versiontemplate],
                 [libversiontemplate_version_major_1],
                 [],
                 [AC_MSG_ERROR([cannot find libversiontemplate 1.x; try setting -L path in LDFLAGS.])])

AC_CHECK_LIB is the original Autoconf way to find a library.  Instead of
depending on pkg-config metadata as PKG_CHECK_MODULES does, it links a test
program that calls a specified function within the library.  If linking
succeeds, it prepends -lversiontemplate to LIBS and defines
HAVE_LIBVERSIONTEMPLATE.

It is redundant to do AC_CHECK_LIB after PKG_CHECK_MODULES has succeeded in
finding a given library.  Since the dependent example does both for
demonstration purposes, it ends up with a duplicate -lversiontemplate on the
command line.

### Run time

In the main program:

    printf("Built with version %s\n", LIBVERSIONTEMPLATE_VERSION_STR);
    printf("Currently linked with version %s\n", libversiontemplate_version);
    // Confirm that the library we linked with is compatible with the header
    // file we built with under semantic versioning rules
    assert(libversiontemplate_version_major == LIBVERSIONTEMPLATE_VERSION_MAJOR);
    assert(libversiontemplate_version_minor >= LIBVERSIONTEMPLATE_VERSION_MINOR);

### Bonus: command line

How to retrieve the semantic version from a static or shared library binary:

    bash$ strings libversiontemplate.so.0.0.0 | grep -F 'libversiontemplate version'
    libversiontemplate version 1.2.3
