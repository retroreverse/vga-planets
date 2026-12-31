' =============================================================================
' MASTER.BAS - VGA Planets Universe Generator
'
' Creates a new 500-planet Echo Cluster universe (PDATA.HST, BDATA.HST,
' SHIP.HST, GEN.HST, XYPLAN.DAT, REFDATA.HST) with interactive map setup.
' =============================================================================

TYPE RegType
  ax AS INTEGER
  bx AS INTEGER
  cx AS INTEGER
  dx AS INTEGER
  bp AS INTEGER
  si AS INTEGER
  di AS INTEGER
  flags AS INTEGER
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
  DensityNeut AS INTEGER
  DensityTrit AS INTEGER
  DensityDur AS INTEGER
  DensityMoly AS INTEGER
  ColTax AS INTEGER
  NativeTax AS INTEGER
  ColHappy AS INTEGER
  NativeHappy AS INTEGER
  NativeGov AS INTEGER
  NativeClans AS LONG
  NativeRace AS INTEGER
  Temp AS INTEGER
  BuildBase AS INTEGER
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
  Pad75 AS STRING * 32
END TYPE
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
TYPE HullSpecRec
  HullName AS STRING * 40
  MaxFuel AS INTEGER
  MaxCrew AS INTEGER
  Pad44 AS STRING * 6
  MaxCargo AS INTEGER
  MaxBays AS INTEGER
  MaxTorps AS INTEGER
  MaxBeams AS INTEGER
  Pad58 AS STRING * 2
END TYPE
TYPE RefDataRec
  ScenarioActive AS INTEGER
  MasterOption AS INTEGER
  HomeworldId(0 TO 11) AS INTEGER
  TantalusCount(0 TO 11) AS INTEGER
  Pad52 AS STRING * 4
  OldEmpireRace AS INTEGER
  Pad58 AS STRING * 108
END TYPE
DEFINT A-D
DEFINT E-H
DEFINT I-M
DEFINT N-Q
DEFINT R-U
DEFINT V-Z
DECLARE SUB SetupAshesEmpire ()
DECLARE SUB InitStarbaseFile ()
DECLARE SUB InitHistoryFiles ()
DECLARE SUB SetupDisunitedKingdoms ()
DECLARE SUB PlaceStartingBases ()
DECLARE SUB SetupCustomHomeworlds ()
DECLARE SUB PlaceStartingShips ()
DECLARE SUB SetupClassicHomeworlds ()
DECLARE SUB SetupCrazyIntermix ()
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB DrawStatusBanner (TextArg$)
DECLARE SUB CheckRaceNamesFile ()
DECLARE SUB PickMultiSpotsMouse (TextArg$)
DECLARE SUB PickMultiSpotsKeys (TextArg$)
DECLARE SUB PickSingleSpotMouse (TextArg$, Arg%, Arg2%)
DECLARE SUB PickSingleSpotKeys (TextArg$, Arg%, Arg2%)
DECLARE SUB GeneratePlanets ()
DECLARE SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE FUNCTION DefaultRaceName$ (Arg%)
DECLARE SUB InitGenHst ()
DECLARE SUB SaveUniverseMeta ()
DECLARE SUB SetupPlayerPasswords ()
DECLARE SUB DrawUniverseMap ()
DECLARE SUB InitShipFile ()
DECLARE SUB SelectStartingOption (Arg%)
DECLARE SUB SetupTribesSameSpot ()
DECLARE SUB SetupTribesCustom ()
DECLARE SUB SetupTribesRandom ()
DECLARE SUB MouseHide ()
DECLARE SUB MouseShow ()
DECLARE SUB MouseSetPage (Arg%)
DECLARE SUB MouseGetStatus (Arg%, Arg2%, Arg3%)
DECLARE SUB MouseShowAlt ()
DIM SHARED CurPlanet AS PlanetRec
DIM SHARED UnusedSlot AS STRING * 1734
DIM SHARED CurShip AS ShipRec
DIM SHARED CurBase AS BaseRec
DIM SHARED CurHull AS HullSpecRec
DIM SHARED ModInt%
DIM SHARED ModInt2%
DIM SHARED ModInt3%
DIM SHARED ModInt4%
DIM SHARED ModLong&
DIM SHARED UnusedSlot2 AS STRING * 1002
DIM SHARED ModInt5%(500)
DIM SHARED UnusedSlot3 AS STRING * 2004
DIM SHARED ModInt6%(500)
DIM SHARED ModInt7%(500)
DIM SHARED ModInt8%(500)
DIM SHARED ModLong2&(16)
DIM SHARED ModInt9%(96, 3)
DIM SHARED ModInt10%(96, 16)
DIM SHARED ModInt11%(11)
DIM SHARED ModInt12%(15, 3)
DIM SHARED GameDir$
DIM SHARED ModInt13%(11)
DIM SHARED ModInt14%(11)
DIM SHARED ModInt15%(11)
DIM SHARED ModInt16%
DIM SHARED ModInt17%
DIM SHARED ModLong3&
DIM SHARED ModLong4&
DIM SHARED ModLong5&
DIM SHARED ModLong6&
DIM SHARED ModInt18%(20, 11)
DIM SHARED RefData AS RefDataRec
  ON ERROR GOTO MainLbl
  ModStr$ = COMMAND$
  ModInt19% = 1
  IF LEN(ModStr$) > 0 THEN
    FOR ModInt20% = 1 TO LEN(ModStr$)
      ModStr2$ = MID$(ModStr$, ModInt20%, 1)
      IF ModStr2$ <> " " THEN
        IF ModInt19% = 2 THEN
          IF ModStr2$ = "c" THEN ModInt21% = 1
        END IF
        IF ModInt19% = 1 THEN
          IF ModStr2$ = "/" THEN
            ModInt19% = 2
          ELSE
            GameDir$ = GameDir$ + ModStr2$
          END IF
        END IF
      END IF
    NEXT ModInt20%
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN GameDir$ = GameDir$ + "\"
    CheckRaceNamesFile
  END IF
  SCREEN 12
  MouseShow
  MouseShowAlt
  MouseHide
  MouseSetPage ModInt17%
  IF ModInt17% <> 0 THEN ModInt17% = 1
  FOR ModInt20% = 1 TO 15
    FOR ModInt22% = 1 TO 3
      READ ModInt12%(ModInt20%, ModInt22%)
    NEXT ModInt22%
    ModLong3& = ModInt12%(ModInt20%, 1)
    ModLong4& = ModInt12%(ModInt20%, 2)
    ModLong5& = ModInt12%(ModInt20%, 3)
    ModLong6& = ModLong4& * 65536 + ModLong5& * 256& + ModLong3&
    PALETTE ModInt20%, ModLong6&
  NEXT ModInt20%
  PRINT "Loading FONT: TECH.MOF"
  DrawStatusBanner "TECH.MOF"
  PRINT "Generating Planet X,Y"
  IF LEN(DIR$(GameDir$ + "XYPLAN.DAT")) < 1 THEN
    RANDOMIZE TIMER
    PRINT "Using XYPLAN.DAT file in current directory"
    IF LEN(DIR$("XYPLAN.DAT")) = 0 THEN
      PRINT "XYPLAN.DAT file not found!"
      END 1
    END IF
    ModInt23% = FREEFILE
    OPEN "XYPLAN.DAT" FOR BINARY AS #ModInt23%
    FOR ModInt20% = 1 TO 500
      ModLong& = 6 * ModInt20% - 5
      ModInt24% = 6 * ModInt20% - 3
      ModInt25% = 6 * ModInt20% - 1
      GET #ModInt23%, ModLong&, ModInt6%(ModInt20%)
      GET #ModInt23%, ModInt24%, ModInt7%(ModInt20%)
      GET #ModInt23%, ModInt25%, ModInt8%(ModInt20%)
      ModInt8%(ModInt20%) = 0
    NEXT ModInt20%
    CLOSE #ModInt23%
  ELSE
    PRINT "Using XYPLAN.DAT file in"
    ModInt23% = FREEFILE
    OPEN GameDir$ + "XYPLAN.DAT" FOR BINARY AS #ModInt23%
    FOR ModInt20% = 1 TO 500
      ModLong& = 6 * ModInt20% - 5
      ModInt24% = 6 * ModInt20% - 3
      ModInt25% = 6 * ModInt20% - 1
      GET #ModInt23%, ModLong&, ModInt6%(ModInt20%)
      GET #ModInt23%, ModInt24%, ModInt7%(ModInt20%)
      GET #ModInt23%, ModInt25%, ModInt8%(ModInt20%)
      ModInt8%(ModInt20%) = 0
    NEXT ModInt20%
    CLOSE #ModInt23%
  END IF
  ModInt23% = FREEFILE
  OPEN "TRUEHULL.DAT" FOR BINARY AS #ModInt23%
  FOR ModInt26% = 1 TO 11
    FOR ModInt20% = 1 TO 20
      ModLong& = (ModInt20% - 1) * 2 + (ModInt26% - 1) * 40 + 1
      GET #ModInt23%, ModLong&, ModInt18%(21 * ModInt26% + ModInt20%, 0)
    NEXT ModInt20%
  NEXT ModInt26%
  CLOSE #ModInt23%
  DrawUniverseMap
  CLS
  DIM ModLong7&
  PRINT "Clearing space MINES"
  ModInt23% = FREEFILE
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #ModInt23%
  ModInt27% = 0
  ModLong7& = 0&
  FOR ModInt20% = 1 TO 500
    PUT #ModInt23%,, ModInt27%
    PUT #ModInt23%,, ModInt27%
    PUT #ModInt23%,, ModInt27%
    PUT #ModInt23%,, ModLong7&
    PUT #ModInt23%,, ModInt27%
  NEXT ModInt20%
  CLOSE #ModInt23%
  PRINT "Clearing UFO Data"
  ModInt23% = FREEFILE
  OPEN GameDir$ + "UFO.HST" FOR BINARY AS #ModInt23%
  FOR ModInt20% = 1 TO 1950
    PUT #ModInt23%,, ModLong7&
  NEXT ModInt20%
  CLOSE #ModInt23%
  OPEN GameDir$ + "NEXTTURN.HST" FOR OUTPUT AS #ModInt23%
  CLOSE #ModInt23%
  ModStr3$ = STRING$(1822, 0)
  OPEN GameDir$ + "GREY.HST" FOR BINARY AS #ModInt23%
  PUT #ModInt23%, 1&, ModStr3$
  CLOSE #ModInt23%
  ModStr3$ = ""
  SetupPlayerPasswords
  InitGenHst
  InitShipFile
  GeneratePlanets
  InitStarbaseFile
  SelectStartingOption ModInt28%
  SELECT CASE ModInt28%
  CASE 1
    SetupClassicHomeworlds
    PlaceStartingBases
    PlaceStartingShips
  CASE 2
    SetupCustomHomeworlds
    PlaceStartingBases
    PlaceStartingShips
  CASE 3
    SetupTribesSameSpot
  CASE 4
    SetupTribesCustom
  CASE 5
    SetupTribesRandom
  CASE 6
    SetupAshesEmpire
    PlaceStartingBases
    PlaceStartingShips
  CASE 7
    SetupDisunitedKingdoms
    PlaceStartingBases
    PlaceStartingShips
  CASE 8
    SetupCrazyIntermix
    PlaceStartingBases
    PlaceStartingShips
  END SELECT
  RefData.MasterOption = ModInt28%
  RefData.ScenarioActive = 0
  FOR ModInt20% = 1 TO 11
    RefData.HomeworldId(ModInt20%) = ModInt15%(ModInt20%)
    RefData.TantalusCount(ModInt20%) = 0
  NEXT ModInt20%
  SaveUniverseMeta
  InitHistoryFiles
  PRINT " VGA Planets Master Program Version 3.20a"
  PRINT " Copyright (c) 1994-1995 by Tim Wisseman"
  PRINT " All rights reserved."
  PRINT " MASTER.EXE is a freeware program"
  PRINT
  PRINT " The new universe has been created"
  PRINT " All done"
  PRINT
  PRINT " Run HCONFIG.EXE c:\gamedatapath to configure the HOST program"
  PRINT " Run RCONFIG.EXE c:\gamedatapath to configure the REF  program"
  PRINT
  PRINT " <ANYKEY TO CONTINUE>"
  ModStr2$ = ""
  DO WHILE ModStr2$ = ""
    ModStr2$ = INKEY$
  LOOP
  END
MainLbl:
  IF ERR = 5 THEN RESUME
  IF ERR = 76 AND LEN(GameDir$) > 1 THEN
    ModStr3$ = LEFT$(GameDir$, LEN(GameDir$) - 1)
    MKDIR ModStr3$
    RESUME
  END IF
  PRINT "ERROR! Basic error number :"; ERR
  END
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 37,3,18
  DATA 42,42,42
  DATA 20,22,19
  DATA 0,62,0
  DATA 12,12,55
  DATA 17,17,17
  DATA 58,0,0
  DATA 11,11,11
  DATA 60,0,59
  DATA 57,57,57

