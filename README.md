# ASPI Interface Library 1.02

Open Watcom 2 rebuild of the OS/2 ASPI Interface Library for ArcaOS and
OS/2 Warp 4.52. This package builds a **static** library; it does not
produce a DLL or an import library.

## Requirements

- Open Watcom 2.0.1 (`wcc386`, `wmake`, `wlink`, `wlib`).
- OS/2 Toolkit 4.5.2 headers at `C:\OS2TK45`.
- ArcaOS or OS/2 Warp 4.52. The ASPI samples require `OS2ASPI.DMD` and an
  ASPI router to do real SCSI I/O; they start and report errors when one is
  not installed.

## Quick start

From the project root on the OS/2 command line:

    set WATCOM=C:\WATCOM
    set OS2TK=C:\OS2TK45
    compile_wat.cmd

`compile_wat.cmd` sets the remaining environment defaults, runs a clean
build, writes `compile.log`, and types the log. The samples can be rebuilt
separately with `sample\compile_sample.cmd`.

## Repository layout

    Makefile.wat         Open Watcom 2.0 wmake build file
    compile_wat.cmd      Clean build wrapper; generates compile.log
    README.md            This guide
    dll\                 Object output directory (no DLL is produced)
    lib\aspio.lib        Rebuilt static ASPI library
    h\                   Public headers: aspio.h, scsi.h, srb.h, defines.h
    src\                 Recompiled library sources
    src\legacy\          Original OMF objects for the three PLX flash APIs
    sample\              VIO samples and their linker directive files
    sample\compile_sample.cmd
    doc\                 Original library documentation
    makefile, compiler.mkf  Original legacy build files, retained for reference

## Build details

Library objects are compiled into `dll\` with:

    wcc386 -bt=os2 -mf -5s -fpi -Oaxt -W3 -ze -DNDEBUG -I=h -I=src ...

The `-5s` stack-based calling convention is deliberate. It preserves the
original undecorated public symbol names (`AspiOpen`, `AHInquiryType`,
`strLastSense`, etc.) that the register-based convention would decorate with
a trailing or leading underscore. Samples therefore link against
`CLIB3S.LIB`, the matching stack-based C runtime.

`lib\aspio.lib` is assembled with `wlib -q -b -c` from the recompiled
objects plus three original OMF objects in `src\legacy\`. The sources for
`AspiPlxFlashCheck`, `AspiPlxFlashErase` and `AspiPlxFlashWrite` were not
shipped with the original library; their objects are reused unchanged so the
documented API remains available. No DLL, import library or export ordinals
are created.

`Makefile.wat` uses `.ERASE`, `&` continuations and `.SYMBOLIC` targets.
`clean` removes generated objects, maps, logs, the library and sample EXEs.

## Verify the build

1. `compile.log` must contain zero errors.
2. Check the public symbols:

       wlib -q -l=lib\aspio.lst lib\aspio.lib

   The list must contain exactly: `AHInquiryQual`, `AHInquiryType`,
   `AHSense`, `AspiClose`, `AspiDefectData`, `AspiGetType`, `AspiHAInq`,
   `AspiInquiry`, `AspiModeSelect`, `AspiModeSense`, `AspiMount`,
   `AspiOpen`, `AspiPlxFlashCheck`, `AspiPlxFlashErase`,
   `AspiPlxFlashWrite`, `AspiReadSeq`, `AspiRewind`, `AspiSendSRB`,
   `strLastSense`.

3. Check each sample with `C:\OS2\BLDLEVEL.EXE SAMPLE\<name>.EXE`; the
   displayed revision must be `1.02` with vendor `OS2World`.
4. Run the samples and confirm no new entries appear in `C:\POPUPLOG.OS2`.

## Running the sample

The samples are VIO programs. Run them from an OS/2 command prompt, for
example `SAMPLE\ASPISCAN.EXE`. They print adapter/device information or an
ASPI error message and exit; no PM launch context is needed.

## Public API and ordinals

See `h\aspio.h` for the declarations: `AspiOpen`, `AspiClose`,
`AspiSendSRB`, `AspiHAInq`, `AspiGetType`, `AspiInquiry`, `AspiModeSense`,
`AspiModeSelect`, `AspiMount`, `AspiRewind`, `AspiReadSeq`,
`AspiDefectData`, the three `AspiPlxFlash*` routines, `AHInquiryType`,
`AHInquiryQual`, `AHSense` and the `strLastSense` data symbol.

There are no ordinals: this is a static library, so no export table exists
and no ordinal numbers have been invented.

## Version information

Package version is **1.02**. The sample BLDLEVEL signatures are:

    @#OS2World:1.02#@ASPISCAN 1.02 - ASPI adapter scanner sample (Open Watcom 2)
    @#OS2World:1.02#@DISPDEF 1.02 - ASPI defect list sample (Open Watcom 2)
    @#OS2World:1.02#@DISPG 1.02 - ASPI device group sample (Open Watcom 2)
    @#OS2World:1.02#@SCACHE 1.02 - ASPI disk cache sample (Open Watcom 2)
    @#OS2World:1.02#@TAPE 1.02 - ASPI tape control sample (Open Watcom 2)

Static libraries carry no BLDLEVEL record; the signatures above identify the
samples and the package version.

## Documentation

`doc\aspio.txt` is the original library documentation (requirements, source
notes and credits). `doc\file_id.diz` is the original archive description.
Historical version references inside those files are left unchanged.

## Known constraints

- The library is static by design. The general rebuild plan's DLL, import
  library, export-ordinal and resource steps do not apply and were not
  invented for this package.
- The three PLX flash routines cannot be recompiled from source: the
  original OMF objects are retained verbatim. Their compiler/toolchain is
  therefore not part of this OW2 build.
- Only VIO samples are provided; there are no PM samples or resources.
- No IPF/INF source is shipped, so no manual was regenerated.

## License and credits

The repository README states BSD 3-Clause licensing; the original library
documentation notes that the source has no copyright except for part of
`scsi.h` (see the header). Both original notices are preserved. Thanks to
Vitus Jensen for the ASPI Interface Library and to Daniel Dorau for the
ASPI router referenced in the original documentation.
