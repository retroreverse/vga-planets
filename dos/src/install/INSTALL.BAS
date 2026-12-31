' =============================================================================
' INSTALL.BAS - VGA Planets 3.20 Installation Utility
'
' Copies and decompresses the VGA Planets distribution archives to the target
' hard drive directory, and optionally installs the registered PLANETS.EXE.
' =============================================================================

  Disk1Exe$ = "VP320D1.EXE"
  Disk2Exe$ = "VP320D2.EXE"
  Disk3Exe$ = "VP320D3.EXE"
  Disk4Exe$ = "VP320D4.EXE"
  CLS
  PRINT
  PRINT
  PRINT
  PRINT "             VGA Planets Version 3.20 Install Program"
  PRINT
  PRINT "     To play your computer must have:"
  PRINT "                                          A 286 or better CPU"
  PRINT "                                          A hard drive"
  PRINT "                                          VGA graphics card"
  PRINT
  PRINT "     Do you have all this? (y/n)"
  KeyIn$ = ""
  DO WHILE KeyIn$ <> "y" AND KeyIn$ <> "n" AND KeyIn$ <> "Y" AND KeyIn$ <> "N"
    KeyIn$ = INKEY$
  LOOP
  IF UCASE$(KeyIn$) = "N" THEN
    PRINT "I'm sorry, VGA Planets won't work on your computer..."
    END
  END IF
  PRINT
  PRINT "What is you hard drive letter? " ' (sic)
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      IF ASC(KeyIn$) < 64 THEN
        KeyIn$ = ""
      END IF
    END IF
  LOOP
  DriveLetter$ = UCASE$(KeyIn$)
  IF DriveLetter$ = "A" OR DriveLetter$ = "B" THEN
    PRINT "That is a strange hard drive letter..."
    PRINT "Is that REALLY your HARD DRIVE?"
    KeyIn$ = ""
    DO WHILE KeyIn$ <> "y" AND KeyIn$ <> "n" AND KeyIn$ <> "Y" AND KeyIn$ <> "N"
      KeyIn$ = INKEY$
    LOOP
    IF UCASE$(KeyIn$) = "N" THEN
      PRINT "Well, tell me your real hard drive letter next time..."
      END
    ELSE
      PRINT "O.K. if you say so..."
    END IF
  END IF
  KeyIn$ = "X"
  DO WHILE UCASE$(KeyIn$) <> "Y"
    GOSUB AskDirectory
    PRINT DriveLetter$ + ":\" + DirPath$
    PRINT "Is this correct? (y/n)"
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
  LOOP
  InstallGame! = 1
  HasDisk1! = 1
  PathLen! = LEN(DirPath$)
  FOR Idx! = 1! TO PathLen!
    KeyIn$ = MID$(DirPath$, Idx!, 1)
    IF KeyIn$ = "\" THEN
      CmdStr$ = "mkdir " + DriveLetter$ + ":\" + SubDir$
      PRINT CmdStr$
      SHELL CmdStr$
      CLS
    END IF
    SubDir$ = SubDir$ + KeyIn$
  NEXT Idx!
  CmdStr$ = "mkdir " + DriveLetter$ + ":\" + SubDir$
  PRINT CmdStr$
  SHELL CmdStr$
  CLS
  PRINT
  TargetDir$ = DriveLetter$ + ":\" + SubDir$
  PRINT "The Directory: " + DriveLetter$ + ":\" + SubDir$ + " is ready for VGA Planets."
  PRINT "Searching for VGA Planets files..."
  IF HasDisk1! = 1! THEN
    IF LEN(DIR$(Disk1Exe$)) > 0 THEN
      PRINT "file: " + Disk1Exe$ + " found..."
      PRINT "copying..."
      SHELL "copy " + Disk1Exe$ + " " + TargetDir$
      PRINT
      PRINT Disk1Exe$ + " copied to " + TargetDir$
      PRINT
    ELSE
      HasDisk1! = 0
    END IF
  END IF
  Found! = 0
  DO WHILE Found! = 0!
    IF LEN(DIR$(Disk2Exe$)) > 0 THEN
      Found! = 1
    ELSE
      PRINT Disk2Exe$ + " not found. . . please insert proper disk. . . "
      PRINT "< hit any key to continue >  < Q > to quit"
      KeyIn$ = ""
      DO WHILE KeyIn$ = ""
        KeyIn$ = INKEY$
      LOOP
      IF KeyIn$ = "Q" THEN
        END
      END IF
    END IF
  LOOP
  PRINT "file: " + Disk2Exe$ + " found. . ."
  PRINT "copying. . ."
  SHELL "copy " + Disk2Exe$ + " " + TargetDir$
  PRINT
  PRINT Disk2Exe$ + " copied to " + TargetDir$
  PRINT
  IF InstallGame! = 1! THEN
    Found! = 0
    DO WHILE Found! = 0!
      IF LEN(DIR$(Disk3Exe$)) > 0 THEN
        Found! = 1
      ELSE
        PRINT Disk3Exe$ + " not found. . . please insert proper disk. . ."
        PRINT "< hit any key to continue >  < Q > to quit"
        KeyIn$ = ""
        DO WHILE KeyIn$ = ""
          KeyIn$ = INKEY$
        LOOP
        IF KeyIn$ = "Q" THEN
          END
        END IF
      END IF
    LOOP
    IF LEN(DIR$("REGISTER.EXE")) > 0 THEN
      SHELL "copy REGISTER.EXE " + TargetDir$ + "\t5191918.11x"
      RegCopied! = 1
    END IF
    IF LEN(DIR$("VPUTIL.EXE")) > 0 THEN
      SHELL "copy VPUTIL.EXE " + TargetDir$
      UtilCopied! = 1
    END IF
    IF LEN(DIR$("DEMODAT.EXE")) > 0 THEN
      SHELL "copy DEMODAT.EXE " + TargetDir$
    END IF
    IF LEN(DIR$("DEMO.BAT")) > 0 THEN
      SHELL "copy DEMO.BAT " + TargetDir$
    END IF
    PRINT "file: " + Disk3Exe$ + " found..."
    PRINT "copying..."
    SHELL "copy " + Disk3Exe$ + " " + TargetDir$
    PRINT
    PRINT Disk3Exe$ + " copied to " + TargetDir$
    PRINT
    Found! = 0
    DO WHILE Found! = 0!
      IF LEN(DIR$(Disk4Exe$)) > 0 THEN
        Found! = 1
      ELSE
        PRINT Disk4Exe$ + " not found. . . please insert proper disk. . ."
        PRINT "< hit any key to continue >  < Q > to quit"
        KeyIn$ = ""
        DO WHILE KeyIn$ = ""
          KeyIn$ = INKEY$
        LOOP
        IF KeyIn$ = "Q" THEN
          END
        END IF
      END IF
    LOOP
    IF RegCopied! = 0! THEN
      IF LEN(DIR$("REGISTER.EXE")) > 0 THEN
        SHELL "copy REGISTER.EXE " + TargetDir$ + "\t5191918.11x"
        RegCopied! = 1
      END IF
    END IF
    IF UtilCopied! = 0! THEN
      IF LEN(DIR$("VPUTIL.EXE")) > 0 THEN
        SHELL "copy VPUTIL.EXE " + TargetDir$
        UtilCopied! = 1
      END IF
    END IF
    PRINT "file: " + Disk4Exe$ + " found..."
    PRINT "copying..."
    SHELL "copy " + Disk4Exe$ + " " + TargetDir$
    PRINT
    PRINT Disk4Exe$ + " copied to " + TargetDir$
    PRINT
  END IF
  SHELL DriveLetter$ + ":"
  SHELL "cd " + TargetDir$
  PRINT "DECOMPRESSING VGA Planets"
  IF HasDisk1! = 1! THEN
    SHELL Disk1Exe$
  END IF
  SHELL Disk2Exe$
  IF InstallGame! <> 0! THEN
    SHELL Disk3Exe$
    SHELL Disk4Exe$
  END IF
  PRINT "Shareware files installed"
  IF InstallGame! = 1! AND LEN(DIR$("t5191918.11x")) > 0 THEN
    COLOR 10
    PRINT
    PRINT "  Registered PLANETS.EXE file detected!"
    PRINT
    PRINT "  Do you want the shareware or registered version"
    PRINT "  installed on your system?"
    PRINT "                             (S / R)?  "
    Found! = 0
    DO WHILE Found! = 0!
      KeyIn$ = INKEY$
      IF KeyIn$ = "R" OR KeyIn$ = "r" THEN
        Found! = 1
      END IF
      IF KeyIn$ = "S" OR KeyIn$ = "s" THEN
        KILL "t5191918.11x"
        IF LEN(DIR$("VPUTIL.EXE")) > 0 THEN
          KILL "VPUTIL.EXE"
        END IF
        COLOR 7
        GOTO InstallDone
      END IF
    LOOP
    PRINT
    PRINT "  The registered version of PLANETS.EXE is for"
    PRINT "  use by registered Version 3.0 users of VGA Planets Only."
    PRINT "  You may only install the registered version on ONE computer."
    PRINT
    PRINT "  Your registered copy of PLANETS.EXE may not be given away,"
    PRINT "  sold, uploaded to a BBS or posted to the net."
    PRINT
    PRINT "           <<< You Have Been Warned !!! >>>"
    PRINT
    COLOR 7
    PRINT "  Do you understand and agree to abide by the above rules? (Y/N)"
    Found! = 0
    DO WHILE Found! = 0!
      KeyIn$ = INKEY$
      IF KeyIn$ = "N" OR KeyIn$ = "n" THEN
        KILL "t5191918.11x"
        IF LEN(DIR$("VPUTIL.EXE")) > 0 THEN
          KILL "VPUTIL.EXE"
        END IF
        PRINT
        PRINT "DEL PLANETS.EXE"
        OPEN "PLANETS.EXE" FOR BINARY AS #1
        FOR BytePos! = 1! TO 800!
          GET #1, BytePos!, DummyVal
        NEXT BytePos!
        CLOSE #1
        GOTO InstallDone
        END
      END IF
      IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN
        Found! = 1
      END IF
    LOOP
    PRINT
    COLOR 14
    PRINT ">>> REGISTERED COPY INSTALLED <<<"
    COLOR 7
    PRINT
    IF LEN(DIR$("PLANETS.EXE")) > 0 THEN
      KILL "PLANETS.EXE"
    END IF
    NAME "t5191918.11x" AS "REGISTER.EXE"
    SHELL "REGISTER"
    KILL "REGISTER.EXE"
    IF LEN(DIR$("VPUTIL.EXE")) > 0 THEN
      SHELL "VPUTIL"
      KILL "VPUTIL.EXE"
    END IF
  END IF
