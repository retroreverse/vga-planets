' =============================================================================
' CPLAYER.BAS - VGA Planets Computer Player (AI) Main Module
'
' Drives automated race economies, starbase upgrades, shipbuilding, cargo
' logistics, and fleet combat orders between host turns.
' =============================================================================

TYPE BaseRec
  BaseId AS INTEGER
  Owner AS INTEGER
  Defense AS INTEGER
  Damage AS INTEGER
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
  Pad136 AS STRING * 4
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
  Owner AS INTEGER
  FriendlyCode AS STRING * 3
  Warp AS INTEGER
  WaypointDx AS INTEGER
  WaypointDy AS INTEGER
  PosX AS INTEGER
  PosY AS INTEGER
  EngineId AS INTEGER
  HullId AS INTEGER
  BeamType AS INTEGER
  BeamCount AS INTEGER
  Bays AS INTEGER
  TorpType AS INTEGER
  Ammo AS INTEGER
  TorpCount AS INTEGER
  Mission AS INTEGER
  PrimaryEnemy AS INTEGER
  TowTarget AS INTEGER
  Damage AS INTEGER
  Crew AS INTEGER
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
  CoreNeut AS LONG
  CoreTrit AS LONG
  CoreDur AS LONG
  CoreMoly AS LONG
  Pad57 AS STRING * 8
  ColTax AS INTEGER
  NativeTax AS INTEGER
  ColHappy AS INTEGER
  NativeHappy AS INTEGER
  NativeGov AS INTEGER
  NativeClans AS LONG
  NativeRace AS INTEGER
  Temp AS INTEGER
  Pad83 AS STRING * 2
END TYPE
TYPE HullSpecRec
  HullName AS STRING * 34
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  MaxFuel AS INTEGER
  MaxCrew AS INTEGER
  MaxEngines AS INTEGER
  Mass AS INTEGER
  TechLevel AS INTEGER
  MaxCargo AS INTEGER
  MaxBays AS INTEGER
  MaxTorps AS INTEGER
  MaxBeams AS INTEGER
  CostCredits AS INTEGER
END TYPE
TYPE EngineSpecRec
  EngineName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Pad28 AS STRING * 38
END TYPE
TYPE BeamSpecRec
  BeamName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  Pad30 AS STRING * 6
END TYPE
TYPE TorpSpecRec
  TorpName AS STRING * 20
  TorpCost AS INTEGER
  TubeCost AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  Pad32 AS STRING * 6
END TYPE
TYPE HostConfigRec
  RecycleRate AS INTEGER
  LargeMeteorOdds AS INTEGER
  AllowMines AS INTEGER
  AllowAlchemy AS INTEGER
  DeleteOldMsgs AS INTEGER
  Pad10 AS STRING * 326
END TYPE
DECLARE FUNCTION AiRand100% ()
DECLARE FUNCTION AiRandFlag% ()
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadHostState ()
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB QueueTempMessage (Arg%, TextArg$)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveHostState ()
DECLARE SUB SaveBaseRec ()
DECLARE SUB CalcAllShipMasses ()
DECLARE SUB LoadShipCoords ()
DECLARE SUB SavePlanetRec ()
DECLARE SUB SaveShipRec ()
DECLARE SUB ReportConfigChanges ()
DECLARE SUB MergeMessageFiles ()
DECLARE SUB AppendNewMessage (Arg%, TextArg$)
DECLARE SUB LoadNeuralNet ()
DECLARE SUB ManagePlanetaryEcon ()
DECLARE SUB SaveNeuralNet ()
DECLARE SUB EvalPlanetaryValues ()
DECLARE SUB BeamUpMinerals ()
DECLARE SUB BuildAiShips ()
DECLARE SUB LogBadShipType ()
DECLARE SUB AssembleStarbaseShip (Arg%)
DECLARE FUNCTION PickAiShipName$ ()
DECLARE SUB UpgradeStarbases ()
DECLARE SUB BuildNewStarbase ()
DECLARE SUB RunAlchemyShips ()
DECLARE SUB SetExplorerWaypoints ()
DECLARE SUB FindNearestFuelPlanet ()
DECLARE SUB EvalPlanetThreat (Arg%)
DECLARE SUB SetFreighterWaypoints ()
DECLARE SUB SetWarshipWaypoints ()
DECLARE SUB FlushNewMessages ()
DECLARE SUB SetRefuelerWaypoints ()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%
COMMON SHARED SharedInt%(), SharedInt2%(), SharedInt3%(), SharedInt4%(), SharedInt5%(), SharedInt6%(), UnusedSlot5 AS STRING * 92, SharedInt7%()
COMMON SHARED SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), SharedInt12%(), SharedInt13%(), SharedInt14%(), SharedInt15%()
COMMON SHARED SharedInt16%(), HostCfg AS HostConfigRec, SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedLong&(), SharedInt20%(), SharedVar AS STRING * 1
COMMON SHARED GameDir$, SharedLong2&(), SharedVar2() AS STRING * 25, SharedVar3() AS STRING * 25, SharedInt21%(), SharedInt22%(), SharedInt23%(), SharedInt24%()
COMMON SHARED SharedInt25%(), SharedInt26%(), SharedInt27%
  DIM UnusedSlot6%
  DIM UnusedSlot7%
  DIM ModLong&
  DIM ModVar AS STRING * 1
  DIM SharedInt26%(105)
  DIM SharedInt25%(20, 11)
  DIM SharedInt22%(500)
  DIM SharedInt23%(500)
  DIM SharedInt24%(11)
  DIM SharedInt21%(11)
  DIM SharedInt%(20, 11)
  DIM SharedInt2%(500)
  DIM SharedInt3%(500)
  DIM SharedInt4%(500)
  DIM SharedInt5%(500)
  DIM SharedInt6%(500)
  DIM SharedInt7%(500)
  DIM SharedInt8%(500)
  DIM SharedInt9%(500)
  DIM SharedInt10%(500)
  DIM SharedInt11%(11)
  DIM SharedInt12%(11)
  DIM SharedInt13%(11)
  DIM SharedInt14%(11)
  DIM SharedInt15%(11)
  DIM SharedInt16%(11)
  DIM SharedInt17%(500)
  DIM SharedInt18%(500)
  DIM SharedLong&(500)
  DIM SharedInt19%(500)
  DIM SharedInt20%(500)
  DIM SharedLong2&(11, 11)
  DIM SharedVar2(11) AS STRING * 25
  DIM SharedVar3(11) AS STRING * 25
  STACK 9000&
  PRINT
  PRINT
  PRINT " VGA Planets(tm)"
  PRINT " CPLAYER Program [ Version 3.02 ]"
  PRINT " Copyright (c) 1993 by Tim Wisseman"
  PRINT " All rights reserved"
  PRINT
  PRINT " CPLAYER.EXE is a freeware program"
  PRINT
  PRINT " Basic Error Trap ON"
  ON ERROR GOTO MainLbl
  SharedVar = CHR$(13) + CHR$(10)
  ModStr$ = COMMAND$
  ModInt% = 1
  IF LEN(ModStr$) > 0 THEN
    FOR ModLong& = 1 TO LEN(ModStr$)
      ModStr2$ = MID$(ModStr$, ModLong&, 1)
      IF ModStr2$ <> " " THEN
        IF ModInt% = 2 THEN
          IF VAL(ModStr2$) > 0# THEN
            SharedInt21%(VAL(ModStr2$)) = 1
          END IF
          IF ModStr2$ = "a" OR ModStr2$ = "A" THEN
            SharedInt21%(10) = 1
          END IF
          IF ModStr2$ = "b" OR ModStr2$ = "B" THEN
            SharedInt21%(11) = 1
          END IF
          IF ModStr2$ = "*" THEN
            SharedInt27% = 1
          END IF
        END IF
        IF ModInt% = 1 THEN
          IF ModStr2$ = "/" THEN
            ModInt% = 2
          ELSE
            GameDir$ = GameDir$ + ModStr2$
          END IF
        END IF
      END IF
    NEXT ModLong&
  END IF
  GameDir$ = LTRIM$(RTRIM$(GameDir$))
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  IF ModInt% <> 2 THEN
    ModStr3$ = " ERROR: You did not specify any races to play." + SharedVar
    ModStr3$ = ModStr3$ + "        No action taken" + SharedVar + SharedVar
    ModStr3$ = ModStr3$ + "   CPLAYER c:\path /123456789ab"
    WriteErrorLog ModStr3$
    END
  END IF
  SharedVar = CHR$(13)
  RANDOMIZE TIMER
  IF LEN(GameDir$) = 0 THEN
    PRINT " Processing files in current directory"
  ELSE
    PRINT " Processing files in : "; GameDir$
  END IF
  PRINT
  ModInt2% = FREEFILE
  OPEN GameDir$ + "CPERROR.LOG" FOR OUTPUT AS #ModInt2%
  CLOSE #ModInt2%
  ModStr3$ = "Computer Player error log:" + SharedVar + CHR$(10)
  ModInt2% = FREEFILE
  OPEN GameDir$ + "CPERROR.LOG" FOR BINARY AS #ModInt2%
  ModInt3% = LEN(ModStr3$)
  ModInt4% = 1
  FOR ModLong& = 1 TO ModInt3%
    ModVar = MID$(ModStr3$, ModLong&, 1)
    PUT #ModInt2%, ModInt4%, ModVar
    ModInt4% = ModInt4% + 1
  NEXT ModLong&
  CLOSE #ModInt2%
  ModStr3$ = " **********************" + CHR$(13) + "  " + DATE$ + "   " + TIME$ + CHR$(13)
  WriteErrorLog ModStr3$
  LoadHostState
  FOR ModInt5% = 1 TO 11
    FOR ModLong& = 1 TO 20&
      READ SharedInt25%(ModLong&, ModInt5%)
    NEXT ModLong&
  NEXT ModInt5%
  LogBadShipType
  FOR CurShipId% = 1 TO 11
    IF SharedInt21%(CurShipId%) = 1 THEN
      ModStr4$ = GameDir$ + "player" + LTRIM$(STR$(CurShipId%)) + ".trn"
      IF LEN(DIR$(ModStr4$)) > 0 THEN
        PRINT "Turn file found for the "; GetRaceName$(CurShipId%, 1)
        PRINT "Computer will skip this player this turn"
        SharedInt21%(CurShipId%) = 0
      ELSE
        PRINT "*** Computer will play for the "; GetRaceName$(CurShipId%, 1); " ***"
      END IF
    END IF
  NEXT CurShipId%
  PRINT
  PRINT "FREE MEMORY : "; FRE(-1)
  PRINT
  FlushNewMessages
  FOR CurShipId% = 1 TO 11
    IF SharedInt21%(CurShipId%) = 1 THEN
      PRINT "Playing : "; GetRaceName$(CurShipId%, 1)
      LoadNeuralNet
      EvalPlanetaryValues
      ManagePlanetaryEcon
      BeamUpMinerals
      UpgradeStarbases
      BuildAiShips
      BuildNewStarbase
      SetExplorerWaypoints
      SetFreighterWaypoints
      SetWarshipWaypoints
      RunAlchemyShips
      SetRefuelerWaypoints
      SaveNeuralNet
    END IF
  NEXT CurShipId%
  LoadShipCoords
  SaveHostState
  END
  DATA 1,1,1,1,1,3,3,3,2,1,3,4,3,3,3,3,5,2,4,6
  DATA 1,1,7,1,1,3,1,3,2,3,3,4,5,2,4,6,0,0,0,0
  DATA 1,1,7,1,1,1,1,3,3,2,3,3,4,1,5,2,4,6,0,0
  DATA 1,3,1,7,1,1,1,3,3,2,3,3,3,3,5,2,4,6,0,0
  DATA 1,1,1,1,1,7,1,1,1,1,1,4,1,1,2,1,5,2,3,6
  DATA 1,1,1,1,1,1,1,1,2,3,4,5,2,4,6,0,0,0,0,0
  DATA 1,1,1,7,1,1,1,1,2,3,3,4,5,2,4,6,0,0,0,0
  DATA 1,1,1,1,1,7,1,1,1,3,2,3,3,5,2,4,6,0,0,0
  DATA 1,3,1,1,7,1,1,2,3,3,5,2,4,6,0,0,0,0,0,0
  DATA 1,1,1,1,7,1,1,1,1,1,1,2,1,1,1,3,5,2,4,6
  DATA 1,1,1,1,7,1,1,1,1,1,2,1,1,1,1,3,5,2,4,6
MainLbl:
  ModStr5$ = "Fatal Program Error "
  WriteErrorLog ModStr5$
  ModStr5$ = "      CPLAYER program stopped before completion."
  WriteErrorLog ModStr5$
  ModStr5$ = "      BASIC Error number : " + STR$(ERR)
  WriteErrorLog ModStr5$
  END 1

' -----------------------------------------------------------------------------
' AiRand100% - Return pseudo-random integer in 1..100 for AI decisions
' -----------------------------------------------------------------------------
FUNCTION AiRand100%
  TmpVal% = CurHull.MaxCargo
  TmpVal% = TmpVal% - CurShip.Colonists - CurShip.Tritanium - CurShip.Duranium - CurShip.Molybdenum - CurShip.Supplies
  TmpVal% = TmpVal% - CurShip.Ammo
  IF TmpVal% < 0 THEN
    TmpVal% = 0
  END IF
  AiRand100% = TmpVal%
END FUNCTION

' -----------------------------------------------------------------------------
' AiRandFlag% - Return pseudo-random flag for AI target selection
' -----------------------------------------------------------------------------
FUNCTION AiRandFlag%
  AiRandFlag% = CurHull.MaxFuel - CurShip.Neutronium
END FUNCTION

