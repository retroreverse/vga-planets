' =============================================================================
' MAKETURN.BAS - VGA Planets Turn File (.TRN) Compiler
'
' Compares modified .DAT files against original .DIS snapshots, verifies
' integrity via CONTROL.DAT and FIZZ.BIN, and writes PLAYER*.TRN files.
' =============================================================================

TYPE PlanetRec
  Owner AS INTEGER
  PlanetId AS INTEGER
  FriendlyCode AS STRING * 3
  Mines AS INTEGER
  Factories AS INTEGER
  Defense AS INTEGER
  SurfNeut AS LONG
  SurfTrit AS LONG
  SurfDur AS LONG
  SurfMoly AS LONG
  ColClans AS LONG
  Supplies AS LONG
  Credits AS LONG
  Pad41 AS STRING * 24
  ColTax AS INTEGER
  NativeTax AS INTEGER
  Pad69 AS STRING * 14
  BuildBase AS INTEGER
END TYPE
TYPE BaseRec
  BaseId AS INTEGER
  Pad2 AS STRING * 2
  Defense AS INTEGER
  Pad6 AS STRING * 2
  EngineTech AS INTEGER
  HullTech AS INTEGER
  BeamTech AS INTEGER
  TorpTech AS INTEGER
  EngineStock(1 TO 9) AS INTEGER
  HullStock(1 TO 20) AS INTEGER
  BeamStock(1 TO 10) AS INTEGER
  TubeStock(1 TO 10) AS INTEGER
  TorpStock(1 TO 10) AS INTEGER
  Fighters AS INTEGER
  RecycleShipId AS INTEGER
  RecycleAction AS INTEGER
  BaseMission AS INTEGER
  BuildHull AS INTEGER
  BuildEngine AS INTEGER
  BuildBeamType AS INTEGER
  BuildBeamCount AS INTEGER
  BuildTorpType AS INTEGER
  BuildTorpCount AS INTEGER
  BuildUnused AS INTEGER
END TYPE
TYPE ShipRec
  ShipId AS INTEGER
  Pad2 AS STRING * 2
  FriendlyCode AS STRING * 3
  Warp AS INTEGER
  WaypointDx AS INTEGER
  WaypointDy AS INTEGER
  Pad13 AS STRING * 16
  Ammo AS INTEGER
  Pad31 AS STRING * 2
  Mission AS INTEGER
  PrimaryEnemy AS INTEGER
  TowTarget AS INTEGER
  Pad39 AS STRING * 4
  Colonists AS INTEGER
  ShipName AS STRING * 20
  Neutronium AS INTEGER
  Tritanium AS INTEGER
  Duranium AS INTEGER
  Molybdenum AS INTEGER
  Supplies AS INTEGER
  UnloadNeut AS INTEGER
  UnloadTrit AS INTEGER
  UnloadDur AS INTEGER
  UnloadMoly AS INTEGER
  UnloadClans AS INTEGER
  UnloadSupp AS INTEGER
  UnloadTarget AS INTEGER
  TransferNeut AS INTEGER
  TransferTrit AS INTEGER
  TransferDur AS INTEGER
  TransferMoly AS INTEGER
  TransferClans AS INTEGER
  TransferSupp AS INTEGER
  TransferTarget AS INTEGER
  InterceptTarget AS INTEGER
  Credits AS INTEGER
