ASPI 1.02 build note
====================

This library is a static OMF library, not a dynamic link library.  The dll\
directory is used only as the Open Watcom object-output directory so the
required project layout is consistent with the build plan.  No ASPIO.DLL is
produced and no export ordinals were invented.
