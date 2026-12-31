' =============================================================================
' UNPACK.BAS - VGA Planets Result File (.RST) Unpacker
'
' Extracts PLAYER*.RST turn result files into individual .DAT and .DIS files,
' verifies record checksums, and populates CONTROL.DAT and GEN*.DAT.
' =============================================================================

TYPE ShipRec
  ShipId AS INTEGER
  RawHead AS STRING * 12
  HullId AS INTEGER
  RawTail AS STRING * 91
END TYPE
TYPE PlanetRec
  RawHead AS STRING * 2
  PlanetId AS INTEGER
  RawTail AS STRING * 81
END TYPE
TYPE BaseRec
  BaseId AS INTEGER
  RawTail AS STRING * 154
END TYPE
DECLARE SUB ChecksumBase (TotalSum&)
DECLARE SUB ChecksumPlanet (TotalSum&)
DECLARE SUB ChecksumShip (TotalSum&)
DECLARE SUB ChecksumPairFiles (TotalSum&, BaseName$)
DECLARE SUB UnpackAllResults ()
DIM SHARED CurShip AS ShipRec, CurPlanet AS PlanetRec, CurBase AS BaseRec, GameDir$
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN
    GameDir$ = LTRIM$(RTRIM$(GameDir$))
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  ZeroFlag% = 0
  FileNum% = FREEFILE
  OPEN GameDir$ + "CONTROL.DAT" FOR BINARY AS #FileNum%
  PUT #FileNum%, 6001&, ZeroFlag%
  CLOSE #FileNum%
  UnpackAllResults