END TYPE
DECLARE SUB VerifyControlChecksum (Arg%)
DECLARE SUB CheckDataFiles (Arg%)
DECLARE SUB VerifyPairChecksums (Arg%)
DECLARE SUB ResetTempLock ()
DECLARE SUB DiffShipOrders ()
DECLARE SUB DiffBaseOrders ()
DECLARE SUB DiffPlanetOrders ()
DECLARE SUB DiffShipTransfers ()
DECLARE SUB WriteTrnCmd (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB BuildTurnArchive ()
DECLARE SUB CompilePlayerTurn ()
DECLARE SUB AppendPlayerMessages ()
DECLARE SUB WriteTurnLock ()
DECLARE SUB WriteTurnTrailer ()
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, UnusedPad1 AS STRING * 856, CurPlayer%, UnusedPad2 AS STRING * 96, CmdCount&, TrnWritePos&
COMMON SHARED UnusedPad3 AS STRING * 210, OrigPlanet AS PlanetRec, OrigBase AS BaseRec, OrigShip AS ShipRec, GameDir$
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN
    GameDir$ = RTRIM$(LTRIM$(GameDir$))
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  SCREEN 0
  CLS
  PRINT
  PRINT "VGA Planets (tm) Turn File Compiler Version 3.00"
  PRINT "Copyright (c) Tim Wisseman 1992, 1993. All rights reserved."
  PRINT
  PRINT "      ( MAKETURN.EXE is a shareware program )"
  PRINT
  PRINT
  IF LEN(GameDir$) > 0 THEN
    PRINT " Reading data files in  :"; GameDir$
  ELSE
    PRINT " Reading data files in  : current directory"
  END IF
  ResetTempLock
  ModInt% = 0
  FOR CurPlayer% = 1 TO 11
    CheckDataFiles ModInt2%
    IF ModInt2% = 0 THEN
      VerifyPairChecksums ModInt3%
      IF ModInt3% = 0 THEN
        PRINT "ERROR: Data hallucination!"
        BEEP
        PRINT "       There is strange data in this directory"
        PRINT "       This could have been caused by one of the following"
        PRINT
        PRINT "          1. Data from another game of planets"
        PRINT "          2. A power outage or reset while drive was being used"
        PRINT "          3. Hacking data files"
        PRINT
        PRINT
        PRINT "        Copy the batch file SWEEP.BAT into the offending data"
        PRINT "        directory and run it to remove all old data before"
        PRINT "        unpacking the RST file again"
        PRINT
        END
      END IF
      ModInt% = 1
      CompilePlayerTurn
    END IF
  NEXT CurPlayer%
  FOR CurPlayer% = 1 TO 11
    CheckDataFiles ModInt2%
    IF ModInt2% <> 0 THEN GOTO MainLbl
    WriteTurnLock
MainLbl:
  NEXT CurPlayer%
  IF ModInt% = 0 THEN GOTO MainLbl2
  GOTO MainLbl3
MainLbl2:
  PRINT "The player data files were not found..."
  PRINT "A PLAYER*.TRN file was not generated."
  PRINT "You must first UNPACK the PLAYER*.RST file ( result file )"
  PRINT "Then you run PLANETS ( to input your new moves )"
  PRINT "Then you run MAKETURN to make your .TRN file ( turn file )"
  PRINT "The HOST ( local or remote [ SEE DOC'S !!! ] ) then"
  PRINT "transforms the PLAYER*.TRN files into PLAYER*.RST and"
  PRINT "the cycle is repeated."
  END
MainLbl3:
  PRINT "PLAYER*.TRN file(s) have been compiled and are ready to"
  PRINT "be transfered to the HOST ( remote or local )."
  END

' -----------------------------------------------------------------------------
' VerifyControlChecksum - Compare record checksum against CONTROL.DAT and abort on tamper
' -----------------------------------------------------------------------------
SUB VerifyControlChecksum (Arg%)
  SELECT CASE Arg%
  CASE 1
    RecPos& = 107&
  CASE 2
    RecPos& = 85&
  CASE 3
    RecPos& = 156&
  END SELECT
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  SELECT CASE Arg%
  CASE 1
    PUT #FileNum&, 1&, CurShip
  CASE 2
    PUT #FileNum&, 1&, CurPlanet
  CASE 3
    PUT #FileNum&, 1&, CurBase
  END SELECT
  StrBuf$ = STRING$(RecPos&, 32)
  GET #FileNum&, 1&, StrBuf$
  CLOSE #FileNum&
  RecPos2& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos3& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos2& = RecPos2& + RecPos3&
  NEXT Idx&
  SELECT CASE Arg%
  CASE 1
    RecPos4& = CurShip.ShipId
    RecPos5& = RecPos4& * 4& - 3&
  CASE 2
    RecPos4& = CurPlanet.PlanetId
    RecPos5& = RecPos4& * 4& + 1997&
  CASE 3
    RecPos4& = CurBase.BaseId
    RecPos5& = RecPos4& * 4& + 3997&
  END SELECT
  OPEN GameDir$ + "CONTROL.DAT" FOR BINARY AS #FileNum&
  GET #FileNum&, RecPos5&, RecPos6&
  CLOSE #FileNum&
  IF RecPos4& <> 500& THEN
    IF RecPos6& <> RecPos2& THEN
      PRINT "ERROR! : FATAL DATA ERROR!"
      PRINT "ERROR! : DATA ENCRIPT ERROR!"
      PRINT "ERROR! : NUMBER "; Arg%
      END
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' CheckDataFiles - Verify player SHIP/PDATA/BDATA .DAT and .DIS files exist
' -----------------------------------------------------------------------------
SUB CheckDataFiles (Arg%)
  Arg% = 0
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  IF LEN(DIR$(GameDir$ + TmpStr$)) = 0 THEN
    Arg% = 1
  END IF
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
  IF LEN(DIR$(GameDir$ + TmpStr$)) = 0 THEN
    Arg% = 1
  END IF
END SUB

' -----------------------------------------------------------------------------
' VerifyPairChecksums - Verify file-level checksums against GEN*.DAT and FIZZ.BIN
' -----------------------------------------------------------------------------
SUB VerifyPairChecksums (Arg%)
  DIM FixedBuf AS STRING * 1
  RecPos& = CurPlayer%
  RecPos2& = 667&
  TmpStr$ = "SHIP" + LTRIM$(STR$(RecPos&)) + ".DAT"
  GOSUB Lbl1
  TmpStr$ = "SHIP" + LTRIM$(STR$(RecPos&)) + ".DIS"
  GOSUB Lbl1
  FileNum& = FREEFILE
  OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
  RecPos3& = (RecPos& - 1&) * 12& + 1&
  GET #FileNum&, RecPos3&, RecPos4&
  CLOSE #FileNum&
  IF RecPos4& <> RecPos2& THEN
    Arg% = 0
    EXIT SUB
  END IF
  RecPos2& = 1667&
  TmpStr$ = "PDATA" + LTRIM$(STR$(RecPos&)) + ".DAT"
  GOSUB Lbl1
  TmpStr$ = "PDATA" + LTRIM$(STR$(RecPos&)) + ".DIS"
  GOSUB Lbl1
  FileNum& = FREEFILE
  OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
  RecPos3& = (RecPos& - 1&) * 12& + 5&
  GET #FileNum&, RecPos3&, RecPos4&
  CLOSE #FileNum&
  IF RecPos4& <> RecPos2& THEN
    Arg% = 0
  ELSE
    RecPos2& = 1262&
    TmpStr$ = "BDATA" + LTRIM$(STR$(RecPos&)) + ".DAT"
    GOSUB Lbl1
    TmpStr$ = "BDATA" + LTRIM$(STR$(RecPos&)) + ".DIS"
    GOSUB Lbl1
    FileNum& = FREEFILE
    OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
    RecPos3& = (RecPos& - 1&) * 12& + 9&
    GET #FileNum&, RecPos3&, RecPos4&
    CLOSE #FileNum&
    IF RecPos2& <> RecPos4& THEN
      Arg% = 0
    ELSE
      Arg% = 1
      EXIT SUB
Lbl1:
      FileNum& = FREEFILE
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
      FileLen& = LOF(FileNum&)
      FOR Idx& = 1 TO FileLen&
        GET #FileNum&, Idx&, FixedBuf
        RecPos2& = ASC(FixedBuf) + RecPos2&
      NEXT Idx&
      CLOSE #FileNum&
      RETURN
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' ResetTempLock - Create or clear TEMPLOCK.DAT before turn compilation
' -----------------------------------------------------------------------------
SUB ResetTempLock
  FileNum% = FREEFILE
  OPEN "TEMPLOCK.DAT" FOR BINARY AS #FileNum%
  StrBuf$ = STRING$(40, 0)
  PUT #FileNum%, 1&, StrBuf$
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DiffShipOrders - Compare SHIP*.DAT against SHIP*.DIS and emit ship commands
' -----------------------------------------------------------------------------
SUB DiffShipOrders
  DIM RecPos&
  TmpVal% = CurBase.BaseId
  TmpStr$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  TmpStr$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum2% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2%
  IF CurBase.Defense = OrigBase.Defense THEN GOTO Lbl2
  WriteTrnCmd 40, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.Defense
  CmdCount& = CmdCount& + 2&
Lbl2:
  IF CurBase.EngineTech = OrigBase.EngineTech THEN GOTO Lbl3
  WriteTrnCmd 41, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.EngineTech
  CmdCount& = CmdCount& + 2&
Lbl3:
  IF CurBase.HullTech = OrigBase.HullTech THEN GOTO Lbl4
  WriteTrnCmd 42, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.HullTech
  CmdCount& = CmdCount& + 2&
Lbl4:
  IF CurBase.BeamTech = OrigBase.BeamTech THEN GOTO Lbl5
  WriteTrnCmd 43, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.BeamTech
  CmdCount& = CmdCount& + 2&
Lbl5:
  TmpVal2% = 0
  FOR Idx% = 1 TO 9
    IF CurBase.EngineStock(Idx%) <> OrigBase.EngineStock(Idx%) THEN
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 44, TmpVal%, FileNum%, FileNum2%
    FOR Idx% = 1 TO 9
      PUT #FileNum%, CmdCount&, CurBase.EngineStock(Idx%)
      CmdCount& = CmdCount& + 2&
    NEXT Idx%
  END IF
  TmpVal2% = 0
  FOR Idx% = 1 TO 20
    IF CurBase.HullStock(Idx%) <> OrigBase.HullStock(Idx%) THEN
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 45, TmpVal%, FileNum%, FileNum2%
    FOR Idx% = 1 TO 20
      PUT #FileNum%, CmdCount&, CurBase.HullStock(Idx%)
      CmdCount& = CmdCount& + 2&
    NEXT Idx%
  END IF
  TmpVal2% = 0
  FOR Idx% = 1 TO 10
    IF CurBase.BeamStock(Idx%) <> OrigBase.BeamStock(Idx%) THEN
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 46, TmpVal%, FileNum%, FileNum2%
    FOR Idx% = 1 TO 10
      PUT #FileNum%, CmdCount&, CurBase.BeamStock(Idx%)
      CmdCount& = CmdCount& + 2&
    NEXT Idx%
  END IF
  TmpVal2% = 0
  FOR Idx% = 1 TO 10
    IF CurBase.TubeStock(Idx%) <> OrigBase.TubeStock(Idx%) THEN
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 47, TmpVal%, FileNum%, FileNum2%
    FOR Idx% = 1 TO 10
      PUT #FileNum%, CmdCount&, CurBase.TubeStock(Idx%)
      CmdCount& = CmdCount& + 2&
    NEXT Idx%
  END IF
  TmpVal2% = 0
  FOR Idx% = 1 TO 10
    IF CurBase.TorpStock(Idx%) <> OrigBase.TorpStock(Idx%) THEN
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 48, TmpVal%, FileNum%, FileNum2%
    FOR Idx% = 1 TO 10
      PUT #FileNum%, CmdCount&, CurBase.TorpStock(Idx%)
      CmdCount& = CmdCount& + 2&
    NEXT Idx%
  END IF
  IF CurBase.Fighters = OrigBase.Fighters THEN GOTO Lbl6
  WriteTrnCmd 49, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.Fighters
  CmdCount& = CmdCount& + 2&
Lbl6:
  IF CurBase.RecycleShipId = OrigBase.RecycleShipId THEN GOTO Lbl7
  WriteTrnCmd 50, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.RecycleShipId
  CmdCount& = CmdCount& + 2&
Lbl7:
  IF CurBase.RecycleAction = OrigBase.RecycleAction THEN GOTO Lbl8
  WriteTrnCmd 51, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.RecycleAction
  CmdCount& = CmdCount& + 2&
Lbl8:
  IF CurBase.BaseMission = OrigBase.BaseMission THEN GOTO Lbl9
  WriteTrnCmd 52, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.BaseMission
  CmdCount& = CmdCount& + 2&
Lbl9:
  IF CurBase.BuildHull > 0 THEN
    WriteTrnCmd 53, TmpVal%, FileNum%, FileNum2%
    PUT #FileNum%, CmdCount&, CurBase.BuildHull
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildEngine
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildBeamType
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildBeamCount
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildTorpType
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildTorpCount
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurBase.BuildUnused
    CmdCount& = CmdCount& + 2&
  END IF
  IF CurBase.TorpTech = OrigBase.TorpTech THEN GOTO Lbl10
  WriteTrnCmd 54, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurBase.TorpTech
  CmdCount& = CmdCount& + 2&
Lbl10:
  RecPos& = (TrnWritePos& - 5&) \ 4&
  PUT #FileNum2%, 1&, RecPos&
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DiffBaseOrders - Compare BDATA*.DAT against BDATA*.DIS and emit starbase commands
' -----------------------------------------------------------------------------
SUB DiffBaseOrders
  DIM FixedBuf AS STRING * 1, RecPos&
  TmpStr$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  TmpStr$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum2% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2%
  FileNum3% = FREEFILE
  OPEN GameDir$ + "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT" FOR BINARY AS #FileNum3%
  GET #FileNum3%, 142&, TmpVal%
  IF TmpVal% = 13 THEN
    FOR Idx% = 1 TO 10
      GET #FileNum3%, Idx% + 143, FixedBuf
      TmpStr2$ = TmpStr2$ + FixedBuf
    NEXT Idx%
    WriteTrnCmd 61, 0, FileNum%, FileNum2%
    PUT #FileNum%, CmdCount&, TmpStr2$
    CmdCount& = CmdCount& + 10&
    PRINT "NEW PASSWORD"
  END IF
  CLOSE #FileNum3%
  RecPos& = (TrnWritePos& - 5&) \ 4&
  PUT #FileNum2%, 1&, RecPos&
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DiffPlanetOrders - Compare PDATA*.DAT against PDATA*.DIS and emit planet commands
' -----------------------------------------------------------------------------
SUB DiffPlanetOrders
  DIM RecPos&
  TmpStr$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #1
  TmpStr$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum2% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2%
  TmpVal% = CurPlanet.PlanetId
  IF CurPlanet.FriendlyCode = OrigPlanet.FriendlyCode THEN GOTO Lbl11
  WriteTrnCmd 21, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.FriendlyCode
  CmdCount& = CmdCount& + 3&
Lbl11:
  IF CurPlanet.Mines = OrigPlanet.Mines THEN GOTO Lbl12
  WriteTrnCmd 22, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.Mines
  CmdCount& = CmdCount& + 2&
Lbl12:
  IF CurPlanet.Factories = OrigPlanet.Factories THEN GOTO Lbl13
  WriteTrnCmd 23, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.Factories
  CmdCount& = CmdCount& + 2&
Lbl13:
  IF CurPlanet.Defense = OrigPlanet.Defense THEN GOTO Lbl14
  WriteTrnCmd 24, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.Defense
  CmdCount& = CmdCount& + 2&
Lbl14:
  IF CurPlanet.SurfNeut = OrigPlanet.SurfNeut THEN GOTO Lbl15
  WriteTrnCmd 25, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.SurfNeut
  CmdCount& = CmdCount& + 4&
Lbl15:
  IF CurPlanet.SurfTrit = OrigPlanet.SurfTrit THEN GOTO Lbl16
  WriteTrnCmd 26, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.SurfTrit
  CmdCount& = CmdCount& + 4&
Lbl16:
  IF CurPlanet.SurfDur = OrigPlanet.SurfDur THEN GOTO Lbl17
  WriteTrnCmd 27, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.SurfDur
  CmdCount& = CmdCount& + 4&
Lbl17:
  IF CurPlanet.SurfMoly = OrigPlanet.SurfMoly THEN GOTO Lbl18
  WriteTrnCmd 28, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.SurfMoly
  CmdCount& = CmdCount& + 4&
Lbl18:
  IF CurPlanet.ColClans = OrigPlanet.ColClans THEN GOTO Lbl19
  WriteTrnCmd 29, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.ColClans
  CmdCount& = CmdCount& + 4&
Lbl19:
  IF CurPlanet.Supplies = OrigPlanet.Supplies THEN GOTO Lbl20
  WriteTrnCmd 30, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.Supplies
  CmdCount& = CmdCount& + 4&
Lbl20:
  IF CurPlanet.Credits = OrigPlanet.Credits THEN GOTO Lbl21
  WriteTrnCmd 31, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.Credits
  CmdCount& = CmdCount& + 4&
Lbl21:
  IF CurPlanet.ColTax = OrigPlanet.ColTax THEN GOTO Lbl22
  WriteTrnCmd 32, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.ColTax
  CmdCount& = CmdCount& + 2&
Lbl22:
  IF CurPlanet.NativeTax = OrigPlanet.NativeTax THEN GOTO Lbl23
  WriteTrnCmd 33, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurPlanet.NativeTax
  CmdCount& = CmdCount& + 2&
Lbl23:
  IF CurPlanet.BuildBase <= 0 THEN GOTO Lbl24
  WriteTrnCmd 34, TmpVal%, FileNum%, FileNum2%
Lbl24:
  RecPos& = (TrnWritePos& - 5&) \ 4&
  PUT #FileNum2%, 1&, RecPos&
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DiffShipTransfers - Emit cargo transfer, unload, and special ship commands
' -----------------------------------------------------------------------------
SUB DiffShipTransfers
  DIM RecPos&
  TmpStr$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  TmpStr$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum2% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2%
  TmpVal% = CurShip.ShipId
  IF CurShip.FriendlyCode = OrigShip.FriendlyCode THEN GOTO Lbl25
  WriteTrnCmd 1, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.FriendlyCode
  CmdCount& = CmdCount& + 3&
Lbl25:
  IF CurShip.Warp = OrigShip.Warp THEN GOTO Lbl26
  WriteTrnCmd 2, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Warp
  CmdCount& = CmdCount& + 2&
Lbl26:
  IF CurShip.WaypointDx <> OrigShip.WaypointDx OR CurShip.WaypointDy <> OrigShip.WaypointDy THEN
    WriteTrnCmd 3, TmpVal%, FileNum%, FileNum2%
    PUT #FileNum%, CmdCount&, CurShip.WaypointDx
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.WaypointDy
    CmdCount& = CmdCount& + 2&
  END IF
  IF CurShip.Mission = OrigShip.Mission THEN GOTO Lbl27
  WriteTrnCmd 4, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Mission
  CmdCount& = CmdCount& + 2&
Lbl27:
  IF CurShip.PrimaryEnemy = OrigShip.PrimaryEnemy THEN GOTO Lbl28
  WriteTrnCmd 5, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.PrimaryEnemy
  CmdCount& = CmdCount& + 2&
Lbl28:
  IF CurShip.TowTarget = OrigShip.TowTarget THEN GOTO Lbl29
  WriteTrnCmd 6, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.TowTarget
  CmdCount& = CmdCount& + 2&
Lbl29:
  IF CurShip.ShipName = OrigShip.ShipName THEN GOTO Lbl30
  WriteTrnCmd 7, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.ShipName
  CmdCount& = CmdCount& + 20&
Lbl30:
  TmpVal2% = 0
  IF CurShip.UnloadNeut <> OrigShip.UnloadNeut OR CurShip.UnloadTrit <> OrigShip.UnloadTrit THEN
    TmpVal2% = 1
  END IF
  IF CurShip.UnloadDur <> OrigShip.UnloadDur OR CurShip.UnloadMoly <> OrigShip.UnloadMoly THEN
    TmpVal2% = 1
  END IF
  IF CurShip.UnloadClans <> OrigShip.UnloadClans OR CurShip.UnloadSupp <> OrigShip.UnloadSupp THEN
    TmpVal2% = 1
  END IF
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 8, TmpVal%, FileNum%, FileNum2%
    PUT #FileNum%, CmdCount&, CurShip.UnloadNeut
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadTrit
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadDur
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadMoly
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadClans
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadSupp
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.UnloadTarget
    CmdCount& = CmdCount& + 2&
  END IF
  TmpVal2% = 0
  IF CurShip.TransferNeut <> OrigShip.TransferNeut OR CurShip.TransferTrit <> OrigShip.TransferTrit THEN
    TmpVal2% = 1
  END IF
  IF CurShip.TransferDur <> OrigShip.TransferDur OR CurShip.TransferMoly <> OrigShip.TransferMoly THEN
    TmpVal2% = 1
  END IF
  IF CurShip.TransferClans <> OrigShip.TransferClans OR CurShip.TransferSupp <> OrigShip.TransferSupp THEN
    TmpVal2% = 1
  END IF
  IF TmpVal2% = 1 THEN
    WriteTrnCmd 9, TmpVal%, FileNum%, FileNum2%
    PUT #FileNum%, CmdCount&, CurShip.TransferNeut
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferTrit
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferDur
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferMoly
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferClans
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferSupp
    CmdCount& = CmdCount& + 2&
    PUT #FileNum%, CmdCount&, CurShip.TransferTarget
    CmdCount& = CmdCount& + 2&
  END IF
  IF CurShip.InterceptTarget = OrigShip.InterceptTarget THEN GOTO Lbl31
  WriteTrnCmd 10, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.InterceptTarget
  CmdCount& = CmdCount& + 2&
Lbl31:
  IF CurShip.Neutronium = OrigShip.Neutronium THEN GOTO Lbl32
  WriteTrnCmd 11, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Neutronium
  CmdCount& = CmdCount& + 2&
Lbl32:
  IF CurShip.Tritanium = OrigShip.Tritanium THEN GOTO Lbl33
  WriteTrnCmd 12, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Tritanium
  CmdCount& = CmdCount& + 2&
Lbl33:
  IF CurShip.Duranium = OrigShip.Duranium THEN GOTO Lbl34
  WriteTrnCmd 13, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Duranium
  CmdCount& = CmdCount& + 2&
Lbl34:
  IF CurShip.Molybdenum = OrigShip.Molybdenum THEN GOTO Lbl35
  WriteTrnCmd 14, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Molybdenum
  CmdCount& = CmdCount& + 2&
Lbl35:
  IF CurShip.Supplies = OrigShip.Supplies THEN GOTO Lbl36
  WriteTrnCmd 15, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Supplies
  CmdCount& = CmdCount& + 2&
Lbl36:
  IF CurShip.Colonists = OrigShip.Colonists THEN GOTO Lbl37
  WriteTrnCmd 16, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Colonists
  CmdCount& = CmdCount& + 2&
Lbl37:
  IF CurShip.Ammo = OrigShip.Ammo THEN GOTO Lbl38
  WriteTrnCmd 17, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Ammo
  CmdCount& = CmdCount& + 2&
Lbl38:
  IF CurShip.Credits = OrigShip.Credits THEN GOTO Lbl39
  WriteTrnCmd 18, TmpVal%, FileNum%, FileNum2%
  PUT #FileNum%, CmdCount&, CurShip.Credits
  CmdCount& = CmdCount& + 2&
Lbl39:
  RecPos& = (TrnWritePos& - 5&) \ 4&
  PUT #FileNum2%, 1&, RecPos&
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' WriteTrnCmd - Write a single command record to the temporary turn file
' -----------------------------------------------------------------------------
SUB WriteTrnCmd (Arg%, Arg2%, Arg3%, Arg4%)
  PUT #Arg3%, CmdCount&, Arg%
  PUT #Arg4%, TrnWritePos&, CmdCount&
  TrnWritePos& = TrnWritePos& + 4&
  CmdCount& = CmdCount& + 2&
  PUT #Arg3%, CmdCount&, Arg2%
  CmdCount& = CmdCount& + 2&
END SUB

' -----------------------------------------------------------------------------
' BuildTurnArchive - Assemble final PLAYER*.TRN from TEMP*.TRN and message queue
' -----------------------------------------------------------------------------
SUB BuildTurnArchive
  DIM RecPos&, RecPos2&, RecPos3&, FileLen&, Idx&, FixedBuf AS STRING * 1, FixedBuf2 AS STRING * 18, RecPos4&, RecPos5&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  PRINT "Compiling turn file: "; TmpStr$
  TmpStr2$ = "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, FixedBuf2
  GET #FileNum%, 156&, TmpVal%
  CLOSE #FileNum%
  OPEN GameDir$ + TmpStr$ FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  TmpStr3$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum2% = FREEFILE
  OPEN GameDir$ + TmpStr3$ FOR BINARY AS #FileNum2%
  PUT #FileNum%, 1&, CurPlayer%
  GET #FileNum2%, 1&, RecPos&
  PUT #FileNum%, 3&, RecPos&
  PUT #FileNum%, 7&, FixedBuf2
  PUT #FileNum%, 27&, TmpVal%
  IF RecPos& > 0& THEN
    PRINT "NC = "; RecPos&
    RecPos3& = (RecPos& - 1&) * 4& + 33&
    FOR Idx& = 1 TO RecPos&
      RecPos5& = (Idx& - 1&) * 4& + 5&
      RecPos4& = RecPos5& + 25&
      GET #FileNum2%, RecPos5&, RecPos2&
      RecPos2& = RecPos2& + RecPos3&
      PUT #FileNum%, RecPos4&, RecPos2&
    NEXT Idx&
  END IF
  CLOSE #FileNum2%
  IF RecPos& > 0& THEN
    TmpStr3$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
    FileNum2% = FREEFILE
    OPEN GameDir$ + TmpStr3$ FOR BINARY AS #FileNum2%
    FileLen& = LOF(FileNum2%)
    FOR Idx& = 1 TO FileLen&
      GET #FileNum2%, Idx&, FixedBuf
      RecPos4& = Idx& + RecPos3&
      PUT #FileNum%, RecPos4&, FixedBuf
    NEXT Idx&
    CLOSE #FileNum2%
  END IF
  CLOSE #FileNum%
  TmpStr3$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  IF LEN(DIR$(GameDir$ + TmpStr3$)) > 0 THEN
    KILL GameDir$ + TmpStr3$
  END IF
  TmpStr3$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  IF LEN(DIR$(GameDir$ + TmpStr3$)) > 0 THEN
    KILL GameDir$ + TmpStr3$
  END IF
  WriteTurnTrailer
END SUB

' -----------------------------------------------------------------------------
' CompilePlayerTurn - Locate player data files and compile changes into a .TRN file
' -----------------------------------------------------------------------------
SUB CompilePlayerTurn
  DIM Idx&, RecPos&, RecPos2&
  CmdCount& = 1&
  TrnWritePos& = 5&
  PRINT
  PRINT "Player "; CurPlayer%; " data files have been found..."
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  PRINT TmpVal%; " ships"
  IF TmpVal% > 0 THEN
    FOR Idx& = 1 TO TmpVal%
      RecPos& = 107&
      RecPos2& = (Idx& - 1&) * RecPos& + 3&
      TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      GET #FileNum%, RecPos2&, CurShip
      CLOSE #FileNum%
      VerifyControlChecksum 1
      TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      GET #FileNum%, RecPos2&, OrigShip
      CLOSE #FileNum%
      DiffShipTransfers
    NEXT Idx&
  END IF
  TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal2%
  CLOSE #FileNum%
  PRINT TmpVal2%; " planets"
  IF TmpVal2% > 0 THEN
    FOR Idx& = 1 TO TmpVal2%
      RecPos& = 85&
      RecPos2& = (Idx& - 1&) * RecPos& + 3&
      TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      GET #FileNum%, RecPos2&, CurPlanet
      CLOSE #FileNum%
      IF CurPlanet.Owner = CurPlayer% THEN
        VerifyControlChecksum 2
        TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
        OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
        GET #FileNum%, RecPos2&, OrigPlanet
        CLOSE #FileNum%
        DiffPlanetOrders
      END IF
    NEXT Idx&
  END IF
  TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal3%
  CLOSE #FileNum%
  PRINT TmpVal3%; " bases"
  IF TmpVal3% > 0 THEN
    FOR Idx& = 1 TO TmpVal3%
      RecPos& = 156&
      RecPos2& = (Idx& - 1&) * RecPos& + 3&
      TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      GET #FileNum%, RecPos2&, CurBase
      CLOSE #FileNum%
      VerifyControlChecksum 3
      TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      GET #FileNum%, RecPos2&, OrigBase
      CLOSE #FileNum%
      DiffShipOrders
    NEXT Idx&
  END IF
  DiffBaseOrders
  AppendPlayerMessages
  BuildTurnArchive
END SUB

' -----------------------------------------------------------------------------
' AppendPlayerMessages - Read outgoing MESS*.DAT messages and append to turn file
' -----------------------------------------------------------------------------
SUB AppendPlayerMessages
  DIM RecPos&, RecPos2&, FixedBuf AS STRING * 1
  TmpStr$ = "MESS" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% > 0 THEN
    FOR Idx% = 1 TO TmpVal%
      TmpStr$ = "TEMP" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
      FileNum2% = FREEFILE
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2%
      TmpStr$ = "FAT" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
      FileNum3% = FREEFILE
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum3%
      TmpStr$ = "MESS" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      FileNum% = FREEFILE
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
      TmpVal2% = (Idx% - 1) * 10 + 3
      TmpVal3% = (Idx% - 1) * 10 + 7
      TmpVal4% = (Idx% - 1) * 10 + 9
      TmpVal5% = (Idx% - 1) * 10 + 11
      GET #FileNum%, TmpVal2%, RecPos2&
      GET #FileNum%, TmpVal3%, TmpVal6%
      GET #FileNum%, TmpVal4%, TmpVal7%
      GET #FileNum%, TmpVal5%, TmpVal8%
      Idx2% = 1
      TmpStr2$ = ""
      DO
        IF Idx2% > TmpVal6% THEN EXIT DO
        GET #FileNum%, RecPos2&, FixedBuf
        TmpStr2$ = TmpStr2$ + FixedBuf
        RecPos2& = RecPos2& + 1&
        Idx2% = Idx2% + 1
      LOOP
      TmpVal9% = 60
      PUT #FileNum2%, CmdCount&, TmpVal9%
      PUT #FileNum3%, TrnWritePos&, CmdCount&
      TrnWritePos& = TrnWritePos& + 4&
      CmdCount& = CmdCount& + 2&
      PUT #FileNum2%, CmdCount&, TmpVal6%
      CmdCount& = CmdCount& + 2&
      PUT #FileNum2%, CmdCount&, TmpVal7%
      CmdCount& = CmdCount& + 2&
      PUT #FileNum2%, CmdCount&, TmpVal8%
      CmdCount& = CmdCount& + 2&
      FOR Idx2% = 1 TO TmpVal6%
        FixedBuf = MID$(TmpStr2$, Idx2%, 1)
        PUT #FileNum2%, CmdCount&, FixedBuf
        CmdCount& = CmdCount& + 1&
      NEXT Idx2%
      RecPos& = (TrnWritePos& - 5&) \ 4&
      PUT #FileNum3%, 1&, RecPos&
      CLOSE #FileNum%
      CLOSE #FileNum3%
      CLOSE #FileNum2%
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' WriteTurnLock - Update TEMPLOCK.DAT with turn compilation signature
' -----------------------------------------------------------------------------
SUB WriteTurnLock
  DIM RecPos&, Idx&, FileLen&, RecPos2&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  FileLen& = LOF(FileNum%) - 43&
  FileNum2% = FREEFILE
  OPEN "TEMPLOCK.DAT" FOR BINARY AS #FileNum2%
  FOR Idx& = 1 TO 11&
    RecPos2& = Idx& * 4& - 3&
    GET #FileNum2%, RecPos2&, RecPos&
    PUT #FileNum%, FileLen&, RecPos&
    FileLen& = FileLen& + 4&
  NEXT Idx&
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' WriteTurnTrailer - Write timestamp, registration info, and trailer to PLAYER*.TRN
' -----------------------------------------------------------------------------
SUB WriteTurnTrailer
  DIM FixedBuf AS STRING * 1, FixedBuf2 AS STRING * 18
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurPlayer%)) + ".TRN"
  TmpStr2$ = "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum& = FREEFILE
  OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum&
  GET #FileNum&, 1&, FixedBuf2
  CLOSE #FileNum&
  RecPos& = 13&
  FOR Idx& = 1 TO 18&
    RecPos& = ASC(MID$(FixedBuf2, Idx&, 1)) * 3 + RecPos&
  NEXT Idx&
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&)
  FOR Idx2& = 1 TO FileLen&
    GET #FileNum&, Idx2&, FixedBuf
    RecPos& = ASC(FixedBuf) + RecPos&
  NEXT Idx2&
  RecPos2& = FileLen& + 1&
  PUT #FileNum&, RecPos2&, RecPos&
  FileNum2& = FREEFILE
  OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum2&
  FOR Idx& = 1 TO 25&
    RecPos3& = Idx& * 4& + 133&
    GET #FileNum2&, RecPos3&, RecPos4&
    RecPos2& = Idx& * 4& + FileLen& + 5&
    PUT #FileNum&, RecPos2&, RecPos4&
  NEXT Idx&
  FOR Idx& = 1 TO 25&
    RecPos3& = Idx& * 4& + 233&
    GET #FileNum2&, RecPos3&, RecPos4&
    RecPos2& = Idx& * 4& + FileLen& + 105&
    PUT #FileNum&, RecPos2&, RecPos4&
  NEXT Idx&
  GET #FileNum2&, 337&, RecPos4&
  RecPos2& = FileLen& + 209&
  PUT #FileNum&, RecPos2&, RecPos4&
  RecPos2& = FileLen& + 213&
  StrBuf$ = STRING$(44, 0)
  PUT #FileNum&, RecPos2&, StrBuf$
  CLOSE #FileNum2&
  CLOSE #FileNum&
  OPEN "TEMPLOCK.DAT" FOR BINARY AS #FileNum&
  RecPos2& = CurPlayer% * 4 - 3
  PUT #FileNum&, RecPos2&, RecPos&
  CLOSE #FileNum&
END SUB
