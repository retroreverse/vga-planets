' =============================================================================
' PLANETS.BAS - VGA Planets 3.20 DOS Client Main Module
'
' Handles player login, data file loading/saving, VGA graphics primitives,
' mouse/keyboard dispatch, message reading, and cargo transporters.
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
TYPE BaseRec
  BaseId AS INTEGER
  Pad2 AS STRING * 2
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
TYPE HullSpecRec
  HullName AS STRING * 30
  PicId AS INTEGER
  Pad32 AS STRING * 2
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
TYPE BeamSpecRec
  BeamName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  TechLevel AS INTEGER
  KillPower AS INTEGER
  DamagePower AS INTEGER
END TYPE
TYPE TorpSpecRec
  TorpName AS STRING * 20
  TorpCost AS INTEGER
  TubeCost AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  TechLevel AS INTEGER
  KillPower AS INTEGER
  DamagePower AS INTEGER
END TYPE
TYPE EngineSpecRec
  EngineName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  TechLevel AS INTEGER
  FuelFactor(1 TO 9) AS LONG
END TYPE
TYPE PicRec
  PicId AS INTEGER
  PicData AS STRING * 5328
END TYPE
TYPE TargetRec
  ShipId AS INTEGER
  Owner AS INTEGER
  Warp AS INTEGER
  PosX AS INTEGER
  PosY AS INTEGER
  HullId AS INTEGER
  Heading AS INTEGER
  ShipName AS STRING * 20
  Pad34 AS INTEGER
