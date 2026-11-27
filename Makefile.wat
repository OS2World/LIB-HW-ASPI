# ASPI Interface Library 1.02 - Open Watcom 2 static rebuild for OS/2
# Run compile_wat.cmd from the project root (or wmake after setting the env).

WATCOM = C:\WATCOM
OS2TK = C:\OS2TK45
CC = wcc386
WL = wlink
WLIB = wlib
CFLAGS = -bt=os2 -mf -5s -fpi -Oaxt -W3 -ze -DNDEBUG -I=h -I=src -I=$(OS2TK)\h -I=$(WATCOM)\h -I=$(WATCOM)\h\os2

.ERASE

all: dll\aspill.obj dll\hainq.obj dll\devtype.obj dll\modesense.obj dll\modeselect.obj dll\rewind.obj dll\mount.obj dll\seqread.obj dll\inquiry.obj dll\defects.obj dll\ascii.obj src\legacy\plxflshchk.obj src\legacy\plxflshera.obj src\legacy\plxflshwr.obj lib\aspio.lib sample\aspiscan.obj sample\dispdef.obj sample\dispg.obj sample\scache.obj sample\tape.obj sample\aspiscan.exe sample\dispdef.exe sample\dispg.exe sample\scache.exe sample\tape.exe .SYMBOLIC
	@echo ASPI 1.02 build complete

# ---- library objects ----

.ERASE
dll\aspill.OBJ: src\aspill.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\aspill.OBJ src\aspill.c
.ERASE
dll\hainq.OBJ: src\hainq.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\hainq.OBJ src\hainq.c
.ERASE
dll\devtype.OBJ: src\devtype.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\devtype.OBJ src\devtype.c
.ERASE
dll\modesense.OBJ: src\modesense.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\modesense.OBJ src\modesense.c
.ERASE
dll\modeselect.OBJ: src\modeselect.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\modeselect.OBJ src\modeselect.c
.ERASE
dll\rewind.OBJ: src\rewind.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\rewind.OBJ src\rewind.c
.ERASE
dll\mount.OBJ: src\mount.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\mount.OBJ src\mount.c
.ERASE
dll\seqread.OBJ: src\seqread.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\seqread.OBJ src\seqread.c
.ERASE
dll\inquiry.OBJ: src\inquiry.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\inquiry.OBJ src\inquiry.c
.ERASE
dll\defects.OBJ: src\defects.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\defects.OBJ src\defects.c
.ERASE
dll\ascii.OBJ: src\ascii.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=dll\ascii.OBJ src\ascii.c

# ---- static library ----

.ERASE
lib\aspio.lib: dll\aspill.obj dll\hainq.obj dll\devtype.obj dll\modesense.obj dll\modeselect.obj dll\rewind.obj dll\mount.obj dll\seqread.obj dll\inquiry.obj dll\defects.obj dll\ascii.obj src\legacy\plxflshchk.obj src\legacy\plxflshera.obj src\legacy\plxflshwr.obj
	$(WLIB) -q -b -c lib\aspio.lib +dll\aspill.obj +dll\hainq.obj &
		+dll\devtype.obj +dll\modesense.obj +dll\modeselect.obj &
		+dll\rewind.obj +dll\mount.obj +dll\seqread.obj &
		+dll\inquiry.obj +dll\defects.obj +dll\ascii.obj &
		+src\legacy\plxflshchk.obj +src\legacy\plxflshera.obj &
		+src\legacy\plxflshwr.obj

# ---- sample applications ----

.ERASE
sample\aspiscan.OBJ: sample\aspiscan.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=sample\aspiscan.OBJ sample\aspiscan.c

.ERASE
sample\aspiscan.EXE: sample\aspiscan.OBJ lib\aspio.lib sample\aspiscan.lnk
	$(WL) @sample\aspiscan.lnk
.ERASE
sample\dispdef.OBJ: sample\dispdef.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=sample\dispdef.OBJ sample\dispdef.c

.ERASE
sample\dispdef.EXE: sample\dispdef.OBJ lib\aspio.lib sample\dispdef.lnk
	$(WL) @sample\dispdef.lnk
.ERASE
sample\dispg.OBJ: sample\dispg.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=sample\dispg.OBJ sample\dispg.c

.ERASE
sample\dispg.EXE: sample\dispg.OBJ lib\aspio.lib sample\dispg.lnk
	$(WL) @sample\dispg.lnk
.ERASE
sample\scache.OBJ: sample\scache.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=sample\scache.OBJ sample\scache.c

.ERASE
sample\scache.EXE: sample\scache.OBJ lib\aspio.lib sample\scache.lnk
	$(WL) @sample\scache.lnk
.ERASE
sample\tape.OBJ: sample\tape.c h\aspio.h h\scsi.h h\srb.h h\defines.h
	$(CC) $(CFLAGS) -fo=sample\tape.OBJ sample\tape.c

.ERASE
sample\tape.EXE: sample\tape.OBJ lib\aspio.lib sample\tape.lnk
	$(WL) @sample\tape.lnk

# ---- cleanup ----

clean: .SYMBOLIC
	-del dll\*.obj dll\*.res dll\*.map dll\*.dll dll\*.exe
	-del lib\*.lib lib\*.bak
	-del sample\*.obj sample\*.res sample\*.map sample\*.exe