' -----------------------------------------------------------------------------
' SetupAshesEmpire - Generate universe for Ashes of the Old Empire scenario
' -----------------------------------------------------------------------------
SUB SetupAshesEmpire
  DIM RecPos&
  DIM RecPos2&
  DIM RecPos3&
  DIM RecPos4&
  DIM Idx&
  DIM RecPos5&
  DO WHILE ModInt16% = 0
    CLS
    COLOR 10
    PRINT " Choose race to play the Old Empire"
    INPUT ModInt16%
    IF ModInt16% < 1 THEN ModInt16% = 0
    IF ModInt16% > 11 THEN ModInt16% = 0
    IF ModInt11%(ModInt16%) = 0 THEN
      COLOR 12
      PRINT " That race is not playing"
      KeyIn$ = ""
      DO WHILE KeyIn$ = ""
        KeyIn$ = INKEY$
      LOOP
      ModInt16% = 0
    END IF
  LOOP
  RefData.OldEmpireRace = ModInt16%
  IF ModInt17% = 1 THEN
    PickSingleSpotMouse "Choose homeworld location for Old Empire", Idx2%, TmpVal%
  ELSE
    PickSingleSpotKeys "Choose homeworld location for Old Empire", Idx2%, TmpVal%
  END IF
  RecPos3& = 10000000
  RecPos5& = 0&
  FOR Idx3% = 1 TO 500
    RecPos& = Idx2% - ModInt6%(Idx3%)
    RecPos2& = TmpVal% - ModInt7%(Idx3%)
    RecPos4& = RecPos& ^ 2# + RecPos2& ^ 2#
    IF RecPos4& < RecPos3& THEN
      RecPos3& = RecPos4&
      RecPos5& = Idx3%
    END IF
  NEXT Idx3%
  ModInt15%(ModInt16%) = RecPos5&
  ModInt8%(RecPos5&) = ModInt16%
  DO WHILE Idx& < 100& OR Idx& > 450&
    CLS
    COLOR 10
    PRINT " Enter number of worlds that the Old Empire controls"
    PRINT " Must be more then 99 but less then 451"
    INPUT Idx&
  LOOP
  PRINT " Finding planet number :";
  CurCol% = POS(0)
  CurRow% = CSRLIN
  FOR Idx4% = 1 TO Idx&
    RecPos3& = 10000000
    RecPos5& = 0&
    FOR Idx3% = 1 TO 500
      IF ModInt8%(Idx3%) = 0 THEN
        RecPos& = Idx2% - ModInt6%(Idx3%)
        RecPos2& = TmpVal% - ModInt7%(Idx3%)
        RecPos4& = RecPos& ^ 2# + RecPos2& ^ 2#
        IF RecPos4& < RecPos3& THEN
          RecPos3& = RecPos4&
          RecPos5& = Idx3%
        END IF
      END IF
    NEXT Idx3%
    ModInt8%(RecPos5&) = ModInt16%
    IF TmpVal2% = 0 THEN TmpVal2% = RecPos5&
    LOCATE CurRow%, CurCol%
    PRINT Idx4%;
  NEXT Idx4%
  PRINT
  PRINT "Building Old Empire"
  PRINT "Making planet slot: ";
  CurCol% = POS(0)
  CurRow% = CSRLIN
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF ModInt8%(Idx&) = ModInt16% THEN
      LOCATE CurRow%, CurCol%
      PRINT Idx&;
      TmpVal3% = 85
      ModLong& = (Idx& - 1&) * TmpVal3% + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CurPlanet.Owner = ModInt16%
      CurPlanet.ColClans = 1000&
      CurPlanet.Factories = 100
      CurPlanet.Mines = 10
      CurPlanet.Defense = 5
      CurPlanet.ColTax = 5
      FOR Idx5% = 1 TO 3
        MID$(CurPlanet.FriendlyCode, Idx5%, 1) = LTRIM$(STR$(INT(RND * 9)))
      NEXT Idx5%
      IF TmpVal2% <> Idx& THEN
        CurPlanet.SurfNeut = 0&
        CurPlanet.CoreNeut = 0&
      ELSE
        CurPlanet.SurfNeut = 10000&
        CurPlanet.CoreNeut = 1000000
        CurPlanet.DensityNeut = 90
      END IF
      TmpVal3% = 85
      ModLong& = (Idx& - 1&) * TmpVal3% + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  PRINT
  PRINT
  PRINT "Select mineral richness of the homeworlds"
  PRINT " <N>  Normal richness "
  PRINT " <E>  Extra rich"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal4% = 0
        RecPos5& = 1&
        PRINT " >>> NORMAL <<<"
      CASE "E", "e"
        TmpVal4% = 1
        RecPos5& = 1&
        PRINT " >>> EXTRA RICH <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select homeworld population"
  PRINT " <N>  Normal       ( 250,000 )"
  PRINT " <H>  High       ( 1,000,000 )"
  PRINT " <V>  Very High  ( 3,000,000 )"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal5% = 2500
        RecPos5& = 1&
        PRINT " >>> NORMAL POPULATION <<<"
      CASE "H", "h"
        TmpVal5% = 10000
        RecPos5& = 1&
        PRINT " >>> HIGH POPULATION <<<"
      CASE "V", "v"
        TmpVal5% = 30000
        RecPos5& = 1&
        PRINT " >>> VERY HIGH POPULATION <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select starting money of the homeworlds"
  PRINT " <L>  Low       Money  1000  mc"
  PRINT " <N>  Normal    Money  3700  mc"
  PRINT " <H>  High      Money  5000  mc"
  PRINT " <V>  Very High Money 15000  mc"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "L", "l"
        TmpVal6% = 1000
        PRINT " >>> LOW Money <<<"
        RecPos5& = 1&
      CASE "N", "n"
        TmpVal6% = 3700
        PRINT " >>> Normal Money <<<"
        RecPos5& = 1&
      CASE "H", "h"
        TmpVal6% = 5000
        PRINT " >>> Extra High Money <<<"
        RecPos5& = 1&
      CASE "V", "v"
        TmpVal6% = 15000
        PRINT " >>> Very High Money <<<"
        RecPos5& = 1&
      END SELECT
    END IF
  LOOP
  IF ModInt11%(7) = 1 THEN
    PRINT "Select The Crystal People's Homeworld Climate"
    PRINT "  <1> Normal earth like (  50 C ) "
    PRINT "  <2> Desert like       ( 100 C ) "
    TmpVal7% = 0
    DO WHILE TmpVal7% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        IF KeyIn$ = "1" THEN TmpVal7% = 1
        IF KeyIn$ = "2" THEN TmpVal7% = 2
      END IF
    LOOP
  END IF
  FOR Idx2% = 1 TO 11
    IF ModInt11%(Idx2%) = 1 THEN
      IF Idx2% <> ModInt16% THEN
        RecPos5& = RND * 500
        IF RecPos5& > 500& THEN RecPos5& = 500&
        IF RecPos5& < 1& THEN RecPos5& = 1&
        DO WHILE ModInt8%(RecPos5&) > 0
          RecPos5& = RND * 500
          IF RecPos5& > 500& THEN RecPos5& = 500&
          IF RecPos5& < 1& THEN RecPos5& = 1&
        LOOP
      ELSE
        RecPos5& = ModInt15%(ModInt16%)
      END IF
      PRINT "Found homeworld for "; DefaultRaceName$(Idx2%)
      TmpVal3% = 85
      FileNum% = FREEFILE
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (RecPos5& - 1&) * TmpVal3% + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      CurPlanet.Owner = Idx2%
      CurPlanet.SurfNeut = 2000&
      CurPlanet.SurfTrit = 300&
      CurPlanet.SurfDur = 350&
      CurPlanet.SurfMoly = 150&
      CurPlanet.Supplies = 400&
      CurPlanet.CoreNeut = 23000&
      CurPlanet.CoreDur = 2000&
      CurPlanet.CoreTrit = 1000&
      CurPlanet.CoreMoly = 650&
      IF TmpVal4% = 1 THEN
        CurPlanet.CoreNeut = 50000
        CurPlanet.CoreDur = 3500&
        CurPlanet.CoreTrit = 2000&
        CurPlanet.CoreMoly = 1650&
      END IF
      CurPlanet.Credits = TmpVal6%
      CurPlanet.ColClans = TmpVal5%
      CurPlanet.Mines = 100
      CurPlanet.Factories = 150
      CurPlanet.Defense = 100
      CurPlanet.NativeClans = 0&
      CurPlanet.Temp = 50
      IF Idx2% = 7 AND TmpVal7% = 2 THEN CurPlanet.Temp = 0
      CurPlanet.NativeRace = 0
      CurPlanet.NativeGov = 0
      CurPlanet.ColTax = 6
      CurPlanet.DensityNeut = 20
      CurPlanet.DensityDur = 15
      CurPlanet.DensityTrit = 20
      CurPlanet.DensityMoly = 95
      IF Idx2% = ModInt16% THEN
        CurPlanet.CoreMoly = CurPlanet.CoreMoly * 3&
        CurPlanet.CoreDur = CurPlanet.CoreDur * 2&
        CurPlanet.CoreTrit = CurPlanet.CoreTrit * 2&
        CurPlanet.ColClans = CurPlanet.ColClans * 4&
      END IF
      TmpVal3% = 85
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (RecPos5& - 1&) * TmpVal3% + 3&
      PUT #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt8%(RecPos5&) = Idx2%
      ModInt15%(Idx2%) = RecPos5&
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' InitStarbaseFile - Create initial 500-slot BDATA.HST starbase file
' -----------------------------------------------------------------------------
SUB InitStarbaseFile
  DIM RecPos&
  DIM Idx&
  CurBase.BaseId = 0
  CurBase.Owner = 0
  CurBase.Defense = 0
  CurBase.Damage = 0
  CurBase.EngineTech = 0
  CurBase.HullTech = 0
  CurBase.BeamTech = 0
  CurBase.TorpTech = 0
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
  CurBase.BaseMission = 0
  CurBase.BuildHull = 0
  CurBase.BuildEngine = 0
  CurBase.BuildBeamType = 0
  CurBase.BuildBeamCount = 0
  CurBase.BuildTorpType = 0
  CurBase.BuildTorpCount = 0
  CurBase.BuildUnused = 0
  PRINT "Making new starbase host file"
  PRINT "Now making slots for 500 starbases"
  PRINT "Making base slot  : ";
  CurCol% = POS(0)
  CurRow% = CSRLIN
  FileNum% = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    LOCATE CurRow%, CurCol%
    PRINT Idx&;
    CurBase.BaseId = Idx&
    RecPos& = 156&
    ModLong& = (Idx& - 1&) * RecPos& + 3&
    PUT #FileNum%, ModLong&, CurBase
  NEXT Idx&
  CLOSE #FileNum%
  PRINT
  PRINT "Host base file complete"
  PRINT
  TmpVal% = 0
  FileNum% = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 78003, TmpVal%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' InitHistoryFiles - Initialize LASTTURN.HST, MESS.OLD, and MESSPNT.OLD
' -----------------------------------------------------------------------------
SUB InitHistoryFiles
  IF LEN(DIR$(GameDir$ + "MESS.OLD")) > 0 THEN KILL GameDir$ + "MESS.OLD"
  IF LEN(DIR$(GameDir$ + "MESSPNT.OLD")) > 0 THEN KILL GameDir$ + "MESSPNT.OLD"
  TmpVal% = 0
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESS.OLD" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 19&, TmpVal%
  CLOSE #FileNum%
  OPEN GameDir$ + "ERROROLD.LOG" FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
  OPEN GameDir$ + "ERROR.LOG" FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SetupDisunitedKingdoms - Generate multi-planet starting territories per race