' -----------------------------------------------------------------------------
' LoadBaseRec - Read current starbase record from BDATA.HST
' -----------------------------------------------------------------------------
SUB LoadBaseRec
  DIM RecPos&, RecPos2&
  RecPos& = 156&
  RecPos3& = TurnNum%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos2&, CurBase
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadBeamSpec - Read beam weapon specification from BEAMSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadBeamSpec (Arg%)
  IF Arg% < 0 OR Arg% > 10 THEN
    EXIT SUB
  END IF
  TmpVal% = 36
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurBeam
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadEngineSpec - Read engine specification from ENGSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadEngineSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN
    WriteErrorLog "ERROR IMPOSSIBLE ENG SPECS " + STR$(Arg%)
  END IF
  TmpVal% = 66
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "ENGSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurEngine
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadHullSpec - Read hull specification from HULLSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadHullSpec (Arg%)
  IF Arg% < 1 THEN
    WriteErrorLog "ERROR! Impossible Hull specs! Player # " + STR$(CurShipId%)
    EXIT SUB
  END IF
  TmpVal% = 60
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurHull
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadHostState - Load HCONFIG.HST, GEN.HST, SHIPXY.HST, MINES.HST, XYPLAN.HST
' -----------------------------------------------------------------------------
SUB LoadHostState
  DIM RecPos&, Idx&, RecPos2&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIPXY.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt2%(Idx2%)
    GET #FileNum%,, SharedInt3%(Idx2%)
    GET #FileNum%,, SharedInt4%(Idx2%)
    GET #FileNum%,, SharedInt5%(Idx2%)
    IF SharedInt4%(Idx2%) > 11 OR SharedInt4%(Idx2%) < 1 THEN
      SharedInt4%(Idx2%) = 0
    END IF
  NEXT Idx2%
  CLOSE #FileNum%
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt17%(Idx2%)
    GET #FileNum%,, SharedInt18%(Idx2%)
    GET #FileNum%,, SharedInt19%(Idx2%)
    GET #FileNum%,, SharedLong&(Idx2%)
    GET #FileNum%,, SharedInt20%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt7%(Idx2%)
    GET #FileNum%,, SharedInt8%(Idx2%)
    GET #FileNum%,, SharedInt9%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  RecPos2& = 107&
  PRINT "Searching for ships"
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurShip
    SharedInt4%(Idx&) = CurShip.Owner
  NEXT Idx&
  CLOSE #FileNum%
  PRINT "Searching for planets..."
  RecPos2& = 85&
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurPlanet
    IF CurPlanet.Owner > 0 THEN
      SharedInt9%(Idx&) = CurPlanet.Owner
    END IF
    IF CurPlanet.PlanetId <> Idx& THEN
      WriteErrorLog "Disk read/write error"
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  RecPos2& = 156&
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurBase
    IF CurBase.Owner > 0 THEN
      SharedInt10%(Idx&) = CurBase.Owner
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 11
    RecPos& = Idx2% * 2 + 45
    GET #FileNum%, RecPos&, SharedInt11%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  OPEN "TRUEHULL.DAT" FOR BINARY AS #FileNum%
  FOR Idx3% = 1 TO 11
    FOR Idx2% = 1 TO 20
      RecPos& = (Idx2% - 1) * 2 + (Idx3% - 1) * 40 + 1
      GET #FileNum%, RecPos&, SharedInt%(Idx2%, Idx3%)
    NEXT Idx2%
  NEXT Idx3%
  CLOSE #FileNum%
  IF LEN(DIR$(GameDir$ + "HCONFIG.HST")) > 0 THEN
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    GET #FileNum%, 1&, HostCfg
    CLOSE #FileNum%
  ELSE
    HostCfg.LargeMeteorOdds = 0
    HostCfg.RecycleRate = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' LoadPlanetRec - Read current planet record from PDATA.HST
' -----------------------------------------------------------------------------
SUB LoadPlanetRec
  DIM RecPos&
  RecPos2& = 85&
  RecPos3& = CurPlanetId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos&, CurPlanet
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadShipRec - Read current ship record from SHIP.HST
' -----------------------------------------------------------------------------
SUB LoadShipRec
  DIM RecPos&
  RecPos2& = 107&
  RecPos3& = CurBaseId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos&, CurShip
  CLOSE #FileNum%
  SharedInt4%(RecPos3&) = CurShip.Owner
END SUB

' -----------------------------------------------------------------------------
' LoadTorpSpec - Read torpedo specification from TORPSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadTorpSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN
    EXIT SUB
  END IF
  TmpVal% = 38
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurTorp
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' GetPlanetName$ - Read 20-character planet name from PLANET.NM
' -----------------------------------------------------------------------------
FUNCTION GetPlanetName$ (Arg%)
  DIM FixedBuf AS STRING * 20
  FileNum% = FREEFILE
  OPEN "PLANET.NM" FOR BINARY AS #FileNum%
  TmpVal% = (Arg% - 1) * 20 + 1
  GET #FileNum%, TmpVal%, FixedBuf
  TmpStr$ = RTRIM$(FixedBuf)
  CLOSE #FileNum%
  GetPlanetName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' WriteErrorLog - Append an error or warning message to CPERROR.LOG
' -----------------------------------------------------------------------------
SUB WriteErrorLog (TextArg$)
  DIM FileLen&, FixedBuf AS STRING * 1
  PRINT TextArg$
  FileNum% = FREEFILE
  OPEN GameDir$ + "CPERROR.LOG" FOR BINARY AS #FileNum%
  FileLen& = LOF(FileNum%) + 1&
  TextArg$ = TextArg$ + SharedVar + CHR$(10)
  TmpVal% = LEN(TextArg$)
  FOR Idx% = 1 TO TmpVal%
    FixedBuf = MID$(TextArg$, Idx%, 1)
    PUT #FileNum%, FileLen&, FixedBuf
    FileLen& = FileLen& + 1&
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "CPOLD.LOG" FOR BINARY AS #FileNum%
  FileLen& = LOF(FileNum%) + 1&
  TmpVal% = LEN(TextArg$)
  FOR Idx% = 1 TO TmpVal%
    FixedBuf = MID$(TextArg$, Idx%, 1)
    PUT #FileNum%, FileLen&, FixedBuf
    FileLen& = FileLen& + 1&
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' QueueTempMessage - Append a message to MESSPNT.TMP and MESS.TMP
' -----------------------------------------------------------------------------
SUB QueueTempMessage (Arg%, TextArg$)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, Spare%
  TmpStr$ = TextArg$
  IF Arg% > 11 OR Arg% < 1 THEN
    EXIT SUB
  END IF
  IF TmpStr$ = "" THEN
    EXIT SUB
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  TmpVal% = TmpVal% + 1
  PUT #FileNum%, 1&, TmpVal%
  RecPos3& = (TmpVal% - 1) * 8 + 3
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal2% = LEN(TmpStr$)
  IF TmpVal% > 1 THEN
    RecPos6& = (TmpVal% - 2) * 8 + 3
    RecPos7& = RecPos6& + 2&
    RecPos8& = RecPos7& + 4&
    GET #FileNum%, RecPos7&, RecPos2&
    GET #FileNum%, RecPos8&, TmpVal3%
    RecPos& = TmpVal3% + RecPos2&
  ELSE
    RecPos& = 1&
  END IF
  PUT #FileNum%, RecPos3&, Arg%
  PUT #FileNum%, RecPos4&, RecPos&
  PUT #FileNum%, RecPos5&, TmpVal2%
  CLOSE #FileNum%
  OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO TmpVal2%
    IF ASC(MID$(TmpStr$, Idx%, 1)) + 13 > 254 THEN
      MID$(TmpStr$, Idx%, 1) = " "
    END IF
    MID$(TmpStr$, Idx%, 1) = CHR$(ASC(MID$(TmpStr$, Idx%, 1)) + 13)
  NEXT Idx%
  PUT #FileNum%, RecPos&, TmpStr$
  RecPos& = RecPos& + 1&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' GetRaceName$ - Read race name (1=long, 2=plural, 3=adjective) from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION GetRaceName$ (Arg%, Arg2%)
  IF Arg% < 1 OR Arg% > 11 THEN
    EXIT FUNCTION
  END IF
  SELECT CASE Arg2%
  CASE 1
    TmpVal% = 30
    TmpVal2% = (Arg% - 1) * 30 + 1
  CASE 2
    TmpVal% = 20
    TmpVal2% = (Arg% - 1) * 20 + 331
  CASE 3
    TmpVal% = 12
    TmpVal2% = (Arg% - 1) * 12 + 551
  CASE ELSE
    EXIT FUNCTION
  END SELECT
  StrBuf$ = STRING$(TmpVal%, 32)
  FileNum% = FREEFILE
  OPEN GameDir$ + "RACE.NM" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, StrBuf$
  CLOSE #FileNum%
  FOR Idx% = 1 TO LEN(StrBuf$)
    IF ASC(MID$(StrBuf$, Idx%, 1)) > 127 OR ASC(MID$(StrBuf$, Idx%, 1)) < 12 THEN
      MID$(StrBuf$, Idx%, 1) = " "
    END IF
  NEXT Idx%
  GetRaceName$ = RTRIM$(LTRIM$(StrBuf$))
END FUNCTION

' -----------------------------------------------------------------------------
' SaveHostState - Write updated SHIPXY.HST, MINES.HST, and XYPLAN.HST
' -----------------------------------------------------------------------------
SUB SaveHostState
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIPXY.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt2%(Idx%)
    PUT #FileNum%,, SharedInt3%(Idx%)
    PUT #FileNum%,, SharedInt4%(Idx%)
    PUT #FileNum%,, SharedInt5%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt17%(Idx%)
    PUT #FileNum%,, SharedInt18%(Idx%)
    PUT #FileNum%,, SharedInt19%(Idx%)
    PUT #FileNum%,, SharedLong&(Idx%)
    PUT #FileNum%,, SharedInt20%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt7%(Idx%)
    PUT #FileNum%,, SharedInt8%(Idx%)
    PUT #FileNum%,, SharedInt9%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SaveBaseRec - Write current starbase record back to BDATA.HST
' -----------------------------------------------------------------------------
SUB SaveBaseRec
  DIM RecPos&
  RecPos2& = 156&
  RecPos3& = TurnNum%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, RecPos&, CurBase
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' CalcAllShipMasses - Compute total mass of every active ship in SHIP.HST
' -----------------------------------------------------------------------------
SUB CalcAllShipMasses
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PRINT "Figuring mass of all ships."
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #FileNum2%
  FileNum3% = FREEFILE
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #FileNum3%
  FileNum4% = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #FileNum4%
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) > 0 THEN
      TmpVal% = 0
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF CurShip.Neutronium < 1 THEN
        CurShip.Mission = 0
      END IF
      IF CurShip.Mission = 10 AND CurShip.Neutronium > 0 THEN
        SharedInt6%(CurShip.ShipId) = 1
      ELSE
        SharedInt6%(CurShip.ShipId) = 0
      END IF
      IF CurShip.Mission = 9 AND CurShip.Neutronium > 0 AND CurShip.Owner = 3 THEN
        SELECT CASE CurShip.HullId
        CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
          SharedInt6%(CurShip.ShipId) = 1
        CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
          SharedInt6%(CurShip.ShipId) = 1
        END SELECT
      END IF
      IF CurShip.Mission < 7 AND (CurShip.TowTarget > 0 OR CurShip.InterceptTarget > 0) THEN
        CurShip.TowTarget = 0
        CurShip.InterceptTarget = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurHull.MaxBays = 0 AND CurShip.Bays > 0 THEN
        CurShip.Ammo = 0
        CurShip.Bays = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurHull.MaxTorps = 0 AND CurShip.TorpCount > 0 THEN
        CurShip.TorpCount = 0
        CurShip.Ammo = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurShip.Bays < 1 AND CurShip.TorpCount < 1 AND CurShip.Ammo > 0 THEN
        CurShip.Ammo = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 99 AND CurShip.Owner <> 2 THEN
        CurShip.Owner = 0
        CurShip.ShipId = 0
        SharedInt4%(Idx&) = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 151 AND CurShip.Owner = 2 THEN
        CurShip.Owner = 0
        CurShip.ShipId = 0
        SharedInt4%(Idx&) = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF ABS(CurShip.WaypointDx) > 200 OR ABS(CurShip.WaypointDy) > 200 THEN
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 0 AND CurShip.Supplies >= 5 THEN
        DO WHILE CurShip.Damage > 0 AND CurShip.Supplies >= 5
          CurShip.Damage = CurShip.Damage - 1
          CurShip.Supplies = CurShip.Supplies - 5
        LOOP
        PUT #FileNum%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 10 THEN
        TmpVal2% = 10 - CurShip.Damage \ 10
        IF CurShip.Owner = 2 THEN
          TmpVal2% = TmpVal2% + 4
        END IF
        IF CurShip.Warp > TmpVal2% THEN
          CurShip.Warp = TmpVal2%
        END IF
        PUT #FileNum%, RecPos&, CurShip
      END IF
      RecPos2& = 60&
      RecPos& = (CurShip.HullId - 1) * RecPos2& + 1&
      GET #FileNum2%, RecPos&, CurHull
      IF CurShip.BeamType > 0 THEN
        RecPos2& = 36&
        RecPos& = (CurShip.BeamType - 1) * RecPos2& + 1&
        GET #FileNum3%, RecPos&, CurBeam
        TmpVal% = TmpVal% + CurBeam.Mass * CurShip.BeamCount
      END IF
      IF CurShip.TorpType > 0 THEN
        RecPos2& = 38&
        RecPos& = (CurShip.TorpType - 1) * RecPos2& + 1&
        GET #FileNum4%, RecPos&, CurTorp
        TmpVal% = TmpVal% + CurTorp.Mass * CurShip.TorpCount
      END IF
      TmpVal% = CurHull.Mass + CurShip.Ammo + CurShip.Molybdenum + CurShip.Neutronium + CurShip.Tritanium
      TmpVal% = CurShip.Duranium + TmpVal% + CurShip.Colonists + CurShip.Supplies
      SharedInt5%(Idx&) = TmpVal%
    END IF
  NEXT Idx&
  CLOSE #FileNum4%
  CLOSE #FileNum3%
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadShipCoords - Cache (X,Y) coordinates of all 500 ships from SHIP.HST
' -----------------------------------------------------------------------------
SUB LoadShipCoords
  DIM RecPos&, RecPos2&, Idx&
  PRINT "Getting Ship (X,Y)'s"
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      SharedInt2%(Idx&) = CurShip.PosX
      SharedInt3%(Idx&) = CurShip.PosY
      SharedInt4%(Idx&) = CurShip.Owner
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SavePlanetRec - Write current planet record back to PDATA.HST
' -----------------------------------------------------------------------------
SUB SavePlanetRec
  DIM RecPos&, RecPos2&
  RecPos& = 85&
  RecPos3& = CurPlanetId%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, RecPos2&, CurPlanet
  CLOSE #FileNum%
  SharedInt9%(CurPlanetId%) = CurPlanet.Owner