InstallDone:
  PRINT "You may delete " + Disk1Exe$ + " " + Disk2Exe$ + " " + Disk3Exe$
  PRINT "and " + Disk4Exe$ + " from your hard drive to save space if you wish."
  PRINT "Just be sure you have backup copies of these files on floppies."
  PRINT "VGA Planets is now installed. Please read the docs."
  PRINT
  IF HasDisk1! = 1! THEN
    PRINT "You can type DEMO to see a demo"
  END IF
  COLOR 7
  END

' -----------------------------------------------------------------------------
' AskDirectory - Prompt for and normalize the installation directory path
' -----------------------------------------------------------------------------
AskDirectory:
  PRINT "What directory on "; DriveLetter$; ": do you want VGA Planets installed?"
  INPUT DirPath$
  IF CHR$(13) = DirPath$ THEN
    DirPath$ = "planets"
  END IF
  DirPath$ = UCASE$(DirPath$)
  PathLen! = LEN(DirPath$)
  IF PathLen! > 2! THEN
    IF MID$(DirPath$, 2, 1) = ":" THEN
      DriveLetter$ = UCASE$(MID$(DirPath$, 1, 1))
      DirPath$ = RIGHT$(DirPath$, PathLen! - 2)
    END IF
  END IF
  PathLen! = LEN(DirPath$)
  IF PathLen! > 1! THEN
    IF MID$(DirPath$, 1, 1) = "\" THEN
      DirPath$ = RIGHT$(DirPath$, PathLen! - 1)
    END IF
  END IF
  RETURN