' -----------------------------------------------------------------------------
SUB SetupDisunitedKingdoms
  DIM ArrA&(11)
  DIM RecPos&
  DIM RecPos2&
  DIM RecPos3&
  DIM RecPos4&
  DIM RecPos5&
  DO WHILE TmpVal% = 0
    CLS
    COLOR 10
    PRINT "How many starting planets per race"
    INPUT "(1 to 45 planets) "; TmpVal%
    IF TmpVal% < 1 THEN TmpVal% = 0
    IF TmpVal% > 45 THEN TmpVal% = 0
  LOOP
  DO WHILE TmpVal2% = 0
    CLS
    COLOR 10
    PRINT "Do you want to pick the homeworld spots or do you want random ones?"
    PRINT "<p> <r> "
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF KeyIn$ = "p" OR KeyIn$ = "P" THEN TmpVal2% = 1
    IF KeyIn$ = "r" OR KeyIn$ = "R" THEN TmpVal2% = 2
    KeyIn$ = ""
  LOOP
  IF TmpVal2% = 1 THEN
    IF ModInt17% = 1 THEN
      PickMultiSpotsMouse "    << Custom Pick the starting homeworlds >>"
    ELSE
      PickMultiSpotsKeys "    << Custom Pick the starting homeworlds >>"
    END IF
    CLS
    FOR Idx% = 1 TO 11
      IF ModInt11%(Idx%) > 0 THEN
        TmpVal3% = 0
        TmpVal4% = RND * 11
        IF TmpVal4% < 1 THEN TmpVal4% = 1
        IF TmpVal4% > 11 THEN TmpVal4% = 11
        DO WHILE TmpVal3% = 0
          RecPos4& = 10000000
          IF TmpVal4% > 11 THEN TmpVal4% = 1
          IF ModInt13%(TmpVal4%) > 0 THEN
            FOR Idx2% = 1 TO 500
              RecPos2& = ModInt13%(TmpVal4%) - ModInt6%(Idx2%)
              RecPos3& = ModInt14%(TmpVal4%) - ModInt7%(Idx2%)
              RecPos5& = RecPos2& ^ 2# + RecPos3& ^ 2#
              IF RecPos5& < RecPos4& THEN
                TmpVal5% = 0
                FOR Idx3% = 1 TO 11
                  IF Idx2% = ArrA&(Idx3%) THEN TmpVal5% = 1
                NEXT Idx3%
                IF TmpVal5% = 0 THEN
                  RecPos4& = RecPos5&
                  ArrA&(Idx%) = Idx2%
                  TmpVal3% = 1
                END IF
              END IF
            NEXT Idx2%
          END IF
          ModInt13%(TmpVal4%) = 0
          ModInt14%(TmpVal4%) = 0
          TmpVal4% = TmpVal4% + 1
          IF TmpVal3% = 1 THEN PRINT "Found nearest Planet. . ."; DefaultRaceName$(TmpVal4%)
        LOOP
      END IF
    NEXT Idx%
  ELSE
    FOR Idx% = 1 TO 11
      IF ModInt11%(Idx%) = 1 THEN
        TmpVal4% = RND * 500
        IF TmpVal4% < 1 THEN TmpVal4% = 1
        IF TmpVal4% > 500 THEN TmpVal4% = 500
        DO WHILE ModInt8%(TmpVal4%) > 0
          TmpVal4% = RND * 500
          IF TmpVal4% < 1 THEN TmpVal4% = 1
          IF TmpVal4% > 500 THEN TmpVal4% = 500
        LOOP
        ArrA&(Idx%) = TmpVal4%
      END IF
    NEXT Idx%
  END IF
  PRINT
  PRINT "Select mineral richness of the homeworlds"
  PRINT " <N>  Normal richness "
  PRINT " <E>  Extra rich"
  KeyIn$ = ""
  TmpVal6% = 0
  DO WHILE TmpVal6% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal7% = 0
        TmpVal6% = 1
        PRINT " >>> NORMAL <<<"
      CASE "E", "e"
        TmpVal7% = 1
        TmpVal6% = 1
        PRINT " >>> EXTRA RICH <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select homeworld Population"
  PRINT " <N>  Normal       ( 250,000 )"
  PRINT " <H>  High       ( 1,000,000 )"
  PRINT " <V>  Very High  ( 3,000,000 )"
  KeyIn$ = ""
  TmpVal6% = 0
  DO WHILE TmpVal6% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal8% = 2500
        TmpVal6% = 1
        PRINT " >>> NORMAL POPULATION <<<"
      CASE "H", "h"
        TmpVal8% = 10000
        TmpVal6% = 1
        PRINT " >>> HIGH POPULATION <<<"
      CASE "V", "v"
        TmpVal8% = 30000
        TmpVal6% = 1
        PRINT " >>> VERY HIGH POPULATION <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select starting money of the homeworlds"
  PRINT " <L>  Low       Money  1000  mc"
  PRINT " <N>  Normal    Money  3700  mc"
  PRINT " <H>  High      Money  5000  mc"
  PRINT " <V>  Very High Money 15000  mc"
  KeyIn$ = ""
  TmpVal6% = 0
  DO WHILE TmpVal6% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "L", "l"
        TmpVal9% = 1000
        PRINT " >>> LOW Money <<<"
        TmpVal6% = 1
      CASE "N", "n"
        TmpVal9% = 3700
        PRINT " >>> Normal Money <<<"
        TmpVal6% = 1
      CASE "H", "h"
        TmpVal9% = 5000
        PRINT " >>> Extra High Money <<<"
        TmpVal6% = 1
      CASE "V", "v"
        TmpVal9% = 15000
        PRINT " >>> Very High Money <<<"
        TmpVal6% = 1
      END SELECT
    END IF
  LOOP
  IF ModInt11%(7) = 1 THEN
    PRINT "Select The Crystal People's Homeworld Climate"
    PRINT "  <1> Normal earth like (  50 C ) "
    PRINT "  <2> Desert like       ( 100 C ) "
    TmpVal10% = 0
    DO WHILE TmpVal10% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        IF KeyIn$ = "1" THEN TmpVal10% = 1
        IF KeyIn$ = "2" THEN TmpVal10% = 2
      END IF
    LOOP
  END IF
  FileNum% = FREEFILE
  FOR Idx4% = 1 TO 11
    IF ModInt11%(Idx4%) > 0 AND ArrA&(Idx4%) > 0& THEN
      RecPos& = 85&
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (ArrA&(Idx4%) - 1&) * RecPos& + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt15%(Idx4%) = ArrA&(Idx4%)
      CurPlanet.Owner = Idx4%
      CurPlanet.SurfNeut = 2000&
      CurPlanet.SurfTrit = 300&
      CurPlanet.SurfDur = 350&
      CurPlanet.SurfMoly = 150&
      CurPlanet.Supplies = 400&
      CurPlanet.CoreNeut = 3000&
      CurPlanet.CoreDur = 2000&
      CurPlanet.CoreTrit = 1000&
      CurPlanet.CoreMoly = 650&
      IF TmpVal7% = 1 THEN
        CurPlanet.CoreNeut = 4000&
        CurPlanet.CoreDur = 3500&
        CurPlanet.CoreTrit = 2000&
        CurPlanet.CoreMoly = 1650&
      END IF
      CurPlanet.Credits = TmpVal9%
      CurPlanet.ColClans = TmpVal8%
      CurPlanet.Mines = 100
      CurPlanet.Factories = 150
      CurPlanet.Defense = 100
      CurPlanet.NativeClans = 0&
      CurPlanet.Temp = 50
      IF Idx4% = 7 AND TmpVal10% = 2 THEN CurPlanet.Temp = 0
      CurPlanet.NativeRace = 0
      CurPlanet.NativeGov = 0
      CurPlanet.ColTax = 6
      CurPlanet.DensityNeut = 20
      CurPlanet.DensityDur = 15
      CurPlanet.DensityTrit = 20
      CurPlanet.DensityMoly = 95
      RecPos& = 85&
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (ArrA&(Idx4%) - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt8%(ArrA&(Idx4%)) = Idx4%
    END IF
  NEXT Idx4%
  PRINT "Searching for planets"
  FOR Idx4% = 1 TO 11
    IF ModInt11%(Idx4%) = 1 THEN
      IF TmpVal% > 1 THEN
        FOR Idx% = 2 TO TmpVal%
          TmpVal4% = RND * 500
          IF TmpVal4% < 1 THEN TmpVal4% = 1
          IF TmpVal4% > 500 THEN TmpVal4% = 500
          DO WHILE ModInt8%(TmpVal4%) > 0
            TmpVal4% = RND * 500
            IF TmpVal4% < 1 THEN TmpVal4% = 1
            IF TmpVal4% > 500 THEN TmpVal4% = 500
          LOOP
          RecPos& = 85&
          OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
          ModLong& = (TmpVal4% - 1) * RecPos& + 3&
          GET #FileNum%, ModLong&, CurPlanet
          CurPlanet.Owner = Idx4%
          CurPlanet.ColClans = 60&
          CurPlanet.Factories = 20
          CurPlanet.Mines = 10
          CurPlanet.Credits = 100&
          PUT #FileNum%, ModLong&, CurPlanet
          CLOSE #FileNum%
          ModInt8%(TmpVal4%) = Idx4%
          PRINT ".";
        NEXT Idx%
        PRINT
      END IF
    END IF
  NEXT Idx4%
END SUB

' -----------------------------------------------------------------------------
' PlaceStartingBases - Create starting starbases on each race's homeworld
' -----------------------------------------------------------------------------
SUB PlaceStartingBases
  DIM RecPos&
  DIM RecPos2&
  CLS
  COLOR 10
  PRINT "Do you want the homeworlds to have starbases? (n/y)"
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN TmpVal% = 1
    IF KeyIn$ = "Y" OR KeyIn$ = "y" THEN TmpVal% = 2
  LOOP
  IF TmpVal% = 1 THEN EXIT SUB
  PRINT "Please enter the starting ENGINE tech level of"
  PRINT "of all players homeworld's starbase (1-7) :";
  DO WHILE TmpVal2% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      TmpVal2% = VAL(KeyIn$)
      IF TmpVal2% > 7 THEN TmpVal2% = 0
    END IF
  LOOP
  PRINT "Starting Starbase Engine Tech Set To : "; TmpVal2%
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) = 1 THEN
      RecPos2& = ModInt15%(Idx%)
      TmpVal3% = ModInt8%(RecPos2&)
      IF TmpVal3% > 0 THEN
        CurBase.BaseId = RecPos2&
        CurBase.Owner = TmpVal3%
        CurBase.Defense = 10
        CurBase.Damage = 0
        CurBase.EngineTech = TmpVal2%
        CurBase.HullTech = 1
        CurBase.BeamTech = 1
        CurBase.TorpTech = 1
        CurBase.EngineStock(1) = 4
        CurBase.EngineStock(3) = 2
        CurBase.HullStock(1) = 1
        CurBase.HullStock(2) = 1
        CurBase.BeamStock(2) = 8
        CurBase.TubeStock(2) = 3
        CurBase.TorpStock(2) = 20
        CurBase.Fighters = 20
        CurBase.BaseMission = 1
        RecPos& = 156&
        ModLong& = (RecPos2& - 1&) * RecPos& + 3&
        FileNum% = FREEFILE
        OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #FileNum%
        PUT #FileNum%, ModLong&, CurBase
        CLOSE #FileNum%
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SetupCustomHomeworlds - Allow host to pick custom homeworld locations on star map
' -----------------------------------------------------------------------------
SUB SetupCustomHomeworlds
  DIM ArrA&(11)
  DIM RecPos&
  DIM RecPos2&
  DIM RecPos3&
  DIM RecPos4&
  DIM RecPos5&
  IF ModInt17% = 1 THEN
    PickMultiSpotsMouse "    << Custom Pick the starting homeworlds >>"
  ELSE
    PickMultiSpotsKeys "    << Custom Pick the starting homeworlds >>"
  END IF
  CLS
  PRINT " Select option to place the races on the spots you picked: "
  PRINT " <1> Random"
  PRINT " <2> Place races in the order picked"
  PRINT " <1> <2> ?"
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "1" THEN TmpVal% = 1
    IF KeyIn$ = "2" THEN TmpVal% = 2
  LOOP
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) > 0 THEN
      TmpVal2% = 0
      TmpVal3% = RND * 11
      IF TmpVal3% < 1 THEN TmpVal3% = 1
      IF TmpVal3% > 11 THEN TmpVal3% = 11
      IF TmpVal% = 2 THEN TmpVal3% = 11
      DO WHILE TmpVal2% = 0
        RecPos4& = 10000000
        IF TmpVal3% < 1 THEN TmpVal3% = 11
        IF ModInt13%(TmpVal3%) > 0 THEN
          FOR Idx2% = 1 TO 500
            RecPos2& = ModInt13%(TmpVal3%) - ModInt6%(Idx2%)
            RecPos3& = ModInt14%(TmpVal3%) - ModInt7%(Idx2%)
            RecPos5& = RecPos2& ^ 2# + RecPos3& ^ 2#
            IF RecPos5& < RecPos4& THEN
              TmpVal4% = 0
              FOR Idx3% = 1 TO 11
                IF Idx2% = ArrA&(Idx3%) THEN TmpVal4% = 1
              NEXT Idx3%
              IF TmpVal4% = 0 THEN
                RecPos4& = RecPos5&
                ArrA&(Idx%) = Idx2%
                TmpVal2% = 1
              END IF
            END IF
          NEXT Idx2%
        END IF
        ModInt13%(TmpVal3%) = 0
        ModInt14%(TmpVal3%) = 0
        TmpVal3% = TmpVal3% - 1
        IF TmpVal2% = 1 THEN PRINT "Found nearest Planet. . ."; DefaultRaceName$(Idx%)
      LOOP
    END IF
  NEXT Idx%
  PRINT
  PRINT "Select mineral richness of the homeworlds"
  PRINT " <N>  Normal richness "
  PRINT " <E>  Extra rich"
  KeyIn$ = ""
  TmpVal5% = 0
  DO WHILE TmpVal5% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal6% = 0
        TmpVal5% = 1
        PRINT " >>> NORMAL <<<"
      CASE "E", "e"
        TmpVal6% = 1
        TmpVal5% = 1
        PRINT " >>> EXTRA RICH <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select homeworld Population"
  PRINT " <N>  Normal       ( 250,000 )"
  PRINT " <H>  High       ( 1,000,000 )"
  PRINT " <V>  Very High  ( 3,000,000 )"
  KeyIn$ = ""
  TmpVal5% = 0
  DO WHILE TmpVal5% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal7% = 2500
        TmpVal5% = 1
        PRINT " >>> NORMAL POPULATION <<<"
      CASE "H", "h"
        TmpVal7% = 10000
        TmpVal5% = 1
        PRINT " >>> HIGH POPULATION <<<"
      CASE "V", "v"
        TmpVal7% = 30000
        TmpVal5% = 1
        PRINT " >>> VERY HIGH POPULATION <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select starting money of the homeworlds"
  PRINT " <L>  Low       Money  1000  mc"
  PRINT " <N>  Normal    Money  3700  mc"
  PRINT " <H>  High      Money  5000  mc"
  PRINT " <V>  Very High Money 15000  mc"
  KeyIn$ = ""
  TmpVal5% = 0
  DO WHILE TmpVal5% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "L", "l"
        TmpVal8% = 1000
        PRINT " >>> LOW Money <<<"
        TmpVal5% = 1
      CASE "N", "n"
        TmpVal8% = 3700
        PRINT " >>> Normal Money <<<"
        TmpVal5% = 1
      CASE "H", "h"
        TmpVal8% = 5000
        PRINT " >>> Extra High Money <<<"
        TmpVal5% = 1
      CASE "V", "v"
        TmpVal8% = 15000
        PRINT " >>> Very High Money <<<"
        TmpVal5% = 1
      END SELECT
    END IF
  LOOP
  IF ModInt11%(7) = 1 THEN
    PRINT "Select The Crystal People's Homeworld Climate"
    PRINT "  <1> Normal earth like (  50 C ) "
    PRINT "  <2> Desert like       ( 100 C ) "
    TmpVal9% = 0
    DO WHILE TmpVal9% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        IF KeyIn$ = "1" THEN TmpVal9% = 1
        IF KeyIn$ = "2" THEN TmpVal9% = 2
      END IF
    LOOP
  END IF
  FOR Idx4% = 1 TO 11
    IF ModInt11%(Idx4%) > 0 AND ArrA&(Idx4%) > 0& THEN
      RecPos& = 85&
      FileNum% = FREEFILE
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (ArrA&(Idx4%) - 1&) * RecPos& + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt15%(Idx4%) = ArrA&(Idx4%)
      CurPlanet.Owner = Idx4%
      CurPlanet.SurfNeut = 2000&
      CurPlanet.SurfTrit = 300&
      CurPlanet.SurfDur = 350&
      CurPlanet.SurfMoly = 150&
      CurPlanet.Supplies = 400&
      CurPlanet.CoreNeut = 3000&
      CurPlanet.CoreDur = 2000&
      CurPlanet.CoreTrit = 1000&
      CurPlanet.CoreMoly = 650&
      IF TmpVal6% = 1 THEN
        CurPlanet.CoreNeut = 4000&
        CurPlanet.CoreDur = 3500&
        CurPlanet.CoreTrit = 2000&
        CurPlanet.CoreMoly = 1650&
      END IF
      CurPlanet.Credits = TmpVal8%
      CurPlanet.ColClans = TmpVal7%
      CurPlanet.Mines = 100
      CurPlanet.Factories = 150
      CurPlanet.Defense = 100
      CurPlanet.NativeClans = 0&
      CurPlanet.Temp = 50
      IF Idx4% = 7 AND TmpVal9% = 2 THEN CurPlanet.Temp = 0
      CurPlanet.NativeRace = 0
      CurPlanet.NativeGov = 0
      CurPlanet.ColTax = 6
      CurPlanet.DensityNeut = 20
      CurPlanet.DensityDur = 15
      CurPlanet.DensityTrit = 20
      CurPlanet.DensityMoly = 95
      RecPos& = 85&
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (ArrA&(Idx4%) - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt8%(ArrA&(Idx4%)) = Idx4%
    END IF
  NEXT Idx4%
END SUB

' -----------------------------------------------------------------------------
' PlaceStartingShips - Create starting fleet ships in SHIP.HST for active races
' -----------------------------------------------------------------------------
SUB PlaceStartingShips
  DIM RecPos&
  DIM Spare%
  DIM Spare2%, RecPos2&
  COLOR 10
  PRINT "Do you want the homeworlds to have 2 free ships? (n/y)"
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN TmpVal% = 1
    IF KeyIn$ = "Y" OR KeyIn$ = "y" THEN TmpVal% = 2
  LOOP
  IF TmpVal% = 1 THEN EXIT SUB
  FOR Idx% = 1 TO 2
    FOR Idx2% = 1 TO 11
      TmpVal2% = ModInt15%(Idx2%)
      IF TmpVal2% > 0 THEN
        RecPos2& = 1&
        TmpVal3% = ModInt8%(TmpVal2%)
        DO WHILE ModInt5%(RecPos2&) > 0
          RecPos2& = RecPos2& + 1&
        LOOP
        LoadHullSpec ModInt18%(21 * TmpVal3% + Idx%, 0)
        CurShip.ShipId = RecPos2&
        CurShip.Owner = TmpVal3%
        CurShip.FriendlyCode = "AAA"
        CurShip.Warp = 0
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        CurShip.PosX = ModInt6%(TmpVal2%)
        CurShip.PosY = ModInt7%(TmpVal2%)
        CurShip.EngineId = 6
        CurShip.HullId = ModInt18%(21 * TmpVal3% + Idx%, 0)
        IF CurHull.MaxBeams > 0 THEN
          CurShip.BeamType = 4
          CurShip.BeamCount = CurHull.MaxBeams
        ELSE
          CurShip.BeamType = 0
          CurShip.BeamCount = 0
        END IF
        CurShip.Bays = CurHull.MaxBays
        IF CurHull.MaxTorps > 0 THEN
          CurShip.TorpType = 7
          CurShip.TorpCount = CurHull.MaxTorps
        ELSE
          CurShip.TorpType = 0
          CurShip.TorpCount = 0
        END IF
        CurShip.Ammo = 0
        IF CurHull.MaxBays > 0 OR CurHull.MaxTorps > 0 THEN CurShip.Ammo = CurHull.MaxCargo
        IF CurShip.Ammo > 20 THEN CurShip.Ammo = 20
        CurShip.Mission = 1
        CurShip.PrimaryEnemy = 0
        CurShip.TowTarget = 0
        CurShip.Damage = 0
        CurShip.Crew = CurHull.MaxCrew
        CurShip.Colonists = 0
        CurShip.ShipName = "SHIP " + STR$(RecPos2&)
        CurShip.Neutronium = CurHull.MaxFuel
        CurShip.Tritanium = 0
        CurShip.Duranium = 0
        CurShip.Molybdenum = 0
        FileNum% = FREEFILE
        OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
        RecPos& = 107&
        ModLong& = (RecPos2& - 1&) * RecPos& + 3&
        PUT #FileNum%, ModLong&, CurShip
        CLOSE #FileNum%
        ModInt5%(RecPos2&) = TmpVal3%
      END IF
    NEXT Idx2%
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SetupClassicHomeworlds - Place homeworlds in a classic ring around the cluster
' -----------------------------------------------------------------------------
SUB SetupClassicHomeworlds
  DIM Spare%
  DIM Spare2%
  DIM RecPos&
  DIM Spare3%
  DIM Spare4%, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&
  DIM ArrA%(11)
  RANDOMIZE TIMER
  PRINT "Minimum and Maximum Distances Between All Homeworlds"
  PRINT "  Short range     ( 5 to 200 light years ) "
  PRINT "  Medium range    ( 150 to 900 light years )"
  PRINT "  Long range      ( 200 to 1200 light years )"
  PRINT "  Very Long range ( 400 to 2800 light years )"
  PRINT
  PRINT "      Choose one"
  PRINT "      ( default is medium )"
  PRINT "(short, medium, long, very long ) (S M L V)?"
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  SELECT CASE KeyIn$
  CASE "s", "S"
    PRINT "Very Short range selected ( 5 to 200 light years ) "
    TmpVal% = 25
  CASE "L", "l"
    PRINT " Long range selected ( 200 to 1200 light years )"
    TmpVal% = 600
  CASE "V", "v"
    PRINT " Very Long range selected ( 400 to 2800 light years )"
    TmpVal% = 1400
  CASE ELSE
    PRINT " Medium range selected ( 150 to 900 light years )"
    TmpVal% = 450
  END SELECT
  PRINT
  PRINT
  PRINT "Starting point randomizer:"
  PRINT " This is the point where homeworlds will be placed around"
  PRINT
  PRINT "   <C>enter of universe"
  PRINT "   <R>andom point"
  PRINT "   <E>nter (x,y)"
  PRINT "                       ( C R E ) ?"
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  SELECT CASE KeyIn$
  CASE "C", "c"
    PRINT "<<< Center Selected >>>"
    TmpVal2% = 2000
    TmpVal3% = 2000
  CASE "R", "r"
    PRINT "<<< Random Selected >>>"
    TmpVal2% = RND * 400 + 1800
    TmpVal3% = RND * 400 + 1800
  CASE "E", "e"
    IF ModInt17% = 1 THEN
      PickSingleSpotMouse " Pick the center point of the empires", TmpVal2%, TmpVal3%
    ELSE
      PickSingleSpotKeys " Pick the center point of the empires", TmpVal2%, TmpVal3%
    END IF
    CLS
  CASE ELSE
    PRINT "<<< Center Selected >>>"
    TmpVal2% = 2000
    TmpVal3% = 2000
  END SELECT
  PRINT
  PRINT "Select mineral richness of the homeworlds"
  PRINT " <N>  Normal richness "
  PRINT " <E>  Extra rich"
  KeyIn$ = ""
  TmpVal4% = 0
  DO WHILE TmpVal4% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal5% = 0
        TmpVal4% = 1
        PRINT " >>> NORMAL <<<"
      CASE "E", "e"
        TmpVal5% = 1
        TmpVal4% = 1
        PRINT " >>> EXTRA RICH <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select homeworld Population"
  PRINT " <N>  Normal       ( 250,000 )"
  PRINT " <H>  High       ( 1,000,000 )"
  PRINT " <V>  Very High  ( 3,000,000 )"
  KeyIn$ = ""
  TmpVal4% = 0
  DO WHILE TmpVal4% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal6% = 2500
        TmpVal4% = 1
        PRINT " >>> NORMAL POPULATION <<<"
      CASE "H", "h"
        TmpVal6% = 10000
        TmpVal4% = 1
        PRINT " >>> HIGH POPULATION <<<"
      CASE "V", "v"
        TmpVal6% = 30000
        TmpVal4% = 1
        PRINT " >>> VERY HIGH POPULATION <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select starting money of the homeworlds"
  PRINT " <L>  Low       Money  1000  mc"
  PRINT " <N>  Normal    Money  3700  mc"
  PRINT " <H>  High      Money  5000  mc"
  PRINT " <V>  Very High Money 15000  mc"
  KeyIn$ = ""
  TmpVal4% = 0
  DO WHILE TmpVal4% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "L", "l"
        TmpVal7% = 1000
        PRINT " >>> LOW Money <<<"
        TmpVal4% = 1
      CASE "N", "n"
        TmpVal7% = 3700
        PRINT " >>> Normal Money <<<"
        TmpVal4% = 1
      CASE "H", "h"
        TmpVal7% = 5000
        PRINT " >>> Extra High Money <<<"
        TmpVal4% = 1
      CASE "V", "v"
        TmpVal7% = 15000
        PRINT " >>> Very High Money <<<"
        TmpVal4% = 1
      END SELECT
    END IF
  LOOP
  IF ModInt11%(7) = 1 THEN
    PRINT "Select The Crystal People's Homeworld Climate"
    PRINT "  <1> Normal earth like (  50 C ) "
    PRINT "  <2> Desert like       ( 100 C ) "
    TmpVal8% = 0
    DO WHILE TmpVal8% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        IF KeyIn$ = "1" THEN TmpVal8% = 1
        IF KeyIn$ = "2" THEN TmpVal8% = 2
      END IF
    LOOP
  END IF
  TmpVal9% = RND * 350
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) = 1 THEN
      TmpVal10% = RND * 10 + 1
      DO WHILE ArrA%(TmpVal10%) = 1
        TmpVal10% = RND * 10 + 1
      LOOP
      ArrA%(TmpVal10%) = 1
      TmpVal11% = 30 * TmpVal10% + TmpVal9%
      IF TmpVal11% > 360 THEN TmpVal11% = TmpVal11% - 360
      TmpSng! = TmpVal11% / 57.29577
      RecPos2& = COS(TmpSng!) * TmpVal% + TmpVal2%
      RecPos4& = SIN(TmpSng!) * TmpVal% + TmpVal3%
      RecPos7& = 5000&
      FOR Idx2% = 1 TO 500
        RecPos3& = ModInt6%(Idx2%)
        RecPos5& = ModInt7%(Idx2%)
        RecPos6& = SQR((RecPos2& - RecPos3&) ^ 2# + (RecPos4& - RecPos5&) ^ 2#)
        IF RecPos6& < RecPos7& THEN
          IF ModInt8%(Idx2%) = 0 THEN
            TmpVal4% = Idx2%
            RecPos7& = RecPos6&
          END IF
        END IF
      NEXT Idx2%
      PRINT "Found homeworld for "; DefaultRaceName$(Idx%)
      RecPos& = 85&
      FileNum% = FREEFILE
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (TmpVal4% - 1) * RecPos& + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      CurPlanet.Owner = Idx%
      CurPlanet.SurfNeut = 2000&
      CurPlanet.SurfTrit = 300&
      CurPlanet.SurfDur = 350&
      CurPlanet.SurfMoly = 150&
      CurPlanet.Supplies = 400&
      CurPlanet.CoreNeut = 3000&
      CurPlanet.CoreDur = 2000&
      CurPlanet.CoreTrit = 1000&
      CurPlanet.CoreMoly = 650&
      IF TmpVal5% = 1 THEN
        CurPlanet.CoreNeut = 4000&
        CurPlanet.CoreDur = 3500&
        CurPlanet.CoreTrit = 2000&
        CurPlanet.CoreMoly = 1650&
      END IF
      CurPlanet.Credits = TmpVal7%
      CurPlanet.ColClans = TmpVal6%
      CurPlanet.Mines = 100
      CurPlanet.Factories = 150
      CurPlanet.Defense = 100
      CurPlanet.NativeClans = 0&
      CurPlanet.Temp = 50
      IF Idx% = 7 AND TmpVal8% = 2 THEN CurPlanet.Temp = 0
      CurPlanet.NativeRace = 0
      CurPlanet.NativeGov = 0
      CurPlanet.ColTax = 6
      CurPlanet.DensityNeut = 20
      CurPlanet.DensityDur = 15
      CurPlanet.DensityTrit = 20
      CurPlanet.DensityMoly = 95
      RecPos& = 85&
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (TmpVal4% - 1) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt8%(TmpVal4%) = Idx%
      ModInt15%(Idx%) = TmpVal4%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SetupCrazyIntermix - Place homeworlds and starting colonies in intermixed layout
' -----------------------------------------------------------------------------
SUB SetupCrazyIntermix
  DIM ArrA%(11)
  DIM RecPos&
  DIM RecPos2&
  DIM RecPos3&
  DIM RecPos4&
  DIM Idx&
  DIM RecPos5&
  IF ModInt17% = 1 THEN
    PickMultiSpotsMouse "Choose homeworlds locations"
  ELSE
    PickMultiSpotsKeys "Choose homeworlds locations"
  END IF
  CLS
  PRINT " Select option to place the races on the spots you picked: "
  PRINT " <1> Random"
  PRINT " <2> Place races in the order picked"
  PRINT " <1> <2> ?"
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "1" THEN TmpVal% = 1
    IF KeyIn$ = "2" THEN TmpVal% = 2
  LOOP
  FOR Idx2% = 1 TO 11
    IF ModInt11%(Idx2%) > 0 THEN
      TmpVal2% = 0
      CurRow% = RND * 11
      IF CurRow% < 1 THEN CurRow% = 1
      IF CurRow% > 11 THEN CurRow% = 11
      IF TmpVal% = 2 THEN CurRow% = 11
      DO WHILE TmpVal2% = 0
        RecPos3& = 10000000
        IF CurRow% < 1 THEN CurRow% = 11
        IF ModInt13%(CurRow%) > 0 THEN
          FOR Idx3% = 1 TO 500
            RecPos& = ModInt13%(CurRow%) - ModInt6%(Idx3%)
            RecPos2& = ModInt14%(CurRow%) - ModInt7%(Idx3%)
            RecPos4& = RecPos& ^ 2# + RecPos2& ^ 2#
            IF RecPos4& < RecPos3& THEN
              TmpVal3% = 0
              FOR Idx4% = 1 TO 11
                IF ArrA%(Idx4%) = Idx3% THEN TmpVal3% = 1
              NEXT Idx4%
              IF TmpVal3% = 0 THEN
                RecPos3& = RecPos4&
                ArrA%(Idx2%) = Idx3%
                TmpVal2% = 1
              END IF
            END IF
          NEXT Idx3%
        END IF
        ModInt13%(CurRow%) = 0
        ModInt14%(CurRow%) = 0
        CurRow% = CurRow% - 1
        IF TmpVal2% = 1 THEN PRINT "Found nearest Planet. . ."; DefaultRaceName$(Idx2%)
        ModInt15%(Idx2%) = ArrA%(Idx2%)
        ModInt8%(ArrA%(Idx2%)) = Idx2%
      LOOP
    END IF
  NEXT Idx2%
  DO WHILE Idx& < 1& OR Idx& > 45&
    CLS
    COLOR 10
    PRINT " Enter number of worlds that each race controls"
    PRINT " Must be more then 0 but less then 46"
    INPUT Idx&
  LOOP
  FOR Idx5% = 1 TO 11
    IF Idx& > 1& AND ModInt11%(Idx5%) THEN
      PRINT
      PRINT DefaultRaceName$(Idx5%); " :  ";
      PRINT " Finding planet number :";
      CurCol% = POS(0)
      CurRow% = CSRLIN
      FOR Idx6% = 2 TO Idx&
        RecPos3& = 10000000
        RecPos5& = 0&
        FOR Idx2% = 1 TO 500
          IF ModInt8%(Idx2%) = 0 THEN
            RecPos& = ModInt6%(ArrA%(Idx5%)) - ModInt6%(Idx2%)
            RecPos2& = ModInt7%(ArrA%(Idx5%)) - ModInt7%(Idx2%)
            RecPos4& = RecPos& ^ 2# + RecPos2& ^ 2#
            IF RecPos4& < RecPos3& THEN
              RecPos3& = RecPos4&
              RecPos5& = Idx2%
            END IF
          END IF
        NEXT Idx2%
        ModInt8%(RecPos5&) = Idx5%
        LOCATE CurRow%, CurCol%
        PRINT Idx6%;
      NEXT Idx6%
    END IF
  NEXT Idx5%
  PRINT
  PRINT "Building Up Planets"
  PRINT "Making planet slot: ";
  CurCol% = POS(0)
  CurRow% = CSRLIN
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    IF ModInt8%(Idx&) > 0 THEN
      LOCATE CurRow%, CurCol%
      PRINT Idx&;
      TmpVal4% = 85
      ModLong& = (Idx& - 1&) * TmpVal4% + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CurPlanet.Owner = ModInt8%(Idx&)
      CurPlanet.ColClans = 1000&
      CurPlanet.Factories = 100
      CurPlanet.Mines = 10
      CurPlanet.Defense = 5
      CurPlanet.ColTax = 5
      FOR Idx3% = 1 TO 3
        MID$(CurPlanet.FriendlyCode, Idx3%, 1) = LTRIM$(STR$(INT(RND * 9)))
      NEXT Idx3%
      TmpVal4% = 85
      ModLong& = (Idx& - 1&) * TmpVal4% + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  PRINT
  PRINT
  PRINT "Select mineral richness of the homeworlds"
  PRINT " <N>  Normal richness "
  PRINT " <E>  Extra rich"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal5% = 0
        RecPos5& = 1&
        PRINT " >>> NORMAL <<<"
      CASE "E", "e"
        TmpVal5% = 1
        RecPos5& = 1&
        PRINT " >>> EXTRA RICH <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select Homeworld Population"
  PRINT " <N>  Normal       ( 250,000 )"
  PRINT " <H>  High       ( 1,000,000 )"
  PRINT " <V>  Very High  ( 3,000,000 )"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "N", "n"
        TmpVal6% = 2500
        RecPos5& = 1&
        PRINT " >>> NORMAL POPULATION <<<"
      CASE "H", "h"
        TmpVal6% = 10000
        RecPos5& = 1&
        PRINT " >>> HIGH POPULATION <<<"
      CASE "V", "v"
        TmpVal6% = 30000
        RecPos5& = 1&
        PRINT " >>> VERY HIGH POPULATION <<<"
      END SELECT
    END IF
  LOOP
  PRINT
  PRINT "Select starting money of the homeworlds"
  PRINT " <L>  Low       Money  1000  mc"
  PRINT " <N>  Normal    Money  3700  mc"
  PRINT " <H>  High      Money  5000  mc"
  PRINT " <V>  Very High Money 15000  mc"
  KeyIn$ = ""
  RecPos5& = 0&
  DO WHILE RecPos5& = 0&
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE "L", "l"
        TmpVal7% = 1000
        PRINT " >>> LOW Money <<<"
        RecPos5& = 1&
      CASE "N", "n"
        TmpVal7% = 3700
        PRINT " >>> Normal Money <<<"
        RecPos5& = 1&
      CASE "H", "h"
        TmpVal7% = 5000
        PRINT " >>> Extra High Money <<<"
        RecPos5& = 1&
      CASE "V", "v"
        TmpVal7% = 15000
        PRINT " >>> Very High Money <<<"
        RecPos5& = 1&
      END SELECT
    END IF
  LOOP
  IF ModInt11%(7) = 1 THEN
    PRINT "Select The Crystal People's Homeworld Climate"
    PRINT "  <1> Normal earth like (  50 C ) "
    PRINT "  <2> Desert like       ( 100 C ) "
    TmpVal8% = 0
    DO WHILE TmpVal8% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        IF KeyIn$ = "1" THEN TmpVal8% = 1
        IF KeyIn$ = "2" THEN TmpVal8% = 2
      END IF
    LOOP
  END IF
  FOR Idx5% = 1 TO 11
    IF ModInt11%(Idx5%) = 1 THEN
      RecPos5& = ModInt15%(Idx5%)
      PRINT "Found homeworld for "; DefaultRaceName$(Idx5%)
      TmpVal4% = 85
      FileNum% = FREEFILE
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (RecPos5& - 1&) * TmpVal4% + 3&
      GET #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      CurPlanet.Owner = Idx5%
      CurPlanet.SurfNeut = 2000&
      CurPlanet.SurfTrit = 300&
      CurPlanet.SurfDur = 350&
      CurPlanet.SurfMoly = 150&
      CurPlanet.Supplies = 400&
      CurPlanet.CoreNeut = 23000&
      CurPlanet.CoreDur = 2000&
      CurPlanet.CoreTrit = 1000&
      CurPlanet.CoreMoly = 650&
      IF TmpVal5% = 1 THEN
        CurPlanet.CoreNeut = 50000
        CurPlanet.CoreDur = 3500&
        CurPlanet.CoreTrit = 2000&
        CurPlanet.CoreMoly = 1650&
      END IF
      CurPlanet.Credits = TmpVal7%
      CurPlanet.ColClans = TmpVal6%
      CurPlanet.Mines = 100
      CurPlanet.Factories = 150
      CurPlanet.Defense = 100
      CurPlanet.NativeClans = 0&
      CurPlanet.Temp = 50
      IF Idx5% = 7 AND TmpVal8% = 2 THEN CurPlanet.Temp = 0
      CurPlanet.NativeRace = 0
      CurPlanet.NativeGov = 0
      CurPlanet.ColTax = 6
      CurPlanet.DensityNeut = 20
      CurPlanet.DensityDur = 15
      CurPlanet.DensityTrit = 20
      CurPlanet.DensityMoly = 95
      TmpVal4% = 85
      OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
      ModLong& = (RecPos5& - 1&) * TmpVal4% + 3&
      PUT #FileNum%, ModLong&, CurPlanet
      CLOSE #FileNum%
      ModInt8%(RecPos5&) = Idx5%
    END IF
  NEXT Idx5%
END SUB

' -----------------------------------------------------------------------------
' LoadHullSpec - Read hull specification from HULLSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadHullSpec (Arg%)
  IF Arg% < 1 THEN
    PRINT "ERROR! Impossible Hull specs!";
    EXIT SUB
  END IF
  TmpVal% = 60
  ModLong& = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, ModLong&, CurHull
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DrawVectorText - Render a string using the built-in vector font at (X,Y)
' -----------------------------------------------------------------------------
SUB DrawVectorText (TextArg$, Arg%, Arg2%)
  TmpVal% = LEN(TextArg$)
  IF TmpVal% = 0 THEN EXIT SUB
  TmpVal2% = Arg%
  TmpVal3% = Arg%
  FOR Idx% = 1 TO TmpVal%
    TmpVal4% = ASC(MID$(TextArg$, Idx%, 1)) - 32
    IF TmpVal4% = 0 THEN
      TmpVal3% = TmpVal3% + 13
    ELSE
      IF TmpVal4% > 0 AND TmpVal4% < 96 THEN TmpVal3% = ModInt9%(TmpVal4%, 1) + TmpVal3% + 1
    END IF
  NEXT Idx%
  IF TmpVal% = 1 THEN TmpVal3% = Arg% + 16
  IF ModInt2% = 1 THEN LINE (Arg%, Arg2%)-(TmpVal3%, Arg2% + 15), ModInt4%, BF
  IF ModInt2% = 2 THEN LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 5, Arg2% + 19), ModInt4%, BF
  FOR Idx% = 1 TO TmpVal%
    TmpVal5% = ASC(MID$(TextArg$, Idx%, 1))
    TmpVal6% = 0
    DrawVectorChar TmpVal2%, Arg2%, TmpVal5%, TmpVal6%
    TmpVal2% = TmpVal2% + TmpVal6% + 1
  NEXT Idx%
  IF TmpVal% = 1 THEN TmpVal2% = Arg% + 16
  IF ModInt3% = 1 THEN
    LINE (Arg% - 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% - 1), 15
    LINE (Arg% - 2, Arg2% - 1)-(Arg% - 2, Arg2% + 17), 7
    LINE (Arg% - 2, Arg2% + 17)-(TmpVal3% + 2, Arg2% + 17), 0
    LINE (TmpVal3% + 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% + 17), 0
  END IF
  IF ModInt3% = 2 THEN
    LINE (Arg% - 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% - 5), 15
    LINE (Arg% - 4, Arg2% - 5)-(Arg% - 4, Arg2% + 19), 7
    LINE (Arg% - 4, Arg2% + 19)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (TmpVal3% + 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (Arg% - 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% - 6), 7
    LINE (Arg% - 5, Arg2% - 6)-(Arg% - 5, Arg2% + 20), 7
    LINE (Arg% - 5, Arg2% + 20)-(TmpVal3% + 5, Arg2% + 20), 0
    LINE (TmpVal3% + 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% + 20), 0
    IF ModInt2% = 1 THEN LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 6, Arg2% + 21), ModInt4%, B
  END IF
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' DrawStatusBanner - Display status text across the VGA map screen
' -----------------------------------------------------------------------------
SUB DrawStatusBanner (TextArg$)
  FOR Idx& = 1 TO 16&
    ModLong2&(Idx&) = 2# ^ (Idx& - 1&)
  NEXT Idx&
  FileNum& = FREEFILE
  OPEN TextArg$ FOR BINARY AS #FileNum&
  FOR Idx& = 1 TO 96&
    FOR Idx2& = 1 TO 16&
      GET #FileNum&,, ModInt10%(Idx&, Idx2&)
    NEXT Idx2&
  NEXT Idx&
  CLOSE #FileNum&
  FOR Idx& = 1 TO 96&
    PRINT CHR$(Idx& + 32&);
    RecPos& = 0&
    RecPos2& = 1&
    RecPos3& = 1&
    RecPos4& = 1&
    FOR Idx3& = 1 TO 16&
      FOR Idx4& = 1 TO 16&
        IF ModInt10%(Idx&, Idx3&) AND ModLong2&(Idx4&) THEN
          IF Idx4& > RecPos4& THEN RecPos4& = Idx4&
        END IF
      NEXT Idx4&
      IF ModInt10%(Idx&, Idx3&) <> 0 THEN
        RecPos3& = Idx3&
        RecPos& = 1&
      END IF
      IF RecPos& = 0& AND ModInt10%(Idx&, Idx3&) = 0 THEN RecPos2& = Idx3&
    NEXT Idx3&
    ModInt9%(Idx&, 1) = RecPos4&
    ModInt9%(Idx&, 2) = RecPos2&
    ModInt9%(Idx&, 3) = RecPos3&
  NEXT Idx&
  PRINT
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' CheckRaceNamesFile - Verify or initialize RACE.NM race names file
' -----------------------------------------------------------------------------
SUB CheckRaceNamesFile
  DIM FixedBuf AS STRING * 1
  FileNum% = FREEFILE
  OPEN "RACE.NM" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "RACE.NM" FOR BINARY AS #FileNum2%
  FOR Idx% = 1 TO LOF(FileNum%)
    GET #FileNum%, Idx%, FixedBuf
    PUT #FileNum2%, Idx%, FixedBuf
  NEXT Idx%
  CLOSE #FileNum2%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' PickMultiSpotsMouse - Select multiple race starting spots on star map via mouse