END SUB

' -----------------------------------------------------------------------------
' SaveShipRec - Write current ship record back to SHIP.HST with integrity check
' -----------------------------------------------------------------------------
SUB SaveShipRec
  DIM RecPos&
  RecPos2& = 107&
  RecPos3& = CurBaseId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, RecPos&, CurShip
  CLOSE #FileNum%
  IF SharedInt4%(RecPos3&) <> CurShip.Owner THEN
    BEEP
    TmpStr$ = "WARNING: A ship may have vanished.  player #" + STR$(SharedInt4%(RecPos3&)) + " or " + STR$(CurShip.Owner)
    PRINT TmpStr$
    WriteErrorLog TmpStr$
  END IF
  SharedInt4%(RecPos3&) = CurShip.Owner
END SUB

' -----------------------------------------------------------------------------
' ReportConfigChanges - Compare HCONFIG.HST against OLDFIG.HST and message players
' -----------------------------------------------------------------------------
SUB ReportConfigChanges
  DIM TmpRec AS HostConfigRec
  FileNum% = FREEFILE
  OPEN GameDir$ + "OLDFIG.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpRec
  PUT #FileNum%, 1&, HostCfg
  CLOSE #FileNum%
  TmpVal% = 0
  IF TmpRec.RecycleRate <> HostCfg.RecycleRate THEN
    TmpVal% = 1
  END IF
  IF TmpRec.LargeMeteorOdds <> HostCfg.LargeMeteorOdds THEN
    TmpVal% = 1
  END IF
  IF TmpRec.AllowMines <> HostCfg.AllowMines THEN
    TmpVal% = 1
  END IF
  IF TmpRec.AllowAlchemy <> HostCfg.AllowAlchemy THEN
    TmpVal% = 1
  END IF
  IF TmpRec.DeleteOldMsgs <> HostCfg.DeleteOldMsgs THEN
    TmpVal% = 1
  END IF
  IF TmpVal% = 1 THEN
    TmpStr$ = "< Message from Mr. Host >" + SharedVar + SharedVar
    TmpStr$ = TmpStr$ + " I have set the following:" + SharedVar + SharedVar
    TmpStr$ = TmpStr$ + "  Colonize recycle rate : " + STR$(HostCfg.RecycleRate) + " % " + SharedVar
    TmpStr$ = TmpStr$ + "  ^ ( minerals recovered from hull )" + SharedVar + SharedVar
    TmpStr$ = TmpStr$ + " Odds of a meteor " + STR$(HostCfg.LargeMeteorOdds) + " %" + SharedVar
    TmpStr$ = TmpStr$ + " Antiship space mines "
    IF HostCfg.AllowMines = 0 THEN
      TmpStr$ = TmpStr$ + " : NO " + SharedVar
    ELSE
      TmpStr$ = TmpStr$ + " : YES " + SharedVar
    END IF
    TmpStr$ = TmpStr$ + " Alchemy ships "
    IF HostCfg.AllowAlchemy = 0 THEN
      TmpStr$ = TmpStr$ + " : NO " + SharedVar
    ELSE
      TmpStr$ = TmpStr$ + " : YES " + SharedVar
    END IF
    TmpStr$ = TmpStr$ + " Delete Old Messages"
    IF HostCfg.DeleteOldMsgs = 0 THEN
      TmpStr$ = TmpStr$ + " : NO " + SharedVar
    ELSE
      TmpStr$ = TmpStr$ + " : YES " + SharedVar
    END IF
    FOR Idx% = 1 TO 11
      IF SharedInt11%(Idx%) THEN
        QueueTempMessage Idx%, TmpStr$
      END IF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' MergeMessageFiles - Merge MESS.TMP and MESS.EXT into MESS.NEW / MESSPNT.NEW
' -----------------------------------------------------------------------------
SUB MergeMessageFiles
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, FixedBuf AS STRING * 1
  DIM ArrA%(11)
  IF LEN(DIR$(GameDir$ + "MESSPNT.NEW")) > 0 THEN
    KILL GameDir$ + "MESSPNT.NEW"
  END IF
  IF LEN(DIR$(GameDir$ + "MESS.NEW")) > 0 THEN
    KILL GameDir$ + "MESS.NEW"
  END IF
  TmpVal% = 0
  PRINT "Saving subspace message traffic..."
  IF LEN(DIR$(GameDir$ + "MESSPNT.OLD")) = 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, TmpVal%
    CLOSE #FileNum%
  END IF
  IF LEN(DIR$(GameDir$ + "MESSPNT.EXT")) = 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "MESSPNT.EXT" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, TmpVal%
    CLOSE #FileNum%
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = (TmpVal3% - 1) * 8 + 3
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        IF SharedInt21%(TmpVal4%) = 0 THEN
          PRINT ".";
          RecPos2& = RecPos& + 2&
          RecPos3& = RecPos2& + 4&
          GET #FileNum%, RecPos2&, RecPos4&
          GET #FileNum%, RecPos3&, TmpVal5%
          TmpStr$ = ""
          FileNum2% = FREEFILE
          OPEN GameDir$ + "MESS.OLD" FOR BINARY AS #FileNum2%
          TmpVal6% = 0
          DO
            IF TmpVal6% >= TmpVal5% THEN EXIT DO
            TmpVal6% = TmpVal6% + 1
            GET #FileNum2%, RecPos4&, FixedBuf
            RecPos4& = RecPos4& + 1&
            TmpStr$ = TmpStr$ + FixedBuf
          LOOP
          CLOSE #FileNum2%
          AppendNewMessage TmpVal4%, TmpStr$
        END IF
      ELSE
        WriteErrorLog "Race Message ERROR" + STR$(TmpVal4%) + "message # " + STR$(TmpVal3%)
      END IF
      TmpVal3% = TmpVal3% + 1
    LOOP
  END IF
  CLOSE #FileNum%
  IF LEN(DIR$(GameDir$ + "MESSPNT.TMP")) > 0 THEN
    KILL GameDir$ + "MESSPNT.TMP"
  END IF
  IF LEN(DIR$(GameDir$ + "MESS.TMP")) > 0 THEN
    KILL GameDir$ + "MESS.TMP"
  END IF
  IF LEN(DIR$(GameDir$ + "MESSPNT.NEW")) > 0 AND LEN(DIR$(GameDir$ + "MESS.NEW")) > 0 THEN
    NAME GameDir$ + "MESSPNT.NEW" AS GameDir$ + "MESSPNT.TMP"
    NAME GameDir$ + "MESS.NEW" AS GameDir$ + "MESS.TMP"
  ELSE
    TmpVal% = 0
    FileNum3% = FREEFILE
    OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #FileNum3%
    PUT #FileNum3%, 1&, TmpVal%
    CLOSE #FileNum3%
    OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #FileNum3%
    PUT #FileNum3%, 1&, TmpVal%
    CLOSE #FileNum3%
  END IF
  PRINT
END SUB

' -----------------------------------------------------------------------------
' AppendNewMessage - Append an encoded message to MESSPNT.NEW and MESS.NEW
' -----------------------------------------------------------------------------
SUB AppendNewMessage (Arg%, TextArg$)
  DIM RecPos&, RecPos2&, FixedBuf AS STRING * 1, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  IF TextArg$ = "" THEN
    EXIT SUB
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.NEW" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  TmpVal% = TmpVal% + 1
  PUT #FileNum%, 1&, TmpVal%
  RecPos3& = (TmpVal% - 1) * 8 + 3
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal2% = LEN(TextArg$)
  IF TmpVal% > 1 THEN
    RecPos6& = (TmpVal% - 2) * 8 + 3
    RecPos7& = RecPos6& + 2&
    RecPos8& = RecPos7& + 4&
    GET #FileNum%, RecPos7&, RecPos2&
    GET #FileNum%, RecPos8&, TmpVal3%
    RecPos& = TmpVal3% + RecPos2&
  ELSE
    RecPos& = 1&
  END IF
  PUT #FileNum%, RecPos3&, Arg%
  PUT #FileNum%, RecPos4&, RecPos&
  PUT #FileNum%, RecPos5&, TmpVal2%
  CLOSE #FileNum%
  OPEN GameDir$ + "MESS.NEW" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO TmpVal2%
    FixedBuf = MID$(TextArg$, Idx%, 1)
    PUT #FileNum%, RecPos&, FixedBuf
    RecPos& = RecPos& + 1&
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadNeuralNet - Load AI neural network weights from BRAIN*.HST
' -----------------------------------------------------------------------------
SUB LoadNeuralNet
  DIM RecPos&
  PRINT "Loading AI Neural Net"
  FileNum% = FREEFILE
  TmpStr$ = GameDir$ + "brain" + LTRIM$(RTRIM$(STR$(CurShipId%))) + ".hst"
  IF LEN(DIR$(TmpStr$)) > 0 THEN
    OPEN TmpStr$ FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 500
      RecPos& = Idx% * 2 - 1
      GET #FileNum%, RecPos&, SharedInt22%(Idx%)
    NEXT Idx%
    FOR Idx% = 1 TO 500
      RecPos& = Idx% * 2 - 1 + 1000
      GET #FileNum%, RecPos&, SharedInt23%(Idx%)
    NEXT Idx%
    FOR Idx% = 1 TO 11
      RecPos& = Idx% * 2 - 1 + 2000
      GET #FileNum%, RecPos&, SharedInt24%(Idx%)
    NEXT Idx%
    CLOSE #FileNum%
  ELSE
    OPEN TmpStr$ FOR BINARY AS #FileNum%
    TmpVal% = 0
    FOR Idx% = 1 TO 500
      RecPos& = Idx% * 2 - 1
      PUT #FileNum%, RecPos&, TmpVal%
    NEXT Idx%
    FOR Idx% = 1 TO 500
      RecPos& = Idx% * 2 - 1 + 1000
      PUT #FileNum%, RecPos&, TmpVal%
    NEXT Idx%
    FOR Idx% = 1 TO 11
      RecPos& = Idx% * 2 - 1 + 2000
      PUT #FileNum%, RecPos&, TmpVal%
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  TmpVal2% = RND * 500
  IF TmpVal2% > 500 THEN
    TmpVal2% = 500
  END IF
  IF TmpVal2% < 1 THEN
    TmpVal2% = 1
  END IF
  SharedInt23%(TmpVal2%) = 0
END SUB

' -----------------------------------------------------------------------------
' ManagePlanetaryEcon - Set tax rates, mines, factories, and defense on AI planets
' -----------------------------------------------------------------------------
SUB ManagePlanetaryEcon
  DIM RecPos&, RecPos2&, Idx&
  PRINT "THINKING ABOUT: Planetary Economies"
  RecPos2& = 85&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt9%(Idx&) = CurShipId% THEN
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurPlanet
      IF CurPlanet.Owner = CurShipId% THEN
        TmpVal% = CurPlanet.Supplies \ 8&
        CurPlanet.Supplies = CurPlanet.Supplies - TmpVal%
        CurPlanet.Credits = TmpVal% + CurPlanet.Credits
        IF CurPlanet.ColHappy > 60 THEN
          CurPlanet.ColTax = CurPlanet.ColTax + 1
        END IF
        IF CurPlanet.NativeHappy > 60 THEN
          CurPlanet.NativeTax = CurPlanet.NativeTax + 1
        END IF
        IF CurPlanet.ColHappy < 60 THEN
          CurPlanet.ColTax = CurPlanet.ColTax - 3
          IF CurPlanet.ColTax < 0 THEN
            CurPlanet.ColTax = 0
          END IF
        END IF
        IF CurPlanet.NativeHappy < 60 THEN
          CurPlanet.NativeTax = CurPlanet.NativeTax - 3
          IF CurPlanet.NativeTax < 0 THEN
            CurPlanet.NativeTax = 0
          END IF
        END IF
        IF CurPlanet.ColClans < 101& THEN
          TmpVal2% = CurPlanet.ColClans
        ELSE
          TmpVal2% = SQR(CurPlanet.ColClans - 95&) + 100#
        END IF
        DO WHILE CurPlanet.Factories < TmpVal2% AND CurPlanet.Credits > 3& AND CurPlanet.Supplies > 0&
          CurPlanet.Supplies = CurPlanet.Supplies - 1&
          CurPlanet.Credits = CurPlanet.Credits - 3&
          CurPlanet.Factories = CurPlanet.Factories + 1
        LOOP
        IF CurPlanet.ColClans > 50& THEN
          TmpVal3% = 100
        ELSE
          TmpVal3% = CurPlanet.ColClans
        END IF
        DO WHILE CurPlanet.Mines < TmpVal3% AND CurPlanet.Credits > 4& AND CurPlanet.Supplies > 0&
          CurPlanet.Supplies = CurPlanet.Supplies - 1&
          CurPlanet.Credits = CurPlanet.Credits - 4&
          CurPlanet.Mines = CurPlanet.Mines + 1
        LOOP
        IF CurPlanet.Credits > 1000& AND CurPlanet.Supplies > 100& THEN
          TmpVal4% = SQR(CurPlanet.ColClans) + 30#
          DO WHILE CurPlanet.Credits > 10& AND CurPlanet.Supplies > 0& AND CurPlanet.Defense < TmpVal4%
            CurPlanet.Defense = CurPlanet.Defense + 1
            CurPlanet.Credits = CurPlanet.Credits - 10&
            CurPlanet.Supplies = CurPlanet.Supplies - 1&
          LOOP
        END IF
        CurPlanet.FriendlyCode = CHR$(RND * 50 + 64) + CHR$(RND * 50 + 64) + CHR$(RND * 50 + 64)
      END IF
      PUT #FileNum%, RecPos&, CurPlanet
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SaveNeuralNet - Save AI neural network weights to BRAIN*.HST
' -----------------------------------------------------------------------------
SUB SaveNeuralNet
  PRINT "Saving AI Neural Net"
  FileNum% = FREEFILE
  TmpStr$ = GameDir$ + "brain" + LTRIM$(RTRIM$(STR$(CurShipId%))) + ".hst"
  OPEN TmpStr$ FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    TmpVal% = Idx% * 2 - 1
    PUT #FileNum%, TmpVal%, SharedInt22%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 500
    TmpVal% = Idx% * 2 - 1 + 1000
    PUT #FileNum%, TmpVal%, SharedInt23%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal% = Idx% * 2 - 1 + 2000
    PUT #FileNum%, TmpVal%, SharedInt24%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' EvalPlanetaryValues - Score planets by strategic and economic value for AI