END TYPE
DECLARE SUB StartupHook ()
DECLARE SUB VerifyRegStrings ()
DECLARE FUNCTION CheckCargoLimit% ()
DECLARE SUB ChangePassword ()
DECLARE SUB VerifySessionFiles ()
DECLARE SUB SaveSessionFiles ()
DECLARE FUNCTION IsCloakingHull% (Arg%)
DECLARE SUB ClearMainPane ()
DECLARE SUB ClearStatusPane ()
DECLARE SUB DrawVcrIndicator ()
DECLARE SUB DrawMainMenuBar ()
DECLARE SUB HandleMainKey (TextArg$)
DECLARE SUB VerifyDatChecksums ()
DECLARE SUB SaveAndExit ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB DrawSmallText (TextArg$, Arg%, Arg2%)
DECLARE SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
DECLARE SUB LoadBaseRec (Arg%)
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB DrawStatusBanner (TextArg$)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlayerUniverse ()
DECLARE SUB LoadPlanetRec (Arg%)
DECLARE SUB LoadShipRec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION MissionName$ (Arg%)
DECLARE SUB MouseInt (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB MouseHide ()
DECLARE SUB MouseInit (Arg%)
DECLARE SUB MouseSetPos (Arg%, Arg2%)
DECLARE SUB MouseGetStatus (Arg%, Arg2%, Arg3%)
DECLARE SUB MouseShow (Arg%, Arg2%, Arg3%)
DECLARE SUB PollPlanetMouse (Arg%)
DECLARE SUB PollShipMouse (Arg%)
DECLARE FUNCTION LoginPlayer% ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB DrawSmallChar (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB UpdateControlSum (Arg%)
DECLARE SUB FinalizeSaveFiles ()
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE SUB ReadMessagesScreen ()
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec (Arg%)
DECLARE SUB SavePlanetRec (Arg%)
DECLARE SUB SaveShipRec (Arg%)
DECLARE SUB ShipTransporterMenu (Arg%)
DECLARE SUB ShowScoreboard ()
DECLARE SUB ShowShipLocation ()
DECLARE SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB PlanetTransporterMenu ()
DECLARE SUB DrawBarHook (Arg%, Arg2%, Arg3%)
DECLARE SUB DecodeRegString (TextArg$, Arg%)
DECLARE SUB HandleBuildShipKey (TextArg$)
DECLARE SUB HandleShipScreenKey (TextArg$)
DECLARE SUB SelectShipAtBase ()
DECLARE FUNCTION IsValidChar% (TextArg$)
DECLARE SUB DrawMiniStarMap (Arg%)
DECLARE SUB DrawShipStarChart (Arg%)
DECLARE SUB UpdateShipChart (Arg%)
DECLARE SUB DrawShipNavPanel ()
DECLARE SUB DrawShipDetailPanel (Arg%)
DECLARE SUB HandlePlanetEconKey (TextArg$)
DECLARE SUB HandlePlanetScreenKey (TextArg$)
DECLARE SUB HandleTubeBuildKey (TextArg$)
DECLARE SUB DrawPlanetStarChart (Arg%)
DECLARE SUB UpdatePlanetChart (Arg%)
DECLARE SUB DrawPlanetMainFrame ()
DECLARE SUB DrawPlanetDetailPanel (Arg%)
DECLARE SUB SelectPlanetDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB SelectRaceStartup ()
DECLARE SUB HandleCargoTransferKey (TextArg$)
DECLARE SUB RunFullStarChart (Arg%, Arg2%)
DECLARE SUB ComposeMessageScreen ()
DECLARE SUB DrawBaseMainFrame ()
DECLARE SUB DrawBaseDetailPanel (Arg%)
DECLARE SUB SelectBaseDialog (Arg%)
DECLARE SUB HandleBaseScreenKey (TextArg$)
DECLARE SUB HandleBeamBuildKey (TextArg$)
DECLARE SUB HandleEngineBuildKey (TextArg$)
DECLARE SUB HandleTorpBuildKey (TextArg$)
DECLARE SUB HandleHullBuildKey (TextArg$)
DECLARE SUB INTERRUPT (N%, I AS RegType, O AS RegType)
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, CurHull AS HullSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, CurEngine AS EngineSpecRec, TargetList() AS TargetRec
COMMON SHARED SharedInt%(), SharedInt2%, SharedInt3%, SharedInt4%, SharedInt5%, SharedLong&(), SharedInt6%(), SharedInt7%()
COMMON SHARED SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%, SharedInt12%, SharedInt13%(), SharedInt14%(), SharedInt15%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), CurPlayer%, SharedInt19%(), SharedInt20%(), SharedInt21%, SharedInt22%
COMMON SHARED UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%, SharedInt23%, SharedInt24%, SharedInt25%, SharedInt26%
COMMON SHARED SharedInt27%(), SharedInt28%(), SharedInt29%(), UnusedSlot5%, SharedInt30%(), SharedInt31%, SharedInt32%, SharedInt33%
COMMON SHARED SharedInt34%, StatusMsg$, SharedInt35%, SharedInt36%, UnusedSlot6%, SharedInt37%, SharedInt38%, SharedInt39%
COMMON SHARED GameDir$, UnusedSlot7%, SharedInt40%
DIM SHARED ModLong&, ModLong2&, ModLong3&, ModLong4&, ModVar AS STRING * 25, ModVar2 AS STRING * 25
  DIM ModVar3 AS STRING * 1
  DIM SharedInt17%(50)
  DIM SharedInt18%(50)
  DIM SharedInt13%(500)
  DIM SharedInt14%(500)
  DIM SharedInt15%(500)
  DIM SharedInt16%(500)
  DIM SharedInt%(15, 3)
  DIM SharedLong&(16)
  DIM SharedInt6%(96, 3)
  DIM SharedInt7%(96, 16)
  DIM SharedInt8%(500)
  DIM SharedInt9%(500)
  DIM SharedInt10%(500)
  DIM TargetList(50) AS TargetRec
  DIM SharedInt19%(500)
  DIM SharedInt20%(500)
  DIM SharedInt27%(500)
  DIM SharedInt28%(500)
  DIM SharedInt29%(20)
  DIM SharedInt30%(4)
  STACK 13000&
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN
    GameDir$ = RTRIM$(LTRIM$(GameDir$))
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  ModInt% = FREEFILE
  OPEN "PATH.DAT" FOR OUTPUT AS #ModInt%
  CLOSE #ModInt%
  OPEN "PATH.DAT" FOR BINARY AS #ModInt%
  IF LEN(GameDir$) > 0 THEN
    FOR ModInt2% = 1 TO LEN(GameDir$)
      ModVar3 = MID$(GameDir$, ModInt2%, 1)
      PUT #ModInt%, ModInt2%, ModVar3
    NEXT ModInt2%
  END IF
  CLOSE #ModInt%
  FOR ModInt2% = 1 TO 15
    FOR ModInt3% = 1 TO 3
      READ SharedInt%(ModInt2%, ModInt3%)
    NEXT ModInt3%
  NEXT ModInt2%
  ModInt4% = 0
  FOR ModInt2% = 1 TO 25
    READ ModLong4&
    ModLong4& = (ModLong4& - 13&) \ ModInt2%
    MID$(ModVar, ModInt2%, 1) = CHR$(ModLong4&)
    ModInt4% = ModInt4% + ModLong4&
  NEXT ModInt2%
  FOR ModInt2% = 1 TO 25
    READ ModLong4&
    ModLong4& = (ModLong4& - 13&) \ ModInt2%
    MID$(ModVar2, ModInt2%, 1) = CHR$(ModLong4&)
    ModInt4% = ModInt4% + ModLong4&
  NEXT ModInt2%
  READ ModLong4&
  IF ModInt4% <> ModLong4& THEN
    SCREEN 0
    PRINT "ERROR: Device [ ECHO 111 ] not ready"
    END
  END IF
  SharedInt34% = 6
  SCREEN 0
  CLS
  LOCATE 1, 1
  VerifyRegStrings
  ModStr$ = "TECH.MOF"
  DrawStatusBanner ModStr$
  SCREEN 12
  MouseHide
  MouseInit SharedInt23%
  FOR ModInt2% = 1 TO 100
    ModInt3% = RND * 640
    ModInt5% = RND * 480
    PSET (ModInt3%, ModInt5%), 15
  NEXT ModInt2%
  LoadResourcePic 250, 240, 4, 0, 1, 1
  SharedInt2% = 10
  ModStr2$ = "VGA PLANETS 3.00"
  DrawSmallText ModStr2$, 150, 200
  SharedInt2% = 14
  ModStr3$ = "Copyright 1992-1993, Tim Wisseman"
  DrawVectorText ModStr3$, 160, 345
  IF SharedInt34% < 7 THEN
    ModStr4$ = "A Shareware Program"
    DrawSmallText ModStr4$, 100, 370
  END IF
  SharedInt2% = 10
  IF SharedInt34% > 7 THEN
    ModStr5$ = "A Registered Program!"
    DrawSmallText ModStr5$, 100, 370
  END IF
  ModLong4& = 0&
  ModInt% = FREEFILE
  OPEN "XYPLAN.DAT" FOR BINARY AS #ModInt%
  FOR ModInt2% = 1 TO 500
    ModInt6% = ModInt2% * 6 - 5
    ModInt7% = ModInt2% * 6 - 3
    GET #ModInt%, ModInt6%, SharedInt8%(ModInt2%)
    GET #ModInt%, ModInt7%, SharedInt9%(ModInt2%)
    ModLong4& = SharedInt8%(ModInt2%) + ModLong4&
  NEXT ModInt2%
  CLOSE #ModInt%
  IF ModLong4& <> 998681 THEN
    SCREEN 0
    CLS
    COLOR 12
    LOCATE 10, 1
    PRINT "ERROR: Data file XYPLAN.DAT has been tampered with."
    PRINT "       Program terminated to avoid a security breach."
    COLOR 7
    END
  END IF
  ModLong4& = 0&
  ModStr6$ = STRING$(598, 32)
  OPEN "ENGSPEC.DAT" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, ModStr6$
  CLOSE #ModInt%
  FOR ModInt2% = 1 TO 598
    ModLong4& = ASC(MID$(ModStr6$, ModInt2%, 1)) + ModLong4&
  NEXT ModInt2%
  ModStr6$ = STRING$(360, 32)
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, ModStr6$
  CLOSE #ModInt%
  FOR ModInt2% = 1 TO 360
    ModLong4& = ASC(MID$(ModStr6$, ModInt2%, 1)) + ModLong4&
  NEXT ModInt2%
  ModStr6$ = STRING$(6300, 32)
  OPEN "HULLSPEC.DAT" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, ModStr6$
  CLOSE #ModInt%
  FOR ModInt2% = 1 TO 6300
    ModLong4& = ASC(MID$(ModStr6$, ModInt2%, 1)) + ModLong4&
  NEXT ModInt2%
  ModStr6$ = STRING$(470, 32)
  OPEN "TORPSPEC.DAT" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, ModStr6$
  CLOSE #ModInt%
  FOR ModInt2% = 1 TO 470
    ModLong4& = ASC(MID$(ModStr6$, ModInt2%, 1)) + ModLong4&
  NEXT ModInt2%
  ModStr6$ = ""
  IF ModLong4& <> 338817 THEN
    SCREEN 0
    CLS
    COLOR 12
    LOCATE 10, 1
    PRINT "ERROR: Main data files have been tampered with."
    PRINT "       Program terminated to avoid a security breach."
    COLOR 7
    END
  END IF
  ModInt8% = 0
  OPEN GameDir$ + "VCRINIT.TMP" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, ModInt9%
  GET #ModInt%, 3&, ModInt10%
  GET #ModInt%, 5&, SharedInt39%
  GET #ModInt%, 7&, SharedInt37%
  PUT #ModInt%, 1&, ModInt8%
  PUT #ModInt%, 3&, ModInt8%
  PUT #ModInt%, 5&, ModInt8%
  PUT #ModInt%, 7&, ModInt8%
  CLOSE #ModInt%
  IF ModInt10% = 667 THEN
    CurPlayer% = ModInt9%
    LoadPlayerUniverse
    CLS
    DrawMainMenuBar
    SharedInt24% = 2
  ELSE
    ClearStatusPane
    SelectRaceStartup
    LoadPlayerUniverse
    SharedInt24% = 2
    CLS
    DrawMainMenuBar
  END IF
  ModStr7$ = "DECODING DATA"
  DrawVectorText ModStr7$, 430, 250
  VerifyDatChecksums
  VerifySessionFiles
  LINE (210, 22)-(638, 370), 13, BF
  DrawVcrIndicator
  DO
    ModStr8$ = INKEY$
    ModLong3& = TIMER
    ModInt11% = 2
    IF ModInt11% + 5 < SharedInt34% THEN
      SCREEN 0
      PRINT "ERROR: Magick Media Error"
      END
    END IF
    IF SharedInt24% = 1 THEN
      ModInt12% = 0
      IF ModStr8$ <> "" THEN
        HandleShipScreenKey ModStr8$
        ModLong& = ModLong3&
      END IF
      IF ModLong3& - 1& > ModLong& AND SharedInt11% = 1 AND SharedInt24% = 1 THEN
        DrawShipStarChart 1
        SharedInt11% = 0
      END IF
      IF SharedInt24% = 1 AND SharedInt23% THEN
        PollShipMouse ModInt12%
      END IF
      IF SharedInt24% = 1 AND ModInt12% = 1 THEN
        ModLong& = ModLong3&
      END IF
    ELSE
      IF ModStr8$ <> "" THEN
        ModLong2& = ModLong3&
      END IF
      SELECT CASE SharedInt24%
      CASE 2
        IF ModStr8$ <> "" THEN
          HandleMainKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 4
        IF ModStr8$ <> "" THEN
          HandlePlanetScreenKey ModStr8$
        END IF
        SharedInt5% = 11
      CASE 5
        IF ModStr8$ <> "" THEN
          HandleBaseScreenKey ModStr8$
        END IF
        SharedInt5% = 13
      CASE 6
        IF ModStr8$ <> "" THEN
          HandleBuildShipKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 7
        IF ModStr8$ <> "" THEN
          HandleHullBuildKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 8
        IF ModStr8$ <> "" THEN
          HandleEngineBuildKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 9
        IF ModStr8$ <> "" THEN
          HandleBeamBuildKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 10
        IF ModStr8$ <> "" THEN
          HandleTubeBuildKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 11
        IF ModStr8$ <> "" THEN
          HandleTorpBuildKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 12
        IF ModStr8$ <> "" THEN
          HandlePlanetEconKey ModStr8$
        END IF
        SharedInt12% = 0
      CASE 13
        SharedInt24% = 2
        HandleMainKey StatusMsg$
      END SELECT
      IF ModLong3& - 1& > ModLong2& AND SharedInt12% = 1 THEN
        UpdatePlanetChart 1
        SharedInt12% = 0
        ModLong2& = ModLong3&
      END IF
      IF SharedInt23% THEN
        PollPlanetMouse ModInt12%
      END IF
      IF ModInt12% = 1 THEN
        ModLong2& = ModLong3&
      END IF
    END IF
  LOOP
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
  DATA  99, 155, 208, 141, 413, 661, 692, 893, 922, 1173
  DATA  1278, 397, 1508, 1469, 1468, 1837, 1730, 2155, 1856, 2293
  DATA  2134, 717, 749, 781, 813, 99, 215, 355, 473, 538
  DATA  679, 783, 269, 472, 473, 541, 589, 429, 461, 493
  DATA  525, 557, 589, 621, 653, 685, 717, 749, 781, 813
  DATA  3486

' -----------------------------------------------------------------------------
' StartupHook - Empty initialization hook called on startup
' -----------------------------------------------------------------------------
SUB StartupHook
END SUB

' -----------------------------------------------------------------------------
' VerifyRegStrings - Decrypt and verify FIZZ.BIN registration strings
' -----------------------------------------------------------------------------
SUB VerifyRegStrings
  SCREEN 0
  COLOR 2
  TmpStr$ = "»˛õ˛Ω˛¿˛¡˛…˛∆˛∫˛≥˛∆˛À˛¡˛«˛ƒ˛≥˛ƒ˛∑˛π˛¡˛ª˛¿˛π˛∆˛¡˛∆˛≥˛Ω˛∑˛ø˛À˛π˛¡˛ƒ˛¿˛≥˛¿˛∂˛ƒ˛«˛¿˛õ˛Ω˛¿˛¡˛…˛∆˛∫˛≥˛∆˛À˛¡˛«˛ƒ˛≥˛ƒ˛∑˛π˛¡˛ª˛¿˛π˛∆˛¡˛∆˛≥˛Ω˛∑˛ø˛À˛π˛¡˛ƒ˛¿˛≥˛¿˛∂˛ƒ˛«˛¿˛õ"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "’˛ö˛º˛ø˛¿˛»˛≈˛π˛≤˛≈˛ ˛¿˛∆˛√˛≤˛√˛∂˛∏˛¿˛∫˛ø˛∏˛≈˛¿˛≈˛≤˛º˛∂˛æúäíïëÑëáïòëléëíöóãÑóúí˛∆˛√˛≤˛√˛∂˛∏˛¿˛∫˛ø˛∏˛≈˛¿˛≈˛≤˛º˛∂˛æ˛ ˛∏˛¿˛√˛ø˛≤˛ø˛µ˛√˛∆˛ø˛ö"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ﬁ˛ú˛æ˛¡˛¬˛ ˛«˛ª˛¥˛«˛Ã˛¬˛»˛≈˛¥˛≈˛∏˛∫˛¬˛º˛¡˛∫˛«˛¬˛«˛¥˛æ˛∏˛¿úäíÀ∏•ë∑¡πøë¬ƒí≠•õÑóúí˛»˛≈˛¥˛≈˛∏˛∫˛¬˛º˛¡˛∫˛«˛¬˛«˛¥˛æ˛∏˛¿˛Ã˛∫˛¬˛≈˛¡˛¥˛¡˛∑˛≈˛»˛¡˛ú"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "’˛ö˛º˛ø˛¿˛»˛≈˛π˛≤˛≈˛ ˛¿˛∆˛√˛≤˛√˛∂˛∏˛¿˛∫˛ø˛∏˛≈˛¿˛≈˛≤˛º˛∂˛æúäíïëÑëáïòëléëíöóãÑóúí˛∆˛√˛≤˛√˛∂˛∏˛¿˛∫˛ø˛∏˛≈˛¿˛≈˛≤˛º˛∂˛æ˛ ˛∏˛¿˛√˛ø˛≤˛ø˛µ˛√˛∆˛ø˛ö"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "»˛õ˛Ω˛¿˛¡˛…˛∆˛∫˛≥˛∆˛À˛¡˛«˛ƒ˛≥˛ƒ˛∑˛π˛¡˛ª˛¿˛π˛∆˛¡˛∆˛≥˛Ω˛∑˛ø˛À˛π˛¡˛ƒ˛¿˛≥˛¿˛∂˛ƒ˛«˛¿˛õ˛Ω˛¿˛¡˛…˛∆˛∫˛≥˛∆˛À˛¡˛«˛ƒ˛≥˛ƒ˛∑˛π˛¡˛ª˛¿˛π˛∆˛¡˛∆˛≥˛Ω˛∑˛ø˛À˛π˛¡˛ƒ˛¿˛≥˛¿˛∂˛ƒ˛«˛¿˛õ"
  DecodeRegString TmpStr$, 1
  COLOR 14
  TmpStr$ = "«léëíöóãÑóúíòïÑïàäíåëäóíóÑ±◊‡ı‹€‹ŸÿëòÆ±§xé≈€Áó¬ÕÍÔ◊Â÷“"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  COLOR 7
  IF SharedInt34% < 7 THEN
    DecodeRegString TmpStr$, 1
    TmpStr$ = "‹¢µ≤í „Ã“‹Âòﬁ◊ïÃ”Â‡„”ŸÁÎ…“à—Ôä”ï‰Ã“Ÿ⁄Ô“æ”ë‚ÏÊœŸ⁄†òï≠Èà‹◊‡“”ÂÂó≈⁄‘"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "èØ›·ÎÏ‡“ÃÎÔíﬁ‰÷ï‹“◊å“ﬂÎ⁄Ê÷úàêÃœ‰‚⁄◊‰–‰Êëµ·ëŸÏÿŸÿ‹‡íﬁ‰÷ï—ÿ÷’Á”€Áÿ–·à—ÍŒ"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ÂØ›ﬁ‚€Â‘…ÍúÊÁï«‰ÿ„íÕﬂŒóÁÍ…é‹ÿÂ›íË‡ Âﬁ÷Í÷l◊ﬂíÈÈœ…ÈúÊÁïÿÁ·ä€‡ëŸÏÊ•Ñé±÷ú„·Íë ⁄’Ÿ"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "√¢µ≤í „Ã“‹ÂòÍ◊⁄Œﬂﬁòëﬁﬂ◊ÂÑﬁ‘’››◊ï„…ÿ–ËÏ÷æéÍ·ÔÈã«ÊÏÎ¶"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ll"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "Õ†÷÷íÌﬂÃ÷‹Û”Í⁄Ñÿ◊ÿ’—·ﬁó€ÍÑ€Õ—ÍﬁíÈ‡Ñ·Ÿ‰Ó⁄∞”ë”ö›‡–„úÈÁÁœﬁ÷—íœ‡⁄íÎ”é‹ÿ·äÁË÷÷ëÕ‰Í"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "¬±‰“ﬁÔÿﬂÕÊÍûòúÿÁ·ä‘—◊ŸÈ◊ó›››êﬁﬂÎúë◊‡ÕÈÔ“æ”üíö¿—ÑÎÁòÿÃ‰◊›◊åﬂŸÎíÎ”é⁄’„”ÂÈ÷÷"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "Ä¿÷÷‡ö‹›≈Í·íÁÁÑÂ…›ÂåÍŸÏ‰ó«›ÿÈúŸ‡È‡Ñ‰÷‚›‡∫”ë◊ÊÍ–í"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ll"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "€ú⁄÷”Ì‹ã“Ê◊òÈÃ÷‹ä€“ë„ÊÁó”–‹—Âÿ◊Ÿë›‡‹Áò‘ªﬁÍí‡È⁄—ó›íÂ÷Õ·àŸ‰–÷‹ó÷‡◊‚⁄ŸﬁﬂÊ‰„êë€››"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "Ä≤”÷íÍÿ‘»ó„·›ËÑ⁄÷ﬁ€ﬁ÷÷íÎ”é‹ÿ·ä÷ﬁ‰ÿ„–◊ÌÂª‡ë”Ë€ã»Ê·Âò„”ÈàÕ·‚÷‹óÊﬂ…éÀﬂÔﬁí‰◊ÑÂœ⁄"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "çº‡‡ŸÏÿÿÑ‡Â›· £"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ll"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ßí›„íÏ‹“ÕÍ◊Íﬁ“‹àﬁ⁄’‰äﬁ”‰…é·ﬂÒäÈﬁ›–ëŸ⁄€÷µ‰÷í–æ¨Ñ«Ë”Ê⁄ÿËà‹◊”⁄›Î◊È…“"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "™¬”„Â„ÊŸÑÓÂÊ‡ï…ÌÿÀ‡–÷Œóÿ‹≈‚›‚·›†ï ”ÊáÿŸﬂl‡÷Ÿ„Íﬂ…Èú‘Òï◊⁄÷Œ€⁄ÿäõ£¨íûò"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "Œ¿›ë∆„‰ãª‡ÔÂ›‚≈„à∫†ªüäπ·ÔÑ†ò§®ä¿‰„ÿŸáªÁ„∑öëµªó§ó≠∞•§ïπ»©ò"
    DecodeRegString TmpStr$, 1
    EXIT SUB
  END IF
  IF CurPlayer% > 0 THEN
    TmpStr$ = "√•›Êí‚ÿ·…óﬁ◊›„ÑÂ‘ÀÎ’ﬂ—óÊﬂ…é⁄’„”ÂÈ÷÷÷ÀïÓ÷æ·⁄·Ëó⁄ ó“ππï¥·…ÿ◊‡‰ò"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "‚ï‚ë€Ìó‡“„›ÈﬁÍ–ï‹ŸíŸ“’‹í⁄”ﬁ—’Ôä·€ëÿŸ–Ëò·æ›ÿ‰€‰óÑ‹Ù’›Âÿï…ä‚—„›Ê‡ÿ–"
    DecodeRegString TmpStr$, 1
    TmpStr$ = "ÖÆœ‘›ÔÁã«ÊÏÎ¶"
  ELSE
    PRINT
    PRINT
  END IF
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "±†÷⁄ÂöÌ–÷ÍÂ·Êï”€à¿π≠ë∫„”Â…‚€êÈÀÎïø≥≈á◊›ë¡ﬁ›·€€–»ó·ò÷“Óà¨¥øëŸÈ"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "‡∞◊‰ÊÏ‡ÕŸÎ·÷ò◊›ï…ÿÎ€ﬂœó◊Ô«”ÿ‰úﬁ⁄⁄ë≈Ê€›Á„xé≈€Áó¬ÕÍÔ◊Â÷“£"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "Ω†÷⁄Âö⁄⁄‘ú€Îï÷⁄œ”Â‡÷‹‹÷óÿ›¢"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "£ï‘ëÎÈÏã€ÿÍÊò÷“Óà”‡“‡äÊ‰ó“”Õ‘ú“◊··ÑÍ÷Íò‘≠‹ëÈÏ‡ﬂ…óÈ◊ò÷ÿØ"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "ll"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "Œ†◊ﬁí—‡ﬁ◊‹È”Ê"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "÷úΩë¥…œãñß∞íòïÑïàäª⁄ÂœÈ‡‹ÿé≠››”ﬁØë«‡ ‰Â“ƒÆÿ·ÏÂô…⁄‰·¶ÿ”‚"
  DecodeRegString TmpStr$, 1
  TmpStr$ = " ö›„Ê‚ó±”ÈÁíòïÑïàä≈··⁄Ê‰ÎÑ∞™√∂äöß°ùöá≠Ø®y¢™§´"
  DecodeRegString TmpStr$, 1
  TmpStr$ = "~èœüí≥™°ò™"
  DecodeRegString TmpStr$, 1
  LOCATE 14, 32
  PRINT ModVar
  LOCATE 15, 32
  PRINT ModVar2
  LOCATE 23, 1
END SUB

' -----------------------------------------------------------------------------
' CheckCargoLimit% - Check whether ship cargo/fuel transfer is within limits
' -----------------------------------------------------------------------------
FUNCTION CheckCargoLimit%
  TmpVal% = CurHull.MaxCargo
  TmpVal% = TmpVal% - CurShip.Colonists - CurShip.Tritanium - CurShip.Duranium - CurShip.Molybdenum - CurShip.Supplies
  TmpVal% = TmpVal% - CurShip.Ammo
  CheckCargoLimit% = TmpVal%
END FUNCTION

' -----------------------------------------------------------------------------
' ChangePassword - Prompt for and update the player's turn password in GEN*.DAT
' -----------------------------------------------------------------------------
SUB ChangePassword
  DIM FixedBuf AS STRING * 1
  SharedInt2% = 15
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt5% = 13
  DrawVectorText "Enter NEW Password:", 330, 270
  TmpStr$ = ""
  KeyIn$ = ""
  SharedInt3% = 0
  SharedInt2% = 12
  SharedInt4% = 1
  GOSUB SubLoc
  TmpStr2$ = TmpStr$
  TmpStr$ = ""
  SharedInt2% = 15
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt5% = 13
  DrawVectorText "confirm NEW Password:", 330, 270
  TmpStr$ = ""
  KeyIn$ = ""
  SharedInt3% = 0
  SharedInt2% = 12
  SharedInt4% = 1
  GOSUB SubLoc
  IF TmpStr$ = TmpStr2$ THEN
    SharedInt2% = 15
    DrawVectorText "New Password will ", 330, 270
    DrawVectorText "take effect next turn", 330, 300
    TmpStr3$ = LEFT$(TmpStr$ + STRING$(10, 0), 10)
    FileNum% = FREEFILE
    TmpVal% = 13
    OPEN GameDir$ + "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT" FOR BINARY AS #FileNum%
    PUT #FileNum%, 142&, TmpVal%
    FOR Idx% = 1 TO 10
      FixedBuf = CHR$(ASC(MID$(TmpStr3$, Idx%, 1)) + 50)
      PUT #FileNum%, Idx% + 143, FixedBuf
    NEXT Idx%
    CLOSE #FileNum%
  ELSE
    SharedInt2% = 12
    DrawVectorText "Password unchanged", 330, 270
  END IF
  EXIT SUB
SubLoc:
  DO WHILE CHR$(13) <> KeyIn$
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
      TmpVal2% = RND * 10
      TmpVal3% = IsValidChar%(TmpStr$)
      LINE (TmpVal3% + 350, 340)-(TmpVal3% + 358, 360), TmpVal2%, BF
    LOOP
    LINE (TmpVal3% + 350, 340)-(TmpVal3% + 372, 360), 13, BF
    IF CHR$(0) + CHR$(75) = KeyIn$ OR CHR$(8) = KeyIn$ THEN
      IF LEN(TmpStr$) > 1 THEN
        TmpVal3% = LEN(TmpStr$)
        TmpStr$ = LEFT$(TmpStr$, TmpVal3% - 1)
      ELSE
        TmpStr$ = ""
      END IF
      KeyIn$ = ""
    END IF
    TmpVal3% = IsValidChar%(TmpStr$)
    LINE (TmpVal3% + 350, 340)-(TmpVal3% + 372, 360), 13, BF
    IF KeyIn$ <> "" THEN
      IF ASC(KeyIn$) > 31 AND LEN(TmpStr$) < 10 AND ASC(KeyIn$) < 200 THEN
        TmpStr$ = TmpStr$ + KeyIn$
      END IF
    END IF
    DrawVectorText TmpStr$, 350, 340
  LOOP
  LINE (300, 230)-(630, 370), 13, BF
  IF TmpStr$ = "" THEN
    TmpStr$ = "NOPASSWORD"
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' VerifySessionFiles - Verify FIZZ.BIN and .DAT/.DIS integrity on game load
' -----------------------------------------------------------------------------
SUB VerifySessionFiles
  DIM FixedBuf AS STRING * 25, FixedBuf2 AS STRING * 25, StrBuf$, StrBuf2$
  IF LEN(DIR$(GameDir$ + "FIZZ.BIN")) = 0 THEN
    RecPos& = 1&
  ELSE
    RecPos2& = 668&
    FileNum& = FREEFILE
    OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
    FOR Idx& = 1 TO 25&
      RecPos3& = Idx& * 4& + 133&
      GET #FileNum&, RecPos3&, RecPos4&
      RecPos2& = RecPos2& + RecPos4&
      RecPos4& = RecPos4& \ Idx& \ 13&
      IF RecPos4& > 0& THEN
        MID$(FixedBuf, Idx&, 1) = CHR$(RecPos4&)
      END IF
    NEXT Idx&
    FOR Idx& = 1 TO 25&
      RecPos3& = Idx& * 4& + 233&
      GET #FileNum&, RecPos3&, RecPos4&
      RecPos2& = RecPos2& + RecPos4&
      RecPos4& = RecPos4& \ Idx& \ 13&
      IF RecPos4& > 0& THEN
        MID$(FixedBuf2, Idx&, 1) = CHR$(RecPos4&)
      END IF
    NEXT Idx&
    GET #FileNum&, 337&, RecPos5&
    CLOSE #FileNum&
    IF RecPos5& <> RecPos2& OR FixedBuf <> ModVar OR FixedBuf2 <> ModVar2 THEN
      RecPos& = 1&
    ELSE
      RecPos& = 0&
    END IF
  END IF
  IF RecPos& = 1& THEN
    DIM ArrA%(11)
    FileNum& = FREEFILE
    OPEN GameDir$ + "init.tmp" FOR BINARY AS #FileNum&
    FOR Idx& = 1 TO 11&
      RecPos3& = Idx& * 2& - 1&
      GET #FileNum&, RecPos3&, ArrA%(Idx&)
    NEXT Idx&
    CLOSE #FileNum&
    FOR Idx2& = 1 TO 11&
      DIM Spare%, Spare2%
      IF ArrA%(Idx2&) = 1 THEN
        TmpStr$ = "SHIP" + LTRIM$(STR$(Idx2&)) + ".DAT"
        TmpStr2$ = "SHIP" + LTRIM$(STR$(Idx2&)) + ".DIS"
        GOSUB SubLoc2
        TmpStr$ = "PDATA" + LTRIM$(STR$(Idx2&)) + ".DAT"
        TmpStr2$ = "PDATA" + LTRIM$(STR$(Idx2&)) + ".DIS"
        GOSUB SubLoc2
        TmpStr$ = "BDATA" + LTRIM$(STR$(Idx2&)) + ".DAT"
        TmpStr2$ = "BDATA" + LTRIM$(STR$(Idx2&)) + ".DIS"
        GOSUB SubLoc2
      END IF
    NEXT Idx2&
  END IF
  EXIT SUB
SubLoc2:
  FileNum& = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
  FileNum2& = FREEFILE
  OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum2&
  FileLen& = LOF(FileNum&) - 20&
  FileLen2& = LOF(FileNum2&) - 20&
  Idx& = 1&
  IF FileLen& = FileLen2& THEN
    DO WHILE Idx& < FileLen&
      IF Idx& + 1000& <= FileLen& THEN
        StrBuf$ = STRING$(1000, 0)
        StrBuf2$ = STRING$(1000, 0)
        GET #FileNum&, Idx&, StrBuf$
        GET #FileNum2&, Idx&, StrBuf2$
        IF StrBuf$ <> StrBuf2$ THEN GOTO LocLbl
        Idx& = Idx& + 1000&
      ELSE
        RecPos6& = FileLen& - Idx&
        StrBuf$ = STRING$(RecPos6&, 0)
        StrBuf2$ = STRING$(RecPos6&, 0)
        GET #FileNum&, Idx&, StrBuf$
        GET #FileNum2&, Idx&, StrBuf2$
        IF StrBuf$ <> StrBuf2$ THEN GOTO LocLbl
        Idx& = Idx& + RecPos6&
      END IF
    LOOP
    CLOSE #FileNum2&
    CLOSE #FileNum&
    RETURN
  END IF
LocLbl:
  SCREEN 0
  COLOR 7
  PRINT "Switching PLANETS.EXE programs in the middle of a turn"
  PRINT "is not allowed. Switch to a new PLANETS.EXE program just"
  PRINT "after you run UNPACK.EXE or before you run UNPACK.EXE"
  PRINT "This is to prevent errors and cheating"
  END
END SUB

' -----------------------------------------------------------------------------
' SaveSessionFiles - Encrypt and update FIZZ.BIN and .DAT checksums on save
' -----------------------------------------------------------------------------
SUB SaveSessionFiles
  DIM ArrA%(11)
  DIM FixedBuf AS STRING * 1, StrBuf$
  FileNum& = FREEFILE
  OPEN GameDir$ + "init.tmp" FOR BINARY AS #FileNum&
  FOR Idx& = 1 TO 11&
    RecPos& = Idx& * 2& - 1&
    GET #FileNum&, RecPos&, ArrA%(Idx&)
  NEXT Idx&
  CLOSE #FileNum&
  RecPos2& = 667&
  FOR Idx2& = 1 TO 11&
    IF ArrA%(Idx2&) = 1 THEN
      RecPos2& = 667&
      TmpStr$ = "SHIP" + LTRIM$(STR$(Idx2&)) + ".DAT"
      GOSUB SubLoc3
      TmpStr$ = "SHIP" + LTRIM$(STR$(Idx2&)) + ".DIS"
      GOSUB SubLoc3
      FileNum& = FREEFILE
      OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
      RecPos& = (Idx2& - 1&) * 12& + 1&
      PUT #FileNum&, RecPos&, RecPos2&
      CLOSE #FileNum&
      RecPos2& = 1667&
      TmpStr$ = "PDATA" + LTRIM$(STR$(Idx2&)) + ".DAT"
      GOSUB SubLoc3
      TmpStr$ = "PDATA" + LTRIM$(STR$(Idx2&)) + ".DIS"
      GOSUB SubLoc3
      OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
      RecPos& = (Idx2& - 1&) * 12& + 5&
      PUT #FileNum&, RecPos&, RecPos2&
      CLOSE #FileNum&
      RecPos2& = 1262&
      TmpStr$ = "BDATA" + LTRIM$(STR$(Idx2&)) + ".DAT"
      GOSUB SubLoc3
      TmpStr$ = "BDATA" + LTRIM$(STR$(Idx2&)) + ".DIS"
      GOSUB SubLoc3
      OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
      RecPos& = (Idx2& - 1&) * 12& + 9&
      PUT #FileNum&, RecPos&, RecPos2&
      CLOSE #FileNum&
    END IF
  NEXT Idx2&
  RecPos2& = 668&
  FileNum& = FREEFILE
  OPEN GameDir$ + "FIZZ.BIN" FOR BINARY AS #FileNum&
  FOR Idx& = 1 TO 25&
    RecPos& = Idx& * 4& + 133&
    RecPos3& = ASC(MID$(ModVar, Idx&, 1))
    RecPos3& = Idx& * RecPos3& * 13&
    RecPos2& = RecPos2& + RecPos3&
    PUT #FileNum&, RecPos&, RecPos3&
  NEXT Idx&
  FOR Idx& = 1 TO 25&
    RecPos& = Idx& * 4& + 233&
    RecPos3& = ASC(MID$(ModVar2, Idx&, 1))
    RecPos3& = Idx& * RecPos3& * 13&
    RecPos2& = RecPos2& + RecPos3&
    PUT #FileNum&, RecPos&, RecPos3&
  NEXT Idx&
  PUT #FileNum&, 337&, RecPos2&
  CLOSE #FileNum&
  EXIT SUB
SubLoc3:
  FileNum& = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&)
  Idx& = 1&
  DO WHILE Idx& < FileLen&
    IF Idx& + 1000& <= FileLen& THEN
      StrBuf$ = STRING$(1000, 0)
      GET #FileNum&, Idx&, StrBuf$
      FOR Idx3& = 1 TO 1000&
        RecPos2& = ASC(MID$(StrBuf$, Idx3&, 1)) + RecPos2&
      NEXT Idx3&
      Idx& = Idx& + 1000&
    ELSE
      Idx3& = FileLen& - Idx&
      StrBuf$ = STRING$(Idx3&, 0)
      GET #FileNum&, Idx&, StrBuf$
      FOR Idx4& = 1 TO Idx3&
        RecPos2& = ASC(MID$(StrBuf$, Idx4&, 1)) + RecPos2&
      NEXT Idx4&
      Idx& = Idx& + Idx3&
    END IF
  LOOP
  GET #FileNum&, Idx&, FixedBuf
  RecPos2& = ASC(FixedBuf) + RecPos2&
  CLOSE #FileNum&
  RETURN