' -----------------------------------------------------------------------------
SUB PickMultiSpotsMouse (TextArg$)
LocLbl:
  FOR Idx% = 1 TO 11
    TmpVal% = TmpVal% + ModInt11%(Idx%)
  NEXT Idx%
  CLS
  LINE (120, 1)-(521, 401), 11, B
  LOCATE 28, 1
  COLOR 10
  PRINT "Races remaining "; TmpVal%; "  ";
  LOCATE 27, 1
  PRINT TextArg$
  FOR Idx% = 1 TO 500
    TmpVal2% = (ModInt6%(Idx%) - 2000) / 5! + 320
    TmpVal3% = 201 - (ModInt7%(Idx%) - 2000) / 5!
    PSET (TmpVal2%, TmpVal3%), 15
  NEXT Idx%
  MouseShowAlt
  DO WHILE TmpVal% > 0
    MouseGetStatus TmpVal4%, TmpVal5%, TmpVal6%
    IF TmpVal4% > 0 THEN
      IF TmpVal5% > 120 AND TmpVal5% < 520 THEN
        IF TmpVal6% > 1 AND TmpVal6% < 401 THEN
          MouseHide
          ModInt13%(TmpVal%) = 5 * TmpVal5% + 400
          ModInt14%(TmpVal%) = (400 - TmpVal6%) * 5 + 995
          LINE (TmpVal5% - 3, TmpVal6%)-(TmpVal5% + 3, TmpVal6%), 12
          LINE (TmpVal5%, TmpVal6% - 3)-(TmpVal5%, TmpVal6% + 3), 12
          COLOR 10
          LOCATE 29, 1
          PRINT "Last Picked ( "; ModInt13%(TmpVal%); " , "; ModInt14%(TmpVal%); ")";
          TmpVal% = TmpVal% - 1
          LOCATE 28, 1
          PRINT "Races remaining "; TmpVal%; "  ";
          MouseShowAlt
        END IF
      END IF
    END IF
  LOOP
  MouseHide
  LOCATE 27, 1
  PRINT STRING$(79, 32);
  LOCATE 27, 10
  COLOR 15
  PRINT " Use these locations? (n/y) ";
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN GOTO LocLbl
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN EXIT SUB
  LOOP