' -----------------------------------------------------------------------------
' ChecksumBase - Sum bytes of CurBase, add to TotalSum&, record in CONTROL.DAT
' -----------------------------------------------------------------------------
SUB ChecksumBase (TotalSum&)
  RecLen& = 156&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurBase
  RawBuf$ = STRING$(RecLen&, 32)
  GET #FileNum&, 1&, RawBuf$
  CLOSE #FileNum&
  RecSum& = 0&
  FOR ByteIdx& = 1 TO RecLen&
    ByteVal& = ASC(MID$(RawBuf$, ByteIdx&, 1))
    RecSum& = RecSum& + ByteVal&
  NEXT ByteIdx&
  TotalSum& = TotalSum& + RecSum&
  CtrlPos& = CurBase.BaseId * 4 + 3997
  OPEN GameDir$ + "CONTROL.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, CtrlPos&, RecSum&
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' ChecksumPlanet - Sum bytes of CurPlanet, add to TotalSum&, record in CONTROL.DAT
' -----------------------------------------------------------------------------
SUB ChecksumPlanet (TotalSum&)
  RecLen& = 85&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurPlanet
  RawBuf$ = STRING$(RecLen&, 32)
  GET #FileNum&, 1&, RawBuf$
  CLOSE #FileNum&
  RecSum& = 0&
  FOR ByteIdx& = 1 TO RecLen&
    ByteVal& = ASC(MID$(RawBuf$, ByteIdx&, 1))
    RecSum& = RecSum& + ByteVal&
  NEXT ByteIdx&
  TotalSum& = TotalSum& + RecSum&
  CtrlPos& = CurPlanet.PlanetId * 4 + 1997
  OPEN GameDir$ + "CONTROL.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, CtrlPos&, RecSum&
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' ChecksumShip - Sum bytes of CurShip, add to TotalSum&, record in CONTROL.DAT
' -----------------------------------------------------------------------------
SUB ChecksumShip (TotalSum&)
  RecLen& = 107&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurShip
  RawBuf$ = STRING$(RecLen&, 32)
  GET #FileNum&, 1&, RawBuf$
  CLOSE #FileNum&
  RecSum& = 0&
  FOR ByteIdx& = 1 TO RecLen&
    ByteVal& = ASC(MID$(RawBuf$, ByteIdx&, 1))
    RecSum& = RecSum& + ByteVal&
  NEXT ByteIdx&
  TotalSum& = TotalSum& + RecSum&
  CtrlPos& = CurShip.ShipId * 4 - 3
  OPEN GameDir$ + "CONTROL.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, CtrlPos&, RecSum&
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' ChecksumPairFiles - Sum all bytes across BaseName$.DIS and BaseName$.DAT
' -----------------------------------------------------------------------------
SUB ChecksumPairFiles (TotalSum&, BaseName$)
  DIM Chunk1 AS STRING * 1, Chunk1000 AS STRING * 1000, Chunk100 AS STRING * 100
  TotalSum& = 0&
  FileName$ = BaseName$ + ".DIS"
  FileNum& = FREEFILE
  OPEN GameDir$ + FileName$ FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&)
  FilePos& = 1&
  DO WHILE FilePos& <= FileLen&
    IF FilePos& + 1000& <= FileLen& THEN
      GET #FileNum&, FilePos&, Chunk1000
      FOR ByteIdx& = 1 TO 1000&
        TotalSum& = ASC(MID$(Chunk1000, ByteIdx&, 1)) + TotalSum&
      NEXT ByteIdx&
      FilePos& = FilePos& + 1000&
    ELSEIF FilePos& + 100& <= FileLen& THEN
      GET #FileNum&, FilePos&, Chunk100
      FOR ByteIdx& = 1 TO 100&
        TotalSum& = ASC(MID$(Chunk100, ByteIdx&, 1)) + TotalSum&
      NEXT ByteIdx&
      FilePos& = FilePos& + 100&
    ELSE
      GET #FileNum&, FilePos&, Chunk1
      TotalSum& = ASC(Chunk1) + TotalSum&
      FilePos& = FilePos& + 1&
    END IF
  LOOP
  CLOSE #FileNum&
  FileName$ = BaseName$ + ".DAT"
  OPEN GameDir$ + FileName$ FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&)
  FilePos& = 1&
  DO WHILE FilePos& <= FileLen&
    IF FilePos& + 1000& <= FileLen& THEN
      GET #FileNum&, FilePos&, Chunk1000
      FOR ByteIdx& = 1 TO 1000&
        TotalSum& = ASC(MID$(Chunk1000, ByteIdx&, 1)) + TotalSum&
      NEXT ByteIdx&
      FilePos& = FilePos& + 1000&
    ELSEIF FilePos& + 100& <= FileLen& THEN
      GET #FileNum&, FilePos&, Chunk100
      FOR ByteIdx& = 1 TO 100&
        TotalSum& = ASC(MID$(Chunk100, ByteIdx&, 1)) + TotalSum&
      NEXT ByteIdx&
      FilePos& = FilePos& + 100&
    ELSE
      GET #FileNum&, FilePos&, Chunk1
      TotalSum& = ASC(Chunk1) + TotalSum&
      FilePos& = FilePos& + 1&
    END IF
  LOOP
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' UnpackAllResults - Find and unpack all PLAYER*.RST files in GameDir$
' -----------------------------------------------------------------------------
SUB UnpackAllResults
  DIM ExpectShipSum&, ExpectPlanSum&, ExpectBaseSum&, ActualShipSum&, ActualPlanSum&, ActualBaseSum&, PairSum&, Idx&, RstPos&, Spare1%, TimeStamp AS STRING * 18, OutPos&
  DIM MsgLenPos&, MsgDataPos&, RecSize&, RecIdx&, Spare2%, Spare3%, MsgSrcPos&
  PRINT
  PRINT "VGA Planets(TM) Result file unpacker  Version 3.01"
  PRINT "Copyright (C) Tim Wisseman 1992. All rights reserved."
  PRINT
  PRINT "       ( UNPACK.EXE is a shareware program )"
  PRINT
  PRINT "Searching for .RST files..."
  ShipSecPtr% = 1
  TargetSecPtr% = 5
  PlanSecPtr% = 9
  BaseSecPtr% = 13
  MsgSecPtr% = 17
  ShipXySecPtr% = 21
  GenSecPtr% = 25
  VcrSecPtr% = 29
  RaceNum% = 1
  DIM UnpackedRace%(11)
  DIM TargetRec AS STRING * 34, VcrRec AS STRING * 100, PasswordSig AS STRING * 10, DisSig AS STRING * 10
  DIM DatSig AS STRING * 10
  DIM WorkArr%(500)
  IF LEN(DIR$(GameDir$ + "PLAYER*.RST")) = 0 THEN
    PRINT "Sorry no .RST files found..."
    PRINT "No action taken."
    END
  END IF
  FOR RaceNum% = 1 TO 11
    RstName$ = "PLAYER" + LTRIM$(STR$(RaceNum%)) + ".RST"
    FoundName$ = DIR$(GameDir$ + RstName$)
    IF FoundName$ <> "" THEN
      PRINT "UNPACKING: "; RstName$
      UnpackedRace%(RaceNum%) = 1
      GOSUB UnpackOnePlayer
      RstName$ = "PLAYER" + LTRIM$(STR$(RaceNum%)) + ".RST"
      KILL GameDir$ + RstName$
      PRINT "REMOVING: "; GameDir$ + RstName$
      PRINT
    END IF
  NEXT RaceNum%
  RstFile% = FREEFILE
  OPEN GameDir$ + "init.tmp" FOR BINARY AS #RstFile%
  FOR Idx& = 1 TO 11&
    OutPos& = Idx& * 2& - 1&
    PUT #RstFile%, OutPos&, UnpackedRace%(Idx&)
  NEXT Idx&
  CLOSE #RstFile%
  END