END SUB

' -----------------------------------------------------------------------------
' IsCloakingHull% - Return non-zero if hull type supports cloaking device
' -----------------------------------------------------------------------------
FUNCTION IsCloakingHull% (Arg%)
  SELECT CASE Arg%
  CASE 21, 22, 25, 26, 27, 28, 29, 47, 31, 32, 33, 45
    IsCloakingHull% = 1
  CASE 38, 36, 43, 46, 44, 45
    IsCloakingHull% = 1
  CASE ELSE
    IsCloakingHull% = 0
  END SELECT
END FUNCTION

' -----------------------------------------------------------------------------
' ClearMainPane - Clear the main VGA viewport area
' -----------------------------------------------------------------------------
SUB ClearMainPane
  FOR Idx% = 1 TO 15
    TmpVal% = SharedInt%(Idx%, 1)
    PALETTE Idx%, TmpVal%
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ClearStatusPane - Clear the right-hand status panel
' -----------------------------------------------------------------------------
SUB ClearStatusPane
  FOR Idx& = 1 TO 15&
    RecPos& = SharedInt%(Idx&, 1)
    RecPos2& = SharedInt%(Idx&, 2)
    RecPos3& = SharedInt%(Idx&, 3)
    RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
    PALETTE Idx&, RecPos4&
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' DrawVcrIndicator - Check VCR*.DAT and show VCR availability prompt
' -----------------------------------------------------------------------------
SUB DrawVcrIndicator
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt4% = 2
  SharedInt2% = 0
  TmpStr$ = "VCR" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% > 0 THEN
    DrawVectorText "< V = VCR >", 505, 390
    TmpStr$ = STR$(TmpVal%) + " Visual Combat Recordings "
    IF TmpVal% = 1 THEN
      TmpStr$ = " 1 Visual Combat Recording "
    END IF
    SharedInt2% = 10
    DrawVectorText TmpStr$, 260, 140
  END IF
  TmpStr$ = "MDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  SharedInt2% = 10
  IF TmpVal% > 0 THEN
    TmpStr$ = STR$(TmpVal%) + " messages for you "
    IF TmpVal% = 1 THEN
      TmpStr$ = " 1 message for you "
    END IF
    DrawVectorText TmpStr$, 260, 100
    SharedInt2% = 0
    DrawVectorText "< M = Messages >", 410, 420
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawMainMenuBar - Render top-level F1/F2/F3/VCR navigation bar
' -----------------------------------------------------------------------------
SUB DrawMainMenuBar
  ClearMainPane
  CLS
  SharedInt2% = 7
  SharedInt5% = 8
  SharedInt3% = 0
  SharedInt4% = 0
  LINE (1, 1)-(639, 479), 13, BF
  LINE (25, 25)-(179, 320), 8, BF
  LINE (1, 1)-(639, 479), 7, B
  COLOR 7
  SharedInt2% = 14
  SharedInt3% = 1
  DrawVectorText GetRaceName$(CurPlayer%, 1), 260, 3
  SELECT CASE CurPlayer%
  CASE 1
    TmpVal% = 21
    TmpVal2% = 22
  CASE 2
    TmpVal% = 48
    TmpVal2% = 44
  CASE 3
    TmpVal% = 52
    TmpVal2% = 53
  CASE 4
    TmpVal% = 71
    TmpVal2% = 70
  CASE 5
    TmpVal% = 83
    TmpVal2% = 75
  CASE 6
    TmpVal% = 93
    TmpVal2% = 91
  CASE 7
    TmpVal% = 94
    TmpVal2% = 95
  CASE 8
    TmpVal% = 115
    TmpVal2% = 116
  CASE 9
    TmpVal% = 126
    TmpVal2% = 127
  CASE 10
    TmpVal% = 138
    TmpVal2% = 139
  CASE 11
    TmpVal% = 151
    TmpVal2% = 150
  END SELECT
  LoadResourcePic 50, 50, TmpVal%, 0, 0, 0
  LoadResourcePic 50, 200, TmpVal2%, 1, 0, 1
  LINE (1, 1)-(25, 25), 15
  LINE (25, 25)-(179, 320), 15, B
  LINE (1, 1)-(204, 345), 15, B
  LINE (204, 345)-(180, 321), 15
  LINE (1, 345)-(24, 321), 15
  LINE (180, 24)-(204, 1), 15
  PAINT (3, 20), 7, 15
  PAINT (30, 3), 7, 15
  PAINT (190, 40), 13, 15
  PAINT (20, 335), 13, 15
  SharedInt2% = 0
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt5% = 8
  TmpVal3% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt19%(Idx%) > 0 THEN
      TmpVal3% = 1
    END IF
  NEXT Idx%
  IF TmpVal3% = 1 THEN
    DrawVectorText "< F1 = StarShips >", 18, 360
  END IF
  TmpVal3% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt20%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
      TmpVal3% = 1
    END IF
  NEXT Idx%
  IF TmpVal3% THEN
    DrawVectorText "< F2 = Planets >", 18, 390
  END IF
  IF TmpVal3% THEN
    FOR Idx% = 1 TO 500
      IF SharedInt28%(Idx%) > 0 THEN
        TmpVal3% = -1
      END IF
    NEXT Idx%
  END IF
  IF TmpVal3% = -1 THEN
    DrawVectorText "< F3 = StarBases >", 18, 420
  END IF
  DrawVectorText "< F4 = StarCharts >", 18, 450
  DrawVectorText "< Esc = Exit >", 420, 450
  DrawVectorText "< H >", 575, 450
  DrawVectorText "< P = Password >", 240, 450
  DrawVectorText "< S = Scores >", 240, 420
  DrawVectorText "< W = Write Message >", 240, 390
  DrawVcrIndicator
  SharedInt3% = 2
  SharedInt5% = 13
  SharedInt2% = 12
  ClearStatusPane