END SUB

' -----------------------------------------------------------------------------
' PickMultiSpotsKeys - Select multiple race starting spots on star map via keyboard
' -----------------------------------------------------------------------------
SUB PickMultiSpotsKeys (TextArg$)
  DIM ArrA%(50)
  TmpVal% = 300
  TmpVal2% = 200
LocLbl2:
  FOR Idx% = 1 TO 11
    TmpVal3% = TmpVal3% + ModInt11%(Idx%)
  NEXT Idx%
  CLS
  LINE (120, 1)-(521, 401), 11, B
  LOCATE 28, 1
  COLOR 10
  PRINT "Races remaining "; TmpVal3%; "  ";
  LOCATE 27, 1
  PRINT TextArg$
  LOCATE 28, 40
  PRINT "<Enter>  and  Arrow Keys";
  FOR Idx% = 1 TO 500
    TmpVal4% = (ModInt6%(Idx%) - 2000) / 5! + 320
    TmpVal5% = 201 - (ModInt7%(Idx%) - 2000) / 5!
    PSET (TmpVal4%, TmpVal5%), 15
  NEXT Idx%
  GOSUB SubLoc
  DO WHILE TmpVal3% > 0
    KeyIn$ = INKEY$
    TmpVal6% = 0
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE CHR$(0) + CHR$(72)
        IF TmpVal2% > 7 THEN
          TmpVal2% = TmpVal2% - 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(80)
        IF TmpVal2% < 394 THEN
          TmpVal2% = TmpVal2% + 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(75)
        IF TmpVal% > 123 THEN
          TmpVal% = TmpVal% - 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(77)
        IF TmpVal% < 517 THEN
          TmpVal% = TmpVal% + 3
          TmpVal6% = 1
        END IF
      CASE CHR$(13), " "
        TmpVal6% = 2
      END SELECT
    END IF
    IF TmpVal6% = 1 THEN
      GOSUB SubLoc2
      GOSUB SubLoc
    END IF
    IF TmpVal6% = 2 THEN
      GOSUB SubLoc2
      ModInt13%(TmpVal3%) = 5 * TmpVal% + 400
      ModInt14%(TmpVal3%) = (400 - TmpVal2%) * 5 + 995
      LINE (TmpVal% - 3, TmpVal2%)-(TmpVal% + 3, TmpVal2%), 12
      LINE (TmpVal%, TmpVal2% - 3)-(TmpVal%, TmpVal2% + 3), 12
      GOSUB SubLoc
      COLOR 10
      LOCATE 29, 1
      PRINT "Last Picked ( "; ModInt13%(TmpVal3%); " , "; ModInt14%(TmpVal3%); ")";
      TmpVal3% = TmpVal3% - 1
      LOCATE 28, 1
      PRINT "Races remaining "; TmpVal3%; "  ";
    END IF
  LOOP
  LOCATE 27, 1
  PRINT STRING$(79, 32);
  LOCATE 27, 10
  COLOR 15
  PRINT " Use these locations? (n/y) ";
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN GOTO LocLbl2
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN EXIT SUB
  LOOP
  EXIT SUB