' -----------------------------------------------------------------------------
SUB EvalPlanetaryValues
  DIM RecPos&, RecPos2&, Idx&
  PRINT "THINKING ABOUT: Planetary Values"
  RecPos2& = 85&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt9%(Idx&) = CurShipId% THEN
      IF SharedInt10%(Idx&) = CurShipId% THEN
        SharedInt23%(Idx&) = 6
      END IF
      IF SharedInt23%(Idx&) = 0 THEN
        SharedInt23%(Idx&) = 5
      END IF
      IF SharedInt23%(Idx&) = 3 THEN
        SharedInt23%(Idx&) = 5
      END IF
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurPlanet
      IF CurPlanet.Owner = CurShipId% THEN
        EvalPlanetThreat TmpVal%
        SharedInt22%(Idx&) = TmpVal%
      ELSE
        WriteErrorLog "Planet ID Error!"
      END IF
    END IF
    IF SharedInt23%(Idx&) = 3 THEN
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurPlanet
      EvalPlanetThreat TmpVal%
      SharedInt22%(Idx&) = TmpVal%
      IF SharedInt9%(Idx&) <> CurShipId% AND SharedInt9%(Idx&) > 0 THEN
        SharedInt23%(Idx&) = 9
      ELSE
        SharedInt23%(Idx&) = 1
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' BeamUpMinerals - Load minerals, colonists, and supplies onto AI freighters
' -----------------------------------------------------------------------------
SUB BeamUpMinerals
  DIM RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  PRINT "Beaming up minerals"
  RecPos9& = 0&
  FOR Idx& = 1 TO 500&
    IF SharedInt10%(Idx&) = CurShipId% THEN
      DIM RecPos10&, RecPos11&
      RecPos9& = RecPos9& + 1&
      SharedInt23%(Idx&) = 6
    END IF
    IF SharedInt23%(Idx&) = 6 AND SharedInt10%(Idx&) <> CurShipId% THEN
      SharedInt23%(Idx&) = 5
    END IF
    IF SharedInt23%(Idx&) = 7 THEN
      SharedInt23%(Idx&) = 5
    END IF
    IF SharedInt9%(Idx&) = CurShipId% AND SharedInt10%(Idx&) <> CurShipId% AND (SharedInt23%(Idx&) = 5 OR SharedInt23%(Idx&) = 7) THEN
      IF SharedInt22%(Idx&) > RecPos11& THEN
        RecPos11& = SharedInt22%(Idx&)
        RecPos10& = Idx&
      END IF
    END IF
  NEXT Idx&
  IF RecPos10& > 0& AND RecPos11& > 500& THEN
    RecPos9& = RecPos9& + 1&
    SharedInt23%(RecPos10&) = 7
  END IF
  IF RecPos9& < 1& THEN
    PRINT "No planets found"
    EXIT SUB
  END IF
  PRINT "I have "; RecPos9&; " good planets"
  RecPos2& = 85&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt9%(Idx&) = CurShipId% THEN
      TmpVal% = 0
      SELECT CASE SharedInt23%(Idx&)
      CASE 5, 6, 7
        TmpVal% = 1
      END SELECT
      IF TmpVal% = 1 THEN
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        GET #FileNum%, RecPos&, CurPlanet
        IF CurPlanet.Owner = CurShipId% AND CurShipId% <> SharedInt10%(Idx&) THEN
          RecPos8& = CurPlanet.SurfMoly \ 4&
          IF RecPos8& > 50& THEN
            RecPos8& = 50&
          END IF
          IF SharedInt22%(Idx&) < 500 THEN
            RecPos8& = CurPlanet.SurfMoly
          END IF
          RecPos4& = RecPos4& + RecPos8&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - RecPos8&
          RecPos8& = CurPlanet.SurfDur \ 4&
          IF RecPos8& > 50& THEN
            RecPos8& = 50&
          END IF
          IF SharedInt22%(Idx&) < 500 THEN
            RecPos8& = CurPlanet.SurfDur
          END IF
          RecPos6& = RecPos6& + RecPos8&
          CurPlanet.SurfDur = CurPlanet.SurfDur - RecPos8&
          RecPos8& = CurPlanet.SurfTrit \ 4&
          IF RecPos8& > 50& THEN
            RecPos8& = 50&
          END IF
          IF SharedInt22%(Idx&) < 500 THEN
            RecPos8& = CurPlanet.SurfTrit
          END IF
          RecPos5& = RecPos5& + RecPos8&
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - RecPos8&
          RecPos8& = CurPlanet.SurfNeut \ 4&
          IF RecPos8& > 50& THEN
            RecPos8& = 50&
          END IF
          RecPos3& = RecPos3& + RecPos8&
          CurPlanet.SurfNeut = CurPlanet.SurfNeut - RecPos8&
          RecPos8& = CurPlanet.Credits \ 3&
          IF RecPos8& > 400& THEN
            RecPos8& = 400&
          END IF
          RecPos7& = RecPos7& + RecPos8&
          CurPlanet.Credits = CurPlanet.Credits - RecPos8&
        END IF
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        PUT #FileNum%, RecPos&, CurPlanet
      END IF
    END IF
  NEXT Idx&
  RecPos3& = RecPos3& \ RecPos9&
  RecPos4& = RecPos4& \ RecPos9&
  RecPos5& = RecPos5& \ RecPos9&
  RecPos6& = RecPos6& \ RecPos9&
  RecPos7& = RecPos7& \ RecPos9&
  RecPos2& = 85&
  FOR Idx& = 1 TO 500&
    IF SharedInt9%(Idx&) = CurShipId% THEN
      TmpVal% = 0
      SELECT CASE SharedInt23%(Idx&)
      CASE 6, 7
        TmpVal% = 1
      END SELECT
      IF TmpVal% = 1 THEN
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        GET #FileNum%, RecPos&, CurPlanet
        IF CurPlanet.Owner = CurShipId% THEN
          CurPlanet.SurfNeut = CurPlanet.SurfNeut + RecPos3&
          CurPlanet.SurfTrit = CurPlanet.SurfTrit + RecPos5&
          CurPlanet.SurfDur = CurPlanet.SurfDur + RecPos6&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly + RecPos4&
          CurPlanet.Credits = CurPlanet.Credits + RecPos7&
        END IF
        PUT #FileNum%, RecPos&, CurPlanet
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' BuildAiShips - Queue new hulls, engines, and weapons at AI starbases
' -----------------------------------------------------------------------------
SUB BuildAiShips
  DIM ArrA%(7)
  DIM BufB%(7)
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PRINT "Ship Building"
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF CurShip.HullId > 0 AND CurShip.HullId < 105 THEN
        ArrA%(SharedInt26%(CurShip.HullId)) = ArrA%(SharedInt26%(CurShip.HullId)) + 1
      END IF
      SELECT CASE SharedInt26%(CurShip.HullId)
      CASE 3, 4, 5, 6
        CurShip.Mission = 4
      CASE ELSE
        CurShip.Mission = 1
      END SELECT
      CurShip.FriendlyCode = CHR$(RND * 26 + 64) + CHR$(RND * 26 + 64) + CHR$(RND * 26 + 64)
      PUT #FileNum%, RecPos&, CurShip
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  FOR Idx2% = 1 TO 500
    SELECT CASE SharedInt23%(Idx2%)
    CASE 5, 7
      TmpVal% = TmpVal% + 1
    CASE 6
      TmpVal2% = TmpVal2% + 1
    END SELECT
  NEXT Idx2%
  BufB%(1) = TmpVal% \ 30 + 10
  BufB%(2) = TmpVal% \ 30 + 1
  BufB%(3) = TmpVal% \ 3
  BufB%(4) = TmpVal% \ 5 + 1
  BufB%(5) = 1
  BufB%(6) = 1
  BufB%(7) = 1
  TmpVal3% = 4
  FOR Idx& = 7 TO 4& STEP -1&
    IF BufB%(Idx&) > ArrA%(Idx&) THEN
      TmpVal3% = Idx&
    END IF
  NEXT Idx&
  IF BufB%(3) > ArrA%(3) THEN
    TmpVal3% = 3
  END IF
  IF BufB%(2) > ArrA%(2) THEN
    TmpVal3% = 2
  END IF
  IF BufB%(1) > ArrA%(1) THEN
    TmpVal3% = 1
  END IF
  IF ArrA%(2) < 1 AND ArrA%(1) > 6 THEN
    TmpVal3% = 2
  END IF
  IF ArrA%(5) < 1 THEN
    IF TmpVal% > 20 AND ArrA%(3) > 3 AND ArrA%(4) > 2 THEN
      TmpVal3% = 5
    END IF
  END IF
  IF ArrA%(6) < 1 THEN
    IF TmpVal% > 20 AND ArrA%(3) > 3 AND ArrA%(4) > 2 THEN
      TmpVal3% = 6
    END IF
  END IF
  TmpVal4% = 0
  IF TmpVal3% > 0 THEN
    FOR Idx& = 1 TO 20&
      IF SharedInt25%(Idx&, CurShipId%) = TmpVal3% THEN
        TmpVal4% = TmpVal4% + 1
      END IF
    NEXT Idx&
    IF TmpVal4% > 0 THEN
      TmpVal5% = INT(CDBL(TmpVal4% * RND + .5))
      IF TmpVal5% > TmpVal4% THEN
        TmpVal5% = TmpVal4%
      END IF
      IF TmpVal5% < 1 THEN
        TmpVal5% = 1
      END IF
      TmpVal4% = 0
      TmpVal6% = 0
      FOR Idx& = 1 TO 20&
        IF SharedInt25%(Idx&, CurShipId%) = TmpVal3% THEN
          TmpVal4% = TmpVal4% + 1
        END IF
        IF TmpVal4% = TmpVal5% THEN
          TmpVal4% = 999
          TmpVal6% = Idx&
          IF SharedInt%(TmpVal6%, CurShipId%) = 0 THEN
            PRINT "BAD HULL DATA ERROR!"
            END 1
          END IF
        END IF
      NEXT Idx&
      IF TmpVal6% > 0 THEN
        PRINT "Trying to build a ship class "; TmpVal3%
        FOR Idx& = 1 TO 500&
          IF SharedInt10%(Idx&) = CurShipId% AND SharedInt9%(Idx&) = CurShipId% THEN
            TurnNum% = Idx&
            LoadBaseRec
            IF CurBase.EngineTech >= 6 THEN
              CurPlanetId% = Idx&
              LoadPlanetRec
              LoadHullSpec SharedInt%(TmpVal6%, CurShipId%)
              IF CurHull.CostCredits < CurPlanet.Credits AND CurHull.CostMoly < CurPlanet.SurfMoly AND CurHull.CostTrit < CurPlanet.SurfTrit AND CurHull.CostDur < CurPlanet.SurfDur AND CurHull.TechLevel <= CurBase.HullTech THEN
                AssembleStarbaseShip TmpVal6%
              END IF
              SavePlanetRec
            END IF
            SaveBaseRec
          END IF
        NEXT Idx&
      END IF
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' LogBadShipType - Log error when an undefined AI ship role is requested
' -----------------------------------------------------------------------------
SUB LogBadShipType
  FOR Idx% = 1 TO 11
    FOR Idx2% = 1 TO 20
      TmpVal% = SharedInt25%(Idx2%, Idx%)
      Idx3% = SharedInt%(Idx2%, Idx%)
      SharedInt26%(Idx3%) = TmpVal%
    NEXT Idx2%
  NEXT Idx%
  FOR Idx3% = 1 TO 105
    IF SharedInt26%(Idx3%) = 0 THEN
      PRINT "ERROR! : Ship Type"; Idx3%; " is undefined!"
    END IF
  NEXT Idx3%
END SUB

