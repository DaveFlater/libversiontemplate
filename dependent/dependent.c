// Example use of libversiontemplate version checks by a dependent
// © 2026 David Flater; MIT License.

#include <stdio.h>
#include <assert.h>
#include "libversiontemplate.h"

// Preprocessing time (header version)
#if LIBVERSIONTEMPLATE_VERSION_MAJOR != 1
#error "This program requires version 1 of libversiontemplate."
#endif

// Compile time (header version)
static_assert(LIBVERSIONTEMPLATE_VERSION_MAJOR == 1);

int main ([[maybe_unused]] int argc, [[maybe_unused]] char **argv) {

  printf("Built with version %s\n", LIBVERSIONTEMPLATE_VERSION_STR);
  printf("Currently linked with version %s\n", libversiontemplate_version);
  // Confirm that the library we linked with is compatible with the header
  // file we built with under semantic versioning rules
  assert(libversiontemplate_version_major == LIBVERSIONTEMPLATE_VERSION_MAJOR);
  assert(libversiontemplate_version_minor >= LIBVERSIONTEMPLATE_VERSION_MINOR);

  return 0;
}