SubLoc:
  GET (TmpVal% - 3, TmpVal2% - 3)-(TmpVal% + 4, TmpVal2% + 4), ArrA%(1)
  LINE (TmpVal%, TmpVal2% - 3)-(TmpVal%, TmpVal2% + 3), 14
  LINE (TmpVal% - 3, TmpVal2%)-(TmpVal% + 3, TmpVal2%), 14
  TmpVal7% = TmpVal%
  TmpVal8% = TmpVal2%
  RETURN
SubLoc2:
  LINE (TmpVal7% - 3, TmpVal8% - 3)-(TmpVal7% + 4, TmpVal8% + 4), 0, BF
  PUT (TmpVal7% - 3, TmpVal8% - 3), ArrA%(1)
  RETURN
END SUB

' -----------------------------------------------------------------------------
' PickSingleSpotMouse - Select a single starting coordinate on star map via mouse
' -----------------------------------------------------------------------------
SUB PickSingleSpotMouse (TextArg$, Arg%, Arg2%)
LocLbl3:
  CLS
  LINE (120, 1)-(521, 401), 11, B
  LOCATE 27, 1
  PRINT TextArg$
  FOR Idx% = 1 TO 500
    TmpVal% = (ModInt6%(Idx%) - 2000) / 5! + 320
    TmpVal2% = 201 - (ModInt7%(Idx%) - 2000) / 5!
    PSET (TmpVal%, TmpVal2%), 15
  NEXT Idx%
  MouseShowAlt
  TmpVal3% = 0
  DO WHILE TmpVal3% = 0
    MouseGetStatus TmpVal4%, TmpVal5%, TmpVal6%
    IF TmpVal4% > 0 THEN
      IF TmpVal5% > 120 AND TmpVal5% < 520 THEN
        IF TmpVal6% > 1 AND TmpVal6% < 401 THEN
          MouseHide
          Arg% = 5 * TmpVal5% + 400
          Arg2% = (400 - TmpVal6%) * 5 + 995
          LINE (TmpVal5% - 3, TmpVal6%)-(TmpVal5% + 3, TmpVal6%), 12
          LINE (TmpVal5%, TmpVal6% - 3)-(TmpVal5%, TmpVal6% + 3), 12
          COLOR 10
          LOCATE 29, 1
          PRINT "Picked ( "; Arg%; " , "; Arg2%; ")";
          TmpVal3% = 1
          MouseShowAlt
        END IF
      END IF
    END IF
  LOOP
  MouseHide
  LOCATE 27, 1
  PRINT STRING$(79, 32);
  LOCATE 27, 10
  COLOR 15
  PRINT " Use this location? (n/y) ";
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN GOTO LocLbl3
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN EXIT SUB
  LOOP
END SUB

' -----------------------------------------------------------------------------
' PickSingleSpotKeys - Select a single starting coordinate on star map via keyboard
' -----------------------------------------------------------------------------
SUB PickSingleSpotKeys (TextArg$, Arg%, Arg2%)
  DIM ArrA%(50)
  TmpVal% = 300
  TmpVal2% = 200
LocLbl4:
  TmpVal3% = 1
  CLS
  LINE (120, 1)-(521, 401), 11, B
  LOCATE 28, 1
  COLOR 10
  LOCATE 27, 1
  PRINT TextArg$
  LOCATE 28, 40
  PRINT "<Enter>  and  Arrow Keys";
  FOR Idx% = 1 TO 500
    TmpVal4% = (ModInt6%(Idx%) - 2000) / 5! + 320
    TmpVal5% = 201 - (ModInt7%(Idx%) - 2000) / 5!
    PSET (TmpVal4%, TmpVal5%), 15
  NEXT Idx%
  GOSUB SubLoc3
  DO WHILE TmpVal3% > 0
    KeyIn$ = INKEY$
    TmpVal6% = 0
    IF KeyIn$ <> "" THEN
      SELECT CASE KeyIn$
      CASE CHR$(0) + CHR$(72)
        IF TmpVal2% > 7 THEN
          TmpVal2% = TmpVal2% - 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(80)
        IF TmpVal2% < 394 THEN
          TmpVal2% = TmpVal2% + 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(75)
        IF TmpVal% > 123 THEN
          TmpVal% = TmpVal% - 3
          TmpVal6% = 1
        END IF
      CASE CHR$(0) + CHR$(77)
        IF TmpVal% < 517 THEN
          TmpVal% = TmpVal% + 3
          TmpVal6% = 1
        END IF
      CASE CHR$(13), " "
        TmpVal6% = 2
      END SELECT
    END IF
    IF TmpVal6% = 1 THEN
      GOSUB SubLoc4
      GOSUB SubLoc3
    END IF
    IF TmpVal6% = 2 THEN
      GOSUB SubLoc4
      Arg% = 5 * TmpVal% + 400
      Arg2% = (400 - TmpVal2%) * 5 + 995
      LINE (TmpVal% - 3, TmpVal2%)-(TmpVal% + 3, TmpVal2%), 12
      LINE (TmpVal%, TmpVal2% - 3)-(TmpVal%, TmpVal2% + 3), 12
      GOSUB SubLoc3
      COLOR 10
      LOCATE 29, 1
      PRINT "Last Picked ( "; Arg%; " , "; Arg2%; ")";
      TmpVal3% = 0
    END IF
  LOOP
  LOCATE 27, 1
  PRINT STRING$(79, 32);
  LOCATE 27, 10
  COLOR 15
  PRINT " Use these locations? (n/y) ";
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN GOTO LocLbl4
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN EXIT SUB
  LOOP
  EXIT SUB
SubLoc3:
  GET (TmpVal% - 3, TmpVal2% - 3)-(TmpVal% + 4, TmpVal2% + 4), ArrA%(1)
  LINE (TmpVal%, TmpVal2% - 3)-(TmpVal%, TmpVal2% + 3), 14
  LINE (TmpVal% - 3, TmpVal2%)-(TmpVal% + 3, TmpVal2%), 14
  TmpVal7% = TmpVal%
  TmpVal8% = TmpVal2%
  RETURN
SubLoc4:
  LINE (TmpVal7% - 3, TmpVal8% - 3)-(TmpVal7% + 4, TmpVal8% + 4), 0, BF
  PUT (TmpVal7% - 3, TmpVal8% - 3), ArrA%(1)
  RETURN
END SUB

' -----------------------------------------------------------------------------
' GeneratePlanets - Populate all 500 planets in PDATA.HST with minerals and natives
' -----------------------------------------------------------------------------
SUB GeneratePlanets
  DIM RecPos&
  DIM Idx&
  DIM CurCol&
  RANDOMIZE TIMER
  PRINT "Do you want the planetary friendly codes randomized? (y/n)"
  TmpVal% = 0
  TmpVal2% = 0
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN
      TmpVal% = 1
      PRINT "All planetary friendly codes set to: AAA"
    END IF
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN
      TmpVal% = 1
      TmpVal2% = 1
    END IF
  LOOP
  CLS
  PRINT
  PRINT "  Minerals on all non-homeworld planets"
  PRINT
  PRINT "  <1> Random rare"
  PRINT "  <2> Random normal"
  PRINT "  <3> Random rich"
  PRINT "  <4> All the same and rare, no natives"
  PRINT "  <5> All the same and normal, no natives"
  PRINT "  <6> All the same and rich, no natives"
  DO WHILE TmpVal3% = 0
    KeyIn$ = INKEY$
    TmpVal3% = VAL(KeyIn$)
    IF TmpVal3% > 6 THEN TmpVal3% = 0
  LOOP
  CurPlanet.Owner = 0
  CurPlanet.PlanetId = 0
  CurPlanet.FriendlyCode = "MOO"
  CurPlanet.Mines = 0
  CurPlanet.Factories = 0
  CurPlanet.Defense = 0
  CurPlanet.SurfNeut = 0&
  CurPlanet.SurfTrit = 0&
  CurPlanet.SurfDur = 0&
  CurPlanet.SurfMoly = 0&
  CurPlanet.ColClans = 0&
  CurPlanet.Supplies = 0&
  TmpVal4% = 0
  CurPlanet.CoreNeut = 0&
  CurPlanet.CoreTrit = 0&
  CurPlanet.CoreDur = 0&
  CurPlanet.CoreMoly = 0&
  CurPlanet.DensityNeut = 0
  CurPlanet.DensityTrit = 0
  CurPlanet.DensityDur = 0
  CurPlanet.DensityMoly = 0
  CurPlanet.ColTax = 0
  CurPlanet.NativeTax = 0
  CurPlanet.ColHappy = 80
  CurPlanet.NativeHappy = 80
  CurPlanet.NativeGov = 0
  CurPlanet.NativeClans = 0&
  CurPlanet.NativeRace = 0
  CurPlanet.Temp = 0
  CurPlanet.BuildBase = 0
  PRINT "Making new planet host data file"
  PRINT "Now making slots for 500 planets"
  PRINT "Making planet slot: ";
  CurCol& = POS(0)
  CurRow% = CSRLIN
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    ModInt8%(Idx&) = 0
    LOCATE CurRow%, CurCol&
    PRINT Idx&;
    CurPlanet.PlanetId = Idx&
    CurPlanet.Owner = 0
    CurPlanet.FriendlyCode = "AAA"
    IF TmpVal2% = 1 THEN
      FOR Idx2% = 1 TO 3
        MID$(CurPlanet.FriendlyCode, Idx2%, 1) = LTRIM$(STR$(INT(RND * 9)))
      NEXT Idx2%
    END IF
    SELECT CASE TmpVal3%
    CASE 1
      CurPlanet.SurfNeut = RND * 250
      CurPlanet.SurfTrit = RND * 50
      CurPlanet.SurfDur = RND * 40
      CurPlanet.SurfMoly = RND * 25
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = RND * 700
      IF INT(RND * 4) = 2! THEN CurPlanet.CoreNeut = RND * 2000
      CurPlanet.CoreTrit = RND * 500
      IF INT(RND * 5) = 2! THEN CurPlanet.CoreTrit = RND * 2000
      CurPlanet.CoreDur = RND * 500
      IF INT(RND * 6) = 2! THEN CurPlanet.CoreDur = RND * 2000
      CurPlanet.CoreMoly = RND * 200
      IF INT(RND * 7) = 2! THEN CurPlanet.CoreMoly = RND * 2000
      CurPlanet.DensityNeut = RND * 50 + 40
      CurPlanet.DensityTrit = RND * 50 + 40
      CurPlanet.DensityDur = RND * 50 + 40
      CurPlanet.DensityMoly = RND * 50 + 40
      IF RND < .6 THEN
        CurPlanet.NativeGov = 0
        CurPlanet.NativeClans = 0&
        CurPlanet.NativeRace = 0
      ELSE
        CurPlanet.NativeGov = RND * 8 + 1
        CurPlanet.NativeClans = RND * 90000#
        CurPlanet.NativeRace = RND * 8 + 1
      END IF
      CurPlanet.Temp = RND * 100
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    CASE 2
      CurPlanet.SurfNeut = RND * 250
      CurPlanet.SurfTrit = RND * 50
      CurPlanet.SurfDur = RND * 40
      CurPlanet.SurfMoly = RND * 25
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = RND * 700
      IF INT(RND * 4) = 2! THEN CurPlanet.CoreNeut = RND * 12000
      CurPlanet.CoreTrit = RND * 500
      IF INT(RND * 5) = 2! THEN CurPlanet.CoreTrit = RND * 12000
      CurPlanet.CoreDur = RND * 500
      IF INT(RND * 6) = 2! THEN CurPlanet.CoreDur = RND * 12000
      CurPlanet.CoreMoly = RND * 200
      IF INT(RND * 7) = 2! THEN CurPlanet.CoreMoly = RND * 12000
      CurPlanet.DensityNeut = RND * 90 + 10
      CurPlanet.DensityTrit = RND * 90 + 10
      CurPlanet.DensityDur = RND * 90 + 10
      CurPlanet.DensityMoly = RND * 90 + 10
      IF RND < .5 THEN
        CurPlanet.NativeGov = 0
        CurPlanet.NativeClans = 0&
        CurPlanet.NativeRace = 0
      ELSE
        CurPlanet.NativeGov = RND * 8 + 1
        CurPlanet.NativeClans = RND * 90000#
        CurPlanet.NativeRace = RND * 8 + 1
      END IF
      CurPlanet.Temp = RND * 100
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    CASE 3
      CurPlanet.SurfNeut = RND * 350
      CurPlanet.SurfTrit = RND * 150
      CurPlanet.SurfDur = RND * 140
      CurPlanet.SurfMoly = RND * 125
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = RND * 1400
      IF INT(RND * 4) = 2! THEN CurPlanet.CoreNeut = RND * 16000
      CurPlanet.CoreTrit = RND * 1000
      IF INT(RND * 5) = 2! THEN CurPlanet.CoreTrit = RND * 16000
      CurPlanet.CoreDur = RND * 1000
      IF INT(RND * 6) = 2! THEN CurPlanet.CoreDur = RND * 16000
      CurPlanet.CoreMoly = RND * 1000
      IF INT(RND * 7) = 2! THEN CurPlanet.CoreMoly = RND * 16000
      CurPlanet.DensityNeut = RND * 90 + 10
      CurPlanet.DensityTrit = RND * 90 + 10
      CurPlanet.DensityDur = RND * 90 + 10
      CurPlanet.DensityMoly = RND * 90 + 10
      IF RND < .4 THEN
        CurPlanet.NativeGov = 0
        CurPlanet.NativeClans = 0&
        CurPlanet.NativeRace = 0
      ELSE
        CurPlanet.NativeGov = RND * 8 + 1
        CurPlanet.NativeClans = RND * 90000#
        CurPlanet.NativeRace = RND * 8 + 1
      END IF
      CurPlanet.Temp = RND * 100
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    CASE 4
      CurPlanet.SurfNeut = 250&
      CurPlanet.SurfTrit = 50&
      CurPlanet.SurfDur = 40&
      CurPlanet.SurfMoly = 25&
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = 500&
      CurPlanet.CoreTrit = 300&
      CurPlanet.CoreDur = 300&
      CurPlanet.CoreMoly = 200&
      CurPlanet.DensityNeut = 70
      CurPlanet.DensityTrit = 70
      CurPlanet.DensityDur = 70
      CurPlanet.DensityMoly = 70
      CurPlanet.Temp = 50
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    CASE 5
      CurPlanet.SurfNeut = 450&
      CurPlanet.SurfTrit = 150&
      CurPlanet.SurfDur = 140&
      CurPlanet.SurfMoly = 125&
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = 800&
      CurPlanet.CoreTrit = 600&
      CurPlanet.CoreDur = 600&
      CurPlanet.CoreMoly = 400&
      CurPlanet.DensityNeut = 50
      CurPlanet.DensityTrit = 50
      CurPlanet.DensityDur = 50
      CurPlanet.DensityMoly = 50
      CurPlanet.Temp = 50
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    CASE 6
      CurPlanet.SurfNeut = 850&
      CurPlanet.SurfTrit = 250&
      CurPlanet.SurfDur = 240&
      CurPlanet.SurfMoly = 225&
      CurPlanet.Credits = 0&
      CurPlanet.CoreNeut = 1500&
      CurPlanet.CoreTrit = 900&
      CurPlanet.CoreDur = 900&
      CurPlanet.CoreMoly = 900&
      CurPlanet.DensityNeut = 40
      CurPlanet.DensityTrit = 40
      CurPlanet.DensityDur = 40
      CurPlanet.DensityMoly = 40
      CurPlanet.Temp = 50
      RecPos& = 85&
      ModLong& = (Idx& - 1&) * RecPos& + 3&
      PUT #FileNum%, ModLong&, CurPlanet
    END SELECT
  NEXT Idx&
  CLOSE #FileNum%
  PRINT
  PRINT "Host planet data file completed"
  PRINT