END SUB

' -----------------------------------------------------------------------------
' HandleMainKey - Dispatch top-level keyboard commands on the main screen
' -----------------------------------------------------------------------------
SUB HandleMainKey (TextArg$)
  SELECT CASE TextArg$
  CASE CHR$(0) + CHR$(59)
    IF SharedInt21% = 0 THEN
      FOR Idx% = 1 TO 500
        IF SharedInt15%(Idx%) = CurPlayer% THEN
          SharedInt21% = Idx%
        END IF
      NEXT Idx%
    END IF
    IF SharedInt21% < 1 THEN EXIT SUB
    TmpVal% = 0
    SelectShipDialog 0, 0, TmpVal%
    IF TmpVal% = 999 THEN
      LINE (210, 22)-(638, 370), 13, BF
      EXIT SUB
    END IF
    SharedInt24% = 1
    DrawShipNavPanel
    DrawShipDetailPanel 0
    DrawShipStarChart 0
    SharedInt4% = 0
    UpdateShipChart 2
  CASE CHR$(0) + CHR$(60)
    FOR Idx% = 1 TO 500
      IF SharedInt20%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
        SharedInt22% = Idx%
      END IF
    NEXT Idx%
    IF SharedInt22% = 0 THEN EXIT SUB
    TmpVal2% = 0
    SelectPlanetDialog 0, 0, TmpVal2%
    IF TmpVal2% = 999 THEN
      LINE (210, 22)-(638, 370), 13, BF
      EXIT SUB
    END IF
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  CASE CHR$(0) + CHR$(61)
    IF SharedInt22% = 0 THEN
      FOR Idx% = 1 TO 500
        IF SharedInt20%(Idx%) > 0 AND SharedInt28%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
          SharedInt22% = Idx%
        END IF
      NEXT Idx%
    END IF
    IF SharedInt22% = 0 THEN EXIT SUB
    SelectBaseDialog TmpVal2%
    IF TmpVal2% = 999 THEN
      LINE (210, 22)-(638, 370), 13, BF
      EXIT SUB
    END IF
    SharedInt24% = 5
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
  CASE CHR$(0) + CHR$(62)
    SharedInt24% = 3
    RunFullStarChart 2000, 2000
  CASE CHR$(27)
    SelectRaceStartup
    LoadPlayerUniverse
    DrawMainMenuBar
  CASE "m", "M"
    ReadMessagesScreen
  CASE "w", "W"
    ComposeMessageScreen
  CASE "V", "v"
    SaveAndExit
  CASE "S", "s"
    ShowScoreboard
  CASE "H", "h"
    ShowHelpScreen 78, 80
    DrawMainMenuBar
  CASE "P", "p"
    ChangePassword
  END SELECT
END SUB

' -----------------------------------------------------------------------------
' VerifyDatChecksums - Verify SHIP/PDATA/BDATA .DAT/.DIS checksums against GEN*.DAT
' -----------------------------------------------------------------------------
SUB VerifyDatChecksums
  DIM FixedBuf AS STRING * 1, StrBuf$
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%))
  GOSUB SubLoc4
  TmpStr$ = "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum& = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
  GET #FileNum&, 130&, RecPos&
  CLOSE #FileNum&
  IF RecPos& = RecPos2& THEN
    TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%))
    GOSUB SubLoc4
    TmpStr$ = "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
    GET #FileNum&, 134&, RecPos&
    CLOSE #FileNum&
    IF RecPos& = RecPos2& THEN
      TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%))
      GOSUB SubLoc4
      TmpStr$ = "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
      GET #FileNum&, 138&, RecPos&
      CLOSE #FileNum&
      IF RecPos& = RecPos2& THEN
        EXIT SUB
SubLoc4:
        RecPos2& = 0&
        TmpStr2$ = TmpStr$ + ".DIS"
        FileNum& = FREEFILE
        OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum&
        FileLen& = LOF(FileNum&)
        RecPos3& = 1&
        DO WHILE RecPos3& < FileLen&
          IF RecPos3& + 1000& <= FileLen& THEN
            StrBuf$ = STRING$(1000, 0)
            GET #FileNum&, RecPos3&, StrBuf$
            FOR Idx& = 1 TO 1000&
              RecPos2& = ASC(MID$(StrBuf$, Idx&, 1)) + RecPos2&
            NEXT Idx&
            RecPos3& = RecPos3& + 1000&
          ELSE
            RecPos4& = FileLen& - RecPos3&
            StrBuf$ = STRING$(RecPos4&, 0)
            GET #FileNum&, RecPos3&, StrBuf$
            FOR Idx& = 1 TO RecPos4&
              RecPos2& = ASC(MID$(StrBuf$, Idx&, 1)) + RecPos2&
            NEXT Idx&
            RecPos3& = RecPos3& + RecPos4&
          END IF
        LOOP
        GET #FileNum&, RecPos3&, FixedBuf
        RecPos2& = ASC(FixedBuf) + RecPos2&
        CLOSE #FileNum&
        TmpStr2$ = TmpStr$ + ".DAT"
        OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum&
        FileLen& = LOF(FileNum&)
        RecPos3& = 1&
        DO WHILE RecPos3& < FileLen&
          IF RecPos3& + 1000& <= FileLen& THEN
            StrBuf$ = STRING$(1000, 0)
            GET #FileNum&, RecPos3&, StrBuf$
            FOR Idx& = 1 TO 1000&
              RecPos2& = ASC(MID$(StrBuf$, Idx&, 1)) + RecPos2&
            NEXT Idx&
            RecPos3& = RecPos3& + 1000&
          ELSE
            RecPos4& = FileLen& - RecPos3&
            StrBuf$ = STRING$(RecPos4&, 0)
            GET #FileNum&, RecPos3&, StrBuf$
            FOR Idx& = 1 TO RecPos4&
              RecPos2& = ASC(MID$(StrBuf$, Idx&, 1)) + RecPos2&
            NEXT Idx&
            RecPos3& = RecPos3& + RecPos4&
          END IF
        LOOP
        GET #FileNum&, RecPos3&, FixedBuf
        RecPos2& = ASC(FixedBuf) + RecPos2&
        CLOSE #FileNum&
        RETURN
      END IF
    END IF
  END IF
  SCREEN 0
  COLOR 7
  PRINT "ERROR! : UNRECOVERABLE DATA ERROR"
  END
END SUB

' -----------------------------------------------------------------------------
' SaveAndExit - Save encrypted turn data and optionally launch VCR
' -----------------------------------------------------------------------------
SUB SaveAndExit
  TmpStr$ = "VCR" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% > 0 THEN
    LOCATE 15, 33
    COLOR 15
    PRINT "<<< SAVING AND ENCRYPTING DATA >>>";
    SaveSessionFiles
    FinalizeSaveFiles
    LOCATE 15, 33
    PRINT "                                  ";
    TmpVal2% = 667
    OPEN GameDir$ + "VCRINIT.TMP" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, CurPlayer%
    PUT #FileNum%, 3&, TmpVal2%
    PUT #FileNum%, 5&, SharedInt39%
    PUT #FileNum%, 7&, SharedInt37%
    CLOSE #FileNum%
    RUN "VCR"
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawVectorText - Render a string using the built-in vector font at (X,Y)
' -----------------------------------------------------------------------------
SUB DrawVectorText (TextArg$, Arg%, Arg2%)
  TmpVal% = LEN(TextArg$)
  IF TmpVal% = 0 THEN EXIT SUB
  TmpVal2% = Arg%
  TmpVal3% = TmpVal2%
  FOR Idx% = 1 TO TmpVal%
    TmpVal4% = ASC(MID$(TextArg$, Idx%, 1)) - 32
    IF TmpVal4% = 0 THEN
      TmpVal3% = TmpVal3% + 13
    ELSE
      IF TmpVal4% > 0 AND TmpVal4% < 96 THEN
        TmpVal3% = SharedInt6%(TmpVal4%, 1) + TmpVal3% + 1
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% = 1 THEN
    TmpVal3% = Arg% + 16
  END IF
  IF SharedInt4% = 1 THEN
    LINE (Arg%, Arg2%)-(TmpVal3%, Arg2% + 15), SharedInt5%, BF
  END IF
  IF SharedInt4% = 2 THEN
    LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 5, Arg2% + 19), SharedInt5%, BF
  END IF
  FOR Idx% = 1 TO TmpVal%
    TmpVal5% = ASC(MID$(TextArg$, Idx%, 1))
    TmpVal6% = 0
    DrawVectorChar TmpVal2%, Arg2%, TmpVal5%, TmpVal6%
    TmpVal2% = TmpVal2% + TmpVal6% + 1
  NEXT Idx%
  IF TmpVal% = 1 THEN
    TmpVal2% = Arg% + 16
  END IF
  IF SharedInt3% = 1 THEN
    LINE (Arg% - 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% - 1), 15
    LINE (Arg% - 2, Arg2% - 1)-(Arg% - 2, Arg2% + 17), 7
    LINE (Arg% - 2, Arg2% + 17)-(TmpVal3% + 2, Arg2% + 17), 0
    LINE (TmpVal3% + 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% + 17), 0
  END IF
  IF SharedInt3% = 2 THEN
    LINE (Arg% - 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% - 5), 15
    LINE (Arg% - 4, Arg2% - 5)-(Arg% - 4, Arg2% + 19), 7
    LINE (Arg% - 4, Arg2% + 19)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (TmpVal3% + 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (Arg% - 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% - 6), 7
    LINE (Arg% - 5, Arg2% - 6)-(Arg% - 5, Arg2% + 20), 7
    LINE (Arg% - 5, Arg2% + 20)-(TmpVal3% + 5, Arg2% + 20), 0
    LINE (TmpVal3% + 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% + 20), 0
    IF SharedInt4% = 1 THEN
      LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 6, Arg2% + 21), SharedInt5%, B
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawSmallText - Render a string using the compact vector font at (X,Y)
' -----------------------------------------------------------------------------
SUB DrawSmallText (TextArg$, Arg%, Arg2%)
  TmpVal% = Arg%
  TmpVal2% = LEN(TextArg$)
  IF TmpVal2% = 0 THEN EXIT SUB
  FOR Idx% = 1 TO TmpVal2%
    TmpVal3% = ASC(MID$(TextArg$, Idx%, 1))
    TmpVal4% = 0
    DrawSmallChar TmpVal%, Arg2%, TmpVal3%, TmpVal4%
    TmpVal% = TmpVal% + TmpVal4% + 3
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' LoadResourcePic - Extract and display a VGA ship/planet picture from RESOURCE.PLN
' -----------------------------------------------------------------------------
SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
  DIM RecPos&, RecPos2&, RecPos3&, TmpRec AS PicRec
  DIM ArrA%(2665)
  RecPos& = Arg3%
  IF RecPos& = 16& AND CurShip.EngineId = 9 THEN
    RecPos& = 30&
  END IF
  LINE (Arg%, Arg2%)-(Arg% + 104, Arg2% + 92), 0, BF
  FileNum% = FREEFILE
  OPEN "RESOURCE.PLN" FOR BINARY AS #FileNum%
  RecPos2& = (RecPos& - 1&) * 5537& + 1&
  GET #FileNum%, RecPos2&, TmpRec
  CLOSE #FileNum%
  DEF SEG = VARSEG(TmpRec.PicId)
  BSAVE "temp.pln", VARPTR(TmpRec.PicId), 5330
  DEF SEG = VARSEG(ArrA%(1))
  BLOAD "temp.pln", VARPTR(ArrA%(1))
  DEF SEG
  TmpVal% = 2651
  FOR Idx% = 1 TO 5
    FOR Idx2% = 1 TO 3
      SharedInt%(Idx%, Idx2%) = ArrA%(TmpVal%)
      TmpVal% = TmpVal% + 1
    NEXT Idx2%
    IF SharedInt40% = 105 THEN
      SWAP SharedInt%(Idx%, 1), SharedInt%(Idx%, 2)
    END IF
    SELECT CASE SharedInt40%
    CASE 49, 104
      SWAP SharedInt%(Idx%, 1), SharedInt%(Idx%, 3)
    END SELECT
    IF Arg6% = 1 THEN
      RecPos3& = SharedInt%(Idx%, 1) + SharedInt%(Idx%, 2) * 65536 + SharedInt%(Idx%, 3) * 256
    END IF
    IF Arg5% = 1 THEN
      PALETTE Idx%, RecPos3&
    END IF
  NEXT Idx%
  PUT (Arg%, Arg2%), ArrA%(1), PSET
  IF Arg4% = 0 THEN EXIT SUB
  PSET (Arg%, Arg2%), 15
  DRAW "c7r105c15d93l105c7u93"
  DRAW "bu4c15r109c7d101l113c15u101r5"
END SUB

' -----------------------------------------------------------------------------
' LoadBaseRec - Read starbase record from BDATA*.DAT
' -----------------------------------------------------------------------------
SUB LoadBaseRec (Arg%)
  DIM RecPos&, RecPos2&
  SharedInt34% = 6
  RecPos& = 156&
  RecPos3& = Arg%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos2&, CurBase
  CLOSE #FileNum%
  TmpVal% = 1
  IF TmpVal% + 6 < SharedInt34% THEN
    SCREEN 0
    END
  END IF
END SUB

' -----------------------------------------------------------------------------
' LoadBeamSpec - Read beam weapon specification from BEAMSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadBeamSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN EXIT SUB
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
  IF Arg% < 1 OR Arg% > 9 THEN
    BEEP
  END IF
  TmpVal% = 66
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "ENGSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurEngine
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' DrawStatusBanner - Display a banner message in the status bar
' -----------------------------------------------------------------------------
SUB DrawStatusBanner (TextArg$)
  FOR Idx% = 1 TO 16
    SharedLong&(Idx%) = 2! ^ (Idx% - 1)
  NEXT Idx%
  FileNum% = FREEFILE
  OPEN TextArg$ FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 96
    FOR Idx2% = 1 TO 16
      GET #FileNum%,, SharedInt7%(Idx%, Idx2%)
    NEXT Idx2%
  NEXT Idx%
  CLOSE #FileNum%
  FOR Idx% = 1 TO 96
    TmpVal% = 0
    TmpVal2% = 1
    TmpVal3% = 1
    TmpVal4% = 1
    FOR Idx3% = 1 TO 16
      FOR Idx4% = 1 TO 16
        IF SharedInt7%(Idx%, Idx3%) AND SharedLong&(Idx4%) THEN
          IF Idx4% > TmpVal4% THEN
            TmpVal4% = Idx4%
          END IF
        END IF
      NEXT Idx4%
      IF SharedInt7%(Idx%, Idx3%) <> 0 THEN
        TmpVal3% = Idx3%
        TmpVal% = 1
      END IF
      IF TmpVal% = 0 AND SharedInt7%(Idx%, Idx3%) = 0 THEN
        TmpVal2% = Idx3%
      END IF
    NEXT Idx3%
    SharedInt6%(Idx%, 1) = TmpVal4%
    SharedInt6%(Idx%, 2) = TmpVal2%
    SharedInt6%(Idx%, 3) = TmpVal3%
  NEXT Idx%
  PRINT
END SUB

' -----------------------------------------------------------------------------
' LoadHullSpec - Read hull specification from HULLSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadHullSpec (Arg%)
  IF Arg% < 1 THEN EXIT SUB
  TmpVal% = 60
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurHull
  CLOSE #FileNum%
  SharedInt40% = Arg%
END SUB