' -----------------------------------------------------------------------------
' AssembleStarbaseShip - Assemble a completed ship from starbase storage parts
' -----------------------------------------------------------------------------
SUB AssembleStarbaseShip (Arg%)
  FOR Idx% = 1 TO 10
    IF Idx% < 9 THEN
      IF CurBase.EngineStock(Idx%) >= CurHull.MaxEngines THEN
        TmpVal% = Idx%
      END IF
    ELSE
      IF CurBase.EngineStock(9) >= CurHull.MaxEngines THEN
        TmpVal% = 9
      END IF
    END IF
    IF CurBase.TubeStock(Idx%) >= CurHull.MaxTorps THEN
      TmpVal2% = Idx%
    END IF
    IF CurBase.BeamStock(Idx%) >= CurHull.MaxBeams THEN
      TmpVal3% = Idx%
    END IF
  NEXT Idx%
  IF TmpVal% < 6 THEN
    PRINT "I don't want low tech engines. . ."
    EXIT SUB
  END IF
  IF TmpVal% = 0 OR TmpVal2% = 0 OR TmpVal3% = 0 THEN
    PRINT "I don't have all the parts to build a ship. . ."
    EXIT SUB
  END IF
  TmpVal4% = 0
  FOR Idx% = 450 TO 1 STEP -1
    IF SharedInt4%(Idx%) = 0 THEN
      TmpVal4% = Idx%
    END IF
  NEXT Idx%
  IF TmpVal4% = 0 THEN
    PRINT "All ship slots are full. . . "
    EXIT SUB
  END IF
  SharedInt4%(TmpVal4%) = CurShipId%
  CurShip.ShipId = TmpVal4%
  CurShip.Owner = CurShipId%
  CurShip.FriendlyCode = CHR$(RND * 50 + 64) + CHR$(RND * 50 + 64) + CHR$(RND * 50 + 64)
  CurShip.Warp = 0
  CurShip.WaypointDx = 0
  CurShip.WaypointDy = 0
  CurShip.PosX = SharedInt7%(CurPlanetId%)
  CurShip.PosY = SharedInt8%(CurPlanetId%)
  SharedInt2%(TmpVal4%) = CurShip.PosX
  SharedInt3%(TmpVal4%) = CurShip.PosY
  CurShip.EngineId = TmpVal%
  CurShip.HullId = SharedInt%(Arg%, CurShipId%)
  CurShip.BeamType = TmpVal3%
  CurShip.BeamCount = CurHull.MaxBeams
  IF CurHull.MaxBeams = 0 THEN
    CurShip.BeamType = 0
  END IF
  CurShip.Bays = CurHull.MaxBays
  CurShip.TorpType = TmpVal2%
  CurShip.Ammo = 0
  CurShip.TorpCount = CurHull.MaxTorps
  IF CurHull.MaxTorps = 0 THEN
    CurShip.TorpType = 0
  END IF
  CurShip.Mission = 1
  CurShip.PrimaryEnemy = 0
  CurShip.TowTarget = 0
  CurShip.Damage = 0
  CurShip.Crew = CurHull.MaxCrew
  CurShip.Colonists = 0
  CurShip.ShipName = PickAiShipName$
  CurShip.Neutronium = 0
  TmpVal5% = CurHull.MaxFuel
  IF CurHull.MaxFuel < CurPlanet.SurfNeut THEN
    CurShip.Neutronium = TmpVal5%
    CurPlanet.SurfNeut = CurPlanet.SurfNeut - TmpVal5%
  ELSE
    CurShip.Neutronium = 50
  END IF
  CurShip.Tritanium = 0
  CurShip.Duranium = 0
  CurShip.Molybdenum = 0
  CurShip.Supplies = 0
  CurShip.UnloadNeut = 0
  CurShip.UnloadTrit = 0
  CurShip.UnloadDur = 0
  CurShip.UnloadMoly = 0
  CurShip.UnloadClans = 0
  CurShip.UnloadSupp = 0
  CurShip.UnloadTarget = 0
  CurShip.TransferNeut = 0
  CurShip.TransferTrit = 0
  CurShip.TransferDur = 0
  CurShip.TransferMoly = 0
  CurShip.TransferClans = 0
  CurShip.TransferSupp = 0
  CurShip.TransferTarget = 0
  CurShip.InterceptTarget = 0
  CurShip.Credits = 0
  CurBase.EngineStock(TmpVal%) = CurBase.EngineStock(TmpVal%) - CurHull.MaxEngines
  CurBase.BeamStock(TmpVal3%) = CurBase.BeamStock(TmpVal3%) - CurHull.MaxBeams
  CurBase.TubeStock(TmpVal2%) = CurBase.TubeStock(TmpVal2%) - CurHull.MaxTorps
  PRINT "NOW Building a Ship"
  IF CurShip.HullId = 0 THEN
    PRINT "FATAL DATA ERROR !"
    SLEEP 10&
    END
  END IF
  CurBaseId% = TmpVal4%
  SaveShipRec
END SUB

' -----------------------------------------------------------------------------
' PickAiShipName$ - Return a ship name from the built-in AI fleet roster
' -----------------------------------------------------------------------------
FUNCTION PickAiShipName$
  TmpVal% = INT(CDBL(RND * 65))
  IF TmpVal% < 1 THEN
    TmpVal% = 1
  END IF
  IF TmpVal% > 65 THEN
    TmpVal% = 65
  END IF
  SELECT CASE TmpVal%
  CASE 1
    TmpStr$ = "USS Bounty"
  CASE 2
    TmpStr$ = "USS Bovanova"
  CASE 3
    TmpStr$ = "Red October"
  CASE 4
    TmpStr$ = "Eat Flaming Death"
  CASE 5
    TmpStr$ = "Rust Bucket"
  CASE 6
    TmpStr$ = "Tax Man"
  CASE 7
    TmpStr$ = "Space Seed"
  CASE 8
    TmpStr$ = "USS Enterprise"
  CASE 9
    TmpStr$ = "Termy"
  CASE 10
    TmpStr$ = "Death From Above"
  CASE 11
    TmpStr$ = "The Searcher"
  CASE 12
    TmpStr$ = "USS Sean Penn"
  CASE 13
    TmpStr$ = "USS Gates"
  CASE 14
    TmpStr$ = "Raptor"
  CASE 15
    TmpStr$ = "Heart of Topring"
  CASE 16
    TmpStr$ = "Topaw"
  CASE 17
    TmpStr$ = "USS Stargazer"
  CASE 18
    TmpStr$ = "USS Clinton"
  CASE 19
    TmpStr$ = "USS Kennedy"
  CASE 20
    TmpStr$ = "USS Regan"
  CASE 21
    TmpStr$ = "USS Kaden"
  CASE 22
    TmpStr$ = "USS Kaiser"
  CASE 23
    TmpStr$ = "USS Kammere"
  CASE 24
    TmpStr$ = "USS Kang"
  CASE 25
    TmpStr$ = "USS Kashi"
  CASE 26
    TmpStr$ = "USS Keller"
  CASE 27
    TmpStr$ = "USS Kelly"
  CASE 28
    TmpStr$ = "Portland"
  CASE 29
    TmpStr$ = "USS Hood"
  CASE 30
    TmpStr$ = "Casnovia"
  CASE 31
    TmpStr$ = "USS Tucson"
  CASE 32
    TmpStr$ = "USS Daytona"
  CASE 33
    TmpStr$ = "USS Hamilton"
  CASE 34
    TmpStr$ = "USS Providence"
  CASE 35
    TmpStr$ = "Atlanta"
  CASE 36
    TmpStr$ = "Tacoma"
  CASE 37
    TmpStr$ = "Phoenix Sun"
  CASE 38
    TmpStr$ = "USS Spokane"
  CASE 39
    TmpStr$ = "York"
  CASE 40
    TmpStr$ = "Seabrook"
  CASE 41
    TmpStr$ = "USS Redmond"
  CASE 42
    TmpStr$ = "USS Bellevue"
  CASE 43
    TmpStr$ = "The Knoxville"
  CASE 44
    TmpStr$ = "HMCS Kamloops"
  CASE 45
    TmpStr$ = "USS Orem"
  CASE 46
    TmpStr$ = "USS Aptos"
  CASE 47
    TmpStr$ = "Dave"
  CASE 48
    TmpStr$ = "Durham"
  CASE 49
    TmpStr$ = "Sierra"
  CASE 50
    TmpStr$ = "USS Reston"
  CASE 51
    TmpStr$ = "California"
  CASE 52
    TmpStr$ = "USS Forestfire"
  CASE 53
    TmpStr$ = "USS Independence"
  CASE 54
    TmpStr$ = "Monkey Business"
  CASE 55
    TmpStr$ = "USS Minow"
  CASE 56
    TmpStr$ = "Larry Bud Melman"
  CASE 57
    TmpStr$ = "USS Dave"
  CASE 58
    TmpStr$ = "USS Wallace"
  CASE 59
    TmpStr$ = "USS Billery"
  CASE 60
    TmpStr$ = "USS Joyceland"
  CASE 61
    TmpStr$ = "Lizard Face"
  CASE 62
    TmpStr$ = "USS Algore"
  CASE 63
    TmpStr$ = "USS Ackman"
  CASE 64
    TmpStr$ = "USS Emmit Smith"
  CASE 65
    TmpStr$ = "USS Rush"
  END SELECT
  PickAiShipName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' UpgradeStarbases - Upgrade tech levels, defenses, and fighters at AI starbases