END SUB

' -----------------------------------------------------------------------------
' DrawVectorChar - Render a single character glyph using DRAW strokes
' -----------------------------------------------------------------------------
SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
  IF Arg3% = 32 THEN Arg4% = 12
  IF Arg3% < 33 OR Arg3% > 128 THEN EXIT SUB
  DIM Spare%, Spare2%, Spare3%, Spare4%
  TmpVal% = Arg3% - 32
  Arg4% = ModInt9%(TmpVal%, 1)
  FOR Idx% = ModInt9%(TmpVal%, 2) TO ModInt9%(TmpVal%, 3)
    FOR Idx2% = 1 TO Arg4%
      IF ModInt10%(97 * Idx% + TmpVal%, 0) AND ModLong2&(Idx2%) THEN
        PSET (Arg% + Idx2%, Arg2% + Idx%), ModInt%
      END IF
    NEXT Idx2%
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' DefaultRaceName$ - Return built-in race name for player number 0..11
' -----------------------------------------------------------------------------
FUNCTION DefaultRaceName$ (Arg%)
  SELECT CASE Arg%
  CASE 0
    TmpStr$ = "NONE"
  CASE 1
    TmpStr$ = "The Solar Fed"
  CASE 2
    TmpStr$ = "The Lizards"
  CASE 3
    TmpStr$ = "The Bird Men"
  CASE 4
    TmpStr$ = "The Fascists"
  CASE 5
    TmpStr$ = "The Privateers"
  CASE 6
    TmpStr$ = "The Cyborgs"
  CASE 7
    TmpStr$ = "The Crystal People"
  CASE 8
    TmpStr$ = "The Evil Empire"
  CASE 9
    TmpStr$ = "The Robots"
  CASE 10
    TmpStr$ = "The Rebels"
  CASE 11
    TmpStr$ = "The Colonies"
  END SELECT
  DefaultRaceName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' InitGenHst - Initialize GEN.HST turn header and player state flags
' -----------------------------------------------------------------------------
SUB InitGenHst
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    ModLong& = Idx% * 2 + 45
    PUT #FileNum%, ModLong&, ModInt11%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' SaveUniverseMeta - Write XYPLAN.DAT, XYPLAN.HST, OLDFIG.HST, and REFDATA.HST
' -----------------------------------------------------------------------------
SUB SaveUniverseMeta
  PRINT "Saving Planet X,Y's"
  FileNum% = FREEFILE
  OPEN GameDir$ + "XYPLAN.DAT" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    ModLong& = 6 * Idx% - 5
    TmpVal% = 6 * Idx% - 3
    TmpVal2% = 6 * Idx% - 1
    PUT #FileNum%, ModLong&, ModInt6%(Idx%)
    PUT #FileNum%, TmpVal%, ModInt7%(Idx%)
    PUT #FileNum%, TmpVal2%, ModInt8%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    ModLong& = 6 * Idx% - 5
    TmpVal% = 6 * Idx% - 3
    TmpVal2% = 6 * Idx% - 1
    PUT #FileNum%, ModLong&, ModInt6%(Idx%)
    PUT #FileNum%, TmpVal%, ModInt7%(Idx%)
    PUT #FileNum%, TmpVal2%, ModInt8%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "OLDFIG.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, TmpVal3%
  PUT #FileNum%, 3&, TmpVal3%
  PUT #FileNum%, 5&, TmpVal3%
  CLOSE #FileNum%
  OPEN GameDir$ + "REFDATA.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, RefData
  CLOSE
  PRINT "Planet X,Y's all saved"
END SUB

' -----------------------------------------------------------------------------
' SetupPlayerPasswords - Prompt for initial player passwords and store in GEN.HST
' -----------------------------------------------------------------------------
SUB SetupPlayerPasswords
  DIM ArrA$(11)
  DIM StrBuf AS STRING * 10
  DIM StrBuf2 AS STRING * 10
  CLS
  FOR Idx% = 1 TO 11
    ArrA$(Idx%) = "NOPASSWORD"
  NEXT Idx%
  PRINT "Do you wish the players to have passwords? (y/n)"
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  IF KeyIn$ = "y" THEN
    FOR Idx% = 1 TO 11
      IF ModInt11%(Idx%) > 0 THEN
        PRINT DefaultRaceName$(Idx%); " password (ENTER = NO PASSWORD) :";
        INPUT TmpStr$
        DO WHILE LEN(TmpStr$) > 10
          INPUT TmpStr$
          IF LEN(TmpStr$) > 10 THEN PRINT "Password too long (10 characters or less only)"
        LOOP
        IF LEN(TmpStr$) > 0 THEN ArrA$(Idx%) = TmpStr$
        PRINT DefaultRaceName$(Idx%); " password = "; ArrA$(Idx%)
      END IF
    NEXT Idx%
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    StrBuf2 = STRING$(10, 0)
    FOR Idx2% = 1 TO 10
      TmpVal% = INT(RND * 41 + 32)
      MID$(StrBuf2, Idx2%, 1) = CHR$(TmpVal%)
    NEXT Idx2%
    TmpVal2% = (Idx% - 1) * 10 + 179
    PUT #FileNum%, TmpVal2%, StrBuf2
    StrBuf = STRING$(10, 0)
    FOR Idx2% = 1 TO LEN(ArrA$(Idx%))
      TmpVal% = ASC(MID$(ArrA$(Idx%), Idx2%, 1)) + ASC(MID$(StrBuf2, 11 - Idx2%, 10)) - 32
      MID$(StrBuf, Idx2%, 1) = CHR$(TmpVal%)
    NEXT Idx2%
    ModLong& = (Idx% - 1) * 10 + 69
    PUT #FileNum%, ModLong&, StrBuf
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DrawUniverseMap - Render VGA Screen 12 star chart of all 500 planets
' -----------------------------------------------------------------------------
SUB DrawUniverseMap
  CLS
  ModInt4% = 13
  ModInt2% = 0
  ModInt3% = 0
  ModInt% = 14
  DrawVectorText "Universe Creation Program", 160, 30
  KeyIn$ = DIR$(GameDir$ + "PDATA.HST")
  IF KeyIn$ = "PDATA.HST" THEN
    ModInt% = 12
    DrawVectorText "***UNIVERSE DETECTED***", 210, 100
    DrawVectorText "****WARNING****", 230, 130
    DrawVectorText "IF YOU CONTINUE, THE CURRENT UNIVERSE", 130, 160
    DrawVectorText "WILL BE ERASED!!! THE CURRENT GAME", 130, 190
    DrawVectorText "WILL BE LOST!!!", 130, 220
    ModInt% = 15
    DrawVectorText "New Universe? (Y/N)", 200, 250
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN
      ModInt% = 12
      DrawVectorText "So be it!", 450, 250
      FOR Idx% = 1 TO 40
        CIRCLE (320, 240), Idx%, 15
      NEXT Idx%
      FOR Idx% = 40 TO 1 STEP -1
        CIRCLE (320, 240), Idx%, 0
      NEXT Idx%
      CLS
      ModInt% = 14
      DrawVectorText "Universe Creation Program", 160, 30
    ELSE
      SCREEN 0
      CLS
      PRINT "universe remains the same..."
      END
    END IF
  END IF
  LOCATE 10, 40
  COLOR 7
  PRINT "Select the player races you want";
  LOCATE 11, 40
  PRINT "in your universe. The selected races";
  LOCATE 12, 40
  PRINT "are show in ";
  COLOR 10
  PRINT "green";
  COLOR 7
  PRINT ". ";
  ModInt2% = 2
  ModInt3% = 2
  ModInt4% = 8
  ModInt% = 0
  DrawVectorText "Esc", 220, 440
  DrawVectorText "Enter", 220, 400
  ModInt3% = 0
  ModInt2% = 0
  ModInt% = 7
  DrawVectorText "when finished selecting", 280, 400
  ModInt% = 12
  DrawVectorText "EXIT! ( don't make a new universe )", 280, 440
  FOR Idx% = 1 TO 11
    TmpVal% = 35 * Idx% + 50
    ModInt2% = 2
    ModInt3% = 2
    ModInt4% = 8
    ModInt% = 0
    TmpStr$ = LTRIM$(STR$(Idx%))
    IF Idx% = 10 THEN TmpStr$ = "A"
    IF Idx% = 11 THEN TmpStr$ = "B"
    DrawVectorText TmpStr$, 30, TmpVal%
    ModInt% = 11
    ModInt2% = 0
    ModInt3% = 0
    TmpStr$ = DefaultRaceName$(Idx%)
    DrawVectorText TmpStr$, 80, TmpVal%
  NEXT Idx%
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    SELECT CASE KeyIn$
    CASE "1", "2", "3", "4", "5", "6", "7", "8", "9"
      TmpVal2% = VAL(KeyIn$)
      IF ModInt11%(TmpVal2%) = 1 THEN
        ModInt11%(TmpVal2%) = 0
      ELSE
        ModInt11%(TmpVal2%) = 1
      END IF
    CASE "A", "a", "0"
      IF ModInt11%(10) = 1 THEN
        ModInt11%(10) = 0
      ELSE
        ModInt11%(10) = 1
      END IF
      TmpVal2% = 10
    CASE "B", "b", "-"
      IF ModInt11%(11) = 1 THEN
        ModInt11%(11) = 0
      ELSE
        ModInt11%(11) = 1
      END IF
      TmpVal2% = 11
    CASE CHR$(27)
      END
    CASE CHR$(13)
      EXIT SUB
    END SELECT
    TmpVal% = 35 * TmpVal2% + 50
    ModInt% = 11
    IF ModInt11%(TmpVal2%) = 1 THEN ModInt% = 10
    ModInt2% = 0
    ModInt3% = 0
    TmpStr$ = DefaultRaceName$(TmpVal2%)
    DrawVectorText TmpStr$, 80, TmpVal%
  LOOP
END SUB

' -----------------------------------------------------------------------------
' InitShipFile - Create empty 500-slot SHIP.HST ship database
' -----------------------------------------------------------------------------
SUB InitShipFile
  DIM Idx&
  DIM RecPos&
  CurShip.ShipId = 0
  CurShip.Owner = 0
  CurShip.FriendlyCode = "MOO"
  CurShip.Warp = 0
  CurShip.WaypointDx = 0
  CurShip.WaypointDy = 0
  CurShip.PosX = 0
  CurShip.PosY = 0
  CurShip.EngineId = 0
  CurShip.HullId = 0
  CurShip.BeamType = 0
  CurShip.Bays = 0
  CurShip.TorpType = 0
  CurShip.Ammo = 0
  CurShip.Mission = 0
  CurShip.PrimaryEnemy = 0
  CurShip.TowTarget = 0
  CurShip.Damage = 0
  CurShip.Crew = 0
  CurShip.Colonists = 0
  CurShip.ShipName = "Dull"
  CurShip.Neutronium = 0
  CurShip.Tritanium = 0
  CurShip.Duranium = 0
  CurShip.Molybdenum = 0
  CurShip.TorpCount = 0
  CurShip.BeamCount = 0
  PRINT "Making new ship host file"
  PRINT "Now making slots for 500 ships"
  PRINT "Making ship slot  : ";
  CurCol% = POS(0)
  CurRow% = CSRLIN
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    ModInt5%(Idx&) = 0
    LOCATE CurRow%, CurCol%
    PRINT Idx&;
    CurShip.ShipId = Idx&
    RecPos& = 107&
    ModLong& = (Idx& - 1&) * RecPos& + 3&
    PUT #FileNum%, ModLong&, CurShip
  NEXT Idx&
  CLOSE #FileNum%
  PRINT
  PRINT "Host ship data file is completed"
  PRINT
END SUB