' -----------------------------------------------------------------------------
' LoadPlayerUniverse - Load TRUEHULL.DAT, SHIPXY, SHIP, PDATA, and BDATA for player
' -----------------------------------------------------------------------------
SUB LoadPlayerUniverse
  DIM RecPos&, RecPos2&
  CLS
  SharedInt3% = 1
  FOR Idx& = 1 TO 500&
    SharedInt27%(Idx&) = 0
    SharedInt20%(Idx&) = 0
    SharedInt19%(Idx&) = 0
    SharedInt28%(Idx&) = 0
  NEXT Idx&
  TmpStr$ = "SHIPXY" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 500&
    GET #FileNum%,, SharedInt13%(Idx&)
    GET #FileNum%,, SharedInt14%(Idx&)
    GET #FileNum%,, SharedInt15%(Idx&)
    GET #FileNum%,, SharedInt16%(Idx&)
    IF SharedInt15%(Idx&) > 11 OR SharedInt15%(Idx&) < 0 THEN
      SharedInt15%(Idx&) = 0
    END IF
    IF ABS(SharedInt14%(Idx&)) > 10000 THEN
      SharedInt14%(Idx&) = 0
    END IF
    IF ABS(SharedInt13%(Idx&)) > 10000 THEN
      SharedInt13%(Idx&) = 0
    END IF
    IF ABS(SharedInt16%(Idx&)) > 10000 THEN
      SharedInt16%(Idx&) = 0
    END IF
  NEXT Idx&
  CLOSE #FileNum%
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  FOR Idx2% = 1 TO 500
    IF SharedInt15%(Idx2%) = CurPlayer% THEN
      SharedInt15%(Idx2%) = 0
    END IF
  NEXT Idx2%
  IF TmpVal% > 0 THEN
    FOR Idx2% = 1 TO TmpVal%
      LoadShipRec Idx2%
      SharedInt19%(CurShip.ShipId) = Idx2%
      SharedInt15%(CurShip.ShipId) = CurShip.Owner
      SharedInt13%(CurShip.ShipId) = CurShip.PosX
      SharedInt14%(CurShip.ShipId) = CurShip.PosY
    NEXT Idx2%
  END IF
  TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal2%
  CLOSE #FileNum%
  IF TmpVal2% > 0 THEN
    FOR Idx2% = 1 TO TmpVal2%
      LoadPlanetRec Idx2%
      SharedInt20%(CurPlanet.PlanetId) = Idx2%
      SharedInt10%(CurPlanet.PlanetId) = CurPlanet.Owner
    NEXT Idx2%
  END IF
  TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal3%
  CLOSE #FileNum%
  IF TmpVal3% > 0 THEN
    FOR Idx2% = 1 TO TmpVal3%
      LoadBaseRec Idx2%
      SharedInt28%(CurBase.BaseId) = Idx2%
    NEXT Idx2%
  END IF
  TmpStr$ = "TARGET" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  RecPos2& = 34&
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, SharedInt35%
  FOR Idx& = 1 TO SharedInt35%
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, TargetList(Idx&)
  NEXT Idx&
  CLOSE #FileNum%
  FOR Idx3% = 1 TO 500
    IF SharedInt15%(Idx3%) > 0 THEN
      FOR Idx4% = 1 TO 500
        IF SharedInt13%(Idx3%) = SharedInt8%(Idx4%) AND SharedInt14%(Idx3%) = SharedInt9%(Idx4%) THEN
          SharedInt27%(Idx3%) = 1
          IF SharedInt15%(Idx3%) = CurPlayer% THEN
            SharedInt27%(Idx3%) = 2
          END IF
        END IF
      NEXT Idx4%
    END IF
  NEXT Idx3%
  PRINT
  OPEN "TRUEHULL.DAT" FOR BINARY AS #FileNum%
  FOR Idx& = 1 TO 20&
    RecPos& = (Idx& - 1&) * 2& + (CurPlayer% - 1) * 40 + 1&
    GET #FileNum%, RecPos&, SharedInt29%(Idx&)
  NEXT Idx&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadPlanetRec - Read planet record from PDATA*.DAT
' -----------------------------------------------------------------------------
SUB LoadPlanetRec (Arg%)
  DIM RecPos&, RecPos2&
  RecPos& = 85&
  RecPos3& = Arg%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos2&, CurPlanet
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadShipRec - Read ship record from SHIP*.DAT
' -----------------------------------------------------------------------------
SUB LoadShipRec (Arg%)
  DIM RecPos&, RecPos2&
  RecPos3& = Arg%
  RecPos& = 107&
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos2&, CurShip
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadTorpSpec - Read torpedo specification from TORPSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadTorpSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN EXIT SUB
  TmpVal% = 38
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurTorp
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' MissionName$ - Return display name for ship mission ID
' -----------------------------------------------------------------------------
FUNCTION MissionName$ (Arg%)
  SELECT CASE Arg%
  CASE 1
    TmpStr$ = "EXPLORATION"
  CASE 2
    TmpStr$ = "MINE SWEEP"
  CASE 3
    TmpStr$ = "LAY MINES"
  CASE 4
    TmpStr$ = "KILL!!!"
  CASE 5
    TmpStr$ = "SENSOR SWEEP"
  CASE 6
    TmpStr$ = "COLONIZE"
  CASE 7
    TmpStr$ = "TOW"
    IF CurShip.TowTarget > 0 THEN
      TmpStr$ = "TOWING Ship" + STR$(CurShip.TowTarget)
    END IF
  CASE 8
    TmpStr$ = "INTERCEPT"
    IF CurShip.InterceptTarget > 0 THEN
      TmpStr$ = "INTERCEPT Ship" + STR$(CurShip.InterceptTarget)
    END IF
  CASE 9
    SELECT CASE CurPlayer%
    CASE 1
      TmpStr$ = "SUPER REFIT"
    CASE 2
      TmpStr$ = "Hssssss!"
    CASE 3
      TmpStr$ = "SUPER SPY"
    CASE 4
      TmpStr$ = "PILLAGE PLANET!"
    CASE 5
      TmpStr$ = "ROB SHIP"
    CASE 6
      TmpStr$ = "REPAIR SELF"
    CASE 7
      TmpStr$ = "LAY WEB MINES"
    CASE 8
      TmpStr$ = "DARK SENSE"
    CASE 9
      TmpStr$ = "BUILD FIGHTERS"
    CASE 10
      TmpStr$ = "REBEL GROUND ATTACK"
    CASE 11
      TmpStr$ = "BUILD FIGHTERS"
    END SELECT
  CASE 10
    IF IsCloakingHull%(CurShip.HullId) THEN
      TmpStr$ = "CLOAK!"
    ELSE
      TmpStr$ = "nul"
    END IF
  CASE 11
    TmpStr$ = "BEAM UP Fuel"
  CASE 12
    TmpStr$ = "BEAM UP Duranium"
  CASE 13
    TmpStr$ = "BEAM UP Tritanium"
  CASE 14
    TmpStr$ = "BEAM UP Molybd."
  CASE 15
    TmpStr$ = "BEAM UP Supplies"
  END SELECT
  MissionName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' MouseInt - Invoke DOS INT 33h mouse driver with AX/BX/CX/DX registers
' -----------------------------------------------------------------------------
SUB MouseInt (Arg%, Arg2%, Arg3%, Arg4%) STATIC
  DIM ModVar4 AS RegType
  IF ModInt13% = 0 THEN
    DEF SEG = 0
    ModLong5& = PEEK(207) * 256& + PEEK(206)
    ModLong6& = PEEK(205) * 256& + PEEK(204)
    DEF SEG = ModLong5&
    IF ModLong5& = 0& AND ModLong6& = 0& OR PEEK(ModLong6&) = 207 THEN
      ModInt14% = 0
      ModInt13% = -1
      DEF SEG
    END IF
  END IF
  IF ModInt14% <> 0 OR ModInt13% <> -1 THEN
    ModVar4.ax = Arg%
    ModVar4.bx = Arg2%
    ModVar4.cx = Arg3%
    ModVar4.dx = Arg4%
    INTERRUPT 51, ModVar4, ModVar4
    Arg% = ModVar4.ax
    Arg2% = ModVar4.bx
    Arg3% = ModVar4.cx
    Arg4% = ModVar4.dx
    IF ModInt13% THEN EXIT SUB
    IF Arg% AND NOT ModInt13% THEN
      ModInt14% = -1
      DEF SEG
    END IF
    ModInt13% = -1
  END IF
END SUB

' -----------------------------------------------------------------------------
' MouseHide - Hide mouse cursor (INT 33h AX=2)
' -----------------------------------------------------------------------------
SUB MouseHide
  MouseInt 0, 0, 0, 0
END SUB

' -----------------------------------------------------------------------------
' MouseInit - Initialize mouse driver and query presence
' -----------------------------------------------------------------------------
SUB MouseInit (Arg%) STATIC
  Arg% = 0
  MouseInt Arg%, 0, 0, 0
END SUB

' -----------------------------------------------------------------------------
' MouseSetPos - Move mouse cursor to (X,Y) coordinates
' -----------------------------------------------------------------------------
SUB MouseSetPos (Arg%, Arg2%) STATIC
  MouseInt 11, 0, Arg%, Arg2%
END SUB

' -----------------------------------------------------------------------------
' MouseGetStatus - Query mouse button state and (X,Y) coordinates
' -----------------------------------------------------------------------------
SUB MouseGetStatus (Arg%, Arg2%, Arg3%) STATIC
  ModInt15% = 5
  ModInt16% = 0
  ModInt17% = 0
  MouseInt ModInt15%, Arg%, Arg2%, Arg3%
END SUB

' -----------------------------------------------------------------------------
' MouseShow - Show mouse cursor (INT 33h AX=1)
' -----------------------------------------------------------------------------
SUB MouseShow (Arg%, Arg2%, Arg3%) STATIC
  ModInt18% = 5
  Arg% = 1
  MouseInt ModInt18%, Arg%, Arg2%, Arg3%
END SUB

' -----------------------------------------------------------------------------
' PollPlanetMouse - Handle mouse clicks on the planet star chart
' -----------------------------------------------------------------------------
SUB PollPlanetMouse (Arg%)
  Arg% = 0
  MouseSetPos TmpVal%, TmpVal2%
  MouseGetStatus TmpVal3%, 0, 0
  MouseShow TmpVal4%, 0, 0
  IF TmpVal3% > 0 THEN
    SharedInt36% = 1
    TmpVal% = 1
  END IF
  IF TmpVal4% > 0 THEN
    SharedInt36% = 2
    TmpVal% = 1
  END IF
  IF TmpVal% <> 0 OR TmpVal2% <> 0 THEN
    SharedInt25% = SharedInt25% + TmpVal%
    SharedInt26% = SharedInt26% - TmpVal2%
    IF SharedInt25% > 160 THEN
      SharedInt25% = 160
    END IF
    IF SharedInt25% < -160 THEN
      SharedInt25% = -160
    END IF
    IF SharedInt26% > 140 THEN
      SharedInt26% = 140
    END IF
    IF SharedInt26% < -140 THEN
      SharedInt26% = -140
    END IF
    IF SharedInt12% = 1 THEN
      DrawPlanetStarChart 1
    END IF
    SharedInt12% = 1
    Arg% = 1
  END IF
END SUB

' -----------------------------------------------------------------------------
' PollShipMouse - Handle mouse clicks on the ship star chart
' -----------------------------------------------------------------------------
SUB PollShipMouse (Arg%)
  MouseSetPos TmpVal%, TmpVal2%
  MouseGetStatus TmpVal3%, 0, 0
  MouseShow TmpVal4%, 0, 0
  IF SharedInt39% = 1 THEN
    IF SharedInt38% = 1 THEN
      TmpVal% = 0
      TmpVal2% = 0
      TmpVal3% = 0
      TmpVal4% = 0
    END IF
  END IF
  IF TmpVal3% > 0 THEN
    SharedInt36% = 1
    TmpVal% = 1
  END IF
  IF TmpVal4% > 0 THEN
    SharedInt36% = 2
    TmpVal% = 1
  END IF
  IF TmpVal% <> 0 OR TmpVal2% <> 0 THEN
    CurShip.WaypointDx = CurShip.WaypointDx + TmpVal%
    CurShip.WaypointDy = CurShip.WaypointDy - TmpVal2%
    IF CurShip.WaypointDx > 160 THEN
      CurShip.WaypointDx = 160
    END IF
    IF CurShip.WaypointDx < -160 THEN
      CurShip.WaypointDx = -160
    END IF
    IF CurShip.WaypointDy > 140 THEN
      CurShip.WaypointDy = 140
    END IF
    IF CurShip.WaypointDy < -140 THEN
      CurShip.WaypointDy = -140
    END IF
    IF CurShip.InterceptTarget > 0 THEN
      CurShip.InterceptTarget = 0
      CurShip.Mission = 1
      DrawShipDetailPanel 1
    END IF
    SharedInt11% = 1
    Arg% = 1
    UpdateShipChart 1
  END IF
END SUB

' -----------------------------------------------------------------------------
' LoginPlayer% - Verify player password and initialize session from GEN*.DAT
' -----------------------------------------------------------------------------
FUNCTION LoginPlayer%
  DIM FixedBuf AS STRING * 10, FixedBuf2 AS STRING * 10, FixedBuf3 AS STRING * 10, FixedBuf4 AS STRING * 10, RecPos&
  DIM RecPos2&
  LoginPlayer% = 0
  IF CurPlayer% >= 1 AND CurPlayer% <= 11 THEN
    TmpVal% = 107
    FileNum% = FREEFILE
    OPEN GameDir$ + "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT" FOR BINARY AS #FileNum%
    GET #FileNum%, TmpVal%, TmpVal2%
    TmpVal% = TmpVal% + 2
    GET #FileNum%, TmpVal%, FixedBuf
    TmpVal% = TmpVal% + 10
    GET #FileNum%, TmpVal%, FixedBuf2
    CLOSE #FileNum%
    FOR Idx% = 1 TO 10
      MID$(FixedBuf3, Idx%, 1) = CHR$(ASC(MID$(FixedBuf2, Idx%, 1)) + Idx%)
    NEXT Idx%
    FOR Idx% = 1 TO 10
      TmpVal3% = ASC(MID$(FixedBuf, Idx%, 1))
      IF TmpVal3% > 31 THEN
        TmpVal3% = ASC(MID$(FixedBuf, Idx%, 1)) - ASC(MID$(FixedBuf2, 11 - Idx%, 1)) + 32
        MID$(FixedBuf, Idx%, 1) = CHR$(TmpVal3%)
      END IF
    NEXT Idx%
    IF TmpVal2% = CurPlayer% THEN
      TmpStr$ = ""
      FOR Idx2% = 1 TO 10
        TmpVal4% = ASC(MID$(FixedBuf, Idx2%, 1))
        IF TmpVal4% > 31 THEN
          TmpStr$ = TmpStr$ + CHR$(TmpVal4%)
        END IF
      NEXT Idx2%
      TmpVal5% = 0
      TmpStr2$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 1&, TmpVal6%
      RecPos& = 107&
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 1
      END IF
      TmpStr2$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 1&, TmpVal6%
      RecPos& = 107&
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf2 THEN
        TmpVal5% = 2
      END IF
      TmpStr2$ = "TARGET" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      RecPos& = 34&
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 1&, TmpVal6%
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 3
      END IF
      TmpStr2$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 1&, TmpVal6%
      RecPos& = 85&
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 4
      END IF
      TmpStr2$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 1&, TmpVal6%
      RecPos& = 85&
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf2 THEN
        TmpVal5% = 5
      END IF
      TmpStr2$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      RecPos& = 156&
      GET #FileNum%, 1&, TmpVal6%
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 6
      END IF
      TmpStr2$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DIS"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      RecPos& = 156&
      GET #FileNum%, 1&, TmpVal6%
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf2 THEN
        TmpVal5% = 7
      END IF
      TmpStr2$ = "SHIPXY" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      GET #FileNum%, 4001&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 8
      END IF
      TmpStr2$ = "VCR" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
      OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
      RecPos& = 100&
      GET #FileNum%, 1&, TmpVal6%
      RecPos3& = TmpVal6%
      RecPos2& = RecPos& * RecPos3& + 3&
      GET #FileNum%, RecPos2&, FixedBuf4
      CLOSE #FileNum%
      IF FixedBuf4 <> FixedBuf3 THEN
        TmpVal5% = 8
      END IF
      IF TmpVal5% > 0 THEN
        SCREEN 0
        COLOR 7
        PRINT "ERROR! : Confused Bovine error number "; TmpVal5%
        PRINT "         Catch the Cows!"
        END
      END IF
      IF TmpStr$ = "NOPASSWORD" THEN
        LoginPlayer% = 1
      ELSE
        SharedInt3% = 0
        SharedInt4% = 0
        SharedInt2% = 10
        DrawVectorText "Enter Password:", 350, 320
        TmpStr3$ = ""
        KeyIn$ = ""
        DO WHILE CHR$(13) <> KeyIn$
          KeyIn$ = ""
          DO WHILE KeyIn$ = ""
            KeyIn$ = INKEY$
            TmpVal7% = LEN(TmpStr3$)
            TmpVal6% = RND * 10
            LINE (TmpVal7% * 8 + 350, 340)-(TmpVal7% * 8 + 358, 348), TmpVal6%, BF
          LOOP
          IF ASC(KeyIn$) > 31 THEN
            TmpStr3$ = TmpStr3$ + KeyIn$
          END IF
        LOOP
        LINE (340, 310)-(620, 350), 13, BF
        IF TmpStr3$ = TmpStr$ THEN
          LoginPlayer% = 1
        END IF
      END IF
    END IF
  END IF