' -----------------------------------------------------------------------------
SUB UpgradeStarbases
  PRINT "Working on starbases"
  FOR Idx% = 1 TO 500
    IF SharedInt4%(Idx%) = CurShipId% THEN
      TmpVal% = TmpVal% + 1
    END IF
    IF SharedInt9%(Idx%) = CurShipId% THEN
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  FOR Idx2% = 1 TO 500
    IF SharedInt10%(Idx2%) = CurShipId% THEN
      TurnNum% = Idx2%
      CurPlanetId% = TurnNum%
      LoadBaseRec
      LoadPlanetRec
      IF CurBase.EngineTech < 10 THEN
        PRINT "Improving Engine Tech Level"
        IF SharedInt27% = 0 THEN
          DO WHILE CurPlanet.Credits > 1000& AND CurBase.EngineTech < 10
            CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.EngineTech
            CurBase.EngineTech = CurBase.EngineTech + 1
          LOOP
        ELSE
          DO WHILE CurPlanet.Credits > 1000& AND CurBase.EngineTech < 6
            CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.EngineTech
            CurBase.EngineTech = CurBase.EngineTech + 1
          LOOP
        END IF
      END IF
      IF SharedInt27% = 0 THEN
        IF CurBase.HullTech < 10 AND TmpVal2% > 20 OR CurBase.HullTech < 6 THEN
          IF 200 * CurBase.HullTech < CurPlanet.Credits THEN
            PRINT "Improving Hull Tech Level"
            CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.HullTech
            CurBase.HullTech = CurBase.HullTech + 1
          END IF
        END IF
      ELSEIF CurBase.HullTech < 6 THEN
        IF 200 * CurBase.HullTech < CurPlanet.Credits THEN
          PRINT "Improving Hull Tech Level"
          CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.HullTech
          CurBase.HullTech = CurBase.HullTech + 1
        END IF
      END IF
      IF SharedInt27% = 0 THEN
        IF CurBase.TorpTech < 10 AND TmpVal% > 10 OR CurBase.TorpTech < 3 THEN
          IF 500 * CurBase.TorpTech < CurPlanet.Credits THEN
            PRINT "Improving Torp Tech Level"
            CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.TorpTech
            CurBase.TorpTech = CurBase.TorpTech + 1
          END IF
        END IF
      ELSEIF CurBase.TorpTech < 6 AND TmpVal% > 10 OR CurBase.TorpTech < 3 THEN
        IF 500 * CurBase.TorpTech < CurPlanet.Credits THEN
          PRINT "Improving Torp Tech Level"
          CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.TorpTech
          CurBase.TorpTech = CurBase.TorpTech + 1
        END IF
      END IF
      IF SharedInt27% = 1 THEN
        IF CurBase.BeamTech < 10 AND TmpVal% > 10 OR CurBase.BeamTech < 4 THEN
          IF 500 * CurBase.BeamTech < CurPlanet.Credits THEN
            PRINT "Improving Beam Weapon Tech Level"
            CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.BeamTech
            CurBase.BeamTech = CurBase.BeamTech + 1
          END IF
        END IF
      ELSEIF CurBase.BeamTech < 6 AND TmpVal% > 10 OR CurBase.BeamTech < 4 THEN
        IF 500 * CurBase.BeamTech < CurPlanet.Credits THEN
          PRINT "Improving Beam Weapon Tech Level"
          CurPlanet.Credits = CurPlanet.Credits - 100 * CurBase.BeamTech
          CurBase.BeamTech = CurBase.BeamTech + 1
        END IF
      END IF
      IF CurShipId% = 9 OR CurShipId% = 10 OR CurShipId% = 11 THEN
        PRINT "Building fighters in space"
        DO WHILE CurPlanet.SurfTrit > 3& AND CurPlanet.SurfMoly > 2& AND CurBase.Fighters < 60 AND CurPlanet.Supplies > 5&
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - 3&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - 2&
          CurBase.Fighters = CurBase.Fighters + 1
          CurPlanet.Supplies = CurPlanet.Supplies - 5&
        LOOP
      ELSEIF CurPlanet.Credits > 20000& THEN
        PRINT "Building 100mc fighters"
        DO WHILE CurPlanet.Credits > 20000& AND CurPlanet.SurfTrit > 3& AND CurPlanet.SurfMoly > 2& AND CurBase.Fighters < 60
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - 3&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - 2&
          CurBase.Fighters = CurBase.Fighters + 1
          CurPlanet.Credits = CurPlanet.Credits - 100&
        LOOP
      END IF
      IF CurBase.EngineTech >= 6 THEN
        PRINT "Building Engines"
        TmpVal3% = CurBase.EngineTech
        IF TmpVal3% > 9 THEN
          TmpVal3% = 9
        END IF
        Idx% = TmpVal3%
        IF CurBase.EngineStock(Idx%) < 4 THEN
          LoadEngineSpec Idx%
          DO WHILE CurBase.EngineStock(Idx%) < 4 AND CurEngine.CostCredits < CurPlanet.Credits AND CurEngine.CostMoly < CurPlanet.SurfMoly AND CurEngine.CostDur < CurPlanet.SurfDur AND CurEngine.CostTrit < CurPlanet.SurfTrit
            CurPlanet.Credits = CurPlanet.Credits - CurEngine.CostCredits
            CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurEngine.CostMoly
            CurPlanet.SurfDur = CurPlanet.SurfDur - CurEngine.CostDur
            CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurEngine.CostTrit
            CurBase.EngineStock(Idx%) = CurBase.EngineStock(Idx%) + 1
          LOOP
        END IF
        IF CurBase.EngineStock(Idx%) < 10 AND CurPlanet.Credits > 500& AND CurPlanet.SurfMoly > 200& THEN
          LoadEngineSpec Idx%
          DO WHILE CurBase.EngineStock(Idx%) < 10 AND CurEngine.CostCredits < CurPlanet.Credits AND CurEngine.CostMoly < CurPlanet.SurfMoly AND CurEngine.CostDur < CurPlanet.SurfDur AND CurEngine.CostTrit < CurPlanet.SurfTrit
            CurPlanet.Credits = CurPlanet.Credits - CurEngine.CostCredits
            CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurEngine.CostMoly
            CurPlanet.SurfDur = CurPlanet.SurfDur - CurEngine.CostDur
            CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurEngine.CostTrit
            CurBase.EngineStock(Idx%) = CurBase.EngineStock(Idx%) + 1
          LOOP
        END IF
      END IF
      PRINT "Building Weapon systems"
      IF TmpVal2% > 10 AND TmpVal% > 10 THEN
        FOR Idx% = 1 TO CurBase.BeamTech
          IF CurBase.BeamStock(Idx%) < 10 THEN
            LoadBeamSpec Idx%
            DO WHILE CurBase.BeamStock(Idx%) < 10 AND CurBeam.CostCredits < CurPlanet.Credits AND CurBeam.CostDur < CurPlanet.SurfDur AND CurBeam.CostTrit < CurPlanet.SurfTrit AND CurBeam.CostMoly < CurPlanet.SurfMoly
              CurPlanet.Credits = CurPlanet.Credits - CurBeam.CostCredits
              CurPlanet.SurfDur = CurPlanet.SurfDur - CurBeam.CostDur
              CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurBeam.CostTrit
              CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurBeam.CostMoly
              CurBase.BeamStock(Idx%) = CurBase.BeamStock(Idx%) + 1
            LOOP
          END IF
        NEXT Idx%
      END IF
      IF CurBase.BeamTech >= 3 THEN
        Idx% = 3
        IF CurBase.BeamStock(Idx%) < 10 THEN
          LoadBeamSpec Idx%
          DO WHILE CurBase.BeamStock(Idx%) < 10 AND CurBeam.CostCredits < CurPlanet.Credits AND CurBeam.CostDur < CurPlanet.SurfDur AND CurBeam.CostTrit < CurPlanet.SurfTrit AND CurBeam.CostMoly < CurPlanet.SurfMoly
            CurPlanet.Credits = CurPlanet.Credits - CurBeam.CostCredits
            CurPlanet.SurfDur = CurPlanet.SurfDur - CurBeam.CostDur
            CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurBeam.CostTrit
            CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurBeam.CostMoly
            CurBase.BeamStock(Idx%) = CurBase.BeamStock(Idx%) + 1
          LOOP
        END IF
      END IF
      PRINT "Building torpedo systems"
      IF TmpVal% > 10 AND TmpVal2% > 20 THEN
        FOR Idx% = 1 TO CurBase.TorpTech
          IF CurBase.TubeStock(Idx%) < 10 THEN
            LoadTorpSpec Idx%
            DO WHILE CurBase.TubeStock(Idx%) < 10 AND CurTorp.TubeCost < CurPlanet.Credits AND CurTorp.CostMoly < CurPlanet.SurfMoly AND CurTorp.CostDur < CurPlanet.SurfDur AND CurTorp.CostTrit < CurPlanet.SurfTrit
              CurPlanet.Credits = CurPlanet.Credits - CurTorp.TubeCost
              CurPlanet.SurfDur = CurPlanet.SurfDur - CurTorp.CostDur
              CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurTorp.CostTrit
              CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurTorp.CostMoly
              CurBase.TubeStock(Idx%) = CurBase.TubeStock(Idx%) + 1
            LOOP
          END IF
        NEXT Idx%
      END IF
      IF CurBase.TorpTech >= 3 THEN
        Idx% = 3
        IF CurBase.TubeStock(Idx%) < 10 THEN
          LoadTorpSpec Idx%
          DO WHILE CurBase.TubeStock(Idx%) < 10 AND CurTorp.TubeCost < CurPlanet.Credits AND CurTorp.CostMoly < CurPlanet.SurfMoly AND CurTorp.CostDur < CurPlanet.SurfDur AND CurTorp.CostTrit < CurPlanet.SurfTrit
            CurPlanet.Credits = CurPlanet.Credits - CurTorp.TubeCost
            CurPlanet.SurfDur = CurPlanet.SurfDur - CurTorp.CostDur
            CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurTorp.CostTrit
            CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurTorp.CostMoly
            CurBase.TubeStock(Idx%) = CurBase.TubeStock(Idx%) + 1
          LOOP
        END IF
      END IF
      DO WHILE CurBase.Defense < 200 AND CurPlanet.Credits > 2000&
        CurBase.Defense = CurBase.Defense + 1
        CurPlanet.Credits = CurPlanet.Credits - 10&
      LOOP
      CurBase.BaseMission = 6
      SaveBaseRec
      SavePlanetRec
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' BuildNewStarbase - Construct a new starbase on a qualifying AI planet
' -----------------------------------------------------------------------------
SUB BuildNewStarbase
  FOR Idx% = 1 TO 500
    IF SharedInt9%(Idx%) = CurShipId% AND SharedInt23%(Idx%) = 7 AND SharedInt10%(Idx%) <> CurShipId% THEN
      CurPlanetId% = Idx%
      LoadPlanetRec
      IF CurPlanet.Credits >= 900& AND CurPlanet.SurfTrit >= 402& AND CurPlanet.SurfDur >= 120& AND CurPlanet.SurfMoly >= 340& THEN
        PRINT "Building starbase!"
        CurPlanet.Credits = CurPlanet.Credits - 900&
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - 402&
        CurPlanet.SurfDur = CurPlanet.SurfDur - 120&
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - 340&
        SharedInt10%(CurPlanetId%) = CurShipId%
        CurBase.BaseId = CurPlanetId%
        CurBase.Owner = CurShipId%
        CurBase.Defense = 0
        CurBase.Damage = 0
        CurBase.EngineTech = 1
        CurBase.HullTech = 1
        CurBase.BeamTech = 1
        CurBase.TorpTech = 1
        SELECT CASE CurPlanet.NativeRace
        CASE 1
          CurBase.HullTech = 10
        CASE 7
          CurBase.BeamTech = 10
        CASE 8
          CurBase.EngineTech = 10
        CASE 9
          CurBase.TorpTech = 10
        END SELECT
        FOR Idx2% = 1 TO 9
          CurBase.EngineStock(Idx2%) = 0
        NEXT Idx2%
        FOR Idx2% = 1 TO 20
          CurBase.HullStock(Idx2%) = 0
        NEXT Idx2%
        FOR Idx2% = 1 TO 10
          CurBase.BeamStock(Idx2%) = 0
          CurBase.TubeStock(Idx2%) = 0
          CurBase.TorpStock(Idx2%) = 0
        NEXT Idx2%
        CurBase.Fighters = 0
        CurBase.BaseMission = 1
        CurBase.BuildHull = 0
        CurBase.BuildEngine = 0
        CurBase.BuildBeamType = 0
        CurBase.BuildBeamCount = 0
        CurBase.BuildTorpType = 0
        CurBase.BuildTorpCount = 0
        CurBase.BuildUnused = 0
        TurnNum% = CurPlanetId%
        SaveBaseRec
        SavePlanetRec
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' RunAlchemyShips - Configure alchemy ships to refine supplies into minerals
' -----------------------------------------------------------------------------
SUB RunAlchemyShips
  DIM Idx&, Idx2&, RecPos&, RecPos2&
  PRINT "Checking for Alchemy ships"
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF CurShip.HullId = 104 THEN
        TmpVal% = 1
      END IF
      IF CurShip.HullId = 105 THEN
        TmpVal2% = 1
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  IF TmpVal% = 1 OR TmpVal2% = 1 THEN
    RecPos2& = 85&
    FileNum2% = FREEFILE
    OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum2%
    FOR Idx2& = 1 TO 500&
      IF SharedInt9%(Idx2&) = CurShipId% THEN
        RecPos& = (Idx2& - 1&) * RecPos2& + 3&
        GET #FileNum2%, RecPos&, CurPlanet
        IF CurPlanet.Owner = CurShipId% THEN
          IF TmpVal% = 1 AND CurPlanet.SurfNeut < 200& AND (CurPlanet.SurfDur > 200& OR CurPlanet.SurfTrit > 200& OR CurPlanet.SurfMoly > 200&) AND CurPlanet.Supplies > 200& THEN
            CurPlanet.Supplies = CurPlanet.Supplies - 100&
            CurPlanet.SurfNeut = CurPlanet.SurfNeut + 100&
            IF CurPlanet.SurfDur > 200& THEN
              CurPlanet.SurfDur = CurPlanet.SurfDur - 100&
            ELSE
              IF CurPlanet.SurfTrit > 200& THEN
                CurPlanet.SurfTrit = CurPlanet.SurfTrit - 100&
              ELSE
                IF CurPlanet.SurfMoly <= 200& THEN GOTO LocLbl
                CurPlanet.SurfMoly = CurPlanet.SurfMoly - 100&
              END IF
            END IF
          END IF
LocLbl:
          IF TmpVal2% = 1 THEN
            IF CurPlanet.Supplies > 200& THEN
              CurPlanet.Supplies = CurPlanet.Supplies - 90&
              CurPlanet.SurfMoly = CurPlanet.SurfMoly + 10&
              CurPlanet.SurfDur = CurPlanet.SurfDur + 10&
              CurPlanet.SurfTrit = CurPlanet.SurfTrit + 10&
            END IF
          END IF
        END IF
        PUT #FileNum2%, RecPos&, CurPlanet
      END IF
    NEXT Idx2&
    CLOSE #FileNum2%
  END IF
END SUB