' -----------------------------------------------------------------------------
' SelectStartingOption - Display starting scenario menu and return chosen option
' -----------------------------------------------------------------------------
SUB SelectStartingOption (Arg%)
  DO
    COLOR 10
    CLS
    PRINT
    PRINT "      <<< Starting Options >>>"
    PRINT
    PRINT " <1> Classic homeworlds in a circle (The old way)"
    PRINT " <2> Custom homeworlds, you pick the spots"
    PRINT " <3> Wandering tribes all ships same spot"
    PRINT " <4> Wandering tribes you pick the spots"
    PRINT " <5> Wandering tribes mass confusion"
    PRINT " <6> Ashes of the Evil Empire"
    PRINT " <7> Crazy intermix"
    PRINT " <8> Disunited kingdoms"
    PRINT
    PRINT " <1>,<2>,<3>,<4>,<5>,<6>,<7>,<8>"
    Arg% = 0
    DO WHILE Arg% = 0
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        Arg% = VAL(KeyIn$)
        IF Arg% > 8 THEN Arg% = 0
        IF CHR$(27) = KeyIn$ THEN
          CLS
          END
        END IF
        IF Arg% > 0 THEN
          COLOR 14
          SELECT CASE Arg%
          CASE 1
            PRINT "                 The Classic VGA Planets set up"
            PRINT " The race homeworlds are all in a circle around a center point"
          CASE 2
            PRINT "                 Custom homeworlds, you pick the spots "
            PRINT " You pick on a map where to place the homeworlds. You do no have any"
            PRINT " control as to which race gets which world."
          CASE 3
            PRINT "                 Wandering tribes all ships same spot"
            PRINT " All the races start at the same spot in space in freighters without"
            PRINT " a homeworld."
          CASE 4
            PRINT "                 Wandering tribes,  you pick the spots"
            PRINT " All the races start in freighters, but you pick the spots where"
            PRINT " the races will appear."
          CASE 5
            PRINT "                 Wandering tribes mass confusion"
            PRINT " All races start in frieghters, but all the frieghters are scattered"
            PRINT " across the star cluster."
          CASE 6
            PRINT "                 Ashes of the Old Empire"
            PRINT " The old empire is coming apart, due to a lack of fuel and a band of"
            PRINT " young races ban together to capture the old empire's capital."
          CASE 7
            PRINT "                 Crazy intermix"
            PRINT " A crazy start where most planets are owned by someone. There are no "
            PRINT " boarder lines. Ownership is random."
          CASE 8
            PRINT "                 Disunited kingdoms"
            PRINT " Each race starts with a number of planets under their control near"
            PRINT " their homeworld."
          END SELECT
          COLOR 15
          PRINT
          PRINT " Choose this set up option? (y/n)"
          DO WHILE KeyIn2$ = ""
            KeyIn2$ = INKEY$
            IF KeyIn2$ = "y" OR KeyIn2$ = "Y" THEN
              EXIT SUB
            END IF
          LOOP
          KeyIn2$ = ""
        END IF
      END IF
    LOOP
  LOOP
END SUB

' -----------------------------------------------------------------------------
' SetupTribesSameSpot - Place wandering tribe starting freighters at one location
' -----------------------------------------------------------------------------
SUB SetupTribesSameSpot
  RANDOMIZE TIMER
  IF ModInt17% = 1 THEN
    PickSingleSpotMouse "Choose the one starting point.", TmpVal%, TmpVal2%
  ELSE
    PickSingleSpotKeys "Choose the one starting point.", TmpVal%, TmpVal2%
  END IF
  CLS
  PRINT
  PRINT "        <<< Freighters >>>"
  PRINT " (1) 2500 clans, 100 supplies"
  PRINT " (2) 2500 clans, 100 supplies"
  PRINT " (3) 2500 clans, 100 supplies"
  PRINT " (4) 2500 clans, 100 supplies"
  PRINT " (5) 1000 duranium, 1000 tritanium, 600 supplies"
  PRINT " (6) 1000 molybdenum, 1600 supplies"
  PRINT
  PRINT " <<< Choose Number Of Freighters >>>"
  PRINT
  PRINT "<1> Freighter  (1) only"
  PRINT "<2> Freighters (1) and (2)"
  PRINT "<3> Freighters (1),(2) and (3)"
  PRINT "<4> Freighters (1),(2),(3) and (4)"
  PRINT "<5> Freighters (1),(2),(3),(4) and (5)"
  PRINT "<6> Freighters (1),(2),(3),(4),(5) and (6)"
  TmpVal3% = 0
  DO WHILE TmpVal3% = 0
    KeyIn$ = INKEY$
    TmpVal3% = VAL(KeyIn$)
    IF TmpVal3% > 6 THEN TmpVal3% = 0
    IF TmpVal3% < 0 THEN TmpVal3% = 0
  LOOP
  PRINT TmpVal3%; " Freighters per player chosen"
  TmpVal4% = 1
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) THEN
      PRINT
      PRINT DefaultRaceName$(Idx%); "  ";
      FOR Idx2% = 1 TO TmpVal3%
        PRINT ".";
        CurShip.ShipId = TmpVal4%
        CurShip.Owner = Idx%
        CurShip.FriendlyCode = STR$(RND * 26 + 64) + STR$(RND * 26 + 64) + STR$(RND * 26 + 64)
        CurShip.Warp = 0
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        CurShip.PosX = TmpVal%
        CurShip.PosY = TmpVal2%
        CurShip.EngineId = 9
        CurShip.HullId = 18
        CurShip.BeamType = 0
        CurShip.BeamCount = 0
        CurShip.Bays = 0
        CurShip.TorpType = 1
        CurShip.TorpCount = 0
        CurShip.Ammo = 0
        CurShip.Mission = 1
        CurShip.PrimaryEnemy = 0
        CurShip.TowTarget = 0
        CurShip.Damage = 0
        CurShip.Crew = 202
        CurShip.ShipName = DefaultRaceName$(Idx%) + " " + STR$(Idx2%)
        CurShip.Neutronium = 1200
        SELECT CASE Idx2%
        CASE 1, 2, 3, 4
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 0
          CurShip.Colonists = 2500
          CurShip.Supplies = 100
        CASE 5
          CurShip.Tritanium = 1000
          CurShip.Duranium = 1000
          CurShip.Molybdenum = 0
          CurShip.Colonists = 0
          CurShip.Supplies = 600
        CASE 6
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 1000
          CurShip.Colonists = 0
          CurShip.Supplies = 1600
        END SELECT
        FileNum% = FREEFILE
        OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
        TmpVal5% = 107
        ModLong& = (TmpVal4% - 1) * TmpVal5% + 3
        PUT #FileNum%, ModLong&, CurShip
        CLOSE #FileNum%
        ModInt5%(TmpVal6%) = Idx%
        TmpVal4% = TmpVal4% + 1
      NEXT Idx2%
    END IF
  NEXT Idx%
  PRINT
END SUB

' -----------------------------------------------------------------------------
' SetupTribesCustom - Place wandering tribe starting freighters at chosen spots
' -----------------------------------------------------------------------------
SUB SetupTribesCustom
  RANDOMIZE TIMER
  IF ModInt17% = 1 THEN
    PickMultiSpotsMouse "Choose the starting points"
  ELSE
    PickMultiSpotsKeys "Choose the starting points"
  END IF
  CLS
  PRINT
  PRINT "        <<< Freighters >>>"
  PRINT " (1) 2500 clans, 100 supplies"
  PRINT " (2) 2500 clans, 100 supplies"
  PRINT " (3) 2500 clans, 100 supplies"
  PRINT " (4) 2500 clans, 100 supplies"
  PRINT " (5) 1000 duranium, 1000 tritanium, 600 supplies"
  PRINT " (6) 1000 molybdenum, 1600 supplies"
  PRINT
  PRINT " <<< Choose Number Of Freighters >>>"
  PRINT
  PRINT "<1> Freighter  (1) only"
  PRINT "<2> Freighters (1) and (2)"
  PRINT "<3> Freighters (1),(2) and (3)"
  PRINT "<4> Freighters (1),(2),(3) and (4)"
  PRINT "<5> Freighters (1),(2),(3),(4) and (5)"
  PRINT "<6> Freighters (1),(2),(3),(4),(5) and (6)"
  TmpVal% = 0
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    TmpVal% = VAL(KeyIn$)
    IF TmpVal% > 6 THEN TmpVal% = 0
    IF TmpVal% < 0 THEN TmpVal% = 0
  LOOP
  PRINT TmpVal%; " Freighters per player chosen"
  TmpVal2% = 1
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) THEN
      TmpVal3% = RND * 11
      IF TmpVal3% < 1 THEN TmpVal3% = 1
      IF TmpVal3% > 11 THEN TmpVal3% = 11
      DO WHILE ModInt13%(TmpVal3%) = 0
        TmpVal3% = TmpVal3% + 1
        IF TmpVal3% > 11 THEN TmpVal3% = 1
      LOOP
      PRINT
      PRINT DefaultRaceName$(Idx%); "  ";
      FOR Idx2% = 1 TO TmpVal%
        PRINT ".";
        CurShip.ShipId = TmpVal2%
        CurShip.Owner = Idx%
        CurShip.FriendlyCode = STR$(RND * 26 + 64) + STR$(RND * 26 + 64) + STR$(RND * 26 + 64)
        CurShip.Warp = 0
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        CurShip.PosX = ModInt13%(TmpVal3%)
        CurShip.PosY = ModInt14%(TmpVal3%)
        CurShip.EngineId = 9
        CurShip.HullId = 18
        CurShip.BeamType = 0
        CurShip.BeamCount = 0
        CurShip.Bays = 0
        CurShip.TorpType = 1
        CurShip.TorpCount = 0
        CurShip.Ammo = 0
        CurShip.Mission = 1
        CurShip.PrimaryEnemy = 0
        CurShip.TowTarget = 0
        CurShip.Damage = 0
        CurShip.Crew = 202
        CurShip.ShipName = DefaultRaceName$(Idx%) + " " + STR$(Idx2%)
        CurShip.Neutronium = 1200
        SELECT CASE Idx2%
        CASE 1, 2, 3, 4
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 0
          CurShip.Colonists = 2500
          CurShip.Supplies = 100
        CASE 5
          CurShip.Tritanium = 1000
          CurShip.Duranium = 1000
          CurShip.Molybdenum = 0
          CurShip.Colonists = 0
          CurShip.Supplies = 600
        CASE 6
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 1000
          CurShip.Colonists = 0
          CurShip.Supplies = 1600
        END SELECT
        FileNum% = FREEFILE
        OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
        TmpVal4% = 107
        ModLong& = (TmpVal2% - 1) * TmpVal4% + 3
        PUT #FileNum%, ModLong&, CurShip
        CLOSE #FileNum%
        ModInt5%(TmpVal5%) = Idx%
        TmpVal2% = TmpVal2% + 1
      NEXT Idx2%
      ModInt13%(TmpVal3%) = 0
      ModInt14%(TmpVal3%) = 0
    END IF
  NEXT Idx%
  PRINT
END SUB

' -----------------------------------------------------------------------------
' SetupTribesRandom - Place wandering tribe starting freighters at random spots
' -----------------------------------------------------------------------------
SUB SetupTribesRandom
  RANDOMIZE TIMER
  CLS
  PRINT
  PRINT "        <<< Freighters >>>"
  PRINT " (1) 2500 clans, 100 supplies"
  PRINT " (2) 2500 clans, 100 supplies"
  PRINT " (3) 2500 clans, 100 supplies"
  PRINT " (4) 2500 clans, 100 supplies"
  PRINT " (5) 1000 duranium, 1000 tritanium, 600 supplies"
  PRINT " (6) 1000 molybdenum, 1600 supplies"
  PRINT
  PRINT " <<< Choose Number Of Freighters >>>"
  PRINT
  PRINT "<1> Freighter  (1) only"
  PRINT "<2> Freighters (1) and (2)"
  PRINT "<3> Freighters (1),(2) and (3)"
  PRINT "<4> Freighters (1),(2),(3) and (4)"
  PRINT "<5> Freighters (1),(2),(3),(4) and (5)"
  PRINT "<6> Freighters (1),(2),(3),(4),(5) and (6)"
  TmpVal% = 0
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    TmpVal% = VAL(KeyIn$)
    IF TmpVal% > 6 THEN TmpVal% = 0
    IF TmpVal% < 0 THEN TmpVal% = 0
  LOOP
  PRINT TmpVal%; " Freighters per player chosen"
  TmpVal2% = 1
  FOR Idx% = 1 TO 11
    IF ModInt11%(Idx%) THEN
      PRINT
      PRINT DefaultRaceName$(Idx%); "  ";
      FOR Idx2% = 1 TO TmpVal%
        PRINT ".";
        CurShip.ShipId = TmpVal2%
        CurShip.Owner = Idx%
        CurShip.FriendlyCode = STR$(RND * 26 + 64) + STR$(RND * 26 + 64) + STR$(RND * 26 + 64)
        CurShip.Warp = 0
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        CurShip.PosX = RND * 2000 + 1000
        CurShip.PosY = RND * 2000 + 1000
        CurShip.EngineId = 9
        CurShip.HullId = 18
        CurShip.BeamType = 0
        CurShip.BeamCount = 0
        CurShip.Bays = 0
        CurShip.TorpType = 1
        CurShip.TorpCount = 0
        CurShip.Ammo = 0
        CurShip.Mission = 1
        CurShip.PrimaryEnemy = 0
        CurShip.TowTarget = 0
        CurShip.Damage = 0
        CurShip.Crew = 202
        CurShip.ShipName = DefaultRaceName$(Idx%) + " " + STR$(Idx2%)
        CurShip.Neutronium = 1200
        SELECT CASE Idx2%
        CASE 1, 2, 3, 4
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 0
          CurShip.Colonists = 2500
          CurShip.Supplies = 100
        CASE 5
          CurShip.Tritanium = 1000
          CurShip.Duranium = 1000
          CurShip.Molybdenum = 0
          CurShip.Colonists = 0
          CurShip.Supplies = 600
        CASE 6
          CurShip.Tritanium = 0
          CurShip.Duranium = 0
          CurShip.Molybdenum = 1000
          CurShip.Colonists = 0
          CurShip.Supplies = 1600
        END SELECT
        FileNum% = FREEFILE
        OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #FileNum%
        TmpVal3% = 107
        ModLong& = (TmpVal2% - 1) * TmpVal3% + 3
        PUT #FileNum%, ModLong&, CurShip
        CLOSE #FileNum%
        ModInt5%(TmpVal4%) = Idx%
        TmpVal2% = TmpVal2% + 1
      NEXT Idx2%
      ModInt13%(TmpVal5%) = 0
      ModInt14%(TmpVal5%) = 0
    END IF
  NEXT Idx%
  PRINT
END SUB