END FUNCTION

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
' DrawVectorChar - Render a standard-size vector character glyph
' -----------------------------------------------------------------------------
SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
  DIM ArrA%(136)
  DIM Spare%, Spare2%
  TmpVal% = SharedInt2%
  IF SharedInt37% = 1 AND TmpVal% = 0 THEN
    SharedInt2% = 9
  END IF
  IF SharedInt37% = 1 AND SharedInt2% = 11 THEN
    SharedInt2% = 12
  END IF
  IF Arg3% = 32 THEN
    Arg4% = 12
  END IF
  IF Arg3% < 33 OR Arg3% > 128 THEN EXIT SUB
  DIM Spare3%, Spare4%, Spare5%, Spare6%
  TmpVal2% = Arg3% - 32
  Arg4% = SharedInt6%(TmpVal2%, 1)
  FOR Idx% = SharedInt6%(TmpVal2%, 2) TO SharedInt6%(TmpVal2%, 3)
    FOR Idx2% = 1 TO Arg4%
      IF SharedInt7%(TmpVal2%, Idx%) AND SharedLong&(Idx2%) THEN
        PSET (Arg% + Idx2%, Arg2% + Idx%), SharedInt2%
      END IF
    NEXT Idx2%
  NEXT Idx%
  SharedInt2% = TmpVal%
END SUB

' -----------------------------------------------------------------------------
' DrawSmallChar - Render a compact vector character glyph
' -----------------------------------------------------------------------------
SUB DrawSmallChar (Arg%, Arg2%, Arg3%, Arg4%)
  DIM Spare%, Spare2%, Spare3%, Spare4%
  IF Arg3% = 32 THEN
    Arg4% = 24
  END IF
  IF Arg3% < 33 OR Arg3% > 128 THEN EXIT SUB
  TmpVal% = Arg3% - 32
  Arg4% = SharedInt6%(TmpVal%, 1)
  FOR Idx% = SharedInt6%(TmpVal%, 2) TO SharedInt6%(TmpVal%, 3)
    FOR Idx2% = 1 TO Arg4%
      IF SharedInt7%(TmpVal%, Idx%) AND SharedLong&(Idx2%) THEN
        LINE (Arg% + Idx2% * 2 - 1, Arg2% + Idx% * 2 - 1)-(Arg% + Idx2% * 2, Arg2% + Idx% * 2), SharedInt2%, BF
      END IF
    NEXT Idx2%
  NEXT Idx%
  Arg4% = Arg4% * 2
END SUB

' -----------------------------------------------------------------------------
' UpdateControlSum - Recompute record checksum and write to CONTROL.DAT
' -----------------------------------------------------------------------------
SUB UpdateControlSum (Arg%)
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
  PUT #FileNum&, RecPos5&, RecPos2&
  CLOSE #FileNum&
  IF SharedInt34% > 7 THEN
    SCREEN 0
    PRINT " Out of Hunk space at : B553:A345"
    END
  END IF
END SUB