UnpackOnePlayer:
  ActualShipSum& = 0&
  ActualPlanSum& = 0&
  ActualBaseSum& = 0&
  RstFile% = FREEFILE
  OPEN GameDir$ + RstName$ FOR BINARY AS #RstFile%
  DatName$ = "GEN" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  DatFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  GET #RstFile%, GenSecPtr%, RstPos&
  GET #RstFile%, RstPos&, TimeStamp
  RstPos& = RstPos& + 18&
  PUT #DatFile%, 1&, TimeStamp
  OutPos& = 19&
  FOR Idx& = 1 TO 11&
    FOR FieldIdx% = 1 TO 4
      GET #RstFile%, RstPos&, ScoreWord%
      RstPos& = RstPos& + 2&
      PUT #DatFile%, OutPos&, ScoreWord%
      OutPos& = OutPos& + 2&
    NEXT FieldIdx%
  NEXT Idx&
  GET #RstFile%, RstPos&, PlayerId%
  RstPos& = RstPos& + 2&
  GET #RstFile%, RstPos&, PasswordSig
  RstPos& = RstPos& + 10&
  GET #RstFile%, RstPos&, DisSig
  RstPos& = RstPos& + 10&
  GET #RstFile%, RstPos&, ExpectShipSum&
  RstPos& = RstPos& + 4&
  GET #RstFile%, RstPos&, ExpectPlanSum&
  RstPos& = RstPos& + 4&
  GET #RstFile%, RstPos&, ExpectBaseSum&
  RstPos& = RstPos& + 4&
  GET #RstFile%, RstPos&, NewTurnFlag%
  RstPos& = RstPos& + 2&
  GET #RstFile%, RstPos&, TurnNum%
  RstPos& = RstPos& + 2&
  PUT #DatFile%, OutPos&, PlayerId%
  OutPos& = OutPos& + 2&
  PUT #DatFile%, OutPos&, PasswordSig
  OutPos& = OutPos& + 10&
  PUT #DatFile%, OutPos&, DisSig
  PUT #DatFile%, 156&, TurnNum%
  CLOSE #DatFile%
  FOR FieldIdx% = 1 TO 10
    MID$(DatSig, FieldIdx%, 1) = CHR$(ASC(MID$(DisSig, FieldIdx%, 1)) + FieldIdx%)
  NEXT FieldIdx%
  GET #RstFile%, ShipSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  PRINT "Looking for "; RecCount%; " ships."
  RstPos& = RstPos& + 2&
  DatName$ = "SHIP" + LTRIM$(STR$(RaceNum%)) + ".DIS"
  DatFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  DisName$ = "SHIP" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  DisFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR OUTPUT AS #DisFile%
  CLOSE #DisFile%
  DatFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR BINARY AS #DatFile%
  DisFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR BINARY AS #DisFile%
  PUT #DatFile%, 1&, RecCount%
  PUT #DisFile%, 1&, RecCount%
  IF RecCount% < 1 THEN
    PRINT "NO SHIPS FOUND"
  END IF
  RecSize& = 107&
  IF RecCount% > 0 THEN
    FOR RecIdx& = 1 TO RecCount%
      GET #RstFile%, RstPos&, CurShip
      RstPos& = RstPos& + RecSize&
      OutPos& = (RecIdx& - 1&) * RecSize& + 3&
      PUT #DatFile%, OutPos&, CurShip
      PUT #DisFile%, OutPos&, CurShip
      ChecksumShip ActualShipSum&
    NEXT RecIdx&
  END IF
  CountLong& = RecCount%
  OutPos& = RecSize& * CountLong& + 3&
  PUT #DatFile%, OutPos&, DatSig
  PUT #DisFile%, OutPos&, DisSig
  CLOSE #DisFile%
  CLOSE #DatFile%
  IF ActualShipSum& <> ExpectShipSum& THEN
    DisName$ = "SHIP" + LTRIM$(STR$(RaceNum%)) + ".DIS"
    DatFile% = FREEFILE
    OPEN GameDir$ + DisName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    DatName$ = "SHIP" + LTRIM$(STR$(RaceNum%)) + ".DAT"
    DatFile% = FREEFILE
    OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    PRINT "ERROR! : Player "; RaceNum%; "'s .RST is green around the gills..."
    BEEP
    END
  END IF
  GET #RstFile%, TargetSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  RstPos& = RstPos& + 2&
  DatName$ = "TARGET" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  DatFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  RecSize& = 34&
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  PUT #DatFile%, 1&, RecCount%
  IF RecCount% > 0 THEN
    FOR Idx& = 1 TO RecCount%
      GET #RstFile%, RstPos&, TargetRec
      RstPos& = RstPos& + RecSize&
      OutPos& = (Idx& - 1&) * RecSize& + 3&
      PUT #DatFile%, OutPos&, TargetRec
    NEXT Idx&
  END IF
  CountLong& = RecCount%
  OutPos& = RecSize& * CountLong& + 3&
  PUT #DatFile%, OutPos&, DatSig
  CLOSE #DatFile%
  GET #RstFile%, PlanSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  PRINT "Looking for "; RecCount%; " planets..."
  RstPos& = RstPos& + 2&
  DisName$ = "PDATA" + LTRIM$(STR$(RaceNum%)) + ".DIS"
  DatFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  DatName$ = "PDATA" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  DatFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  DisFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR BINARY AS #DisFile%
  PUT #DatFile%, 1&, RecCount%
  PUT #DisFile%, 1&, RecCount%
  IF RecCount% < 1 THEN
    PRINT "NO PLANETS FOUND"
  END IF
  RecSize& = 85&
  IF RecCount% > 0 THEN
    FOR RecIdx& = 1 TO RecCount%
      GET #RstFile%, RstPos&, CurPlanet
      RstPos& = RstPos& + RecSize&
      OutPos& = (RecIdx& - 1&) * RecSize& + 3&
      PUT #DatFile%, OutPos&, CurPlanet
      PUT #DisFile%, OutPos&, CurPlanet
      ChecksumPlanet ActualPlanSum&
    NEXT RecIdx&
  END IF
  CountLong& = RecCount%
  OutPos& = RecSize& * CountLong& + 3&
  PUT #DatFile%, OutPos&, DatSig
  PUT #DisFile%, OutPos&, DisSig
  CLOSE #DisFile%
  CLOSE #DatFile%
  IF ActualPlanSum& <> ExpectPlanSum& THEN
    DisName$ = "PDATA" + LTRIM$(STR$(RaceNum%)) + ".DIS"
    DatFile% = FREEFILE
    OPEN GameDir$ + DisName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    DatName$ = "PDATA" + LTRIM$(STR$(RaceNum%)) + ".DAT"
    DatFile% = FREEFILE
    OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    PRINT "ERROR! : Player "; RaceNum%; "'s .RST file is unsanitary..."
    BEEP
    END
  END IF
  GET #RstFile%, BaseSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  PRINT "Looking for "; RecCount%; " starbases..."
  RstPos& = RstPos& + 2&
  DisName$ = "BDATA" + LTRIM$(STR$(RaceNum%)) + ".DIS"
  DatFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  DatName$ = "BDATA" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  DisFile% = FREEFILE
  OPEN GameDir$ + DisName$ FOR BINARY AS #3 ' (sic)
  PUT #DatFile%, 1&, RecCount%
  PUT #DisFile%, 1&, RecCount%
  IF RecCount% < 1 THEN
    PRINT "NO STARBASES FOUND"
  END IF
  RecSize& = 156&
  IF RecCount% > 0 THEN
    FOR RecIdx& = 1 TO RecCount%
      GET #RstFile%, RstPos&, CurBase
      RstPos& = RstPos& + RecSize&
      OutPos& = (RecIdx& - 1&) * RecSize& + 3&
      PUT #DatFile%, OutPos&, CurBase
      PUT #DisFile%, OutPos&, CurBase
      ChecksumBase ActualBaseSum&
    NEXT RecIdx&
  END IF
  CountLong& = RecCount%
  OutPos& = RecSize& * CountLong& + 3&
  PUT #DatFile%, OutPos&, DatSig
  PUT #DisFile%, OutPos&, DisSig
  CLOSE #DisFile%
  CLOSE #DatFile%
  IF ActualBaseSum& <> ExpectBaseSum& THEN
    DisName$ = "BDATA" + LTRIM$(STR$(RaceNum%)) + ".DIS"
    DatFile% = FREEFILE
    OPEN GameDir$ + DisName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    DatName$ = "BDATA" + LTRIM$(STR$(RaceNum%)) + ".DAT"
    OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
    CLOSE #DatFile%
    PRINT "ERROR! : Player "; RaceNum%; "'s .RST file has been poisoned"
    BEEP
  END IF
  DatName$ = "MDATA" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  DatFile% = FREEFILE
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  GET #RstFile%, MsgSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  PUT #DatFile%, 1&, RecCount%
  MsgDataPos& = 6 * RecCount% + 3
  RstPos& = RstPos& + 2&
  PRINT "Searching for message files"
  IF RecCount% > 0 THEN
    PRINT RecCount%; " found"
    FOR RecIdx& = 1 TO RecCount%
      OutPos& = RecIdx& * 6& - 3&
      MsgLenPos& = RecIdx& * 6& + 1&
      PUT #DatFile%, OutPos&, MsgDataPos&
      GET #RstFile%, RstPos&, MsgSrcPos&
      RstPos& = RstPos& + 4&
      GET #RstFile%, RstPos&, MsgLen%
      PUT #DatFile%, MsgLenPos&, MsgLen%
      RstPos& = RstPos& + 2&
      Idx& = 0&
      MsgText$ = STRING$(MsgLen%, 32)
      GET #RstFile%, MsgSrcPos&, MsgText$
      PUT #DatFile%, MsgDataPos&, MsgText$
      MsgDataPos& = MsgLen% + MsgDataPos&
      MsgSrcPos& = MsgSrcPos& + MsgLen%
    NEXT RecIdx&
  END IF
  CLOSE #DatFile%
  RstName$ = "SHIPXY" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + RstName$ FOR BINARY AS #DatFile%
  GET #RstFile%, ShipXySecPtr%, RstPos&
  FOR Idx& = 1 TO 500&
    GET #RstFile%, RstPos&, ShipWord%
    PUT #DatFile%,, ShipWord%
    RstPos& = RstPos& + 2&
    GET #RstFile%, RstPos&, ShipWord%
    PUT #DatFile%,, ShipWord%
    RstPos& = RstPos& + 2&
    GET #RstFile%, RstPos&, ShipWord%
    IF ShipWord% < 0 OR ShipWord% > 11 THEN
      ShipWord% = 0
    END IF
    PUT #DatFile%,, ShipWord%
    RstPos& = RstPos& + 2&
    GET #RstFile%, RstPos&, ShipWord%
    PUT #DatFile%,, ShipWord%
    RstPos& = RstPos& + 2&
  NEXT Idx&
  PUT #DatFile%,, DatSig
  CLOSE #DatFile%
  GET #RstFile%, VcrSecPtr%, RstPos&
  GET #RstFile%, RstPos&, RecCount%
  RstPos& = RstPos& + 2&
  DatName$ = "VCR" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + DatName$ FOR OUTPUT AS #DatFile%
  CLOSE #DatFile%
  RecSize& = 100&
  OPEN GameDir$ + DatName$ FOR BINARY AS #DatFile%
  PUT #DatFile%, 1&, RecCount%
  IF RecCount% > 0 THEN
    FOR Idx& = 1 TO RecCount%
      GET #RstFile%, RstPos&, VcrRec
      RstPos& = RstPos& + RecSize&
      OutPos& = (Idx& - 1&) * RecSize& + 3&
      PUT #DatFile%, OutPos&, VcrRec
    NEXT Idx&
  END IF
  CountLong& = RecCount%
  OutPos& = RecSize& * CountLong& + 3&
  PUT #DatFile%, OutPos&, DatSig
  CLOSE #DatFile%
  CLOSE #RstFile%
  RstName$ = "MESS" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + RstName$ FOR OUTPUT AS #RstFile%
  CLOSE #RstFile%
  OPEN GameDir$ + RstName$ FOR BINARY AS #RstFile%
  ZeroWord% = 0
  PUT #RstFile%, 1&, ZeroWord%
  CLOSE #RstFile%
  RstName$ = "SHIP" + LTRIM$(STR$(RaceNum%))
  ChecksumPairFiles PairSum&, RstName$
  RstName$ = "GEN" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + RstName$ FOR BINARY AS #DatFile%
  PUT #DatFile%, 130&, PairSum&
  CLOSE #DatFile%
  RstName$ = "PDATA" + LTRIM$(STR$(RaceNum%))
  ChecksumPairFiles PairSum&, RstName$
  RstName$ = "GEN" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + RstName$ FOR BINARY AS #DatFile%
  PUT #DatFile%, 134&, PairSum&
  ZeroWord% = 0
  PUT #DatFile%, 142&, ZeroWord%
  PUT #DatFile%, 154&, NewTurnFlag%
  CLOSE #DatFile%
  RstName$ = "BDATA" + LTRIM$(STR$(RaceNum%))
  ChecksumPairFiles PairSum&, RstName$
  RstName$ = "GEN" + LTRIM$(STR$(RaceNum%)) + ".DAT"
  OPEN GameDir$ + RstName$ FOR BINARY AS #DatFile%
  PUT #DatFile%, 138&, PairSum&
  CLOSE #DatFile%
  RETURN
END SUB
