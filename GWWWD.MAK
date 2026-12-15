###############################################################################
#####               This makefile generates GWWWD.DLL                     #####
###############################################################################
!include $(WGDEV)\src\gcrules.mak

!if $(OS) == WNT
DLLLIB =          \
     $(DLLLIB)    \
     wgserver.lib \
     galme.lib    \
     galgsbl.lib
MATHDLL =
DEFILE =

!endif

!if $(OS) == WG2
PARSEOPTS = ${PARSEOPTS} -w-use
DLLLIB = $(DLLLIB) wgserver.lib galgsbl.lib galme.lib $(BORLAND)\lib\mathh.lib ${DOSEXT}\bc4\lib\phapi.lib
MATHDLL = $(DOSEXT)\bc4\lib\fpdmy
DEFILE = $(WGLIBDIR)\mathdef.def

!endif

OBJFILES =          \
     $(TEMPDIR)\gwwwdglb.obj \
     $(TEMPDIR)\gwwwdrfx.obj \
     $(TEMPDIR)\gwwwdmap.obj \
     $(TEMPDIR)\gwwwd3d.obj  \
     $(TEMPDIR)\gwwwdans.obj \
     $(TEMPDIR)\gwwwdrou.obj \
     $(TEMPDIR)\gwwwdfsd.obj \
     $(TEMPDIR)\gwwwdinn.obj \
     $(TEMPDIR)\gwwwdrip.obj \
     $(TEMPDIR)\gwwwdgld.obj \
     $(TEMPDIR)\gwwwdenc.obj \
     $(TEMPDIR)\gwwwdshp.obj \
     $(TEMPDIR)\gwwwd.obj

start:              \
     $(GCBUILD)     \
     gwwwd.dll    

gwwwd.dll:          \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) ${MATHDLL} $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|