' -----------------------------------------------------------------------------
' SetExplorerWaypoints - Assign waypoints and colonization missions to explorer ships
' -----------------------------------------------------------------------------
SUB SetExplorerWaypoints
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&, Idx2&
  DIM ArrA%(6)
  DIM ArrA2&(6)
  FOR Idx& = 1 TO 6&
    ArrA%(Idx&) = 1
    ArrA2&(Idx&) = 50000
  NEXT Idx&
  PRINT "Setting EX Way Points"
  DIM RecPos3&, RecPos4&, RecPos5&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  RecPos2& = 107&
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      LoadHullSpec CurShip.HullId
      IF SharedInt26%(CurShip.HullId) = 1 THEN
        IF CurShip.Neutronium < 50 THEN
          FindNearestFuelPlanet
        END IF
        IF AiRand100% >= 10 AND CurShip.Colonists < 10 THEN
          CurShip.Colonists = 10
        END IF
        IF CurShip.TorpCount > 0 AND AiRand100% >= 10 AND CurShip.Ammo < 10 THEN
          CurShip.Ammo = 10
        END IF
        FOR Idx2& = 1 TO 500&
          IF SharedInt7%(Idx2&) = CurShip.PosX AND SharedInt8%(Idx2&) = CurShip.PosY THEN
            CurPlanetId% = Idx2&
            LoadPlanetRec
            IF CurShip.Neutronium < 50 AND SharedInt9%(Idx2&) = 0 THEN
              LoadHullSpec CurShip.HullId
              RecPos5& = CurHull.MaxFuel - CurShip.Neutronium
              IF CurPlanet.SurfNeut < RecPos5& THEN
                RecPos5& = CurPlanet.SurfNeut
              END IF
              CurShip.Neutronium = CurShip.Neutronium + RecPos5&
              CurPlanet.SurfNeut = CurPlanet.SurfNeut - RecPos5&
            END IF
            IF SharedInt9%(Idx2&) = 0 THEN
              CurPlanet.Owner = CurShipId%
              CurPlanet.ColClans = 15&
              CurPlanet.Supplies = CurPlanet.Supplies + 10&
              CurPlanet.Credits = CurPlanet.Credits + 30&
              SharedInt9%(Idx2&) = CurShipId%
              SharedInt23%(Idx2&) = 3
            ELSEIF SharedInt9%(Idx2&) <> CurShipId% THEN
              SharedInt23%(Idx2&) = 9
            END IF
            EvalPlanetThreat TmpVal%
            SharedInt22%(Idx2&) = TmpVal%
            SavePlanetRec
          END IF
        NEXT Idx2&
        TmpVal2% = 0
        FOR Idx2& = 1 TO 6&
          ArrA%(Idx2&) = 0
          ArrA2&(Idx2&) = 30000&
        NEXT Idx2&
        FOR Idx2& = 1 TO 500&
          IF SharedInt23%(Idx2&) = 0 THEN
            RecPos3& = SharedInt7%(Idx2&) - CurShip.PosX
            RecPos4& = SharedInt8%(Idx2&) - CurShip.PosY
            RecPos5& = SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
            IF ArrA2&(5) > RecPos5& THEN
              TmpVal2% = TmpVal2% + 1
              ArrA2&(6) = RecPos5&
              ArrA%(6) = Idx2&
              FOR Idx3% = 5 TO 1 STEP -1
                IF ArrA2&(Idx3% + 1) < ArrA2&(Idx3%) THEN
                  SWAP ArrA2&(Idx3% + 1), ArrA2&(Idx3%)
                  SWAP ArrA%(Idx3% + 1), ArrA%(Idx3%)
                END IF
              NEXT Idx3%
            END IF
          END IF
        NEXT Idx2&
        IF TmpVal2% >= 5 THEN
          TmpVal3% = RND * 5
          IF RND < .8 THEN
            TmpVal3% = 1
          END IF
          IF TmpVal3% < 1 THEN
            TmpVal3% = 1
          END IF
          IF TmpVal3% > 5 THEN
            TmpVal3% = 5
          END IF
          RecPos3& = SharedInt7%(ArrA%(TmpVal3%)) - CurShip.PosX
          RecPos4& = SharedInt8%(ArrA%(TmpVal3%)) - CurShip.PosY
          DO WHILE ABS(RecPos3&) > 160& OR ABS(RecPos4&) > 160&
            RecPos3& = RecPos3& * .800000011920929#
            RecPos4& = RecPos4& * .800000011920929#
          LOOP
          CurShip.WaypointDx = RecPos3&
          CurShip.WaypointDy = RecPos4&
        END IF
        IF CurShip.BeamCount > 0 THEN
          CurShip.Mission = 4
        END IF
        CurShip.Warp = CurShip.EngineId
        PUT #FileNum%, RecPos&, CurShip
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' FindNearestFuelPlanet - Locate nearest friendly planet with neutronium fuel
' -----------------------------------------------------------------------------
SUB FindNearestFuelPlanet
  DIM RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&
  TmpVal% = CurShip.PosX
  TmpVal2% = CurShip.PosY
  TmpVal3% = 0
  FOR Idx2% = 1 TO 500
    IF SharedInt4%(Idx2%) <> CurShipId% AND SharedInt4%(Idx2%) > 0 AND ABS(TmpVal% - SharedInt2%(Idx2%)) < 80 THEN
      IF ABS(TmpVal2% - SharedInt3%(Idx2%)) < 80 THEN
        TmpVal3% = 1
      END IF
    END IF
  NEXT Idx2%
  FOR Idx2% = 1 TO 500
    IF SharedInt9%(Idx2%) <> CurShipId% AND SharedInt9%(Idx2%) > 0 AND ABS(TmpVal% - SharedInt7%(Idx2%)) < 20 THEN
      IF ABS(TmpVal2% - SharedInt8%(Idx2%)) < 20 THEN
        TmpVal3% = 1
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal3% = 0 THEN
    LoadHullSpec CurShip.HullId
    TmpVal4% = CurHull.MaxFuel - CurShip.Neutronium
    TmpVal4% = TmpVal4% * .7
    RecPos2& = 85&
    RecPos3& = 0&
    FileNum% = FREEFILE
    OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
    FOR Idx& = 1 TO 500&
      IF SharedInt9%(Idx&) = CurShipId% THEN
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        GET #FileNum%, RecPos&, CurPlanet
        IF RecPos3& < CurPlanet.SurfNeut THEN
          RecPos3& = CurPlanet.SurfNeut
          RecPos4& = Idx&
        END IF
      END IF
    NEXT Idx&
    IF TmpVal4% > RecPos3& THEN
      TmpVal4% = RecPos3&
    END IF
    IF RecPos4& > 0& THEN
      RecPos& = (RecPos4& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurPlanet
      CurPlanet.SurfNeut = CurPlanet.SurfNeut - TmpVal4%
      CurShip.Neutronium = CurShip.Neutronium + TmpVal4%
      PUT #FileNum%, RecPos&, CurPlanet
    END IF
    CLOSE #FileNum%
  END IF
END SUB

' -----------------------------------------------------------------------------
' EvalPlanetThreat - Evaluate nearby enemy ship presence around a planet
' -----------------------------------------------------------------------------
SUB EvalPlanetThreat (Arg%)
  Arg% = 0
  IF CurPlanet.SurfNeut > 500& THEN
    Arg% = Arg% + 100
  END IF
  IF CurPlanet.SurfMoly > 500& THEN
    Arg% = Arg% + 200
  END IF
  IF CurPlanet.SurfDur > 500& THEN
    Arg% = Arg% + 100
  END IF
  IF CurPlanet.SurfTrit > 500& THEN
    Arg% = Arg% + 130
  END IF
  IF CurPlanet.CoreNeut > 1000& THEN
    Arg% = Arg% + 200
  END IF
  IF CurPlanet.CoreMoly > 1000& THEN
    Arg% = Arg% + 400
  END IF
  IF CurPlanet.CoreTrit > 1000& THEN
    Arg% = Arg% + 200
  END IF
  IF CurPlanet.CoreDur > 1000& THEN
    Arg% = Arg% + 200
  END IF
  IF CurPlanet.Credits > 2000& THEN
    Arg% = Arg% + 400
  END IF
  IF CurPlanet.Credits > 500& THEN
    Arg% = Arg% + 50
  END IF
  IF CurPlanet.Supplies > 100& THEN
    Arg% = Arg% + 80
  END IF
  IF CurPlanet.Temp > 30 AND CurPlanet.Temp < 70 THEN
    Arg% = Arg% + 50
  END IF
  IF CurPlanet.NativeClans > 500& THEN
    SELECT CASE CurPlanet.NativeRace
    CASE 1
      Arg% = Arg% + 10
    CASE 2
      Arg% = Arg% + 1000
    CASE 3
      Arg% = Arg% + 30
    CASE 4
      Arg% = Arg% + 300
    CASE 5
      Arg% = Arg% - 200
    CASE 6
      Arg% = Arg% + 400
    CASE 7
      Arg% = Arg% + 30
    CASE 9
      Arg% = Arg% + 60
    END SELECT
    IF CurPlanet.NativeRace <> 5 THEN
      Arg% = Arg% + 10 * CurPlanet.NativeGov
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' SetFreighterWaypoints - Assign cargo and colonist transport routes to freighters
' -----------------------------------------------------------------------------
SUB SetFreighterWaypoints
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&, RecPos3&, RecPos4&, RecPos5&, RecPos6&
  DIM ArrA%(6)
  DIM ArrA2&(6)
  FOR Idx& = 1 TO 6&
    ArrA%(Idx&) = 1
    ArrA2&(Idx&) = 50000
  NEXT Idx&
  PRINT "Setting Eggs Way Points"
  DIM RecPos7&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF SharedInt26%(CurShip.HullId) = 2 THEN
        IF CurShip.Neutronium < 50 THEN
          FindNearestFuelPlanet
        END IF
        IF CurShip.Colonists < 100 THEN
          RecPos3& = 30000&
          RecPos7& = 30000&
          TmpVal% = 0
          TmpVal2% = 0
          FileNum2% = FREEFILE
          OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum2%
          RecPos2& = 85&
          FOR Idx2% = 1 TO 500
            IF SharedInt9%(Idx2%) = CurShipId% THEN
              RecPos& = (Idx2% - 1) * RecPos2& + 3&
              GET #FileNum2%, RecPos&, CurPlanet
              IF CurPlanet.ColClans > 1000& THEN
                RecPos4& = SharedInt7%(Idx2%) - CurShip.PosX
                RecPos5& = SharedInt8%(Idx2%) - CurShip.PosY
                RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#)
                IF RecPos6& < RecPos3& THEN
                  RecPos3& = RecPos6&
                  TmpVal2% = Idx2%
                END IF
                IF CurPlanet.ColClans > 4000& THEN
                  IF RecPos6& < RecPos7& THEN
                    RecPos7& = RecPos6&
                    TmpVal% = Idx2%
                  END IF
                END IF
              END IF
            END IF
          NEXT Idx2%
          CLOSE #FileNum2%
          IF TmpVal% > 0 THEN
            TmpVal2% = TmpVal%
          END IF
          IF TmpVal2% > 0 THEN
            RecPos4& = SharedInt7%(TmpVal2%) - CurShip.PosX
            RecPos5& = SharedInt8%(TmpVal2%) - CurShip.PosY
            DO WHILE ABS(RecPos4&) > 160& OR ABS(RecPos5&) > 160&
              RecPos4& = RecPos4& * .800000011920929#
              RecPos5& = RecPos5& * .800000011920929#
            LOOP
            CurShip.WaypointDx = RecPos4&
            CurShip.WaypointDy = RecPos5&
            CurShip.Warp = CurShip.EngineId
            IF RecPos4& = 0& AND RecPos5& = 0& AND SharedInt9%(TmpVal2%) = CurShipId% THEN
              CurPlanetId% = TmpVal2%
              LoadPlanetRec
              LoadHullSpec CurShip.HullId
              CurPlanet.SurfMoly = CurShip.Molybdenum + CurPlanet.SurfMoly
              CurShip.Molybdenum = 0
              CurPlanet.SurfDur = CurShip.Duranium + CurPlanet.SurfDur
              CurShip.Duranium = 0
              CurPlanet.SurfTrit = CurShip.Tritanium + CurPlanet.SurfTrit
              CurShip.Tritanium = 0
              CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
              CurShip.Supplies = 0
              CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
              CurShip.Credits = 0
              CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
              CurShip.Colonists = 0
              TmpVal3% = AiRand100%
              TmpVal4% = TmpVal3% * .2
              TmpVal3% = TmpVal3% - TmpVal4%
              IF TmpVal4% < CurPlanet.Supplies THEN
                CurShip.Supplies = TmpVal4%
                CurPlanet.Supplies = CurPlanet.Supplies - TmpVal4%
              END IF
              IF 3 * TmpVal4% < CurPlanet.Credits THEN
                CurShip.Credits = 3 * TmpVal4%
                CurPlanet.Credits = CurPlanet.Credits - 3 * TmpVal4%
              END IF
              IF TmpVal3% < CurPlanet.ColClans THEN
                CurShip.Colonists = TmpVal4%
                CurPlanet.ColClans = CurPlanet.ColClans - TmpVal4%
              END IF
              SavePlanetRec
            END IF
          END IF
        ELSE
          RecPos3& = 30000&
          TmpVal2% = 0
          FileNum2% = FREEFILE
          OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum2%
          RecPos2& = 85&
          FOR Idx2% = 1 TO 500
            IF SharedInt9%(Idx2%) = CurShipId% THEN
              RecPos& = (Idx2% - 1) * RecPos2& + 3&
              GET #FileNum2%, RecPos&, CurPlanet
              IF CurPlanet.ColClans < 200& AND SharedInt22%(Idx2%) > 200 THEN
                RecPos4& = SharedInt7%(Idx2%) - CurShip.PosX
                RecPos5& = SharedInt8%(Idx2%) - CurShip.PosY
                RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#)
                IF RecPos6& < RecPos3& THEN
                  RecPos3& = RecPos6&
                  TmpVal2% = Idx2%
                END IF
              END IF
            END IF
          NEXT Idx2%
          CLOSE #FileNum2%
          IF TmpVal2% > 0 THEN
            RecPos4& = SharedInt7%(TmpVal2%) - CurShip.PosX
            RecPos5& = SharedInt8%(TmpVal2%) - CurShip.PosY
            DO WHILE ABS(RecPos4&) > 160& OR ABS(RecPos5&) > 160&
              RecPos4& = RecPos4& * .800000011920929#
              RecPos5& = RecPos5& * .800000011920929#
            LOOP
            CurShip.WaypointDx = RecPos4&
            CurShip.WaypointDy = RecPos5&
            CurShip.Warp = CurShip.EngineId
            IF RecPos4& = 0& AND RecPos5& = 0& AND SharedInt9%(TmpVal2%) = CurShipId% THEN
              CurPlanetId% = TmpVal2%
              LoadPlanetRec
              CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
              CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
              CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
              CurShip.Supplies = 0
              CurShip.Colonists = 0
              CurShip.Credits = 0
              SavePlanetRec
            END IF
          ELSE
            TmpVal5% = 0
            FOR Idx3% = 1 TO 6
              ArrA%(Idx3%) = 0
              ArrA2&(Idx3%) = 30000&
            NEXT Idx3%
            FOR Idx3% = 1 TO 500
              IF SharedInt23%(Idx3%) = 0 AND SharedInt9%(Idx3%) = 0 THEN
                RecPos4& = SharedInt7%(Idx3%) - CurShip.PosX
                RecPos5& = SharedInt8%(Idx3%) - CurShip.PosY
                RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#)
                IF ArrA2&(5) > RecPos6& THEN
                  TmpVal5% = TmpVal5% + 1
                  ArrA2&(6) = RecPos6&
                  ArrA%(6) = Idx3%
                  FOR Idx2% = 5 TO 1 STEP -1
                    IF ArrA2&(Idx2% + 1) < ArrA2&(Idx2%) THEN
                      SWAP ArrA2&(Idx2% + 1), ArrA2&(Idx2%)
                      SWAP ArrA%(Idx2% + 1), ArrA%(Idx2%)
                    END IF
                  NEXT Idx2%
                END IF
              END IF
            NEXT Idx3%
            IF TmpVal5% >= 5 THEN
              TmpVal6% = RND * 5
              IF RND < .8 THEN
                TmpVal6% = 1
              END IF
              IF TmpVal6% < 1 THEN
                TmpVal6% = 1
              END IF
              IF TmpVal6% > 5 THEN
                TmpVal6% = 5
              END IF
              RecPos4& = SharedInt7%(ArrA%(TmpVal6%)) - CurShip.PosX
              RecPos5& = SharedInt8%(ArrA%(TmpVal6%)) - CurShip.PosY
              DO WHILE ABS(RecPos4&) > 160& OR ABS(RecPos5&) > 160&
                RecPos4& = RecPos4& * .800000011920929#
                RecPos5& = RecPos5& * .800000011920929#
              LOOP
              CurShip.WaypointDx = RecPos4&
              CurShip.WaypointDy = RecPos5&
              TmpVal2% = ArrA%(TmpVal6%)
            END IF
            IF CurShip.BeamCount > 0 THEN
              CurShip.Mission = 4
            END IF
            CurShip.Warp = CurShip.EngineId
            IF RecPos4& = 0& AND RecPos5& = 0& AND SharedInt9%(TmpVal2%) = 0 AND TmpVal2% > 0 THEN
              CurPlanetId% = TmpVal2%
              LoadPlanetRec
              CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
              CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
              CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
              CurPlanet.Owner = CurShipId%
              SharedInt9%(TmpVal2%) = CurShipId%
              CurShip.Supplies = 0
              CurShip.Colonists = 0
              CurShip.Credits = 0
              SavePlanetRec
            END IF
          END IF
        END IF
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        PUT #FileNum%, RecPos&, CurShip
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SetWarshipWaypoints - Assign attack, intercept, and patrol targets to AI warships
' -----------------------------------------------------------------------------
SUB SetWarshipWaypoints
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&, Idx2&
  DIM ArrA%(6)
  DIM ArrA2&(6)
  FOR Idx& = 1 TO 6&
    ArrA%(Idx&) = 1
    ArrA2&(Idx&) = 50000
  NEXT Idx&
  PRINT "Setting WAR Way Points"
  DIM RecPos3&, RecPos4&, RecPos5&, RecPos6&
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  RecPos2& = 107&
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF SharedInt26%(CurShip.HullId) = 3 OR SharedInt26%(CurShip.HullId) = 4 THEN
        IF CurShip.Neutronium < 50 THEN
          FindNearestFuelPlanet
        END IF
        IF CurShip.Neutronium > 0 AND CurShip.WaypointDx = 0 AND CurShip.WaypointDy = 0 THEN
          LoadHullSpec CurShip.HullId
          IF CurHull.MaxBays > 0 AND CurShip.Ammo > 20 THEN
            GOSUB SubLoc
          ELSEIF CurHull.MaxTorps > 0 AND CurShip.Ammo > 20 THEN
            GOSUB SubLoc
          ELSE
            GOSUB SubLoc2
          END IF
        END IF
        CurShip.Warp = CurShip.EngineId
        CurShip.Mission = 4
        PUT #FileNum%, RecPos&, CurShip
      END IF
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  EXIT SUB
SubLoc2:
  TmpVal% = 0
  RecPos6& = 30000&
  FOR Idx2& = 1 TO 500&
    IF SharedInt10%(Idx2&) = CurShipId% THEN
      RecPos3& = SharedInt7%(Idx2&) - CurShip.PosX
      RecPos4& = SharedInt8%(Idx2&) - CurShip.PosY
      RecPos5& = SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
      IF RecPos5& < RecPos6& THEN
        RecPos6& = RecPos5&
        TmpVal% = Idx2&
      END IF
    END IF
  NEXT Idx2&
  IF TmpVal% > 0 THEN
    RecPos3& = SharedInt7%(TmpVal%) - CurShip.PosX
    RecPos4& = SharedInt8%(TmpVal%) - CurShip.PosY
    DO WHILE ABS(RecPos3&) > 160& OR ABS(RecPos4&) > 160&
      RecPos3& = RecPos3& * .800000011920929#
      RecPos4& = RecPos4& * .800000011920929#
    LOOP
    CurShip.WaypointDx = RecPos3&
    CurShip.WaypointDy = RecPos4&
    CurShip.Warp = CurShip.EngineId
    IF RecPos3& <= 50& AND RecPos4& <= 50& THEN
      GOSUB SubLoc3
    END IF
  END IF
  RETURN
SubLoc3:
  CurBaseId% = TmpVal%
  LoadPlanetRec
  TurnNum% = TmpVal%
  LoadBaseRec
  LoadHullSpec CurShip.HullId
  IF CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
    LoadTorpSpec CurShip.TorpType
    DO WHILE CurPlanet.Credits > 200& AND CurPlanet.SurfMoly > 0& AND CurPlanet.SurfTrit > 0& AND CurPlanet.SurfDur > 0& AND AiRand100% > 1
      CurPlanet.Credits = CurPlanet.Credits - CurTorp.TorpCost
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
      CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
      CurShip.Ammo = CurShip.Ammo + 1
    LOOP
  END IF
  IF CurShip.Bays > 0 THEN
    IF CurShipId% = 9 OR CurShipId% = 10 OR CurShipId% = 11 THEN
      DO WHILE CurPlanet.Supplies > 5& AND CurPlanet.SurfTrit > 2& AND CurPlanet.SurfMoly > 3& AND AiRand100% > 1
        CurPlanet.Supplies = CurPlanet.Supplies - 5&
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - 3&
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - 2&
        CurShip.Ammo = CurShip.Ammo + 1
      LOOP
    ELSE
      DO WHILE CurPlanet.Credits > 1000& AND CurPlanet.SurfTrit > 2& AND CurPlanet.SurfMoly > 3& AND AiRand100% > 1
        CurPlanet.Credits = CurPlanet.Credits - 100&
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - 3&
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - 2&
        CurShip.Ammo = CurShip.Ammo + 1
      LOOP
    END IF
  END IF
  SavePlanetRec
  SaveBaseRec
  RETURN
SubLoc:
  FOR Idx2& = 1 TO 6&
    ArrA%(Idx2&) = 0
    ArrA2&(Idx2&) = 30000&
  NEXT Idx2&
  IF RND < .5 THEN
    TmpVal2% = 0
    FOR Idx2& = 1 TO 500&
      IF SharedInt23%(Idx2&) = 9 THEN
        RecPos3& = SharedInt7%(Idx2&) - CurShip.PosX
        RecPos4& = SharedInt8%(Idx2&) - CurShip.PosY
        RecPos5& = SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
        IF ArrA2&(6) > RecPos5& THEN
          TmpVal2% = TmpVal2% + 1
          ArrA2&(6) = RecPos5&
          ArrA%(6) = Idx2&
          FOR Idx3% = 5 TO 1 STEP -1
            IF ArrA2&(Idx3% + 1) < ArrA2&(Idx3%) THEN
              SWAP ArrA2&(Idx3% + 1), ArrA2&(Idx3%)
              SWAP ArrA%(Idx3% + 1), ArrA%(Idx3%)
            END IF
          NEXT Idx3%
        END IF
      END IF
    NEXT Idx2&
    IF TmpVal2% > 0 THEN
      IF TmpVal2% >= 5 THEN
        TmpVal3% = RND * 5
        IF TmpVal3% < 1 THEN
          TmpVal3% = 1
        END IF
        IF TmpVal3% > 5 THEN
          TmpVal3% = 5
        END IF
      ELSE
        TmpVal3% = TmpVal2%
      END IF
      RecPos3& = SharedInt7%(ArrA%(TmpVal3%)) - CurShip.PosX
      RecPos4& = SharedInt8%(ArrA%(TmpVal3%)) - CurShip.PosY
      DO WHILE ABS(RecPos3&) > 160& OR ABS(RecPos4&) > 160&
        RecPos3& = RecPos3& * .800000011920929#
        RecPos4& = RecPos4& * .800000011920929#
      LOOP
      CurShip.WaypointDx = RecPos3&
      CurShip.WaypointDy = RecPos4&
      CurShip.Warp = CurShip.EngineId
      CurShip.Mission = 4
    END IF
  ELSE
    FOR Idx2& = 1 TO 6&
      ArrA2&(Idx2&) = 30000&
      ArrA%(Idx2&) = 0
    NEXT Idx2&
    FOR Idx2& = 1 TO 500&
      IF SharedInt4%(Idx2&) > 0 AND SharedInt4%(Idx2&) <> CurShipId% THEN
        RecPos3& = CurShip.PosX - SharedInt2%(Idx2&)
        RecPos4& = CurShip.PosY - SharedInt3%(Idx2&)
        RecPos5& = SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
        IF ArrA2&(6) > RecPos5& THEN
          TmpVal2% = TmpVal2% + 1
          ArrA2&(6) = RecPos5&
          ArrA%(6) = Idx2&
          FOR Idx3% = 5 TO 1 STEP -1
            IF ArrA2&(Idx3% + 1) < ArrA2&(Idx3%) THEN
              SWAP ArrA2&(Idx3% + 1), ArrA2&(Idx3%)
              SWAP ArrA%(Idx3% + 1), ArrA%(Idx3%)
            END IF
          NEXT Idx3%
        END IF
      END IF
    NEXT Idx2&
    IF TmpVal2% > 0 THEN
      IF TmpVal2% >= 5 THEN
        TmpVal3% = RND * 5
        IF TmpVal3% < 1 THEN
          TmpVal3% = 1
        END IF
        IF TmpVal3% > 5 THEN
          TmpVal3% = 5
        END IF
      ELSE
        TmpVal3% = TmpVal2%
      END IF
      RecPos3& = SharedInt2%(ArrA%(TmpVal3%)) - CurShip.PosX
      RecPos4& = SharedInt3%(ArrA%(TmpVal3%)) - CurShip.PosY
      DO WHILE ABS(RecPos3&) > 160& OR ABS(RecPos4&) > 160&
        RecPos3& = RecPos3& * .800000011920929#
        RecPos4& = RecPos4& * .800000011920929#
      LOOP
      CurShip.WaypointDx = RecPos3&
      CurShip.WaypointDy = RecPos4&
      CurShip.Warp = CurShip.EngineId
      CurShip.Mission = 4
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' FlushNewMessages - Finalize MESSPNT.NEW and MESS.NEW message buffers
' -----------------------------------------------------------------------------
SUB FlushNewMessages
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%
  DIM ArrA%(11)
  IF LEN(DIR$(GameDir$ + "MESSPNT.NEW")) > 0 THEN
    KILL GameDir$ + "MESSPNT.NEW"
  END IF
  IF LEN(DIR$(GameDir$ + "MESS.NEW")) > 0 THEN
    KILL GameDir$ + "MESS.NEW"
  END IF
  TmpVal% = 0
  IF LEN(DIR$(GameDir$ + "MESSPNT.OLD")) = 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, TmpVal%
    CLOSE #FileNum%
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "MESSPNT.NEW" FOR BINARY AS #FileNum2%
  GET #FileNum%, 1&, TmpVal2%
  TmpVal3% = 0
  IF TmpVal2% > 0 THEN
    TmpVal4% = 1
    DO WHILE TmpVal4% <= TmpVal2%
      RecPos& = (TmpVal4% - 1) * 8 + 3
      GET #FileNum%, RecPos&, TmpVal5%
      IF TmpVal5% > 0 AND TmpVal5% < 12 AND SharedInt21%(TmpVal5%) = 0 THEN
        TmpVal3% = TmpVal3% + 1
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #FileNum%, RecPos2&, RecPos4&
        GET #FileNum%, RecPos3&, TmpVal6%
        RecPos& = (TmpVal3% - 1) * 8 + 3
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        PUT #FileNum2%, RecPos&, TmpVal5%
        PUT #FileNum2%, RecPos2&, RecPos4&
        PUT #FileNum2%, RecPos3&, TmpVal6%
      END IF
      TmpVal4% = TmpVal4% + 1
    LOOP
  END IF
  PUT #FileNum2%, 1&, TmpVal3%
  CLOSE #FileNum2%
  CLOSE #FileNum%
  IF LEN(DIR$(GameDir$ + "MESSPNT.OLD")) > 0 THEN
    KILL GameDir$ + "MESSPNT.OLD"
  END IF
  NAME GameDir$ + "MESSPNT.NEW" AS GameDir$ + "MESSPNT.OLD"
END SUB

' -----------------------------------------------------------------------------
' SetRefuelerWaypoints - Dispatch tanker ships to refuel stranded AI vessels
' -----------------------------------------------------------------------------
SUB SetRefuelerWaypoints
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&, Spare3%, Spare4%, RecPos3&, RecPos4&, RecPos5&, RecPos6&
  DIM ArrA%(6)
  FOR Idx& = 1 TO 6&
    ArrA%(Idx&) = 0
  NEXT Idx&
  Idx2% = 1
  PRINT "Setting Refueler Way Points"
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  RecPos2& = 107&
  FOR Idx& = 1 TO 500&
    IF SharedInt4%(Idx&) = CurShipId% THEN
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #FileNum%, RecPos&, CurShip
      IF CurShip.Neutronium = 0 AND Idx2% < 7 THEN
        ArrA%(Idx2%) = Idx&
        Idx2% = Idx2% + 1
      END IF
    END IF
  NEXT Idx&
  CLOSE #1
  FOR Idx2% = 1 TO 6
    IF ArrA%(Idx2%) > 0 THEN
      RecPos6& = 30000&
      TmpVal% = 0
      FileNum% = FREEFILE
      OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
      RecPos2& = 107&
      FOR Idx& = 1 TO 500&
        IF SharedInt4%(Idx&) = CurShipId% THEN
          CurBaseId% = Idx&
          RecPos2& = 107&
          RecPos& = (Idx& - 1&) * RecPos2& + 3&
          GET #FileNum%, RecPos&, CurShip
          IF CurShip.Neutronium >= 130 THEN
            RecPos3& = SharedInt2%(Idx&) - SharedInt2%(ArrA%(Idx2%))
            RecPos4& = SharedInt3%(Idx&) - SharedInt3%(ArrA%(Idx2%))
            RecPos5& = SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
            IF RecPos5& < RecPos6& THEN
              RecPos6& = RecPos5&
              TmpVal% = Idx&
            END IF
          END IF
        END IF
      NEXT Idx&
      CLOSE #1
      IF TmpVal% > 0 THEN
        CurBaseId% = TmpVal%
        LoadShipRec
        RecPos3& = SharedInt2%(TmpVal2%) - CurShip.PosX
        RecPos4& = SharedInt3%(TmpVal2%) - CurShip.PosY
        DO WHILE ABS(RecPos3&) > 160& OR ABS(RecPos4&) > 160&
          RecPos3& = RecPos3& * .800000011920929#
          RecPos4& = RecPos4& * .800000011920929#
        LOOP
        CurShip.WaypointDx = RecPos3&
        CurShip.WaypointDy = RecPos4&
        CurShip.Warp = CurShip.EngineId
        FindNearestFuelPlanet
        SaveShipRec
      END IF
    END IF
  NEXT Idx2%
  FOR Idx3% = 1 TO 499
    FOR Idx4% = Idx3% + 1 TO 500
      IF SharedInt4%(Idx3%) = CurShipId% AND SharedInt4%(Idx4%) = CurShipId% AND SharedInt2%(Idx3%) = SharedInt2%(Idx4%) AND SharedInt3%(Idx3%) = SharedInt3%(Idx4%) THEN
        CurBaseId% = Idx3%
        LoadShipRec
        LoadHullSpec CurShip.HullId
        TmpVal3% = CurHull.MaxFuel
        OtherShip = CurShip
        CurBaseId% = Idx4%
        LoadShipRec
        LoadHullSpec CurShip.HullId
        TmpVal4% = CurHull.MaxFuel
        TmpVal5% = CurShip.Neutronium + OtherShip.Neutronium
        CurShip.Neutronium = 0
        OtherShip.Neutronium = 0
        TmpVal6% = 1
        DO WHILE TmpVal5% > 0
          TmpVal6% = TmpVal6% + 1
          IF TmpVal6% > 1 THEN
            TmpVal6% = 0
          END IF
          TmpVal5% = TmpVal5% - 1
          IF TmpVal6% = 0 THEN
            IF CurShip.Neutronium < TmpVal4% THEN
              CurShip.Neutronium = CurShip.Neutronium + 1
            ELSE
              IF OtherShip.Neutronium >= TmpVal3% THEN GOTO LocLbl2
              OtherShip.Neutronium = OtherShip.Neutronium + 1
            END IF
          END IF
LocLbl2:
          IF TmpVal6% = 1 THEN
            IF OtherShip.Neutronium < TmpVal3% THEN
              OtherShip.Neutronium = OtherShip.Neutronium + 1
            ELSE
              IF CurShip.Neutronium >= TmpVal4% THEN GOTO LocLbl3
              CurShip.Neutronium = CurShip.Neutronium + 1
            END IF
          END IF
LocLbl3:
        LOOP
        CurBaseId% = Idx4%
        SaveShipRec
        SWAP OtherShip, CurShip
        CurBaseId% = Idx3%
        SaveShipRec
      END IF
    NEXT Idx4%
  NEXT Idx3%
END SUB