' -----------------------------------------------------------------------------
' FinalizeSaveFiles - Write updated checksums to GEN*.DAT and init.tmp
' -----------------------------------------------------------------------------
SUB FinalizeSaveFiles
  DIM FixedBuf AS STRING * 1
  DIM ArrA%(11)
  DIM StrBuf$
  FileNum& = FREEFILE
  OPEN GameDir$ + "init.tmp" FOR BINARY AS #FileNum&
  FOR Idx& = 1 TO 11&
    RecPos& = Idx& * 2& - 1&
    GET #FileNum&, RecPos&, ArrA%(Idx&)
  NEXT Idx&
  CLOSE #FileNum&
  FOR Idx2& = 1 TO 11&
    IF ArrA%(Idx2&) = 1 THEN
      TmpStr$ = "SHIP" + LTRIM$(STR$(Idx2&))
      GOSUB SubLoc5
      TmpStr$ = "GEN" + LTRIM$(STR$(Idx2&)) + ".DAT"
      FileNum2& = FREEFILE
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2&
      PUT #FileNum2&, 130&, RecPos2&
      CLOSE #FileNum2&
      TmpStr$ = "PDATA" + LTRIM$(STR$(Idx2&))
      GOSUB SubLoc5
      TmpStr$ = "GEN" + LTRIM$(STR$(Idx2&)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2&
      PUT #FileNum2&, 134&, RecPos2&
      CLOSE #FileNum2&
      TmpStr$ = "BDATA" + LTRIM$(STR$(Idx2&))
      GOSUB SubLoc5
      TmpStr$ = "GEN" + LTRIM$(STR$(Idx2&)) + ".DAT"
      OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum2&
      PUT #FileNum2&, 138&, RecPos2&
      CLOSE #FileNum2&
    END IF
  NEXT Idx2&
  EXIT SUB
SubLoc5:
  RecPos2& = 0&
  TmpStr2$ = TmpStr$ + ".DIS"
  FileNum2& = FREEFILE
  OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum2&
  FileLen& = LOF(FileNum2&)
  Idx& = 1&
  DO WHILE Idx& < FileLen&
    IF Idx& + 1000& <= FileLen& THEN
      StrBuf$ = STRING$(1000, 0)
      GET #FileNum2&, Idx&, StrBuf$
      FOR Idx3& = 1 TO 1000&
        RecPos2& = ASC(MID$(StrBuf$, Idx3&, 1)) + RecPos2&
      NEXT Idx3&
      Idx& = Idx& + 1000&
    ELSE
      Idx3& = FileLen& - Idx&
      StrBuf$ = STRING$(Idx3&, 0)
      GET #FileNum2&, Idx&, StrBuf$
      FOR Idx4& = 1 TO Idx3&
        RecPos2& = ASC(MID$(StrBuf$, Idx4&, 1)) + RecPos2&
      NEXT Idx4&
      Idx& = Idx& + Idx3&
    END IF
  LOOP
  GET #FileNum2&, Idx&, FixedBuf
  RecPos2& = ASC(FixedBuf) + RecPos2&
  CLOSE #FileNum2&
  TmpStr2$ = TmpStr$ + ".DAT"
  OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum2&
  FileLen& = LOF(FileNum2&)
  Idx& = 1&
  DO WHILE Idx& < FileLen&
    IF Idx& + 1000& <= FileLen& THEN
      StrBuf$ = STRING$(1000, 0)
      GET #FileNum2&, Idx&, StrBuf$
      FOR Idx3& = 1 TO 1000&
        RecPos2& = ASC(MID$(StrBuf$, Idx3&, 1)) + RecPos2&
      NEXT Idx3&
      Idx& = Idx& + 1000&
    ELSE
      Idx3& = FileLen& - Idx&
      GET #FileNum2&, Idx&, StrBuf$
      FOR Idx4& = 1 TO Idx3&
        RecPos2& = ASC(MID$(StrBuf$, Idx4&, 1)) + RecPos2&
      NEXT Idx4&
      Idx& = Idx& + Idx3&
    END IF
  LOOP
  GET #FileNum2&, Idx&, FixedBuf
  RecPos2& = ASC(FixedBuf) + RecPos2&
  CLOSE #FileNum2&
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ShowHelpScreen - Display paged help text from PLNHELP.DAT
' -----------------------------------------------------------------------------
SUB ShowHelpScreen (Arg%, Arg2%)
  DIM RecPos&, FixedBuf AS STRING * 1
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt2% = 0
  SharedInt5% = 8
  TmpVal% = Arg%
  CLS
  LINE (575, 1)-(639, 479), 13, BF
  LINE (575, 1)-(639, 479), 8, B
  LINE (579, 4)-(636, 476), 0, B
  IF Arg% < Arg2% THEN
    DrawVectorText "~", 590, 65
  END IF
  DrawVectorText "Esc", 590, 150
  SharedInt2% = 7
  SharedInt4% = 0
  SharedInt3% = 0
  DrawVectorText "Help", 590, 200
  SharedInt2% = 7
  DrawVectorText "Page", 590, 280
  DrawVectorText " of", 590, 320
  SharedInt2% = 0
  SharedInt4% = 2
  SharedInt3% = 2
  GOSUB SubLoc6
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        GOSUB SubLoc7
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        GOSUB SubLoc8
      END IF
      IF CHR$(27) = KeyIn$ THEN
        FOR Idx% = 0 TO 15
          PALETTE Idx%, 0&
        NEXT Idx%
        CLS
        TmpVal2% = 1
        EXIT SUB
      END IF
    END IF
  LOOP
SubLoc8:
  IF Arg2% = TmpVal% THEN
    RETURN
  END IF
  SharedInt2% = 8
  DrawVectorText "*", 590, 65
  SharedInt2% = 0
  DrawVectorText "|", 590, 15
  TmpVal% = TmpVal% + 1
  GOSUB SubLoc6
  IF Arg2% > TmpVal% THEN
    DrawVectorText "~", 590, 65
  END IF
  RETURN
SubLoc7:
  IF Arg% = TmpVal% THEN
    RETURN
  END IF
  SharedInt2% = 8
  DrawVectorText "*", 590, 15
  SharedInt2% = 0
  DrawVectorText "~", 590, 65
  TmpVal% = TmpVal% - 1
  GOSUB SubLoc6
  IF Arg% < TmpVal% THEN
    DrawVectorText "|", 590, 15
  END IF
  RETURN
SubLoc6:
  TmpVal3% = 1
  LINE (0, 0)-(570, 480), 0, BF
  COLOR 10
  FileNum% = FREEFILE
  OPEN "plnhelp.dat" FOR BINARY AS #FileNum%
  TmpVal4% = 6 * TmpVal% - 5
  TmpVal5% = 6 * TmpVal% - 1
  GET #FileNum%, TmpVal4%, RecPos&
  GET #FileNum%, TmpVal5%, TmpVal6%
  StrBuf$ = STRING$(TmpVal6%, 32)
  GET #FileNum%, RecPos&, StrBuf$
  CLOSE #FileNum%
  IF TmpVal6% > 1 THEN
    LOCATE 1, 2
    TmpVal3% = 2
    FOR Idx% = 1 TO TmpVal6%
      FixedBuf = CHR$(ASC(MID$(StrBuf$, Idx%, 1)) - 13)
      IF FixedBuf <> CHR$(13) THEN
        IF FixedBuf <> CHR$(10) THEN
          PRINT FixedBuf;
        END IF
      ELSE
        LOCATE TmpVal3%, 2
        TmpVal3% = TmpVal3% + 1
      END IF
    NEXT Idx%
    TmpVal7% = TmpVal% - Arg% + 1
    TmpVal8% = Arg2% - Arg% + 1
    IF TmpVal8% < 1 THEN
      TmpVal8% = 1
    END IF
    LOCATE 30, 30
    COLOR 7
    SharedInt2% = 7
    SharedInt3% = 0
    SharedInt4% = 0
    LINE (600, 300)-(630, 319), 13, BF
    LINE (600, 340)-(630, 359), 13, BF
    DrawVectorText LTRIM$(STR$(TmpVal7%)), 600, 300
    DrawVectorText LTRIM$(STR$(TmpVal8%)), 600, 340
    SharedInt3% = 2
    SharedInt4% = 2
    SharedInt2% = 0
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ReadMessagesScreen - Display incoming subspace messages from MDATA*.DAT
' -----------------------------------------------------------------------------
SUB ReadMessagesScreen
  DIM RecPos&, RecPos2&, RecPos3&, FixedBuf AS STRING * 1
  LINE (210, 22)-(638, 370), 13, BF
  TmpStr$ = "MDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% <> 0 THEN
    SharedInt3% = 2
    SharedInt4% = 2
    SharedInt2% = 0
    SharedInt5% = 8
    TmpVal2% = 1
    LINE (575, 22)-(639, 329), 13, BF
    LINE (575, 22)-(639, 329), 7, B
    LINE (579, 24)-(636, 326), 0, B
    IF TmpVal% > 1 THEN
      DrawVectorText "~", 590, 85
    END IF
    DrawVectorText "Esc", 590, 150
    SharedInt2% = 7
    SharedInt4% = 0
    SharedInt3% = 0
    DrawVectorText " #", 590, 200
    DrawVectorText " of", 590, 240
    SharedInt4% = 2
    SharedInt3% = 2
    GOSUB SubLoc9
    DO
      KeyIn$ = INKEY$
      IF KeyIn$ <> "" THEN
        SELECT CASE KeyIn$
        CASE CHR$(0) + CHR$(72)
          GOSUB SubLoc10
        CASE CHR$(0) + CHR$(80)
          GOSUB SubLoc11
        CASE CHR$(0) + CHR$(59), CHR$(0) + CHR$(60)
          StatusMsg$ = KeyIn$
          SharedInt24% = 13
          EXIT SUB
        CASE CHR$(0) + CHR$(61), CHR$(0) + CHR$(62)
          StatusMsg$ = KeyIn$
          SharedInt24% = 13
          EXIT SUB
        CASE CHR$(27)
          LINE (210, 22)-(638, 370), 13, BF
          DrawVcrIndicator
          EXIT SUB
        END SELECT
      END IF
    LOOP
SubLoc11:
    IF TmpVal2% = TmpVal% THEN
      RETURN
    END IF
    SharedInt2% = 8
    DrawVectorText "*", 590, 85
    SharedInt2% = 0
    DrawVectorText "|", 590, 35
    TmpVal2% = TmpVal2% + 1
    GOSUB SubLoc9
    IF TmpVal2% < TmpVal% THEN
      DrawVectorText "~", 590, 85
    END IF
    RETURN
SubLoc10:
    IF TmpVal2% = 1 THEN
      RETURN
    END IF
    SharedInt2% = 8
    DrawVectorText "*", 590, 35
    SharedInt2% = 0
    DrawVectorText "~", 590, 85
    TmpVal2% = TmpVal2% - 1
    GOSUB SubLoc9
    IF TmpVal2% > 1 THEN
      DrawVectorText "|", 590, 35
    END IF
    RETURN
SubLoc9:
    TmpVal3% = 1
    LINE (210, 24)-(570, 370), 0, BF
    LINE (210, 24)-(570, 370), 7, B
    COLOR 10
    TmpStr$ = "MDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    GET #FileNum%, 1&, TmpVal%
    RecPos& = 6 * TmpVal2% - 3
    RecPos2& = 6 * TmpVal2% + 1
    GET #FileNum%, RecPos&, RecPos3&
    GET #FileNum%, RecPos2&, TmpVal4%
    StrBuf$ = STRING$(TmpVal4%, 32)
    GET #FileNum%, RecPos3&, StrBuf$
    CLOSE #FileNum%
    IF TmpVal4% > 1 AND TmpVal% > 0 THEN
      LOCATE 3, 30
      TmpVal3% = 3
      FOR Idx% = 1 TO TmpVal4%
        FixedBuf = CHR$(ASC(MID$(StrBuf$, Idx%, 1)) - 13)
        IF FixedBuf <> CHR$(13) THEN
          IF FixedBuf <> CHR$(10) THEN
            PRINT FixedBuf;
          END IF
        ELSE
          TmpVal3% = TmpVal3% + 1
          LOCATE TmpVal3%, 30
        END IF
      NEXT Idx%
      SharedInt2% = 7
      SharedInt3% = 0
      SharedInt4% = 0
      LINE (600, 220)-(635, 239), 13, BF
      LINE (600, 260)-(635, 279), 13, BF
      DrawVectorText LTRIM$(STR$(TmpVal2%)), 600, 220
      DrawVectorText LTRIM$(STR$(TmpVal%)), 600, 260
      SharedInt3% = 2
      SharedInt4% = 2
      SharedInt2% = 0
    END IF
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' GetRaceName$ - Read race name (1=long, 2=plural, 3=adjective) from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION GetRaceName$ (Arg%, Arg2%)
  IF Arg% < 1 OR Arg% > 11 THEN EXIT FUNCTION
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
  OPEN "RACE.NM" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, StrBuf$
  CLOSE #FileNum%
  GetRaceName$ = RTRIM$(LTRIM$(StrBuf$))
END FUNCTION

' -----------------------------------------------------------------------------
' SaveBaseRec - Write starbase record to BDATA*.DAT with ghosting guard
' -----------------------------------------------------------------------------
SUB SaveBaseRec (Arg%)
  DIM RecPos&, RecPos2&
  IF CurBase.BaseId <> SharedInt22% THEN
    CLS
    COLOR 15
    PRINT "PROGRAM ERROR: Starbase ghosting."
    PRINT
    PRINT "Hit any key to fix and continue. . ."
    SLEEP 0&
    SelectRaceStartup
    LoadPlayerUniverse
    SharedInt24% = 2
    CLS
    DrawMainMenuBar
  ELSE
    RecPos& = 156&
    RecPos3& = Arg%
    RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
    TmpStr$ = "BDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    PUT #FileNum%, RecPos2&, CurBase
    CLOSE #FileNum%
    IF CurBase.BaseId > 0 THEN
      UpdateControlSum 3
    END IF
    FOR Idx% = 1 TO 4
      SharedInt30%(Idx%) = 0
    NEXT Idx%
    SharedInt31% = 0
    SharedInt32% = 0
    SharedInt33% = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' SavePlanetRec - Write planet record to PDATA*.DAT with ghosting guard
' -----------------------------------------------------------------------------
SUB SavePlanetRec (Arg%)
  DIM RecPos&, RecPos2&
  IF SharedInt34% > 7 THEN
    SCREEN 0
    PRINT "Out of far heap space at A432:CFFF"
    END
  END IF
  IF CurPlanet.PlanetId <> SharedInt22% THEN
    CLS
    COLOR 15
    PRINT "PROGRAM ERROR: Planet ghosting."
    PRINT
    PRINT "Hit any key to fix and continue. . ."
    SLEEP 0&
    SelectRaceStartup
    LoadPlayerUniverse
    SharedInt24% = 2
    CLS
    DrawMainMenuBar
  ELSE
    RecPos& = 85&
    RecPos3& = Arg%
    RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
    TmpStr$ = "PDATA" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    PUT #FileNum%, RecPos2&, CurPlanet
    CLOSE #FileNum%
    IF CurPlanet.PlanetId > 0 THEN
      UpdateControlSum 2
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' SaveShipRec - Write ship record to SHIP*.DAT with ghosting guard
' -----------------------------------------------------------------------------
SUB SaveShipRec (Arg%)
  DIM RecPos&, RecPos2&
  IF CurShip.ShipId <> SharedInt21% THEN
    CLS
    COLOR 15
    PRINT "PROGRAM ERROR: Ship ghosting."
    PRINT
    PRINT "Hit any key to fix and continue. . ."
    SLEEP 0&
    SelectRaceStartup
    LoadPlayerUniverse
    SharedInt24% = 2
    CLS
    DrawMainMenuBar
  ELSE
    RecPos& = 107&
    RecPos3& = Arg%
    RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
    TmpStr$ = "SHIP" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    PUT #FileNum%, RecPos2&, CurShip
    CLOSE #FileNum%
    IF CurShip.ShipId > 0 THEN
      UpdateControlSum 1
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' ShipTransporterMenu - Interactive cargo/fuel transfer between ship and planet
' -----------------------------------------------------------------------------
SUB ShipTransporterMenu (Arg%)
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt8%(Idx%) = CurShip.PosX AND SharedInt9%(Idx%) = CurShip.PosY THEN
      IF SharedInt10%(Idx%) = CurPlayer% THEN
        TmpVal% = Idx%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% = 0 THEN
    Arg% = 666
    EXIT SUB
  END IF
  SharedInt22% = TmpVal%
  LoadPlanetRec SharedInt20%(TmpVal%)
  SharedInt4% = 0
  SharedInt3% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 14
  LoadHullSpec CurShip.HullId
  IF CurShip.BeamType > 0 THEN
    LoadBeamSpec CurShip.BeamType
  END IF
  IF CurShip.Bays = 0 AND CurShip.TorpType > 0 THEN
    LoadTorpSpec CurShip.TorpType
  END IF
  LoadEngineSpec CurShip.EngineId
  CurShip.Neutronium = CurShip.Neutronium + CurShip.TransferNeut
  CurShip.TransferNeut = 0
  CurShip.Duranium = CurShip.Duranium + CurShip.TransferDur
  CurShip.TransferDur = 0
  CurShip.Tritanium = CurShip.Tritanium + CurShip.TransferTrit
  CurShip.TransferTrit = 0
  CurShip.Molybdenum = CurShip.Molybdenum + CurShip.TransferMoly
  CurShip.TransferMoly = 0
  CurShip.Colonists = CurShip.Colonists + CurShip.TransferClans
  CurShip.TransferClans = 0
  CurShip.Supplies = CurShip.Supplies + CurShip.TransferSupp
  CurShip.TransferSupp = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  LINE (311, 200)-(628, 299), 13, BF
  LINE (311, 200)-(628, 299), 8, B
  COLOR 7
  LOCATE 2, 45
  PRINT "Transport Cargo To and From:";
  COLOR 14
  LOCATE 3, 45
  PRINT CurShip.ShipName
  COLOR 7
  LOCATE 4, 43
  PRINT "<1> Neutronium";
  LOCATE 4, 65
  PRINT "("; CurHull.MaxFuel; " max )";
  LOCATE 5, 43
  PRINT "<2> Tritanium";
  LOCATE 6, 43
  PRINT "<3> Duranium";
  LOCATE 7, 43
  PRINT "<4> Molybdenum";
  LOCATE 8, 43
  PRINT "<5> Supplies";
  LOCATE 9, 43
  PRINT "<6> Colonists";
  LOCATE 10, 43
  PRINT "<7> Megacredits";
  LOCATE 11, 43
  COLOR 9
  PRINT "Cargo Room Remaining:";
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  DrawVectorText "1", 330, 265
  DrawVectorText "2", 365, 265
  DrawVectorText "3", 400, 265
  DrawVectorText "4", 435, 265
  DrawVectorText "5", 470, 265
  DrawVectorText "6", 505, 265
  DrawVectorText "7", 540, 265
  DrawVectorText "F1", 330, 225
  DrawVectorText "F2", 365, 225
  DrawVectorText "F3", 400, 225
  DrawVectorText "F4", 435, 225
  DrawVectorText "F5", 470, 225
  DrawVectorText "F6", 505, 225
  DrawVectorText "F7", 540, 225
  GOSUB SubLoc12
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    SELECT CASE KeyIn$
    CASE CHR$(27)
      SaveShipRec SharedInt19%(SharedInt21%)
      SavePlanetRec SharedInt20%(SharedInt22%)
      UpdateShipChart 3
      EXIT SUB
    CASE ELSE
      HandleCargoTransferKey KeyIn$
    END SELECT
    LOCATE 12, 43
    PRINT SPACE$(36);
    LOCATE 12, 43
    COLOR 10
    PRINT TmpStr$
    GOSUB SubLoc12
  LOOP
SubLoc12:
  COLOR 10
  LOCATE 4, 58
  PRINT CurShip.Neutronium; "  ";
  LOCATE 5, 58
  PRINT CurShip.Tritanium; "  ";
  LOCATE 6, 58
  PRINT CurShip.Duranium; "  ";
  LOCATE 7, 58
  PRINT CurShip.Molybdenum; "  ";
  LOCATE 8, 58
  PRINT CurShip.Supplies; "  ";
  LOCATE 9, 58
  IF CurShip.Colonists = 1 THEN
    PRINT " 1 clan  "
  ELSE
    PRINT CurShip.Colonists; " clans  ";
  END IF
  LOCATE 10, 58
  PRINT CurShip.Credits; "  ";
  LOCATE 11, 66
  PRINT CheckCargoLimit%; "   ";
  DrawShipDetailPanel 1
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ShowScoreboard - Display player scores and standings from GEN*.DAT
' -----------------------------------------------------------------------------
SUB ShowScoreboard
  DIM BufB%(11)
  DIM ArrA%(11)
  DIM BufB2%(11)
  DIM ArrA2%(11)
  DIM CacheC&(11)
  TmpVal% = 19
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN" + LTRIM$(STR$(CurPlayer%)) + ".DAT" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    GET #FileNum%, TmpVal%, BufB%(Idx%)
    TmpVal% = TmpVal% + 2
    GET #FileNum%, TmpVal%, ArrA%(Idx%)
    TmpVal% = TmpVal% + 2
    GET #FileNum%, TmpVal%, BufB2%(Idx%)
    TmpVal% = TmpVal% + 2
    GET #FileNum%, TmpVal%, ArrA2%(Idx%)
    TmpVal% = TmpVal% + 2
    RecPos& = BufB%(Idx%)
    RecPos2& = ArrA%(Idx%)
    RecPos3& = BufB2%(Idx%)
    RecPos4& = ArrA2%(Idx%)
    CacheC&(Idx%) = RecPos& * 10& + RecPos2& * 10& + RecPos4& * 120& + RecPos3&
  NEXT Idx%
  GET #FileNum%, 154&, TmpVal2%
  CLOSE #FileNum%
  LINE (210, 22)-(635, 370), 0, BF
  LINE (210, 22)-(635, 370), 10, B
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt2% = 0
  SharedInt5% = 8
  DrawVectorText "Esc", 595, 35
  SharedInt2% = 10
  SharedInt3% = 0
  SharedInt4% = 0
  DrawVectorText "Game Scores", 380, 40
  TmpStr$ = "turn" + STR$(TmpVal2%)
  SharedInt2% = 12
  DrawVectorText TmpStr$, 230, 40
  FOR Idx% = 1 TO 11
    RecPos5& = 0&
    TmpVal3% = 0
    FOR Idx2% = 1 TO 11
      IF CacheC&(Idx2%) >= 0& THEN
        IF CacheC&(Idx2%) >= RecPos5& THEN
          TmpVal3% = Idx2%
          RecPos5& = CacheC&(Idx2%)
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal3% > 0 THEN
      LOCATE Idx% + 5, 29
      COLOR 10
      PRINT GetRaceName$(TmpVal3%, 3)
      COLOR 14
      LOCATE Idx% + 5, 40
      PRINT CacheC&(TmpVal3%);
      COLOR 15
      LOCATE Idx% + 5, 48
      PRINT BufB%(TmpVal3%);
      LOCATE Idx% + 5, 56
      PRINT ArrA2%(TmpVal3%);
      LOCATE Idx% + 5, 64
      PRINT ArrA%(TmpVal3%);
      LOCATE Idx% + 5, 72
      PRINT BufB2%(TmpVal3%);
      CacheC&(TmpVal3%) = -1&
    END IF
  NEXT Idx%
  COLOR 9
  LINE (250, 280)-(323, 280), 9
  LINE (323, 280)-(323, 255), 9
  LOCATE 18, 30
  PRINT "Score";
  COLOR 7
  LINE (250, 296)-(387, 296), 7
  LINE (387, 296)-(387, 255), 7
  LOCATE 19, 30
  PRINT "Planets";
  COLOR 9
  LINE (250, 312)-(451, 312), 9
  LINE (451, 312)-(451, 255), 9
  LOCATE 20, 30
  PRINT "Starbases";
  COLOR 7
  LINE (250, 328)-(515, 328), 7
  LINE (515, 328)-(515, 255), 7
  LOCATE 21, 30
  PRINT "Capital Ships";
  COLOR 9
  LINE (250, 344)-(579, 344), 9
  LINE (579, 344)-(579, 255), 9
  LOCATE 22, 30
  PRINT "Freighters";
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  LINE (210, 22)-(635, 370), 13, BF
  DrawVcrIndicator
END SUB

' -----------------------------------------------------------------------------
' ShowShipLocation - Display current ship orbit or deep-space coordinates
' -----------------------------------------------------------------------------
SUB ShowShipLocation
  LOCATE 8, 43
  PRINT "Ship ID number : "; SharedInt21%; "    ";
  LOCATE 9, 43
  PRINT STRING$(30, 32);
  LOCATE 9, 43
  PRINT CurShip.ShipName;
  LOCATE 10, 43
  PRINT STRING$(30, 32);
  LOCATE 10, 43
  LoadHullSpec CurShip.HullId
  PRINT CurHull.HullName
  LOCATE 12, 43
  PRINT STRING$(30, 32);
  LOCATE 13, 43
  PRINT STRING$(36, 32);
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt13%(SharedInt21%) = SharedInt8%(Idx%) THEN
      IF SharedInt14%(SharedInt21%) = SharedInt9%(Idx%) THEN
        TmpVal% = Idx%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 0 THEN
    TmpStr$ = GetPlanetName$(TmpVal%)
    LOCATE 12, 43
    PRINT "In Orbit Around:";
  ELSE
    TmpStr$ = "In deep space"
  END IF
  LOCATE 13, 43
  TmpStr$ = TmpStr$ + " (" + STR$(SharedInt13%(SharedInt21%)) + "," + STR$(SharedInt14%(SharedInt21%)) + ")"
  PRINT TmpStr$;
  TmpStr$ = "Fuel:  " + STR$(CurShip.Neutronium) + "/" + LTRIM$(STR$(CurHull.MaxFuel)) + " kt"
  LOCATE 14, 43
  PRINT STRING$(30, 32);
  LOCATE 14, 43
  PRINT TmpStr$;
  TmpVal2% = CurShip.Molybdenum + CurShip.Duranium + CurShip.Tritanium + CurShip.Colonists + CurShip.Supplies + CurShip.Ammo
  TmpStr$ = "Cargo: " + STR$(TmpVal2%) + "/" + LTRIM$(STR$(CurHull.MaxCargo)) + " kt"
  LOCATE 15, 43
  PRINT STRING$(30, 32);
  LOCATE 15, 43
  PRINT TmpStr$
  TmpVal3% = SQR(CurShip.WaypointDx ^ 2! + CurShip.WaypointDy ^ 2!) * 100
  TmpVal4% = TmpVal3% \ 100
  TmpStr2$ = LTRIM$(STR$(TmpVal3% \ 100))
  TmpStr3$ = "0" + LTRIM$(STR$(TmpVal3% - (TmpVal3% \ 100) * 100))
  TmpStr4$ = RIGHT$(TmpStr3$, 2)
  TmpStr3$ = TmpStr2$ + "." + TmpStr4$ + " LY  "
  TmpStr$ = "Speed: warp " + STR$(CurShip.Warp) + "    DWP: " + TmpStr3$
  LOCATE 16, 43
  PRINT STRING$(30, 32);
  LOCATE 16, 43
  PRINT TmpStr$
  TmpStr$ = "Minerals:" + STR$(CurShip.Tritanium) + "T" + STR$(CurShip.Duranium) + "D" + STR$(CurShip.Molybdenum) + "M"
  TmpStr$ = TmpStr$ + " $" + STR$(CurShip.Credits)
  LOCATE 17, 43
  PRINT STRING$(35, 32);
  LOCATE 17, 43
  PRINT TmpStr$
  TmpStr$ = "Col:" + STR$(CurShip.Colonists) + " Sup:" + STR$(CurShip.Supplies)
  IF CurShip.Bays > 0 THEN
    TmpStr$ = TmpStr$ + " Fgt:" + STR$(CurShip.Ammo)
  ELSE
    IF CurShip.TorpCount > 0 THEN
      TmpStr$ = TmpStr$ + " Torps:" + STR$(CurShip.Ammo)
    END IF
  END IF
  LOCATE 18, 43
  PRINT STRING$(30, 32);
  LOCATE 18, 43
  PRINT TmpStr$
END SUB

' -----------------------------------------------------------------------------
' SelectShipDialog - Scrollable list dialog to pick one of the player's ships
' -----------------------------------------------------------------------------
SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
  TmpVal% = Arg%
  TmpVal2% = Arg2%
  TmpVal3% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt19%(Idx%) > 0 AND Arg3% = 1 THEN
      IF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
        TmpVal3% = TmpVal3% + 1
      END IF
    END IF
  NEXT Idx%
  Idx% = SharedInt21% + 1
  TmpVal4% = 0
  TmpVal5% = 0
  DO WHILE TmpVal5% < 500 AND TmpVal4% = 0
    IF Idx% > 500 THEN
      Idx% = 1
    END IF
    IF SharedInt19%(Idx%) > 0 THEN
      IF Arg3% = 1 THEN
        IF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
          TmpVal4% = Idx%
        END IF
      ELSE
        TmpVal4% = Idx%
      END IF
    END IF
    TmpVal5% = TmpVal5% + 1
    Idx% = Idx% + 1
  LOOP
  SharedInt21% = TmpVal4%
  IF SharedInt21% = 0 THEN
    Arg3% = 999
    EXIT SUB
  END IF
  IF SharedInt19%(SharedInt21%) = 0 THEN
    Arg3% = 999
    SharedInt21% = 0
    EXIT SUB
  END IF
  LoadShipRec SharedInt19%(SharedInt21%)
  LoadHullSpec CurShip.HullId
  COLOR 15
  IF Arg3% <> 1 OR TmpVal3% <> 1 THEN
    SharedInt4% = 0
    SharedInt3% = 0
    LINE (310, 26)-(629, 300), 0, BF
    LINE (310, 26)-(629, 300), 14, B
    SharedInt2% = 14
    DrawVectorText "Choose starship", 340, 31
    SharedInt2% = 7
    DrawVectorText "up and down arrows", 320, 51
    DrawVectorText "scroll through your ships", 320, 71
    DrawVectorText "<enter> to select", 320, 91
    ShowShipLocation
    KeyIn$ = ""
    DO WHILE CHR$(13) <> KeyIn$
      KeyIn$ = INKEY$
      IF CHR$(27) = KeyIn$ THEN
        Arg3% = 999
        EXIT SUB
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        TmpVal5% = 0
        Idx% = SharedInt21%
        TmpVal6% = 0
        DO WHILE TmpVal5% < 500 AND TmpVal6% = 0
          TmpVal5% = TmpVal5% + 1
          Idx% = Idx% - 1
          IF Idx% < 1 THEN
            Idx% = 500
          END IF
          IF SharedInt19%(Idx%) > 0 THEN
            IF Arg3% = 0 THEN
              TmpVal6% = 1
              SharedInt21% = Idx%
              LoadShipRec SharedInt19%(Idx%)
              LoadHullSpec CurShip.HullId
              ShowShipLocation
            ELSEIF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
              TmpVal6% = 1
              SharedInt21% = Idx%
              LoadShipRec SharedInt19%(Idx%)
              LoadHullSpec CurShip.HullId
              ShowShipLocation
            END IF
          END IF
        LOOP
      END IF
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        TmpVal5% = 0
        Idx% = SharedInt21%
        TmpVal6% = 0
        DO WHILE TmpVal5% < 500 AND TmpVal6% = 0
          TmpVal5% = TmpVal5% + 1
          Idx% = Idx% + 1
          IF Idx% > 500 THEN
            Idx% = 1
          END IF
          IF SharedInt19%(Idx%) > 0 THEN
            IF Arg3% = 0 THEN
              TmpVal6% = 1
              SharedInt21% = Idx%
              LoadShipRec SharedInt19%(Idx%)
              LoadHullSpec CurShip.HullId
              ShowShipLocation
            ELSEIF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
              TmpVal6% = 1
              SharedInt21% = Idx%
              LoadShipRec SharedInt19%(Idx%)
              LoadHullSpec CurShip.HullId
              ShowShipLocation
            END IF
          END IF
        LOOP
      END IF
    LOOP
  END IF
  IF SharedInt21% > 0 AND SharedInt19%(SharedInt21%) > 0 THEN
    LoadShipRec SharedInt19%(SharedInt21%)
    LoadHullSpec CurShip.HullId
    IF CurShip.BeamType > 0 THEN
      LoadBeamSpec CurShip.BeamType
    END IF
    IF CurShip.Bays = 0 AND CurShip.TorpType > 0 THEN
      LoadTorpSpec CurShip.TorpType
    END IF
    LoadEngineSpec CurShip.EngineId
  END IF
  DrawMiniStarMap 1
END SUB

' -----------------------------------------------------------------------------
' PlanetTransporterMenu - Interactive cargo transfer from planetside view
' -----------------------------------------------------------------------------
SUB PlanetTransporterMenu
  SharedInt4% = 0
  SharedInt3% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 14
  DrawVectorText "Planetside Transporter", 340, 15
  SharedInt21% = 0
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt13%(Idx%) = SharedInt8%(SharedInt22%) THEN
      IF SharedInt14%(Idx%) = SharedInt9%(SharedInt22%) THEN
        TmpVal% = TmpVal% + 1
        SharedInt21% = Idx%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 1 THEN
    SelectShipAtBase
  END IF
  IF SharedInt21% <> 0 AND TmpVal% <> 0 AND SharedInt19%(SharedInt21%) <> 0 THEN
    LoadShipRec SharedInt19%(SharedInt21%)
    LoadHullSpec CurShip.HullId
    IF CurShip.BeamType > 0 THEN
      LoadBeamSpec CurShip.BeamType
    END IF
    IF CurShip.Bays = 0 AND CurShip.TorpType > 0 THEN
      LoadTorpSpec CurShip.TorpType
    END IF
    LoadEngineSpec CurShip.EngineId
    CurShip.Neutronium = CurShip.Neutronium + CurShip.TransferNeut
    CurShip.TransferNeut = 0
    CurShip.Duranium = CurShip.Duranium + CurShip.TransferDur
    CurShip.TransferDur = 0
    CurShip.Tritanium = CurShip.Tritanium + CurShip.TransferTrit
    CurShip.TransferTrit = 0
    CurShip.Molybdenum = CurShip.Molybdenum + CurShip.TransferMoly
    CurShip.TransferMoly = 0
    CurShip.Colonists = CurShip.Colonists + CurShip.TransferClans
    CurShip.TransferClans = 0
    CurShip.Supplies = CurShip.Supplies + CurShip.TransferSupp
    CurShip.TransferSupp = 0
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    LINE (311, 200)-(628, 299), 13, BF
    LINE (311, 200)-(628, 299), 8, B
    COLOR 7
    LOCATE 2, 45
    PRINT "Transport Cargo To and From:";
    COLOR 14
    LOCATE 3, 45
    PRINT CurShip.ShipName
    COLOR 7
    LOCATE 4, 43
    PRINT "<1> Neutronium";
    LOCATE 4, 65
    PRINT "("; CurHull.MaxFuel; " max )";
    LOCATE 5, 43
    PRINT "<2> Tritanium";
    LOCATE 6, 43
    PRINT "<3> Duranium";
    LOCATE 7, 43
    PRINT "<4> Molybdenum";
    LOCATE 8, 43
    PRINT "<5> Supplies";
    LOCATE 9, 43
    PRINT "<6> Colonists";
    LOCATE 10, 43
    PRINT "<7> Megacredits";
    LOCATE 11, 43
    COLOR 9
    PRINT "Cargo Room Remaining:";
    SharedInt3% = 2
    SharedInt4% = 2
    SharedInt5% = 8
    SharedInt2% = 0
    DrawVectorText "1", 330, 265
    DrawVectorText "2", 365, 265
    DrawVectorText "3", 400, 265
    DrawVectorText "4", 435, 265
    DrawVectorText "5", 470, 265
    DrawVectorText "6", 505, 265
    DrawVectorText "7", 540, 265
    DrawVectorText "F1", 330, 225
    DrawVectorText "F2", 365, 225
    DrawVectorText "F3", 400, 225
    DrawVectorText "F4", 435, 225
    DrawVectorText "F5", 470, 225
    DrawVectorText "F6", 505, 225
    DrawVectorText "F7", 540, 225
    GOSUB SubLoc13
    DO
      KeyIn$ = ""
      DO WHILE KeyIn$ = ""
        KeyIn$ = INKEY$
      LOOP
      SELECT CASE KeyIn$
      CASE CHR$(27)
        SaveShipRec SharedInt19%(SharedInt21%)
        SavePlanetRec SharedInt20%(SharedInt22%)
        EXIT SUB
      CASE ELSE
        HandleCargoTransferKey KeyIn$
      END SELECT
      LOCATE 12, 43
      PRINT SPACE$(36);
      LOCATE 12, 43
      COLOR 10
      PRINT TmpStr$
      GOSUB SubLoc13
    LOOP
SubLoc13:
    COLOR 10
    LOCATE 4, 58
    PRINT CurShip.Neutronium; "  ";
    LOCATE 5, 58
    PRINT CurShip.Tritanium; "  ";
    LOCATE 6, 58
    PRINT CurShip.Duranium; "  ";
    LOCATE 7, 58
    PRINT CurShip.Molybdenum; "  ";
    LOCATE 8, 58
    PRINT CurShip.Supplies; "  ";
    LOCATE 9, 58
    IF CurShip.Colonists = 1 THEN
      PRINT " 1 clan  "
    ELSE
      PRINT CurShip.Colonists; " clans  ";
    END IF
    LOCATE 10, 58
    PRINT CurShip.Credits; "  ";
    LOCATE 11, 66
    PRINT CheckCargoLimit%; "   ";
    DrawPlanetDetailPanel 1
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawBarHook - Empty/stub graphics hook
' -----------------------------------------------------------------------------
SUB DrawBarHook (Arg%, Arg2%, Arg3%)
  LINE (Arg2% - 2, Arg3% - 1)-(Arg2% + Arg% + 4, Arg3% + 17), SharedInt5%, BF
END SUB

' -----------------------------------------------------------------------------
' DecodeRegString - Decode encrypted registration string from FIZZ.BIN
' -----------------------------------------------------------------------------
SUB DecodeRegString (TextArg$, Arg%)
  DIM Spare%, RecPos&, RecPos2&, RecPos3&, Idx&
  TmpStr$ = "≠œ“”€ÿÃ≈ÿ›”Ÿ÷≈÷…À”Õ“Àÿ”ÿ≈œ…—›À”÷“≈“»÷Ÿ“"
  FOR Idx2% = 1 TO LEN(TmpStr$)
    TmpStr2$ = TmpStr2$ + CHR$(ASC(MID$(TmpStr$, Idx2%, 1)) - 100)
  NEXT Idx2%
  TmpVal% = LEN(TmpStr2$)
  TmpVal2% = LEN(TextArg$)
  IF TmpVal2% < 2 THEN
    SCREEN 0
    PRINT "ERROR: ROM BION STREAM RETURNS 23:7B"
    END
  END IF
  TmpVal3% = ASC(MID$(TextArg$, 1, 1))
  TmpVal2% = TmpVal2% - 1
  TextArg$ = RIGHT$(TextArg$, TmpVal2%)
  FOR Idx& = 1 TO TmpVal2%
    TmpVal4% = TmpVal4% + 1
    IF TmpVal4% > TmpVal% THEN
      TmpVal4% = 1
    END IF
    TmpVal5% = ASC(MID$(TextArg$, Idx&, 1))
    RecPos3& = TmpVal5% - ASC(MID$(TmpStr2$, TmpVal4%, 1)) - 3
    RecPos& = TmpVal5% * Idx& + RecPos&
    IF TmpVal6% = 0 THEN
      IF TmpVal5% = 254 THEN
        TmpVal6% = 1
        TmpVal4% = TmpVal4% - 1
      ELSE
        TmpStr3$ = TmpStr3$ + CHR$(RecPos3&)
      END IF
    ELSE
      RecPos3& = RecPos3& + 98&
      TmpStr3$ = TmpStr3$ + CHR$(RecPos3&)
      TmpVal6% = 0
    END IF
  NEXT Idx&
  RecPos2& = RecPos& MOD 112&
  IF RecPos& > 230& THEN
    RecPos2& = RecPos2& + 336&
  END IF
  RecPos& = RecPos2&
  DO WHILE RecPos& > 230&
    RecPos& = RecPos& - 112&
  LOOP
  IF RecPos& < 35& THEN
    RecPos& = RecPos& + 100&
  END IF
  IF TmpVal3% <> RecPos& THEN
    SCREEN 0
    PRINT "ERROR: Fiss.bin file not found"
    DO
      BEEP
    LOOP
    END
  END IF
  IF Arg% = 1 THEN
    PRINT TmpStr3$
  END IF
  TextArg$ = TmpStr3$
END SUB
