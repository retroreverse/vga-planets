' =============================================================================
' SHIPDIS.BAS - VGA Planets Starship Command & Assembly Screens
'
' Displays starship telemetry, waypoints, visual scans, cargo transfers,
' missions, and starbase ship assembly.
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
DECLARE FUNCTION CheckCargoLimit% ()
DECLARE FUNCTION IsCloakingHull% (Arg%)
DECLARE SUB ClearMainPane ()
DECLARE SUB ClearStatusPane ()
DECLARE SUB DrawMainMenuBar ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec (Arg%)
DECLARE SUB LoadShipRec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION MissionName$ (Arg%)
DECLARE SUB MouseSetPos (Arg%, Arg2%)
DECLARE SUB MouseGetStatus (Arg%, Arg2%, Arg3%)
DECLARE SUB MouseShow (Arg%, Arg2%, Arg3%)
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SavePlanetRec (Arg%)
DECLARE SUB SaveShipRec (Arg%)
DECLARE SUB ShipTransporterMenu (Arg%)
DECLARE SUB ShowShipLocation ()
DECLARE SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawBarHook (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawShipBuildFrame ()
DECLARE SUB RunShipAssembly (Arg%)
DECLARE SUB SelectGatherMission ()
DECLARE SUB ShowShipCargoScreen ()
DECLARE SUB SelectPrimaryEnemy ()
DECLARE SUB EditFriendlyCode (Arg%)
DECLARE SUB SelectShipMission ()
DECLARE SUB EditShipName ()
DECLARE SUB EditWarpSpeed ()
DECLARE SUB TransferShipCargo ()
DECLARE SUB HandleBuildShipKey (TextArg$)
DECLARE SUB HandleShipScreenKey (TextArg$)
DECLARE SUB ShowPopupNotice (Arg%, Arg2%)
DECLARE SUB ListShipsAtPoint (Arg%)
DECLARE SUB ShowMineralDetector ()
DECLARE SUB SelectShipAtBase ()
DECLARE FUNCTION IsValidChar% (TextArg$)
DECLARE SUB DrawMiniStarMap (Arg%)
DECLARE SUB DrawShipStarChart (Arg%)
DECLARE SUB UpdateShipChart (Arg%)
DECLARE SUB ShowVisualScan (Arg%)
DECLARE SUB DrawShipNavPanel ()
DECLARE SUB DrawShipDetailPanel (Arg%)
DECLARE SUB CalcShipMassAndFuel ()
DECLARE SUB ClearBuildSubPane ()
DECLARE SUB DrawPlanetEconFrame ()
DECLARE SUB DrawPlanetEconData (Arg%)
DECLARE FUNCTION ClimateDesc$ ()
DECLARE FUNCTION NativeGovName$ ()
DECLARE SUB DrawHullBuildPanel (Arg%)
DECLARE FUNCTION CalcMaxStructures% ()
DECLARE SUB DrawPlanetStarChart (Arg%)
DECLARE SUB DrawPlanetMainFrame ()
DECLARE SUB DrawPlanetDetailPanel (Arg%)
DECLARE SUB SelectPlanetDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawPlanetPicFrame ()
DECLARE SUB DrawTubeBuildFrame ()
DECLARE SUB DrawTubeBuildPanel (Arg%)
DECLARE SUB RunFullStarChart (Arg%, Arg2%)
DECLARE SUB DrawBaseMainFrame ()
DECLARE SUB DrawBaseDetailPanel (Arg%)
DECLARE SUB DrawBeamBuildFrame ()
DECLARE SUB DrawBeamBuildPanel (Arg%)
DECLARE SUB SelectBaseDialog (Arg%)
DECLARE SUB ShowBuildOrderSummary ()
DECLARE SUB DrawEngineBuildFrame ()
DECLARE SUB DrawEngineBuildPanel (Arg%)
DECLARE SUB DrawHullBuildFrame ()
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, CurHull AS HullSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, CurEngine AS EngineSpecRec, TargetList() AS TargetRec
COMMON SHARED UnusedSlot8 AS STRING * 46, SharedInt2%, SharedInt3%, SharedInt4%, SharedInt5%, UnusedSlot9 AS STRING * 46, SharedInt6%(), UnusedSlot10 AS STRING * 46
COMMON SHARED SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%, UnusedSlot11%, SharedInt13%(), SharedInt14%(), SharedInt15%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), CurPlayer%, SharedInt19%(), SharedInt20%(), SharedInt21%, SharedInt22%
COMMON SHARED UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%, SharedInt23%, SharedInt24%, SharedInt25%, SharedInt26%
COMMON SHARED SharedInt27%(), SharedInt28%(), SharedInt29%(), SharedInt41%, SharedInt30%(), UnusedSlot12%, UnusedSlot13%, SharedInt33%
COMMON SHARED UnusedSlot14%, UnusedSlot15%, UnusedSlot16%, SharedInt35%, SharedInt36%, SharedInt42%, UnusedSlot17%, SharedInt38%
COMMON SHARED UnusedSlot18%, UnusedSlot19%, UnusedSlot20%, UnusedSlot7%, UnusedSlot21%

' -----------------------------------------------------------------------------
' DrawShipBuildFrame - Draw starship assembly screen border and function key legend
' -----------------------------------------------------------------------------
SUB DrawShipBuildFrame
  CLS
  ClearMainPane
  SharedInt5% = 8
  LINE (1, 1)-(639, 479), 7, B
  LINE (1, 410)-(639, 479), 8, BF
  LINE (1, 410)-(639, 479), 7, B
  LINE (1, 1)-(250, 410), 7, B
  LINE (250, 300)-(639, 410), 8, BF
  LINE (250, 300)-(639, 410), 7, B
  LINE (251, 301)-(638, 409), 7, B
  LINE (252, 408)-(637, 408), 0
  LINE (252, 407)-(637, 407), 0
  LINE (637, 302)-(637, 407), 0
  LINE (636, 302)-(636, 407), 0
  SELECT CASE CurPlayer%
  CASE 1
    TmpVal% = 21
  CASE 2
    TmpVal% = 48
  CASE 3
    TmpVal% = 52
  CASE 4
    TmpVal% = 71
  CASE 5
    TmpVal% = 83
  CASE 6
    TmpVal% = 93
  CASE 7
    TmpVal% = 94
  CASE 8
    TmpVal% = 115
  CASE 9
    TmpVal% = 126
  CASE 10
    TmpVal% = 138
  CASE 11
    TmpVal% = 151
  END SELECT
  LoadResourcePic 258, 308, TmpVal%, 0, 0, 0
  SharedInt4% = 0
  SharedInt3% = 0
  SharedInt2% = 13
  DrawVectorText "exit (no build)", 480, 380
  SharedInt2% = 0
  SharedInt3% = 2
  SharedInt5% = 11
  SharedInt4% = 2
  DrawVectorText "< F7 = Hulls >", 18, 420
  DrawVectorText "< F8 = Engines >", 310, 420
  DrawVectorText "Esc", 434, 380
  DrawVectorText "< F9 = Main Weapons >", 18, 450
  DrawVectorText "< F10 = T-Launchers >", 310, 450
  DrawVectorText "|", 434, 350
  DrawVectorText "~", 464, 350
  DrawVectorText "{", 494, 350
  DrawVectorText "}", 524, 350
  DrawVectorText "H", 554, 350
  DrawVectorText "[ Enter = BUILD ]", 434, 320
  SharedInt4% = 1
  SharedInt5% = 8
  SharedInt2% = 7
  DrawVectorText "Mass (empty):", 370, 15
  DrawVectorText "Max fuel:", 370, 47
  DrawVectorText "Max Cargo:", 370, 79
  DrawVectorText "Hull:", 260, 127
  DrawVectorText "Engine:", 260, 159
END SUB

' -----------------------------------------------------------------------------
' RunShipAssembly - Interactive starbase ship assembly screen (hull/engine/weapons)
' -----------------------------------------------------------------------------
SUB RunShipAssembly (Arg%)
  STATIC ModInt19%, ModInt20%, ModInt21%(), ModInt22%, ModInt23%, ModInt24%, Spare%
  IF ModInt19% <> 1 THEN
    ModInt19% = 1
    DIM ModInt21%(4)
  END IF
  IF Arg% = 0 THEN
    ModInt24% = 0
    ModInt23% = 0
    GOSUB SubLoc
    SharedInt33% = 0
  END IF
  IF CurBase.BuildBeamCount > CurHull.MaxBeams THEN
    CurBase.BuildBeamCount = 0
    CurBase.BuildBeamType = 0
  END IF
  IF CurBase.BuildTorpCount > CurHull.MaxTorps THEN
    CurBase.BuildTorpCount = 0
    CurBase.BuildTorpType = 0
  END IF
  GOSUB SubLoc2
  IF SharedInt41% < 1 THEN
    SharedInt41% = 1
  END IF
  IF SharedInt41% > 4 THEN
    SharedInt41% = 4
  END IF
  SharedInt3% = 1
  SharedInt4% = 0
  SELECT CASE SharedInt41%
  CASE 1
    GOSUB SubLoc3
    IF TmpVal% = 0 THEN
      GOSUB SubLoc4
      EXIT SUB
    END IF
    IF SharedInt30%(SharedInt41%) > TmpVal% THEN
      SharedInt30%(SharedInt41%) = TmpVal%
    END IF
    IF SharedInt30%(SharedInt41%) < 1 THEN
      SharedInt30%(SharedInt41%) = 1
    END IF
    IF Arg% = 0 OR Arg% = 2 THEN
      LINE (2, 2)-(249, 406), 0, BF
      LINE (2, 2)-(249, 40), 8, BF
      GOSUB SubLoc5
      SharedInt2% = 14
      SharedInt3% = 1
      DrawVectorText "Starship Hulls", 55, 15
    END IF
    GOSUB SubLoc6
  CASE 2
    GOSUB SubLoc7
    IF TmpVal% = 0 THEN
      GOSUB SubLoc8
      EXIT SUB
    END IF
    IF SharedInt30%(SharedInt41%) > TmpVal% THEN
      SharedInt30%(SharedInt41%) = TmpVal%
    END IF
    IF SharedInt30%(SharedInt41%) < 1 THEN
      SharedInt30%(SharedInt41%) = 1
    END IF
    IF Arg% = 0 OR Arg% = 2 THEN
      LINE (2, 2)-(249, 406), 0, BF
      LINE (2, 2)-(249, 40), 8, BF
      GOSUB SubLoc9
      SharedInt2% = 14
      SharedInt3% = 1
      DrawVectorText "Starship Engines", 45, 15
    END IF
    GOSUB SubLoc10
  CASE 3
    GOSUB SubLoc11
    IF TmpVal% = 0 THEN
      GOSUB SubLoc12
      EXIT SUB
    END IF
    IF SharedInt30%(3) > TmpVal% THEN
      SharedInt30%(3) = TmpVal%
    END IF
    IF SharedInt30%(3) < 1 THEN
      SharedInt30%(3) = 1
    END IF
    IF Arg% = 0 OR Arg% = 2 THEN
      LINE (2, 2)-(249, 406), 0, BF
      LINE (2, 2)-(249, 40), 8, BF
      GOSUB SubLoc13
      SharedInt2% = 14
      SharedInt3% = 1
      SharedInt4% = 0
      DrawVectorText "Starship Main Weapons", 15, 15
      GOSUB SubLoc14
    END IF
    GOSUB SubLoc15
  CASE 4
    GOSUB SubLoc16
    IF TmpVal% = 0 THEN
      GOSUB SubLoc17
      EXIT SUB
    END IF
    IF SharedInt30%(4) > TmpVal% THEN
      SharedInt30%(4) = TmpVal%
    END IF
    IF SharedInt30%(4) < 1 THEN
      SharedInt30%(4) = 1
    END IF
    IF Arg% = 0 OR Arg% = 2 THEN
      LINE (2, 2)-(249, 406), 0, BF
      LINE (2, 2)-(249, 40), 8, BF
      GOSUB SubLoc18
      SharedInt2% = 14
      SharedInt3% = 1
      SharedInt4% = 0
      DrawVectorText "Torpedo Launchers", 15, 15
    END IF
    GOSUB SubLoc19
  END SELECT
  IF Arg% = 0 THEN
    ModInt23% = 0
    ModInt24% = 0
    ModInt22% = -1
    GOSUB SubLoc
  END IF
  IF SharedInt30%(1) > 0 AND ModInt22% <> CurHull.PicId THEN
    LoadResourcePic 255, 15, CurHull.PicId, 0, Arg%, 1
    ModInt22% = CurHull.PicId
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc3:
  TmpVal% = 0
  FOR Idx% = 1 TO 20
    IF SharedInt29%(Idx%) > 0 THEN
      IF CurBase.HullStock(Idx%) > 0 THEN
        TmpVal% = TmpVal% + 1
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc7:
  TmpVal% = 0
  FOR Idx% = 1 TO 9
    IF CurBase.EngineStock(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc11:
  TmpVal% = 0
  FOR Idx% = 1 TO 10
    IF CurBase.BeamStock(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc16:
  TmpVal% = 0
  IF CurHull.MaxBays > 0 THEN
    IF CurBase.Fighters > 0 THEN
      TmpVal% = 1
    END IF
    RETURN
  END IF
  FOR Idx% = 1 TO 10
    IF CurBase.TubeStock(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc4:
  COLOR 12
  LOCATE 10, 2
  PRINT "You don't have any              ";
  LOCATE 11, 2
  PRINT "starship hulls ready            ";
  LOCATE 12, 2
  PRINT "to be fitted with               ";
  LOCATE 13, 2
  PRINT "engines and weapons.            ";
  LOCATE 14, 2
  PRINT "Use <F7> to build new hulls.    ";
  RETURN
SubLoc8:
  COLOR 12
  LOCATE 10, 2
  PRINT "You don't have any              ";
  LOCATE 11, 2
  PRINT "starship engines ready          ";
  LOCATE 12, 2
  PRINT "to be fitted on                 ";
  LOCATE 13, 2
  PRINT "this starship hull.             ";
  LOCATE 14, 2
  PRINT "Use <F8> to build engines.      ";
  RETURN
SubLoc12:
  COLOR 12
  LOCATE 10, 2
  PRINT "You don't have any              ";
  LOCATE 11, 2
  PRINT "starship weapons ready          ";
  LOCATE 12, 2
  PRINT "to be fitted on                 ";
  LOCATE 13, 2
  PRINT "this starship hull.             ";
  LOCATE 14, 2
  PRINT "Use <F9> to build weapons.      ";
  RETURN
SubLoc17:
  IF CurHull.MaxBays = 0 THEN
    COLOR 12
    LOCATE 10, 2
    PRINT "You don't have any           ";
    LOCATE 11, 2
    PRINT "torpedo launchers            ";
    LOCATE 12, 2
    PRINT "to be fitted on              ";
    LOCATE 13, 2
    PRINT "this starship hull.          ";
    LOCATE 14, 2
    PRINT "Use <F10> to build launchers.";
  END IF
  RETURN
SubLoc5:
  TmpVal2% = 4
  COLOR 8
  TmpVal3% = 0
  ModInt20% = 0
  FOR Idx% = 1 TO 20
    IF SharedInt29%(Idx%) > 0 AND CurBase.HullStock(Idx%) > 0 THEN
      LoadHullSpec SharedInt29%(Idx%)
      LOCATE TmpVal2%, 2
      PRINT CurHull.HullName;
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc9:
  TmpVal2% = 4
  COLOR 8
  TmpVal3% = 0
  ModInt20% = 0
  FOR Idx% = 1 TO 9
    IF CurBase.EngineStock(Idx%) > 0 THEN
      LoadEngineSpec Idx%
      LOCATE TmpVal2%, 2
      PRINT CurEngine.EngineName;
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc13:
  TmpVal2% = 4
  COLOR 8
  TmpVal3% = 0
  ModInt20% = 0
  FOR Idx% = 1 TO 10
    IF CurBase.BeamStock(Idx%) > 0 THEN
      LoadBeamSpec Idx%
      LOCATE TmpVal2%, 2
      PRINT CurBeam.BeamName;
      LOCATE TmpVal2%, 23
      PRINT "("; CurBase.BeamStock(Idx%); ")";
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  RETURN
SubLoc18:
  IF CurHull.MaxBays = 0 THEN
    TmpVal2% = 4
    COLOR 8
    ModInt20% = 0
    FOR Idx% = 1 TO 10
      IF CurBase.TubeStock(Idx%) > 0 THEN
        LoadTorpSpec Idx%
        LOCATE TmpVal2%, 2
        PRINT CurTorp.TorpName;
        LOCATE TmpVal2%, 23
        PRINT "("; CurBase.TubeStock(Idx%); ")";
        TmpVal2% = TmpVal2% + 1
      END IF
    NEXT Idx%
    GOSUB SubLoc20
  END IF
  RETURN
SubLoc6:
  CurBase.BuildHull = 0
  TmpVal3% = 0
  Idx% = 0
  DO WHILE SharedInt30%(1) <> TmpVal3%
    Idx% = Idx% + 1
    IF SharedInt29%(Idx%) > 0 THEN
      IF CurBase.HullStock(Idx%) > 0 THEN
        TmpVal3% = TmpVal3% + 1
      END IF
    END IF
  LOOP
  CurBase.BuildHull = Idx%
  TmpVal4% = ModInt20%
  IF TmpVal4% >= 1 AND TmpVal% >= TmpVal4% THEN
    TmpVal2% = TmpVal4% + 3
    IF ModInt21%(1) > 0 THEN
      LoadHullSpec SharedInt29%(ModInt21%(1))
    END IF
    LOCATE TmpVal2%, 2
    COLOR 8
    PRINT CurHull.HullName;
  END IF
  TmpVal2% = TmpVal3% + 3
  LoadHullSpec SharedInt29%(Idx%)
  LOCATE TmpVal2%, 2
  COLOR 10
  PRINT CurHull.HullName;
  LOCATE 9, 40
  PRINT CurHull.HullName;
  LOCATE 24, 2
  COLOR 7
  PRINT "You have: ";
  COLOR 10
  PRINT CurBase.HullStock(Idx%);
  LOCATE 25, 2
  COLOR 7
  PRINT "empty hulls of this type.";
  ModInt20% = SharedInt30%(1)
  ModInt21%(1) = Idx%
  GOSUB SubLoc21
  LOCATE 18, 35
  PRINT STRING$(36, 32);
  LOCATE 11, 65
  COLOR 10
  PRINT "( "; TmpStr$; " )  ";
  LOCATE 2, 65
  PRINT STR$(CurHull.Mass) + " KTS     ";
  LOCATE 4, 65
  PRINT STR$(CurHull.MaxFuel) + " KTS     ";
  LOCATE 6, 65
  PRINT STR$(CurHull.MaxCargo) + " KTS     ";
  SharedInt3% = 2
  SharedInt2% = 7
  IF ModInt24% <> 0 AND CurHull.MaxTorps = 0 AND CurHull.MaxBays = 0 THEN
    LINE (251, 216)-(636, 246), 0, BF
    ModInt24% = 0
  END IF
  GOSUB SubLoc2
  RETURN
SubLoc10:
  CurBase.BuildEngine = 0
  TmpVal3% = 0
  Idx% = 0
  DO WHILE SharedInt30%(2) <> TmpVal3%
    Idx% = Idx% + 1
    IF CurBase.EngineStock(Idx%) > 0 THEN
      TmpVal3% = TmpVal3% + 1
    END IF
  LOOP
  CurBase.BuildEngine = Idx%
  TmpVal4% = ModInt20%
  IF TmpVal4% >= 1 AND TmpVal% >= TmpVal4% THEN
    TmpVal2% = TmpVal4% + 3
    LoadEngineSpec ModInt21%(2)
    LOCATE TmpVal2%, 2
    COLOR 8
    PRINT RTRIM$(CurEngine.EngineName);
  END IF
  TmpVal2% = TmpVal3% + 3
  LoadEngineSpec Idx%
  LOCATE TmpVal2%, 2
  COLOR 10
  PRINT CurEngine.EngineName;
  LOCATE 11, 43
  PRINT CurEngine.EngineName;
  COLOR 7
  LOCATE 19, 2
  PRINT "You now have: ";
  COLOR 10
  PRINT CurBase.EngineStock(Idx%);
  COLOR 7
  LOCATE 20, 2
  PRINT "of these type engines."
  LOCATE 22, 2
  PRINT "After you build this ship";
  LOCATE 23, 2
  PRINT "you will have:";
  COLOR 10
  PRINT CurBase.EngineStock(Idx%) - CurHull.MaxEngines;
  LOCATE 24, 2
  COLOR 7
  PRINT "remaining in storage."
  ModInt20% = SharedInt30%(2)
  ModInt21%(2) = Idx%
  LOCATE 18, 35
  PRINT STRING$(36, 32);
  IF Idx% > 0 THEN
    IF CurBase.EngineStock(Idx%) < CurHull.MaxEngines THEN
      LOCATE 18, 35
      COLOR 12
      PRINT "***WARNING! You need more engines***"
    END IF
  END IF
  RETURN
SubLoc15:
  TmpVal3% = 0
  Idx% = 0
  DO WHILE SharedInt30%(3) <> TmpVal3%
    Idx% = Idx% + 1
    IF CurBase.BeamStock(Idx%) > 0 THEN
      TmpVal3% = TmpVal3% + 1
    END IF
  LOOP
  CurBase.BuildBeamType = Idx%
  TmpVal4% = ModInt20%
  IF TmpVal4% >= 1 AND TmpVal% >= TmpVal4% THEN
    COLOR 8
    TmpVal2% = TmpVal4% + 3
    IF ModInt21%(3) > 0 THEN
      LoadBeamSpec ModInt21%(3)
      LOCATE TmpVal2%, 2
      PRINT CurBeam.BeamName;
      LOCATE TmpVal2%, 23
      PRINT "("; CurBase.BeamStock(ModInt21%(3)); ")";
    END IF
  END IF
  TmpVal2% = TmpVal3% + 3
  IF Idx% > 0 THEN
    LoadBeamSpec Idx%
  END IF
  LOCATE TmpVal2%, 2
  COLOR 10
  PRINT CurBeam.BeamName;
  LOCATE 13, 53
  IF CurBase.BuildBeamCount > 0 THEN
    PRINT RTRIM$(CurBeam.BeamName);
    LOCATE 13, 70
    PRINT " ("; CurBase.BuildBeamCount; ") ";
  ELSE
    PRINT "                           ";
  END IF
  ModInt20% = SharedInt30%(3)
  ModInt21%(3) = Idx%
  LOCATE TmpVal2%, 23
  PRINT "("; CurBase.BeamStock(Idx%) - CurBase.BuildBeamCount; ")";
  RETURN
SubLoc19:
  IF CurHull.MaxBays = 0 THEN
    TmpVal3% = 0
    Idx% = 0
    DO WHILE SharedInt30%(4) <> TmpVal3%
      Idx% = Idx% + 1
      IF CurBase.TubeStock(Idx%) > 0 THEN
        TmpVal3% = TmpVal3% + 1
      END IF
    LOOP
    CurBase.BuildTorpType = Idx%
    TmpVal4% = ModInt20%
    IF TmpVal4% >= 1 AND TmpVal% >= TmpVal4% THEN
      COLOR 8
      TmpVal2% = TmpVal4% + 3
      IF ModInt21%(4) > 0 THEN
        LoadTorpSpec ModInt21%(4)
        LOCATE TmpVal2%, 2
        PRINT CurTorp.TorpName;
        LOCATE TmpVal2%, 23
        PRINT "("; CurBase.TubeStock(ModInt21%(4)) - CurBase.BuildTorpCount; ")";
      END IF
    END IF
    TmpVal2% = TmpVal3% + 3
    IF Idx% > 0 THEN
      LoadTorpSpec Idx%
    END IF
    LOCATE TmpVal2%, 2
    COLOR 10
    PRINT CurTorp.TorpName;
    LOCATE 15, 53
    IF CurBase.BuildTorpCount > 0 THEN
      PRINT RTRIM$(CurTorp.TorpName);
      LOCATE 15, 70
      PRINT " ("; CurBase.BuildTorpCount; ") ";
    ELSE
      PRINT "                           ";
    END IF
    ModInt20% = SharedInt30%(4)
    ModInt21%(4) = Idx%
    LOCATE TmpVal2%, 23
    PRINT "("; CurBase.TubeStock(Idx%) - CurBase.BuildTorpCount; ")";
  END IF
  RETURN
SubLoc2:
  SharedInt4% = 1
  SharedInt5% = 8
  SharedInt2% = 7
  SharedInt3% = 2
  IF CurHull.MaxTorps > 0 AND SGN(CurHull.MaxTorps) <> ModInt24% THEN
    LINE (251, 216)-(636, 246), 0, BF
    IF CurHull.MaxTorps > 0 THEN
      DrawVectorText "T-Launcher:", 260, 223
    END IF
    ModInt24% = SGN(CurHull.MaxTorps)
  END IF
  IF CurHull.MaxBays > 0 AND ModInt24% <> -2 THEN
    LINE (251, 216)-(636, 246), 0, BF
    ModInt24% = -2
    DrawVectorText "This ship has fighter bays", 260, 223
  END IF
  IF SGN(CurHull.MaxBeams) <> ModInt23% THEN
    LINE (251, 184)-(636, 215), 0, BF
    IF CurHull.MaxBeams > 0 THEN
      DrawVectorText "Main Weapon:", 260, 191
    END IF
    ModInt23% = SGN(CurHull.MaxBeams)
  END IF
  LOCATE 13, 53
  IF CurBase.BuildBeamCount > 0 THEN
    COLOR 10
    PRINT RTRIM$(CurBeam.BeamName);
    LOCATE 13, 70
    PRINT " ("; CurBase.BuildBeamCount; ") ";
  ELSE
    PRINT "                           ";
  END IF
  IF CurBase.BuildEngine > 0 THEN
    IF CurBase.EngineStock(CurBase.BuildEngine) < CurHull.MaxEngines THEN
      LOCATE 18, 35
      COLOR 12
      PRINT "***WARNING! You need more engines***";
    END IF
  END IF
  RETURN
SubLoc:
  LOCATE 9, 40
  COLOR 10
  IF SharedInt30%(1) > 0 THEN
    PRINT CurHull.HullName;
  ELSE
    PRINT "................."
  END IF
  LOCATE 11, 43
  IF SharedInt30%(2) > 0 THEN
    PRINT RTRIM$(CurEngine.EngineName);
    GOSUB SubLoc21
    LOCATE 11, 65
    PRINT "( "; TmpStr$; " )   ";
  ELSE
    PRINT "................."
  END IF
  LOCATE 15, 53
  IF CurBase.BuildTorpCount > 0 THEN
    PRINT RTRIM$(CurTorp.TorpName);
    LOCATE 15, 70
    PRINT " ("; CurBase.BuildTorpCount; ") ";
  ELSE
    IF CurHull.MaxBays < 1 THEN
      PRINT "                           ";
    END IF
  END IF
  LOCATE 13, 53
  IF CurBase.BuildBeamCount > 0 THEN
    PRINT RTRIM$(CurBeam.BeamName);
    LOCATE 13, 70
    PRINT " ("; CurBase.BuildBeamCount; ") ";
  ELSE
    PRINT "                           ";
  END IF
  LOCATE 11, 65
  COLOR 10
  PRINT "( "; TmpStr$; " )  ";
  LOCATE 2, 65
  PRINT STR$(CurHull.Mass) + " KTS     ";
  LOCATE 4, 65
  PRINT STR$(CurHull.MaxFuel) + " KTS     ";
  LOCATE 6, 65
  PRINT STR$(CurHull.MaxCargo) + " KTS     ";
  RETURN
SubLoc14:
  SharedInt3% = 2
  SharedInt4% = 1
  SharedInt2% = 0
  SharedInt5% = 8
  LINE (12, 260)-(33, 281), 8, BF
  DrawVectorText "-", 15, 263
  LINE (12, 300)-(33, 321), 8, BF
  DrawVectorText "+", 15, 303
  LOCATE 20, 7
  COLOR 7
  PRINT "Add weapon to ship";
  LOCATE 23, 2
  PRINT "The Maximum number of ";
  LOCATE 24, 2
  PRINT "number of main weapon";
  LOCATE 25, 2
  PRINT "banks on this starship:";
  COLOR 10
  PRINT CurHull.MaxBeams
  RETURN
SubLoc20:
  SharedInt3% = 2
  SharedInt4% = 1
  SharedInt2% = 0
  SharedInt5% = 8
  LINE (12, 260)-(33, 281), 8, BF
  DrawVectorText "-", 15, 263
  LINE (12, 300)-(33, 321), 8, BF
  DrawVectorText "+", 15, 303
  LOCATE 20, 7
  COLOR 7
  PRINT "Add launcher to ship";
  LOCATE 23, 2
  PRINT "The Maximum number of ";
  LOCATE 24, 2
  PRINT "number of torpedoes ";
  LOCATE 25, 2
  PRINT "launchers on this ship:";
  COLOR 10
  PRINT CurHull.MaxTorps
  RETURN
SubLoc21:
  SELECT CASE CurHull.MaxEngines
  CASE 1
    TmpStr$ = "one"
  CASE 2
    TmpStr$ = "two"
  CASE 3
    TmpStr$ = "three"
  CASE 4
    TmpStr$ = "four"
  CASE 5
    TmpStr$ = "five"
  CASE 6
    TmpStr$ = "six"
  CASE 7
    TmpStr$ = "seven"
  CASE 8
    TmpStr$ = "eight"
  CASE 9
    TmpStr$ = "nine"
  CASE 10
    TmpStr$ = "ten"
  END SELECT
  RETURN
END SUB

' -----------------------------------------------------------------------------
' SelectGatherMission - Select mineral/cargo gathering mission for ship
' -----------------------------------------------------------------------------
SUB SelectGatherMission
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Gather Missions", 340, 35
  SharedInt2% = 12
  FOR Idx% = 1 TO 5
    TmpVal% = Idx% * 20 + 60
    TmpStr$ = STR$(Idx%) + " : " + MissionName$(Idx% + 10)
    IF MissionName$(Idx% + 10) <> "nul" THEN
      DrawVectorText TmpStr$, 330, TmpVal%
    END IF
  NEXT Idx%
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurShip.Mission = VAL(KeyIn$) + 10
  IF CurShip.Mission > 15 THEN
    CurShip.Mission = 1
  END IF
  IF CurShip.Mission < 11 THEN
    CurShip.Mission = 1
  END IF
  UpdateShipChart 3
  DrawShipDetailPanel 1
END SUB

' -----------------------------------------------------------------------------
' ShowShipCargoScreen - Display ship colonists, minerals, fuel, and cargo bay totals
' -----------------------------------------------------------------------------
SUB ShowShipCargoScreen
  SharedInt4% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Colonists and Cargo", 340, 15
  SharedInt2% = 9
  TmpStr$ = "Maximum Cargo:" + STR$(CurHull.MaxCargo) + " Kilotons"
  DrawVectorText TmpStr$, 325, 40
  TmpStr$ = "Maximum Fuel:" + STR$(CurHull.MaxFuel) + " Kilotons"
  DrawVectorText TmpStr$, 325, 60
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt8%(Idx%) = CurShip.PosX AND SharedInt9%(Idx%) = CurShip.PosY THEN
      TmpVal% = Idx%
    END IF
  NEXT Idx%
  CurShip.UnloadTarget = TmpVal%
  IF TmpVal% = 0 THEN
    SharedInt2% = 12
    DrawVectorText "1 : Jettison Neutronium", 330, 95
    DrawVectorText "2 : Jettison Supplies", 330, 115
    DrawVectorText "3 : Jettison Tritanium", 330, 135
    DrawVectorText "4 : Jettison Duranium", 330, 155
    DrawVectorText "5 : Jettison Molybdenum", 330, 175
  ELSE
    SharedInt2% = 14
    DrawVectorText "1 : Unload Neutronium", 330, 95
    DrawVectorText "2 : Unload Supplies", 330, 115
    DrawVectorText "3 : Unload Tritanium", 330, 135
    DrawVectorText "4 : Unload Duranium", 330, 155
    DrawVectorText "5 : Unload Molybdenum", 330, 175
    DrawVectorText "6 : Unload Colonists", 330, 195
  END IF
  SharedInt2% = 15
  IF CurShip.UnloadNeut > 0 THEN
    DrawVectorText STR$(CurShip.UnloadNeut), 560, 95
  END IF
  IF CurShip.UnloadSupp > 0 THEN
    DrawVectorText STR$(CurShip.UnloadSupp), 560, 115
  END IF
  IF CurShip.UnloadTrit > 0 THEN
    DrawVectorText STR$(CurShip.UnloadTrit), 560, 135
  END IF
  IF CurShip.UnloadDur > 0 THEN
    DrawVectorText STR$(CurShip.UnloadDur), 560, 155
  END IF
  IF CurShip.UnloadMoly > 0 THEN
    DrawVectorText STR$(CurShip.UnloadMoly), 560, 175
  END IF
  IF CurShip.UnloadClans > 0 THEN
    DrawVectorText STR$(CurShip.UnloadClans), 560, 195
  END IF
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  IF CHR$(27) = KeyIn$ OR CHR$(13) = KeyIn$ THEN
    UpdateShipChart 3
    EXIT SUB
  END IF
  TmpVal2% = ASC(KeyIn$)
  IF TmpVal2% > 47 AND TmpVal2% < 58 THEN
    SharedInt2% = 15
    SELECT CASE KeyIn$
    CASE "1"
      TmpVal3% = CurShip.Neutronium + CurShip.UnloadNeut
      TmpStr$ = "Kilotons of Neutronium"
      GOSUB SubLoc22
      CurShip.Neutronium = CurShip.Neutronium + CurShip.UnloadNeut
      CurShip.UnloadNeut = TmpVal2%
      CurShip.Neutronium = CurShip.Neutronium - TmpVal2%
      TmpStr$ = STR$(CurShip.Neutronium) + " Kilotons Neutronium"
    CASE "2"
      TmpVal3% = CurShip.Supplies + CurShip.UnloadSupp
      TmpStr$ = "Kilotons of Supplies"
      GOSUB SubLoc22
      CurShip.Supplies = CurShip.Supplies + CurShip.UnloadSupp
      CurShip.UnloadSupp = TmpVal2%
      CurShip.Supplies = CurShip.Supplies - TmpVal2%
      SharedInt2% = 10
    CASE "3"
      TmpVal3% = CurShip.Tritanium + CurShip.UnloadTrit
      TmpStr$ = "Kilotons of Tritanium"
      GOSUB SubLoc22
      CurShip.Tritanium = CurShip.Tritanium + CurShip.UnloadTrit
      CurShip.UnloadTrit = TmpVal2%
      CurShip.Tritanium = CurShip.Tritanium - TmpVal2%
      SharedInt2% = 10
    CASE "4"
      TmpVal3% = CurShip.Duranium + CurShip.UnloadDur
      TmpStr$ = "Kilotons of Duranium"
      GOSUB SubLoc22
      CurShip.Duranium = CurShip.Duranium + CurShip.UnloadDur
      CurShip.UnloadDur = TmpVal2%
      CurShip.Duranium = CurShip.Duranium - TmpVal2%
      SharedInt2% = 10
    CASE "5"
      TmpVal3% = CurShip.Molybdenum + CurShip.UnloadMoly
      TmpStr$ = "Kilotons of Molybdenum"
      GOSUB SubLoc22
      CurShip.Molybdenum = CurShip.Molybdenum + CurShip.UnloadMoly
      CurShip.UnloadMoly = TmpVal2%
      CurShip.Molybdenum = CurShip.Molybdenum - TmpVal2%
      SharedInt2% = 10
    CASE "6"
      IF TmpVal% > 0 THEN
        TmpVal3% = CurShip.Colonists + CurShip.UnloadClans
        TmpStr$ = "Colonist clans"
        IF TmpVal3% = 1 THEN
          TmpStr$ = "Colonist clan"
        END IF
        GOSUB SubLoc22
        CurShip.Colonists = CurShip.Colonists + CurShip.UnloadClans
        CurShip.UnloadClans = TmpVal2%
        CurShip.Colonists = CurShip.Colonists - TmpVal2%
        SharedInt2% = 10
      END IF
    END SELECT
  END IF
  IF CurShip.UnloadTarget > 0 AND SharedInt10%(CurShip.UnloadTarget) = CurPlayer% THEN
    SharedInt22% = CurShip.UnloadTarget
    LoadPlanetRec SharedInt20%(CurShip.UnloadTarget)
    CurPlanet.SurfDur = CurShip.UnloadDur + CurPlanet.SurfDur
    CurShip.UnloadDur = 0
    CurPlanet.SurfTrit = CurShip.UnloadTrit + CurPlanet.SurfTrit
    CurShip.UnloadTrit = 0
    CurPlanet.SurfMoly = CurShip.UnloadMoly + CurPlanet.SurfMoly
    CurShip.UnloadMoly = 0
    CurPlanet.Supplies = CurShip.UnloadSupp + CurPlanet.Supplies
    CurShip.UnloadSupp = 0
    CurPlanet.ColClans = CurShip.UnloadClans + CurPlanet.ColClans
    CurShip.UnloadClans = 0
    CurPlanet.SurfNeut = CurShip.UnloadNeut + CurPlanet.SurfNeut
    CurShip.UnloadNeut = 0
    SavePlanetRec SharedInt20%(CurShip.UnloadTarget)
  END IF
  UpdateShipChart 3
  DrawShipStarChart 1
  DrawShipDetailPanel 1
  EXIT SUB
SubLoc22:
  SharedInt2% = 15
  KeyIn$ = "You will have: "
  LINE (320, 220)-(628, 240), 0, BF
  DrawVectorText KeyIn$, 320, 220
  KeyIn$ = STR$(TmpVal3%) + " " + TmpStr$
  LINE (320, 240)-(628, 260), 0, BF
  DrawVectorText KeyIn$, 320, 240
  IF TmpVal% = 0 THEN
    KeyIn$ = "Enter new amount to jettison:"
  ELSE
    KeyIn$ = "Enter new amount to unload:"
  END IF
  LINE (320, 260)-(628, 280), 0, BF
  DrawVectorText KeyIn$, 320, 260
  ShowPopupNotice TmpVal3%, TmpVal2%
  RETURN
END SUB

' -----------------------------------------------------------------------------
' SelectPrimaryEnemy - Prompt player to choose ship Primary Enemy race
' -----------------------------------------------------------------------------
SUB SelectPrimaryEnemy
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Primary Enemy", 340, 15
  SharedInt2% = 12
  FOR Idx% = 0 TO 11
    TmpVal% = Idx% * 20 + 40
    TmpStr$ = STR$(Idx%) + " : " + GetRaceName$(Idx%, 2)
    IF Idx% = 10 THEN
      TmpStr$ = " A : " + GetRaceName$(Idx%, 2)
    END IF
    IF Idx% = 11 THEN
      TmpStr$ = " B : " + GetRaceName$(Idx%, 2)
    END IF
    DrawVectorText TmpStr$, 330, TmpVal%
  NEXT Idx%
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurShip.PrimaryEnemy = VAL(KeyIn$)
  IF KeyIn$ = "a" OR KeyIn$ = "A" THEN
    CurShip.PrimaryEnemy = 10
  END IF
  IF KeyIn$ = "b" OR KeyIn$ = "B" THEN
    CurShip.PrimaryEnemy = 11
  END IF
  UpdateShipChart 3
  DrawShipDetailPanel 1
END SUB

' -----------------------------------------------------------------------------
' EditFriendlyCode - Prompt player to enter a 3-character friendly code
' -----------------------------------------------------------------------------
SUB EditFriendlyCode (Arg%)
  LINE (310, 10)-(629, 100), 0, BF
  LINE (310, 10)-(629, 100), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt5% = 0
  DrawVectorText "Change Friendly Code", 340, 15
  DrawVectorText "Enter New Code:", 340, 35
  TmpStr$ = ""
  SharedInt2% = 15
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF ASC(KeyIn$) > 31 AND LEN(TmpStr$) < 20 THEN
      TmpStr$ = TmpStr$ + KeyIn$
      TmpVal% = 0
      IF LEN(TmpStr$) = 3 THEN
        IF Arg% = 1 THEN
          CurShip.FriendlyCode = TmpStr$
          UpdateShipChart 3
          DrawShipDetailPanel 1
          EXIT SUB
        END IF
        IF Arg% = 2 THEN
          CurPlanet.FriendlyCode = TmpStr$
          DrawPlanetStarChart 2
          DrawPlanetDetailPanel 1
          EXIT SUB
        END IF
      END IF
    ELSE
      TmpVal% = 1
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ THEN
      TmpVal2% = LEN(TmpStr$) - 1
      TmpVal3% = TmpVal2% * 16 + 331
      LINE (TmpVal3%, 60)-(TmpVal3% + 16, 80), 0, BF
      IF TmpVal2% < 1 THEN
        TmpStr$ = ""
      ELSE
        TmpStr$ = LEFT$(TmpStr$, TmpVal2%)
      END IF
    ELSE
      IF LEN(TmpStr$) > 3 THEN
        TmpStr$ = LEFT$(TmpStr$, 3)
      END IF
      TmpVal2% = LEN(TmpStr$)
      TmpVal3% = TmpVal2% * 16 + 315
      LINE (TmpVal3%, 60)-(TmpVal3% + 16, 80), 0, BF
      IF TmpVal% = 0 THEN
        DrawVectorText KeyIn$, TmpVal3%, 60
      END IF
    END IF
    IF CHR$(13) = KeyIn$ THEN
      IF TmpStr$ = "" THEN
        TmpStr$ = "AAA"
      END IF
      TmpStr$ = TmpStr$ + "   "
      TmpStr$ = LEFT$(TmpStr$, 3)
      IF Arg% = 1 THEN
        CurShip.FriendlyCode = TmpStr$
        UpdateShipChart 3
        DrawShipDetailPanel 1
        EXIT SUB
      END IF
      IF Arg% = 2 THEN
        CurPlanet.FriendlyCode = TmpStr$
        DrawPlanetStarChart 2
        DrawPlanetDetailPanel 1
        EXIT SUB
      END IF
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' SelectShipMission - Prompt player to select ship primary mission and target
' -----------------------------------------------------------------------------
SUB SelectShipMission
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Primary Ship Mission", 340, 35
  SharedInt2% = 12
  FOR Idx% = 1 TO 10
    TmpVal% = Idx% * 20 + 60
    TmpStr$ = STR$(Idx%) + " : " + MissionName$(Idx%)
    IF Idx% = 10 THEN
      TmpStr$ = " 0 : " + MissionName$(Idx%)
    END IF
    IF MissionName$(Idx%) <> "nul" THEN
      DrawVectorText TmpStr$, 330, TmpVal%
    END IF
  NEXT Idx%
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurShip.Mission = VAL(KeyIn$)
  IF IsCloakingHull%(CurShip.HullId) AND KeyIn$ = "0" THEN
    CurShip.Mission = 10
  END IF
  IF CurShip.Mission > 10 OR CurShip.Mission < 1 THEN
    CurShip.Mission = 1
  END IF
  IF CurShip.Mission = 9 AND CurShip.BeamCount = 0 THEN
    SELECT CASE CurShip.Owner
    CASE 2, 4, 5
      CurShip.Mission = 1
    END SELECT
  END IF
  IF CurShip.Mission = 8 THEN
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt2% = 9
    DrawVectorText "Set Intercept Course", 340, 35
    SharedInt2% = 7
    DrawVectorText "Enter ID number", 330, 55
    DrawVectorText "of the Ship you", 330, 75
    DrawVectorText "want to Intercept:", 330, 95
    TmpVal2% = 500
    ShowPopupNotice TmpVal2%, TmpVal3%
    IF TmpVal3% > 0 AND TmpVal3% < 501 THEN
      TmpVal4% = SharedInt13%(TmpVal3%) - CurShip.PosX
      TmpVal5% = SharedInt14%(TmpVal3%) - CurShip.PosY
      IF SharedInt15%(TmpVal3%) > 0 THEN
        IF ABS(TmpVal4%) > 165 OR ABS(TmpVal5%) > 150 THEN
          GOSUB SubLoc23
          SharedInt2% = 12
        ELSE
          TmpVal6% = 0
          FOR Idx% = 1 TO 500
            IF SharedInt10%(Idx%) <> CurPlayer% AND SharedInt8%(Idx%) = SharedInt13%(TmpVal3%) THEN
              IF SharedInt9%(Idx%) = SharedInt14%(TmpVal3%) THEN
                TmpVal6% = 1
              END IF
            END IF
          NEXT Idx%
          IF TmpVal6% = 0 THEN
            CurShip.InterceptTarget = TmpVal3%
            CurShip.WaypointDx = TmpVal4%
            CurShip.WaypointDy = TmpVal5%
            DrawShipStarChart 1
          ELSE
            GOSUB SubLoc23
          END IF
        END IF
      ELSE
        GOSUB SubLoc23
      END IF
    END IF
  END IF
  IF CurShip.Mission = 7 THEN
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt2% = 9
    DrawVectorText "Ship Towing", 340, 35
    SharedInt2% = 7
    DrawVectorText "Enter ID number", 330, 55
    DrawVectorText "of the Ship you", 330, 75
    DrawVectorText "want to TOW:", 330, 95
    TmpVal2% = 500
    ShowPopupNotice TmpVal2%, TmpVal3%
    IF TmpVal3% > 0 AND TmpVal3% < 501 THEN
      IF SharedInt13%(TmpVal3%) = CurShip.PosX AND SharedInt14%(TmpVal3%) = CurShip.PosY THEN
        CurShip.TowTarget = TmpVal3%
        DrawShipStarChart 1
      ELSE
        GOSUB SubLoc23
      END IF
    ELSE
      CurShip.Mission = 1
    END IF
  END IF
  IF CurShip.Mission < 7 OR CurShip.Mission > 9 THEN
    CurShip.TowTarget = 0
    CurShip.InterceptTarget = 0
  END IF
  UpdateShipChart 3
  DrawShipDetailPanel 1
  EXIT SUB
SubLoc23:
  DrawVectorText "That ship is not", 330, 115
  DrawVectorText "in the area.", 330, 135
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurShip.Mission = 1
  RETURN
END SUB

' -----------------------------------------------------------------------------
' EditShipName - Prompt player to rename the current starship
' -----------------------------------------------------------------------------
SUB EditShipName
  LINE (310, 10)-(629, 100), 0, BF
  LINE (310, 10)-(629, 100), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Change Starship Name", 340, 15
  DrawVectorText "Enter New Name:", 340, 35
  TmpStr$ = ""
  SharedInt2% = 15
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF ASC(KeyIn$) > 31 AND LEN(TmpStr$) < 20 THEN
      TmpVal% = IsValidChar%(TmpStr$)
      IF KeyIn$ = " " THEN
        TmpVal% = TmpVal% + 14
      END IF
      TmpStr$ = TmpStr$ + KeyIn$
      TmpVal2% = 0
    ELSE
      TmpVal2% = 1
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ THEN
      TmpVal3% = LEN(TmpStr$) - 1
      TmpVal4% = TmpVal3% * 14 + 329
      LINE (315, 60)-(620, 80), 0, BF
      IF TmpVal3% < 1 THEN
        TmpStr$ = ""
      ELSE
        TmpStr$ = LEFT$(TmpStr$, TmpVal3%)
      END IF
      DrawVectorText TmpStr$, 320, 60
    ELSE
      IF LEN(TmpStr$) > 20 THEN
        TmpStr$ = LEFT$(TmpStr$, 20)
      END IF
      TmpVal3% = LEN(TmpStr$)
      TmpVal4% = TmpVal% + 320
      IF TmpVal2% = 0 THEN
        DrawVectorText KeyIn$, TmpVal4%, 60
      END IF
    END IF
    IF CHR$(13) = KeyIn$ THEN
      IF TmpStr$ = "" THEN
        TmpStr$ = "USS dull"
      END IF
      CurShip.ShipName = TmpStr$
      DrawShipDetailPanel 1
      UpdateShipChart 3
      EXIT SUB
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' EditWarpSpeed - Prompt player to set starship warp factor (0..9)
' -----------------------------------------------------------------------------
SUB EditWarpSpeed
  LINE (310, 10)-(629, 100), 0, BF
  LINE (310, 10)-(629, 100), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Change Speed", 340, 15
  DrawVectorText "Warp Factor:", 340, 35
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurShip.Warp = VAL(KeyIn$)
  IF CurShip.Damage > 89 THEN
    CurShip.Warp = 0
  END IF
  SOUND 10000, 1!
  UpdateShipChart 3
  DrawShipStarChart 1
END SUB

' -----------------------------------------------------------------------------
' TransferShipCargo - Transfer fuel, minerals, and clans between two ships
' -----------------------------------------------------------------------------
SUB TransferShipCargo
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt5% = 0
  DrawVectorText "Transfer Cargo", 340, 35
  IF CurShip.TransferTarget > 0 THEN
    SharedInt2% = 10
    TmpStr$ = "Transfering to ship ID#" + STR$(CurShip.TransferTarget)
    DrawVectorText TmpStr$, 330, 55
  END IF
  TmpVal% = 0
  TmpVal2% = 0
  TmpVal3% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt13%(Idx%) = CurShip.PosX AND SharedInt14%(Idx%) = CurShip.PosY THEN
      IF Idx% <> CurShip.ShipId THEN
        TmpVal2% = Idx%
        TmpVal3% = TmpVal3% + 1
        TmpVal% = -1
      END IF
    END IF
  NEXT Idx%
  IF TmpVal3% > 1 THEN
    TmpVal% = 0
  END IF
  IF TmpVal% = 0 AND TmpVal3% > 0 THEN
    SharedInt2% = 12
    KeyIn$ = "There are " + STR$(TmpVal3%) + " starships"
    DrawVectorText KeyIn$, 330, 95
    DrawVectorText "  near enough to this ", 330, 115
    DrawVectorText "     ship for cargo ", 330, 135
    DrawVectorText "       transfers.", 330, 155
    KeyIn$ = "Enter the ID# of the ship"
    LINE (320, 240)-(628, 260), 0, BF
    DrawVectorText KeyIn$, 320, 240
    KeyIn$ = "you will move cargo to:"
    LINE (320, 260)-(628, 280), 0, BF
    DrawVectorText KeyIn$, 320, 260
    TmpVal4% = 500
    SharedInt2% = 15
    GOSUB SubLoc24
    IF TmpVal5% > 0 AND TmpVal5% <= 500 AND SharedInt13%(TmpVal5%) = CurShip.PosX AND SharedInt14%(TmpVal5%) = CurShip.PosY THEN
      TmpVal2% = TmpVal5%
      TmpVal% = -1
      LINE (310, 10)-(629, 300), 0, BF
      LINE (310, 10)-(629, 300), 14, B
      SharedInt2% = 7
      DrawVectorText "Transfer Cargo", 340, 35
    END IF
    IF TmpVal% = 0 THEN
      IF TmpVal5% = 0 THEN
        UpdateShipChart 3
        EXIT SUB
      END IF
      LINE (310, 10)-(629, 300), 0, BF
      LINE (310, 10)-(629, 300), 14, B
      SharedInt2% = 7
      DrawVectorText "Transfer Cargo", 340, 35
      SharedInt2% = 12
      KeyIn$ = "Star ship ID# " + STR$(TmpVal5%)
      DrawVectorText KeyIn$, 330, 95
      DrawVectorText "is not in the area.", 330, 115
      SLEEP 2&
      UpdateShipChart 3
      EXIT SUB
    END IF
  END IF
  CurShip.TransferTarget = TmpVal2%
  IF TmpVal2% = 0 THEN
    SharedInt2% = 12
    DrawVectorText "There are no starships", 330, 95
    DrawVectorText "  near enough to this ", 330, 115
    DrawVectorText "     ship for cargo ", 330, 135
    DrawVectorText "       transfers.", 330, 155
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    UpdateShipChart 3
    EXIT SUB
  ELSE
    SharedInt2% = 14
    DrawVectorText "1 : Move Neutronium", 330, 95
    DrawVectorText "2 : Move Supplies", 330, 115
    DrawVectorText "3 : Move Tritanium", 330, 135
    DrawVectorText "4 : Move Duranium", 330, 155
    DrawVectorText "5 : Move Molybdenum", 330, 175
    DrawVectorText "6 : Move Colonists", 330, 195
    IF CurShip.Bays > 0 AND SharedInt15%(TmpVal2%) = CurPlayer% THEN
      DrawVectorText "7 : Move Fighters", 330, 215
    END IF
  END IF
  SharedInt2% = 15
  IF CurShip.TransferNeut > 0 THEN
    DrawVectorText STR$(CurShip.TransferNeut), 560, 95
  END IF
  IF CurShip.TransferSupp > 0 THEN
    DrawVectorText STR$(CurShip.TransferSupp), 560, 115
  END IF
  IF CurShip.TransferTrit > 0 THEN
    DrawVectorText STR$(CurShip.TransferTrit), 560, 135
  END IF
  IF CurShip.TransferDur > 0 THEN
    DrawVectorText STR$(CurShip.TransferDur), 560, 155
  END IF
  IF CurShip.TransferMoly > 0 THEN
    DrawVectorText STR$(CurShip.TransferMoly), 560, 175
  END IF
  IF CurShip.TransferClans > 0 THEN
    DrawVectorText STR$(CurShip.TransferClans), 560, 195
  END IF
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  IF CHR$(27) = KeyIn$ OR CHR$(13) = KeyIn$ THEN
    UpdateShipChart 3
    EXIT SUB
  END IF
  TmpVal5% = ASC(KeyIn$)
  IF TmpVal5% > 47 AND TmpVal5% < 59 THEN
    SharedInt2% = 15
    SELECT CASE KeyIn$
    CASE "1"
      TmpVal4% = CurShip.Neutronium + CurShip.TransferNeut
      TmpStr$ = "Kilotons of Neutronium"
      GOSUB SubLoc24
      CurShip.Neutronium = CurShip.Neutronium + CurShip.TransferNeut
      CurShip.TransferNeut = TmpVal5%
      CurShip.Neutronium = CurShip.Neutronium - TmpVal5%
    CASE "2"
      TmpVal4% = CurShip.Supplies + CurShip.TransferSupp
      TmpStr$ = "Kilotons of Supplies"
      GOSUB SubLoc24
      CurShip.Supplies = CurShip.Supplies + CurShip.TransferSupp
      CurShip.TransferSupp = TmpVal5%
      CurShip.Supplies = CurShip.Supplies - TmpVal5%
    CASE "3"
      TmpVal4% = CurShip.Tritanium + CurShip.TransferTrit
      TmpStr$ = "Kilotons of Tritanium"
      GOSUB SubLoc24
      CurShip.Tritanium = CurShip.Tritanium + CurShip.TransferTrit
      CurShip.TransferTrit = TmpVal5%
      CurShip.Tritanium = CurShip.Tritanium - TmpVal5%
    CASE "4"
      TmpVal4% = CurShip.Duranium + CurShip.TransferDur
      TmpStr$ = "Kilotons of Duranium"
      GOSUB SubLoc24
      CurShip.Duranium = CurShip.Duranium + CurShip.TransferDur
      CurShip.TransferDur = TmpVal5%
      CurShip.Duranium = CurShip.Duranium - TmpVal5%
    CASE "5"
      TmpVal4% = CurShip.Molybdenum + CurShip.TransferMoly
      TmpStr$ = "Kilotons of Molybdenum"
      GOSUB SubLoc24
      CurShip.Molybdenum = CurShip.Molybdenum + CurShip.TransferMoly
      CurShip.TransferMoly = TmpVal5%
      CurShip.Molybdenum = CurShip.Molybdenum - TmpVal5%
    CASE "6"
      IF TmpVal2% > 0 THEN
        TmpVal4% = CurShip.Colonists + CurShip.TransferClans
        TmpStr$ = "Colonists"
        GOSUB SubLoc24
        CurShip.Colonists = CurShip.Colonists + CurShip.TransferClans
        CurShip.TransferClans = TmpVal5%
        CurShip.Colonists = CurShip.Colonists - TmpVal5%
      END IF
    CASE "7"
      IF SharedInt15%(TmpVal2%) = CurPlayer% AND CurShip.Bays > 0 THEN
        TmpVal4% = CurShip.Ammo
        TmpStr$ = "Fighters"
        GOSUB SubLoc24
        TmpVal6% = SharedInt21%
        SaveShipRec SharedInt19%(SharedInt21%)
        IF TmpVal2% > 0 AND SharedInt19%(TmpVal2%) > 0 THEN
          SharedInt21% = TmpVal2%
          LoadShipRec SharedInt19%(SharedInt21%)
          LoadHullSpec CurShip.HullId
          Idx% = TmpVal5%
          IF CurShip.Bays > 0 THEN
            DO WHILE CheckCargoLimit% > 0 AND Idx% > 0
              Idx% = Idx% - 1
              CurShip.Ammo = CurShip.Ammo + 1
            LOOP
          ELSE
            KeyIn$ = "That ship has no fighter bays"
            LINE (320, 260)-(628, 280), 0, BF
            DrawVectorText KeyIn$, 320, 260
            SLEEP 3&
          END IF
          TmpVal5% = TmpVal5% - Idx%
          SaveShipRec SharedInt19%(SharedInt21%)
          SharedInt21% = TmpVal6%
          LoadShipRec SharedInt19%(SharedInt21%)
          LoadHullSpec CurShip.HullId
          CurShip.Ammo = TmpVal4% - TmpVal5%
          SaveShipRec SharedInt19%(SharedInt21%)
        END IF
      END IF
    END SELECT
    IF SharedInt15%(TmpVal2%) = CurPlayer% AND SharedInt19%(TmpVal2%) > 0 THEN
      TmpVal7% = CurShip.TransferNeut
      TmpVal8% = CurShip.TransferDur
      TmpVal9% = CurShip.TransferTrit
      TmpVal10% = CurShip.TransferMoly
      TmpVal11% = CurShip.TransferClans
      TmpVal12% = CurShip.TransferSupp
      CurShip.TransferNeut = 0
      CurShip.TransferDur = 0
      CurShip.TransferTrit = 0
      CurShip.TransferMoly = 0
      CurShip.TransferClans = 0
      CurShip.TransferSupp = 0
      TmpVal6% = SharedInt21%
      SaveShipRec SharedInt19%(SharedInt21%)
      SharedInt21% = TmpVal2%
      LoadShipRec SharedInt19%(SharedInt21%)
      LoadHullSpec CurShip.HullId
      DO WHILE TmpVal7% > 0 AND CurShip.Neutronium < CurHull.MaxFuel
        CurShip.Neutronium = CurShip.Neutronium + 1
        TmpVal7% = TmpVal7% - 1
      LOOP
      DO WHILE TmpVal8% > 0 AND CheckCargoLimit% > 0
        CurShip.Duranium = CurShip.Duranium + 1
        TmpVal8% = TmpVal8% - 1
      LOOP
      DO WHILE TmpVal9% > 0 AND CheckCargoLimit% > 0
        CurShip.Tritanium = CurShip.Tritanium + 1
        TmpVal9% = TmpVal9% - 1
      LOOP
      DO WHILE TmpVal10% > 0 AND CheckCargoLimit% > 0
        CurShip.Molybdenum = CurShip.Molybdenum + 1
        TmpVal10% = TmpVal10% - 1
      LOOP
      DO WHILE TmpVal12% > 0 AND CheckCargoLimit% > 0
        CurShip.Supplies = CurShip.Supplies + 1
        TmpVal12% = TmpVal12% - 1
      LOOP
      DO WHILE TmpVal11% > 0 AND CheckCargoLimit% > 0
        CurShip.Colonists = CurShip.Colonists + 1
        TmpVal11% = TmpVal11% - 1
      LOOP
      SaveShipRec SharedInt19%(SharedInt21%)
      SharedInt21% = TmpVal6%
      LoadShipRec SharedInt19%(SharedInt21%)
      LoadHullSpec CurShip.HullId
      CurShip.Neutronium = CurShip.Neutronium + TmpVal7%
      CurShip.Duranium = CurShip.Duranium + TmpVal8%
      CurShip.Tritanium = CurShip.Tritanium + TmpVal9%
      CurShip.Molybdenum = CurShip.Molybdenum + TmpVal10%
      CurShip.Supplies = CurShip.Supplies + TmpVal12%
      CurShip.Colonists = CurShip.Colonists + TmpVal11%
    END IF
  END IF
  UpdateShipChart 3
  DrawShipDetailPanel 1
  DrawShipStarChart 1
  EXIT SUB
SubLoc24:
  IF TmpVal% THEN
    SharedInt2% = 15
    KeyIn$ = "You will have: "
    LINE (320, 213)-(628, 240), 0, BF
    DrawVectorText KeyIn$, 320, 220
    KeyIn$ = STR$(TmpVal4%) + " " + TmpStr$
    LINE (320, 240)-(628, 260), 0, BF
    DrawVectorText KeyIn$, 320, 240
    KeyIn$ = "Enter new amount to move:"
    LINE (320, 260)-(628, 280), 0, BF
    DrawVectorText KeyIn$, 320, 260
  END IF
  ShowPopupNotice TmpVal4%, TmpVal5%
  RETURN
END SUB

' -----------------------------------------------------------------------------
' HandleBuildShipKey - Dispatch keyboard input on the starship assembly screen
' -----------------------------------------------------------------------------
SUB HandleBuildShipKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 22, 22
    DrawShipBuildFrame
    RunShipAssembly 0
  CASE "+"
    IF SharedInt41% = 3 THEN
      TmpVal% = CurBase.BeamStock(CurBase.BuildBeamType) - CurBase.BuildBeamCount
      IF TmpVal% > 0 THEN
        IF CurBase.BuildBeamCount < CurHull.MaxBeams THEN
          TmpVal2% = CurBase.BuildBeamCount
          CurBase.BuildBeamCount = TmpVal2% + 1
        END IF
      END IF
    END IF
    IF SharedInt41% = 4 AND CurHull.MaxBays = 0 THEN
      TmpVal% = CurBase.TubeStock(CurBase.BuildTorpType) - CurBase.BuildTorpCount
      IF TmpVal% > 0 THEN
        IF CurBase.BuildTorpCount < CurHull.MaxTorps THEN
          TmpVal2% = CurBase.BuildTorpCount
          CurBase.BuildTorpCount = TmpVal2% + 1
        END IF
      END IF
    END IF
    RunShipAssembly 1
  CASE "-"
    IF SharedInt41% = 3 AND CurBase.BuildBeamCount > 0 THEN
      CurBase.BuildBeamCount = CurBase.BuildBeamCount - 1
    END IF
    IF SharedInt41% = 4 AND CurHull.MaxBays = 0 THEN
      IF CurBase.BuildTorpCount > 0 THEN
        CurBase.BuildTorpCount = CurBase.BuildTorpCount - 1
      END IF
    END IF
    RunShipAssembly 1
  CASE CHR$(0) + CHR$(64), CHR$(27)
    ClearBuildSubPane
    SharedInt41% = 1
    SharedInt24% = 5
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
    DrawPlanetStarChart 2
  CASE CHR$(0) + CHR$(65)
    SharedInt33% = 0
    DrawHullBuildFrame
    DrawHullBuildPanel 0
    SharedInt24% = 7
  CASE CHR$(0) + CHR$(66)
    SharedInt24% = 8
    DrawEngineBuildFrame
    DrawEngineBuildPanel 0
  CASE CHR$(0) + CHR$(67)
    SharedInt24% = 9
    DrawBeamBuildFrame
    DrawBeamBuildPanel 0
  CASE CHR$(0) + CHR$(68)
    SharedInt24% = 10
    DrawTubeBuildFrame
    DrawTubeBuildPanel 0
  CASE CHR$(0) + CHR$(77)
    SELECT CASE SharedInt41%
    CASE 1
      SharedInt41% = 2
      RunShipAssembly 2
    CASE 2
      IF CurHull.MaxBeams > 0 THEN
        SharedInt41% = 3
        RunShipAssembly 2
      END IF
    CASE 3
      IF CurHull.MaxTorps > 0 THEN
        SharedInt41% = 4
        RunShipAssembly 2
      END IF
    END SELECT
  CASE CHR$(0) + CHR$(80)
    IF SharedInt41% = 3 THEN
      CurBase.BuildBeamCount = 0
    END IF
    IF SharedInt41% = 4 THEN
      CurBase.BuildTorpCount = 0
    END IF
    SharedInt30%(SharedInt41%) = SharedInt30%(SharedInt41%) + 1
    RunShipAssembly 1
    IF SharedInt41% = 1 THEN
      GOSUB SubLoc25
    END IF
  CASE CHR$(0) + CHR$(75)
    IF SharedInt41% > 1 THEN
      SharedInt41% = SharedInt41% - 1
      RunShipAssembly 2
    END IF
  CASE CHR$(0) + CHR$(72)
    IF SharedInt41% = 3 THEN
      CurBase.BuildBeamCount = 0
    END IF
    IF SharedInt41% = 4 THEN
      CurBase.BuildTorpCount = 0
    END IF
    SharedInt30%(SharedInt41%) = SharedInt30%(SharedInt41%) - 1
    RunShipAssembly 1
    IF SharedInt41% = 1 THEN
      GOSUB SubLoc25
    END IF
  CASE CHR$(13)
    ShowBuildOrderSummary
  END SELECT
  EXIT SUB
SubLoc25:
  TmpVal3% = 0
  IF CurBase.BuildBeamCount > 0 AND CurHull.MaxBeams < CurBase.BuildBeamCount THEN
    CurBase.BuildBeamCount = CurHull.MaxBeams
    IF CurBase.BuildBeamCount > 0 THEN
      LOCATE 13, 70
      COLOR 10
      PRINT "("; CurBase.BuildBeamCount; ") ";
    END IF
  END IF
  IF CurHull.MaxBays = 0 THEN
    IF CurBase.BuildTorpCount > 0 AND CurHull.MaxTorps < CurBase.BuildTorpCount THEN
      CurBase.BuildTorpCount = CurHull.MaxTorps
      IF CurBase.BuildTorpCount > 0 THEN
        LOCATE 15, 70
        COLOR 10
        PRINT "("; CurBase.BuildTorpCount; ") ";
      END IF
    END IF
    CurBase.BuildUnused = 0
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' HandleShipScreenKey - Dispatch keyboard commands on the starship command screen
' -----------------------------------------------------------------------------
SUB HandleShipScreenKey (TextArg$)
  SELECT CASE TextArg$
  CASE CHR$(0) + CHR$(62)
    SaveShipRec SharedInt19%(SharedInt21%)
    SharedInt24% = 3
    RunFullStarChart CurShip.PosX, CurShip.PosY
    EXIT SUB
  CASE CHR$(0) + CHR$(61)
    TmpVal% = SharedInt21%
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt20%(Idx%) > 0 AND SharedInt28%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
        TmpVal2% = Idx%
      END IF
    NEXT Idx%
    IF TmpVal2% = 0 THEN EXIT SUB
    TmpVal3% = 0
    SelectBaseDialog TmpVal3%
    IF TmpVal3% = 999 THEN
      SharedInt21% = TmpVal%
      LoadShipRec SharedInt19%(SharedInt21%)
      UpdateShipChart 2
      EXIT SUB
    END IF
    SharedInt24% = 5
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
  CASE CHR$(0) + CHR$(60)
    TmpVal% = SharedInt21%
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt20%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
        TmpVal2% = Idx%
      END IF
    NEXT Idx%
    IF TmpVal2% = 0 THEN EXIT SUB
    TmpVal3% = 0
    SelectPlanetDialog 0, 0, TmpVal3%
    IF TmpVal3% = 999 THEN
      SharedInt21% = TmpVal%
      LoadShipRec SharedInt19%(SharedInt21%)
      UpdateShipChart 2
      EXIT SUB
    END IF
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  CASE CHR$(0) + CHR$(77)
    CurShip.WaypointDx = CurShip.WaypointDx + 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE CHR$(0) + CHR$(80)
    CurShip.WaypointDy = CurShip.WaypointDy - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE CHR$(0) + CHR$(75)
    CurShip.WaypointDx = CurShip.WaypointDx - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE CHR$(0) + CHR$(72)
    CurShip.WaypointDy = CurShip.WaypointDy + 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "8"
    CurShip.WaypointDy = CurShip.WaypointDy + 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "7"
    CurShip.WaypointDy = CurShip.WaypointDy + 1
    CurShip.WaypointDx = CurShip.WaypointDx - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "9"
    CurShip.WaypointDy = CurShip.WaypointDy + 1
    CurShip.WaypointDx = CurShip.WaypointDx + 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "2"
    CurShip.WaypointDy = CurShip.WaypointDy - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "1"
    CurShip.WaypointDx = CurShip.WaypointDx - 1
    CurShip.WaypointDy = CurShip.WaypointDy - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "3"
    CurShip.WaypointDx = CurShip.WaypointDx + 1
    CurShip.WaypointDy = CurShip.WaypointDy - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "4"
    CurShip.WaypointDx = CurShip.WaypointDx - 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "6"
    CurShip.WaypointDx = CurShip.WaypointDx + 1
    SharedInt11% = 1
    UpdateShipChart 1
    SharedInt38% = 0
  CASE "5"
    DrawShipStarChart 1
    SharedInt11% = 0
    SharedInt38% = 0
  CASE "n", "N"
    EditShipName
  CASE "c", "C"
    ShipTransporterMenu TmpVal2%
    IF TmpVal2% = 666 THEN
      ShowShipCargoScreen
    END IF
    UpdateShipChart 3
    DrawShipStarChart 1
    DrawShipDetailPanel 1
  CASE "t", "T"
    TransferShipCargo
  CASE "v", "v"
    ShowVisualScan 1
    UpdateShipChart 2
  CASE "f", "F"
    EditFriendlyCode 1
  CASE "e", "E"
    SelectPrimaryEnemy
  CASE "m", "M"
    SelectShipMission
  CASE "w", "W"
    EditWarpSpeed
  CASE "l", "L"
    ListShipsAtPoint 1
    UpdateShipChart 2
  CASE "z"
    LOCATE 10, 50
    PRINT FRE(-1)
  CASE "s", "S"
    TmpVal% = SharedInt21%
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal3% = 1
    SelectShipDialog SharedInt13%(SharedInt21%), SharedInt14%(SharedInt21%), TmpVal3%
    IF TmpVal3% = 999 THEN
      SharedInt21% = TmpVal%
      IF SharedInt21% > 0 AND SharedInt19%(SharedInt21%) > 0 THEN
        LoadShipRec SharedInt19%(SharedInt21%)
        LoadHullSpec CurShip.HullId
        LoadEngineSpec CurShip.EngineId
        IF CurShip.BeamType > 0 THEN
          LoadBeamSpec CurShip.BeamType
        END IF
        IF CurShip.TorpType > 0 THEN
          LoadTorpSpec CurShip.TorpType
        END IF
      END IF
    END IF
    DrawShipDetailPanel 1
    DrawShipStarChart 1
    UpdateShipChart 2
  CASE "p", "P"
    TmpVal% = SharedInt21%
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt20%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% AND SharedInt8%(Idx%) = SharedInt13%(SharedInt21%) THEN
        IF SharedInt9%(Idx%) = SharedInt14%(SharedInt21%) THEN
          TmpVal2% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal2% = 0 THEN EXIT SUB
    TmpVal3% = 1
    SelectPlanetDialog SharedInt13%(SharedInt21%), SharedInt14%(SharedInt21%), TmpVal3%
    IF TmpVal3% = 999 THEN
      UpdateShipChart 2
      EXIT SUB
    END IF
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  CASE CHR$(0) + CHR$(59)
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal% = SharedInt21%
    TmpVal2% = 0
    SelectShipDialog 0, 0, TmpVal2%
    IF TmpVal2% = 999 THEN
      SharedInt21% = TmpVal%
      IF SharedInt21% > 0 AND SharedInt19%(SharedInt21%) > 0 THEN
        LoadShipRec SharedInt19%(SharedInt21%)
        LoadHullSpec CurShip.HullId
        LoadEngineSpec CurShip.EngineId
        IF CurShip.BeamType > 0 THEN
          LoadBeamSpec CurShip.BeamType
        END IF
        IF CurShip.TorpType > 0 THEN
          LoadTorpSpec CurShip.TorpType
        END IF
      END IF
    END IF
    DrawShipDetailPanel 1
    DrawShipStarChart 1
    UpdateShipChart 2
  CASE "+", CHR$(0) + CHR$(73)
    SOUND 100, 1!
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal% = SharedInt21%
    Idx% = TmpVal% + 1
    TmpVal2% = 0
    DO WHILE TmpVal2% = 0
      IF Idx% > 500 THEN
        Idx% = 1
      END IF
      IF SharedInt19%(Idx%) > 0 AND SharedInt15%(Idx%) = CurPlayer% THEN
        SharedInt21% = Idx%
        LoadShipRec SharedInt19%(SharedInt21%)
        LoadHullSpec CurShip.HullId
        LoadEngineSpec CurShip.EngineId
        IF CurShip.BeamType > 0 THEN
          LoadBeamSpec CurShip.BeamType
        END IF
        IF CurShip.TorpType > 0 THEN
          LoadTorpSpec CurShip.TorpType
        END IF
        TmpVal2% = 1
      END IF
      Idx% = Idx% + 1
    LOOP
    DrawMiniStarMap 1
    DrawShipDetailPanel 1
    DrawShipStarChart 1
    UpdateShipChart 2
  CASE "-", CHR$(0) + CHR$(81)
    SOUND 100, 1!
    SaveShipRec SharedInt19%(SharedInt21%)
    TmpVal% = SharedInt21%
    Idx% = TmpVal% - 1
    TmpVal2% = 0
    DO WHILE TmpVal2% = 0
      IF Idx% < 1 THEN
        Idx% = 500
      END IF
      IF SharedInt19%(Idx%) > 0 AND SharedInt15%(Idx%) = CurPlayer% THEN
        SharedInt21% = Idx%
        LoadShipRec SharedInt19%(SharedInt21%)
        LoadHullSpec CurShip.HullId
        LoadEngineSpec CurShip.EngineId
        IF CurShip.BeamType > 0 THEN
          LoadBeamSpec CurShip.BeamType
        END IF
        IF CurShip.TorpType > 0 THEN
          LoadTorpSpec CurShip.TorpType
        END IF
        TmpVal2% = 1
      END IF
      Idx% = Idx% - 1
    LOOP
    DrawMiniStarMap 1
    DrawShipDetailPanel 1
    DrawShipStarChart 1
    UpdateShipChart 2
  CASE "x", "X"
    CalcShipMassAndFuel
  CASE CHR$(27)
    SaveShipRec SharedInt19%(SharedInt21%)
    SharedInt24% = 2
    DrawMainMenuBar
    TextArg$ = ""
    SharedInt22% = 0
    EXIT SUB
  CASE "H", "h"
    ShowHelpScreen 45, 54
    DrawShipNavPanel
    DrawShipDetailPanel 0
    DrawShipStarChart 0
  CASE "Y", "y"
    SharedInt42% = SharedInt42% + 1
    IF SharedInt42% > 1 THEN
      SharedInt42% = 0
    END IF
    DrawShipStarChart 1
  CASE "G", "g"
    SelectGatherMission
  CASE "D", "d"
    ShowMineralDetector
  CASE "B", "b"
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt8%(Idx%) = CurShip.PosX AND SharedInt9%(Idx%) = CurShip.PosY THEN
        IF SharedInt10%(Idx%) = CurPlayer% THEN
          TmpVal2% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      SaveShipRec SharedInt19%(SharedInt21%)
      SharedInt24% = 12
      SharedInt22% = TmpVal2%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      DrawPlanetEconFrame
      DrawPlanetEconData 0
    END IF
  END SELECT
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
  IF CurShip.InterceptTarget > 0 AND SharedInt11% = 1 THEN
    CurShip.InterceptTarget = 0
    CurShip.Mission = 1
    DrawShipDetailPanel 1
  END IF
END SUB

' -----------------------------------------------------------------------------
' ShowPopupNotice - Display a boxed prompt/notification and wait for keypress
' -----------------------------------------------------------------------------
SUB ShowPopupNotice (Arg%, Arg2%)
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF CHR$(13) = KeyIn$ THEN
      Arg2% = VAL(TmpStr$)
      IF Arg% < Arg2% THEN
        Arg2% = Arg%
      END IF
      IF Arg2% < 0 THEN
        Arg2% = 0
      END IF
      EXIT SUB
    END IF
    IF ASC(KeyIn$) > 47 AND LEN(TmpStr$) < 4 THEN
      TmpStr$ = TmpStr$ + KeyIn$
      TmpVal% = 0
    ELSE
      TmpVal% = 1
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ THEN
      TmpVal2% = LEN(TmpStr$) - 1
      TmpVal3% = TmpVal2% * 14 + 329
      LINE (TmpVal3%, 280)-(TmpVal3% + 14, 299), 0, BF
      IF TmpVal2% < 1 THEN
        TmpStr$ = ""
      ELSE
        TmpStr$ = LEFT$(TmpStr$, TmpVal2%)
      END IF
    ELSE
      IF LEN(TmpStr$) > 4 THEN
        TmpStr$ = LEFT$(TmpStr$, 3)
      END IF
      TmpVal2% = LEN(TmpStr$)
      TmpVal3% = TmpVal2% * 14 + 315
      LINE (TmpVal3%, 280)-(TmpVal3% + 14, 299), 0, BF
      IF TmpVal% = 0 THEN
        DrawVectorText KeyIn$, TmpVal3%, 280
      END IF
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' ListShipsAtPoint - List all friendly/enemy ships at a given (X,Y) coordinate
' -----------------------------------------------------------------------------
SUB ListShipsAtPoint (Arg%)
  SharedInt3% = 0
  SharedInt5% = 0
  IF Arg% = 1 THEN
    TmpVal% = CurShip.WaypointDx + CurShip.PosX
    TmpVal2% = CurShip.WaypointDy + CurShip.PosY
  ELSE
    TmpVal% = SharedInt8%(SharedInt22%) + SharedInt25%
    TmpVal2% = SharedInt9%(SharedInt22%) + SharedInt26%
  END IF
  TmpVal3% = 75
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 10
  DrawVectorText "List of ships at", 340, 35
  IF Arg% = 2 THEN
    DrawVectorText "that location:", 340, 55
  END IF
  IF Arg% = 1 THEN
    DrawVectorText "that waypoint:", 340, 55
  END IF
  TmpVal4% = 0
  TmpVal5% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt8%(Idx%) = TmpVal% THEN
      IF SharedInt9%(Idx%) = TmpVal2% THEN
        TmpVal5% = 1
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
      IF SharedInt27%(Idx%) = 2 THEN
        TmpVal5% = 0
      END IF
    END IF
  NEXT Idx%
  IF TmpVal5% = 1 THEN
    IF Arg% = 1 THEN
      IF CurShip.WaypointDx = 0 AND CurShip.WaypointDy = 0 THEN
        TmpVal5% = 0
      END IF
    END IF
    IF Arg% = 2 THEN
      IF SharedInt25% = 0 AND SharedInt26% = 0 THEN
        TmpVal5% = 0
      END IF
    END IF
  END IF
  IF TmpVal5% = 0 THEN
    FOR Idx% = 1 TO 500
      IF SharedInt15%(Idx%) > 0 AND SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% THEN
        GOSUB SubLoc26
      END IF
    NEXT Idx%
    IF TmpVal4% <> -1 THEN
      SharedInt2% = 14
      DrawVectorText "There are no ships", 330, 80
      DrawVectorText "on our sensors at", 330, 100
      IF Arg% = 2 THEN
        DrawVectorText "that location.", 330, 120
      END IF
      IF Arg% = 1 THEN
        DrawVectorText "that waypoint.", 330, 120
      END IF
    END IF
  ELSE
    SharedInt2% = 14
    DrawVectorText "There are no ships", 330, 80
    DrawVectorText "on our sensors at", 330, 100
    IF Arg% = 2 THEN
      DrawVectorText "that location.", 330, 120
    END IF
    IF Arg% = 1 THEN
      DrawVectorText "that waypoint.", 330, 120
    END IF
    SharedInt2% = 12
    DrawVectorText "The planet may be", 330, 140
    DrawVectorText "hiding ships from", 330, 160
    DrawVectorText "our sensors.", 330, 180
  END IF
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  EXIT SUB
SubLoc26:
  TmpVal4% = -1
  IF TmpVal3% > 270 THEN
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    TmpVal3% = 75
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt2% = 10
    IF Arg% = 2 THEN
      DrawVectorText "that location:", 340, 55
    END IF
    IF Arg% = 1 THEN
      DrawVectorText "that waypoint:", 340, 55
    END IF
    DrawVectorText "List of ships at", 340, 35
  END IF
  TmpStr$ = "ID#" + STR$(Idx%) + " " + GetRaceName$(SharedInt15%(Idx%), 3) + STR$(SharedInt16%(Idx%)) + " KT"
  SharedInt2% = 12
  IF SharedInt15%(Idx%) = CurPlayer% THEN
    SharedInt2% = 10
  END IF
  DrawVectorText TmpStr$, 335, (TmpVal3%)
  TmpVal3% = TmpVal3% + 20
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ShowMineralDetector - Display ship mineral scan of orbited planet
' -----------------------------------------------------------------------------
SUB ShowMineralDetector
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt8%(Idx%) = CurShip.PosX AND SharedInt9%(Idx%) = CurShip.PosY THEN
      IF SharedInt10%(Idx%) = CurPlayer% THEN
        TmpVal% = Idx%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% <> 0 THEN
    SharedInt4% = 0
    SharedInt3% = 0
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt2% = 14
    LOCATE 2, 45
    COLOR 14
    PRINT "Starship Mineral Detector";
    COLOR 10
    LoadPlanetRec SharedInt20%(TmpVal%)
    SharedInt22% = TmpVal%
    LOCATE 3, 41
    PRINT "            MINED / IN GROUND";
    LOCATE 4, 41
    PRINT "Neutronium :"; CurPlanet.SurfNeut; " /"; CurPlanet.CoreNeut;
    LOCATE 5, 41
    PRINT "Duranium   :"; CurPlanet.SurfDur; " /"; CurPlanet.CoreDur;
    LOCATE 6, 41
    PRINT "Tritanium  :"; CurPlanet.SurfTrit; " /"; CurPlanet.CoreTrit;
    LOCATE 7, 41
    PRINT "Molybdenum :"; CurPlanet.SurfMoly; " /"; CurPlanet.CoreMoly;
    LOCATE 8, 41
    TmpVal2% = CurPlanet.ColHappy
    GOSUB SubLoc27
    PRINT "Colonists  :"; CurPlanet.ColClans * 100&; " "; TmpStr$;
    LOCATE 9, 41
    TmpVal2% = CurPlanet.NativeHappy
    GOSUB SubLoc27
    IF CurPlanet.NativeClans > 0& THEN
      PRINT "Natives    :"; CurPlanet.NativeClans * 100&; " "; TmpStr$;
    END IF
    LOCATE 10, 41
    PRINT "Money : "; CurPlanet.Credits; " Megacredits";
    LOCATE 11, 41
    PRINT "Supplies : "; CurPlanet.Supplies;
    IF CurPlanet.NativeClans > 0& THEN
      LOCATE 12, 41
      GOSUB SubLoc28
      PRINT "Native Type : "; TmpStr$;
      LOCATE 13, 41
      TmpStr$ = NativeGovName$
      PRINT "Native Gov. : "; TmpStr$;
    END IF
    LOCATE 14, 41
    TmpStr$ = ClimateDesc$
    PRINT "Climate : "; TmpStr$;
    LOCATE 15, 41
    PRINT "Mineral Mines :"; CurPlanet.Mines
    LOCATE 16, 41
    PRINT "Factories     :"; CurPlanet.Factories
    LOCATE 17, 41
    PRINT "Defense       :"; CurPlanet.Defense
    LOCATE 18, 41
    PRINT "TAXES : "; CurPlanet.NativeTax; "% Native  "; CurPlanet.ColTax; "% Col";
    DO WHILE INKEY$ = ""
    LOOP
    UpdateShipChart 3
    DrawShipStarChart 1
    DrawShipDetailPanel 1
    EXIT SUB
SubLoc27:
    SELECT CASE TmpVal2%
    CASE IS < 20
      SharedInt2% = 12
      TmpStr$ = " fighting!"
    CASE IS < 40
      SharedInt2% = 12
      TmpStr$ = " rioting!"
    CASE IS < 50
      SharedInt2% = 12
      TmpStr$ = " very angry"
    CASE IS < 70
      SharedInt2% = 14
      TmpStr$ = " unhappy"
    CASE IS < 90
      TmpStr$ = " calm "
    CASE IS < 101
      TmpStr$ = " happy"
    END SELECT
    RETURN
SubLoc28:
    SELECT CASE CurPlanet.NativeRace
    CASE 0
      TmpStr$ = "None"
    CASE 1
      TmpStr$ = "Humanoid"
    CASE 2
      TmpStr$ = "Bovinoid"
    CASE 3
      TmpStr$ = "Reptian"
    CASE 4
      TmpStr$ = "Avian"
    CASE 5
      TmpStr$ = "Amorphous"
    CASE 6
      TmpStr$ = "Insectoid"
    CASE 7
      TmpStr$ = "Amphibian"
    CASE 8
      TmpStr$ = "Ghipsoldal"
    CASE 9
      TmpStr$ = "Siliconoid"
    END SELECT
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' SelectShipAtBase - Scrollable ship selector for ships at current starbase
' -----------------------------------------------------------------------------
SUB SelectShipAtBase
  SharedInt2% = 7
  DrawVectorText "up and down arrows", 320, 35
  DrawVectorText "scroll through your ships", 320, 55
  DrawVectorText "<enter> to select", 320, 75
  TmpVal% = 0
  TmpVal2% = SharedInt21% + 1
  TmpVal3% = 0
  DO WHILE TmpVal3% < 500 AND TmpVal% = 0
    IF TmpVal2% > 500 THEN
      TmpVal2% = 1
    END IF
    TmpVal3% = TmpVal3% + 1
    IF SharedInt15%(TmpVal2%) = CurPlayer% AND SharedInt13%(TmpVal2%) = SharedInt8%(SharedInt22%) AND SharedInt14%(TmpVal2%) = SharedInt9%(SharedInt22%) THEN
      TmpVal% = TmpVal2%
      IF SharedInt19%(TmpVal%) < 1 THEN
        TmpVal% = 0
      END IF
    END IF
    TmpVal2% = TmpVal2% + 1
  LOOP
  IF TmpVal% = 0 THEN
    COLOR 12
    LOCATE 9, 45
    PRINT "There are not any";
    LOCATE 10, 45
    PRINT "ships in orbit";
    LOCATE 11, 45
    PRINT "at this planet"
    SharedInt21% = 0
    DO WHILE INKEY$ = ""
    LOOP
    EXIT SUB
  END IF
  LoadShipRec SharedInt19%(TmpVal%)
  SharedInt21% = TmpVal%
  COLOR 15
  ShowShipLocation
  KeyIn$ = ""
  DO WHILE CHR$(13) <> KeyIn$
    KeyIn$ = INKEY$
    IF CHR$(27) = KeyIn$ THEN
      SharedInt21% = 0
      EXIT SUB
    END IF
    IF CHR$(0) + CHR$(80) = KeyIn$ THEN
      TmpVal3% = 0
      TmpVal4% = SharedInt21%
      TmpVal% = 0
      DO WHILE TmpVal3% < 500 AND TmpVal% = 0
        TmpVal3% = TmpVal3% + 1
        TmpVal4% = TmpVal4% - 1
        IF TmpVal4% < 1 THEN
          TmpVal4% = 500
        END IF
        IF SharedInt19%(TmpVal4%) > 0 AND SharedInt13%(TmpVal4%) = SharedInt8%(SharedInt22%) AND SharedInt14%(TmpVal4%) = SharedInt9%(SharedInt22%) THEN
          TmpVal% = 1
          SharedInt21% = TmpVal4%
          LoadShipRec SharedInt19%(TmpVal4%)
          LoadHullSpec CurShip.HullId
          ShowShipLocation
        END IF
      LOOP
    END IF
    IF CHR$(0) + CHR$(72) = KeyIn$ THEN
      TmpVal3% = 0
      TmpVal4% = SharedInt21%
      TmpVal% = 0
      DO WHILE TmpVal3% < 500 AND TmpVal% = 0
        TmpVal3% = TmpVal3% + 1
        TmpVal4% = TmpVal4% + 1
        IF TmpVal4% > 500 THEN
          TmpVal4% = 1
        END IF
        IF SharedInt19%(TmpVal4%) > 0 AND SharedInt13%(TmpVal4%) = SharedInt8%(SharedInt22%) AND SharedInt14%(TmpVal4%) = SharedInt9%(SharedInt22%) THEN
          TmpVal% = 1
          SharedInt21% = TmpVal4%
          LoadShipRec SharedInt19%(TmpVal4%)
          LoadHullSpec CurShip.HullId
          LOCATE 9, 45
          ShowShipLocation
        END IF
      LOOP
    END IF
  LOOP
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
END SUB

' -----------------------------------------------------------------------------
' IsValidChar% - Validate printable ASCII character for name/code input
' -----------------------------------------------------------------------------
FUNCTION IsValidChar% (TextArg$)
  TmpVal% = LEN(TextArg$)
  IF TmpVal% = 0 THEN
    IsValidChar% = 0
  ELSE
    FOR Idx% = 1 TO TmpVal%
      TmpVal2% = ASC(MID$(TextArg$, Idx%, 1)) - 32
      IF TmpVal2% = 0 THEN
        TmpVal3% = TmpVal3% + 12
      END IF
      IF TmpVal2% > 0 AND TmpVal2% < 96 THEN
        TmpVal3% = SharedInt6%(TmpVal2%, 1) + TmpVal3% + 1
      END IF
    NEXT Idx%
    IsValidChar% = TmpVal3%
  END IF
END FUNCTION

' -----------------------------------------------------------------------------
' DrawMiniStarMap - Draw miniature star chart centered on current selection
' -----------------------------------------------------------------------------
SUB DrawMiniStarMap (Arg%)
  FOR Idx% = 1 TO 50
    SharedInt17%(Idx%) = 0
    SharedInt18%(Idx%) = 0
  NEXT Idx%
  TmpVal% = 0
  TmpVal2% = 0
  FOR Idx% = 1 TO 500
    IF Arg% = 1 THEN
      TmpVal3% = SharedInt8%(Idx%) - CurShip.PosX
      TmpVal4% = SharedInt9%(Idx%) - CurShip.PosY
    ELSE
      TmpVal3% = SharedInt8%(Idx%) - SharedInt8%(SharedInt22%)
      TmpVal4% = SharedInt9%(Idx%) - SharedInt9%(SharedInt22%)
    END IF
    IF ABS(TmpVal3%) < 165 AND ABS(TmpVal4%) < 145 AND TmpVal2% < 50 THEN
      TmpVal2% = TmpVal2% + 1
      SharedInt17%(TmpVal2%) = Idx%
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF Arg% = 1 THEN
      TmpVal3% = SharedInt13%(Idx%) - CurShip.PosX
      TmpVal4% = SharedInt14%(Idx%) - CurShip.PosY
    ELSE
      TmpVal3% = SharedInt13%(Idx%) - SharedInt8%(SharedInt22%)
      TmpVal4% = SharedInt14%(Idx%) - SharedInt9%(SharedInt22%)
    END IF
    IF ABS(TmpVal3%) < 165 AND ABS(TmpVal4%) < 145 AND TmpVal% < 50 AND SharedInt15%(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
      SharedInt18%(TmpVal%) = Idx%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' DrawShipStarChart - Render local star chart with ship waypoint and range
' -----------------------------------------------------------------------------
SUB DrawShipStarChart (Arg%)
  STATIC ModInt25%, ModStr9$(), ModInt26%()
  DIM RecPos&, RecPos2&
  IF ModInt25% = 0 THEN
    ModInt25% = 1
    DIM ModStr9$(8)
    DIM ModInt26%(8)
  END IF
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 8
      ModStr9$(Idx%) = "xx"
    NEXT Idx%
  END IF
  SharedInt3% = 1
  SharedInt5% = 8
  TmpStr$ = "Deep Space"
  TmpStr2$ = "Deep Space"
  FOR Idx% = 1 TO 500
    TmpVal% = SharedInt8%(Idx%) - CurShip.PosX
    TmpVal2% = SharedInt9%(Idx%) - CurShip.PosY
    IF CurShip.WaypointDx = TmpVal% AND CurShip.WaypointDy = TmpVal2% THEN
      TmpStr$ = GetPlanetName$(Idx%)
      TmpVal3% = -1
      SharedInt38% = 1
    END IF
    IF TmpVal% = 0 AND TmpVal2% = 0 THEN
      TmpStr2$ = GetPlanetName$(Idx%)
    END IF
  NEXT Idx%
  IF TmpVal3% = 0 THEN
    FOR Idx% = 1 TO SharedInt35%
      TmpVal% = TargetList(Idx%).PosX - CurShip.PosX
      TmpVal2% = TargetList(Idx%).PosY - CurShip.PosY
      IF CurShip.WaypointDx = TmpVal% AND CurShip.WaypointDy = TmpVal2% THEN
        TmpStr$ = TargetList(Idx%).ShipName
        TmpVal3% = -1
        SharedInt38% = 1
      END IF
    NEXT Idx%
    IF TmpVal3% = 0 THEN
      FOR Idx% = 1 TO 500
        TmpVal% = SharedInt13%(Idx%) - CurShip.PosX
        TmpVal2% = SharedInt14%(Idx%) - CurShip.PosY
        IF CurShip.WaypointDx = TmpVal% AND CurShip.WaypointDy = TmpVal2% AND SharedInt15%(Idx%) > 0 THEN
          TmpStr$ = "A " + GetRaceName$(SharedInt15%(Idx%), 3) + " ship"
          TmpVal3% = -1
          IF SharedInt15%(Idx%) = CurPlayer% AND SharedInt19%(Idx%) > 0 THEN
            IF SharedInt21% > 0 AND SharedInt19%(SharedInt21%) > 0 THEN
              SaveShipRec SharedInt19%(SharedInt21%)
            END IF
            LoadShipRec SharedInt19%(Idx%)
            TmpStr$ = LTRIM$(RTRIM$(CurShip.ShipName))
            IF SharedInt21% > 0 AND SharedInt19%(SharedInt21%) > 0 THEN
              LoadShipRec SharedInt19%(SharedInt21%)
            END IF
            SharedInt38% = 1
          END IF
        END IF
      NEXT Idx%
    END IF
  END IF
  IF CurShip.InterceptTarget > 0 THEN
    TmpStr$ = "INTERCEPT SHIP" + STR$(CurShip.InterceptTarget)
  END IF
  IF SharedInt42% = 1 THEN
    TmpVal% = CurShip.PosX + CurShip.WaypointDx
    TmpVal2% = CurShip.PosY + CurShip.WaypointDy
    TmpStr$ = "( " + LTRIM$(STR$(TmpVal%)) + " , " + LTRIM$(STR$(TmpVal2%)) + " ) "
    TmpStr2$ = "( " + LTRIM$(STR$(CurShip.PosX)) + " , " + LTRIM$(STR$(CurShip.PosY)) + " ) "
    LINE (615, 435)-(630, 440), 10, BF
  ELSE
    LINE (615, 435)-(630, 440), 12, BF
  END IF
  SharedInt2% = 10
  TmpStr$ = LTRIM$(RTRIM$(TmpStr$))
  TmpStr2$ = LTRIM$(RTRIM$(TmpStr2$))
  IF ModStr9$(1) <> TmpStr$ THEN
    DrawBarHook ModInt26%(1), 405, 325
    ModInt26%(1) = IsValidChar%(TmpStr$) + 2
    DrawVectorText TmpStr$, 405, 325
    ModStr9$(1) = TmpStr$
  END IF
  IF ModStr9$(2) <> TmpStr2$ THEN
    DrawBarHook ModInt26%(2), 405, 305
    ModInt26%(2) = IsValidChar%(TmpStr2$) + 2
    DrawVectorText TmpStr2$, 405, 305
    ModStr9$(2) = TmpStr2$
  END IF
  TmpVal4% = SQR(CurShip.WaypointDx ^ 2! + CurShip.WaypointDy ^ 2!) * 100
  TmpVal5% = TmpVal4% \ 100
  TmpStr3$ = LTRIM$(STR$(TmpVal4% \ 100))
  TmpStr4$ = "0" + LTRIM$(STR$(TmpVal4% - (TmpVal4% \ 100) * 100))
  TmpStr5$ = RIGHT$(TmpStr4$, 2)
  TmpStr$ = TmpStr3$ + "." + TmpStr5$ + " Light Years"
  IF ModStr9$(3) <> TmpStr$ THEN
    DrawBarHook ModInt26%(3), 405, 345
    ModInt26%(3) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 405, 345
    ModStr9$(3) = TmpStr$
  END IF
  SharedInt11% = 0
  TmpStr$ = "warp factor " + STR$(CurShip.Warp)
  IF ModStr9$(4) <> TmpStr$ THEN
    DrawBarHook ModInt26%(4) + 3, 405, 365
    ModInt26%(4) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 405, 365
    ModStr9$(4) = TmpStr$
  END IF
  TmpVal6% = CurHull.Mass + CurShip.Ammo + CurShip.Molybdenum + CurShip.Neutronium + CurShip.Tritanium
  TmpVal6% = CurBeam.Mass * CurShip.BeamCount + TmpVal6% + CurShip.Duranium + CurShip.Colonists + CurShip.Supplies
  IF CurShip.Bays = 0 THEN
    TmpVal6% = TmpVal6% + CurTorp.Mass * CurShip.TorpCount
  END IF
  TmpVal6% = TmpVal6% + 20 * CurShip.Bays
  SharedInt16%(CurShip.ShipId) = TmpVal6%
  IF CurShip.Mission = 7 AND CurShip.TowTarget > 0 THEN
    TmpVal6% = TmpVal6% + SharedInt16%(CurShip.TowTarget)
  END IF
  TmpStr$ = LTRIM$(STR$(TmpVal6%)) + " Kilotons"
  IF ModStr9$(5) <> TmpStr$ THEN
    DrawBarHook ModInt26%(5), 435, 425
    ModInt26%(5) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 435, 425
    ModStr9$(5) = TmpStr$
  END IF
  IF CurShip.Warp > 0 THEN
    RecPos& = CurEngine.FuelFactor(CurShip.Warp)
  ELSE
    RecPos& = 0&
  END IF
  RecPos2& = TmpVal6% / 10!
  IF RecPos2& < 1& THEN
    RecPos2& = 1&
  END IF
  TmpVal7% = CurShip.Warp ^ 2!
  IF CurShip.HullId = 46 OR CurShip.HullId = 44 OR CurShip.HullId = 45 THEN
    TmpVal7% = TmpVal7% * 2
  END IF
  TmpVal8% = 0
  TmpVal3% = 0
  IF TmpVal7% > 0 THEN
    TmpVal8% = TmpVal5% \ TmpVal7% + 1
    TmpSng! = TmpVal5% / (TmpVal7% * 10000!)
  ELSE
    IF TmpVal5% > 0 THEN
      TmpVal3% = 2
    END IF
  END IF
  TmpVal9% = RecPos2&
  TmpVal10% = 0
  TmpSng2! = 0
  DO WHILE TmpSng2! < TmpSng!
    TmpSng3! = 1
    IF TmpSng2! + TmpSng3! > TmpSng! THEN
      TmpSng3! = TmpSng! - TmpSng2!
    END IF
    TmpSng2! = TmpSng2! + TmpSng3!
    TmpVal11% = INT(TmpVal9% * RecPos& * TmpSng3!)
    TmpVal10% = TmpVal10% + TmpVal11%
    TmpVal9% = TmpVal9% - TmpVal11%
  LOOP
  RecPos& = TmpVal10%
  IF CurShip.Neutronium < RecPos& THEN
    TmpVal3% = 1
  END IF
  IF TmpVal3% = 0 THEN
    TmpStr$ = LTRIM$(STR$(TmpVal8%)) + " Months"
  ELSE
    IF TmpVal3% = 2 THEN
      TmpStr$ = "Not moving"
    ELSE
      TmpStr$ = "NEVER!!!"
      SharedInt2% = 12
    END IF
  END IF
  IF TmpVal5% = 0 THEN
    TmpStr$ = "At Waypoint"
  END IF
  IF ModStr9$(6) <> TmpStr$ THEN
    DrawBarHook ModInt26%(6), 405, 385
    ModInt26%(6) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 405, 385
    ModStr9$(6) = TmpStr$
  END IF
  SharedInt2% = 10
  TmpStr$ = LTRIM$(STR$(RecPos&)) + " Kilotons"
  IF ModStr9$(7) <> TmpStr$ THEN
    DrawBarHook ModInt26%(7), 435, 405
    ModInt26%(7) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 435, 405
    ModStr9$(7) = TmpStr$
  END IF
  TmpVal6% = CurHull.Mass + CurHull.MaxCargo + CurHull.MaxFuel
  TmpVal6% = TmpVal6% + CurBeam.Mass * CurShip.BeamCount
  IF CurShip.Bays = 0 THEN
    TmpVal6% = TmpVal6% + CurTorp.Mass * CurShip.TorpCount
  END IF
  TmpVal6% = TmpVal6% + 20 * CurShip.Bays
  TmpStr$ = LTRIM$(STR$(TmpVal6%)) + " Kilotons"
  IF ModStr9$(8) <> TmpStr$ THEN
    DrawBarHook ModInt26%(8), 435, 445
    ModInt26%(8) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 435, 445
    ModStr9$(8) = TmpStr$
  END IF
  SharedInt3% = 0
  IF SharedInt23% THEN
    MouseSetPos TmpVal12%, TmpVal13%
  END IF
END SUB

' -----------------------------------------------------------------------------
' UpdateShipChart - Redraw ship star chart and distance/fuel readouts
' -----------------------------------------------------------------------------
SUB UpdateShipChart (Arg%)
  STATIC ModInt27%, ModInt28%
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  IF SharedInt36% = 1 THEN
    SharedInt36% = 0
    TmpVal% = CurShip.PosX + CurShip.WaypointDx
    TmpVal2% = CurShip.PosY + CurShip.WaypointDy
    TmpVal3% = 1000
    TmpVal4% = 0
    FOR Idx% = 1 TO 500
      RecPos& = SharedInt8%(Idx%) - TmpVal%
      RecPos2& = SharedInt9%(Idx%) - TmpVal2%
      RecPos3& = SharedInt8%(Idx%) - CurShip.PosX
      RecPos4& = SharedInt9%(Idx%) - CurShip.PosY
      IF ABS(RecPos3&) < 165& AND ABS(RecPos4&) < 145& THEN
        TmpVal5% = SQR(RecPos& ^ 2# + RecPos2& ^ 2#)
        IF TmpVal5% < TmpVal3% THEN
          TmpVal3% = TmpVal5%
          TmpVal4% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal4% > 0 THEN
      CurShip.WaypointDx = SharedInt8%(TmpVal4%) - CurShip.PosX
      CurShip.WaypointDy = SharedInt9%(TmpVal4%) - CurShip.PosY
      SharedInt38% = 1
    END IF
  END IF
  IF SharedInt36% = 2 THEN
    SharedInt36% = 0
    TmpVal% = CurShip.PosX + CurShip.WaypointDx
    TmpVal2% = CurShip.PosY + CurShip.WaypointDy
    TmpVal3% = 1000
    TmpVal4% = 0
    FOR Idx% = 1 TO 500
      RecPos& = SharedInt13%(Idx%) - TmpVal%
      RecPos2& = SharedInt14%(Idx%) - TmpVal2%
      RecPos3& = SharedInt13%(Idx%) - CurShip.PosX
      RecPos4& = SharedInt14%(Idx%) - CurShip.PosY
      IF ABS(RecPos3&) < 165& AND ABS(RecPos4&) < 145& THEN
        TmpVal6% = 0
        FOR Idx2% = 1 TO 500
          IF SharedInt13%(Idx%) = SharedInt8%(Idx2%) THEN
            IF SharedInt14%(Idx%) = SharedInt9%(Idx2%) THEN
              TmpVal6% = 1
            END IF
          END IF
        NEXT Idx2%
        IF SharedInt15%(Idx%) = CurPlayer% OR TmpVal6% = 0 THEN
          TmpVal5% = SQR(RecPos& ^ 2# + RecPos2& ^ 2#)
          IF TmpVal5% < TmpVal3% THEN
            TmpVal3% = TmpVal5%
            TmpVal4% = Idx%
          END IF
        END IF
      END IF
    NEXT Idx%
    IF TmpVal4% > 0 THEN
      CurShip.WaypointDx = SharedInt13%(TmpVal4%) - CurShip.PosX
      CurShip.WaypointDy = SharedInt14%(TmpVal4%) - CurShip.PosY
    END IF
  END IF
  IF Arg% = 2 OR Arg% = 3 THEN
    LINE (300, 1)-(639, 300), 0, BF
    LINE (300, 1)-(639, 300), 7, B
  END IF
  LINE (469, 150)-(ModInt27% + 469, 150 - ModInt28%), 0
  CIRCLE (ModInt27% + 469, 150 - ModInt28%), 4!, 0
  LINE (469, 150)-(CurShip.WaypointDx + 469, 150 - CurShip.WaypointDy), 14
  CIRCLE (CurShip.WaypointDx + 469, 150 - CurShip.WaypointDy), 4!, 14
  LINE (469, 144)-(469, 156), 14
  LINE (463, 150)-(475, 150), 14
  ModInt27% = CurShip.WaypointDx
  ModInt28% = CurShip.WaypointDy
  TmpVal4% = 0
  FOR Idx% = 1 TO 50
    TmpVal7% = SharedInt8%(SharedInt17%(Idx%)) - CurShip.PosX
    TmpVal8% = SharedInt9%(SharedInt17%(Idx%)) - CurShip.PosY
    IF ABS(TmpVal7%) < 165 AND ABS(TmpVal8%) < 145 THEN
      PSET (TmpVal7% + 469, 150 - TmpVal8%), 15
      PSET (TmpVal7% + 470, 150 - TmpVal8%), 15
      IF SharedInt10%(SharedInt17%(Idx%)) = CurPlayer% THEN
        CIRCLE (TmpVal7% + 469, 150 - TmpVal8%), 4!, 9
      END IF
      IF TmpVal7% = CurShip.WaypointDx AND TmpVal8% = CurShip.WaypointDy AND Arg% <> 3 AND TmpVal4% = 0 THEN
        SOUND 2500, 1!
        DrawShipStarChart 1
        TmpVal4% = -1
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 50
    TmpVal7% = SharedInt13%(SharedInt18%(Idx%)) - CurShip.PosX
    TmpVal8% = SharedInt14%(SharedInt18%(Idx%)) - CurShip.PosY
    IF ABS(TmpVal7%) < 165 AND ABS(TmpVal8%) < 145 THEN
      IF SharedInt27%(SharedInt18%(Idx%)) <> 1 THEN
        IF SharedInt15%(SharedInt18%(Idx%)) = CurPlayer% THEN
          IF SharedInt27%(SharedInt18%(Idx%)) = 2 THEN
            CIRCLE (TmpVal7% + 469, 150 - TmpVal8%), 5!, 10
          ELSE
            PSET (TmpVal7% + 469, 150 - TmpVal8%), 10
            PSET (TmpVal7% + 470, 150 - TmpVal8%), 10
          END IF
        ELSE
          PSET (TmpVal7% + 469, 150 - TmpVal8%), 12
          PSET (TmpVal7% + 470, 150 - TmpVal8%), 12
        END IF
      END IF
      IF TmpVal7% = CurShip.WaypointDx AND TmpVal8% = CurShip.WaypointDy AND Arg% <> 3 AND TmpVal4% = 0 THEN
        SOUND 1700, 1!
        DrawShipStarChart 1
        TmpVal4% = -1
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ShowVisualScan - Display Deep Space Visual Scan of enemy target ship
' -----------------------------------------------------------------------------
SUB ShowVisualScan (Arg%)
  STATIC ModInt29%
  SharedInt3% = 0
  SharedInt5% = 0
  IF Arg% = 1 THEN
    TmpVal% = CurShip.WaypointDx + CurShip.PosX
    TmpVal2% = CurShip.WaypointDy + CurShip.PosY
  ELSE
    TmpVal% = SharedInt8%(SharedInt22%) + SharedInt25%
    TmpVal2% = SharedInt9%(SharedInt22%) + SharedInt26%
  END IF
  Idx% = ModInt29%
  TmpVal3% = 0
  FOR Idx% = 1 TO 500
    IF SharedInt8%(Idx%) = TmpVal% AND SharedInt9%(Idx%) = TmpVal2% THEN
      IF SharedInt10%(Idx%) <> CurPlayer% THEN
        TmpVal3% = 1
      END IF
    END IF
  NEXT Idx%
  Idx% = ModInt29%
  DO WHILE Idx% < 500 AND TmpVal4% = 0
    Idx% = Idx% + 1
    IF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% AND SharedInt15%(Idx%) > 0 THEN
      TmpVal4% = Idx%
    END IF
  LOOP
  IF TmpVal4% = 0 THEN
    Idx% = 0
    DO WHILE Idx% < 500 AND TmpVal4% = 0
      Idx% = Idx% + 1
      IF SharedInt13%(Idx%) = TmpVal% AND SharedInt14%(Idx%) = TmpVal2% AND SharedInt15%(Idx%) > 0 THEN
        TmpVal4% = Idx%
      END IF
    LOOP
  END IF
  IF TmpVal3% = 1 THEN
    TmpVal4% = 0
  END IF
  ModInt29% = Idx%
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 10
  DrawVectorText "Deep Space Visual Scan", 330, 35
  IF TmpVal4% > 0 THEN
    IF SharedInt15%(TmpVal4%) = CurPlayer% THEN
      IF SharedInt19%(TmpVal4%) > 0 THEN
        IF Arg% = 1 AND SharedInt21% > 0 THEN
          SaveShipRec SharedInt19%(SharedInt21%)
        END IF
        LoadShipRec SharedInt19%(TmpVal4%)
        SharedInt2% = 14
        DrawVectorText "Scanning ship", 330, 75
        LoadResourcePic 100, 55, 8, 1, 1, 1
        DrawVectorText CurShip.ShipName, 320, 210
        SharedInt2% = 7
        LoadHullSpec CurShip.HullId
        DrawVectorText LEFT$(CurHull.HullName, 27), 320, 230
        TmpStr$ = "Ship ID #" + STR$(TmpVal4%) + " " + GetRaceName$(CurShip.Owner, 3)
        DrawVectorText TmpStr$, 330, 250
        TmpStr$ = "Warp :" + STR$(CurShip.Warp)
        DrawVectorText TmpStr$, 330, 270
        GOSUB SubLoc29
        TmpStr$ = "Heading : " + STR$(TmpVal5%)
        IF TmpVal5% = -1 THEN
          TmpStr$ = "Heading : ???"
        END IF
        DrawVectorText TmpStr$, 450, 270
        LoadResourcePic 420, 100, CurHull.PicId, 0, 1, 1
        IF Arg% = 1 THEN
          LoadShipRec SharedInt19%(SharedInt21%)
          LoadHullSpec CurShip.HullId
        END IF
      END IF
    ELSE
      TmpVal6% = 0
      FOR Idx2% = 1 TO SharedInt35%
        IF TargetList(Idx2%).ShipId = TmpVal4% THEN
          SharedInt2% = 14
          TmpVal6% = 1
          DrawVectorText "Scanning ship", 330, 75
          LoadResourcePic 100, 55, 8, 1, 1, 1
          SharedInt2% = 14
          DrawVectorText TargetList(Idx2%).ShipName, 320, 210
          SharedInt2% = 7
          LoadHullSpec TargetList(Idx2%).HullId
          DrawVectorText LEFT$(CurHull.HullName, 27), 315, 230
          LoadResourcePic 420, 100, CurHull.PicId, 0, 1, 1
          LoadHullSpec CurShip.HullId
          TmpStr$ = "Ship ID #" + STR$(TargetList(Idx2%).ShipId) + " " + GetRaceName$(TargetList(Idx2%).Owner, 3)
          DrawVectorText TmpStr$, 330, 250
          TmpStr$ = "Warp :" + STR$(TargetList(Idx2%).Warp)
          DrawVectorText TmpStr$, 330, 270
          TmpStr$ = "Heading : " + STR$(TargetList(Idx2%).Heading)
          IF TargetList(Idx2%).Heading = -1 THEN
            TmpStr$ = "Heading : ???"
          END IF
          DrawVectorText TmpStr$, 450, 270
        END IF
      NEXT Idx2%
      IF TmpVal6% = 0 THEN
        SharedInt2% = 12
        DrawVectorText "Enemy ship", 330, 75
        DrawVectorText "out of scan range...", 330, 105
      END IF
    END IF
  END IF
  IF TmpVal4% = 0 THEN
    SharedInt2% = 12
    DrawVectorText "Unable to get a", 330, 95
    DrawVectorText "visual contact", 330, 115
    DrawVectorText "Sorry captain...", 330, 135
    IF TmpVal3% = 1 THEN
      DrawVectorText "That planet may be", 330, 155
      DrawVectorText "hiding a ship...", 330, 175
    END IF
  END IF
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  IF Arg% = 1 THEN
    LoadResourcePic 100, 55, CurHull.PicId, 1, 1, 1
  ELSEIF SharedInt24% = 4 THEN
    TmpVal7% = CalcMaxStructures%
    LoadResourcePic 100, 55, TmpVal7%, 1, 1, 1
    DrawPlanetPicFrame
  ELSE
    LoadResourcePic 100, 55, 23, 1, 1, 1
  END IF
  EXIT SUB
SubLoc29:
  TmpSng! = CurShip.WaypointDx
  TmpSng2! = CurShip.WaypointDy
  IF ABS(TmpSng!) >= 1! THEN
    TmpSng3! = ATN(ABS(TmpSng2!) / ABS(TmpSng!)) * 57.296
  ELSE
    TmpSng3! = 90
  END IF
  IF TmpSng! >= 0! THEN
    IF TmpSng2! >= 0! THEN
      TmpVal5% = 90 - TmpSng3!
    ELSE
      TmpVal5% = TmpSng3! + 90
    END IF
  ELSE
    IF TmpSng2! >= 0! THEN
      TmpVal5% = TmpSng3! + 270
    ELSE
      TmpVal5% = 270 - TmpSng3!
    END IF
  END IF
  IF CurShip.WaypointDx = 0 AND CurShip.WaypointDy = 0 THEN
    TmpVal5% = -1
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' DrawShipNavPanel - Render ship location, waypoint, and distance panel
' -----------------------------------------------------------------------------
SUB DrawShipNavPanel
  SharedInt2% = 7
  SharedInt5% = 8
  SharedInt3% = 0
  SharedInt4% = 0
  CLS
  ClearMainPane
  LINE (1, 1)-(639, 479), 8, BF
  LINE (1, 1)-(639, 479), 7, B
  LINE (300, 1)-(639, 300), 0, BF
  LINE (300, 1)-(639, 300), 7, B
  LINE (300, 300)-(639, 479), 7, B
  DrawVectorText "Location:", 310, 305
  DrawVectorText "Waypoint:", 310, 325
  DrawVectorText "Distance:", 310, 345
  DrawVectorText "Speed:", 310, 365
  DrawVectorText "E.T.A.", 310, 385
  DrawVectorText "Fuel needed:", 310, 405
  DrawVectorText "Ship Weight:", 310, 425
  DrawVectorText "Max Weight:", 310, 445
  DrawVectorText "Fuel:", 5, 160
  DrawVectorText "Colonists:", 5, 300
  DrawVectorText "Weapons:", 5, 200
  DrawVectorText "Engine:", 5, 180
  DrawVectorText "Damage:", 5, 260
  DrawVectorText "MC:", 180, 260
  DrawVectorText "Crew:", 5, 280
  DrawVectorText "Supplies:", 5, 320
  DrawVectorText "Tritanium:", 5, 340
  DrawVectorText "Duranium:", 5, 360
  DrawVectorText "Molybdenum:", 5, 380
  DrawVectorText "Friendly Code:", 5, 400
  DrawVectorText "Primary Enemy:", 5, 420
  DrawVectorText "Mission:", 5, 440
  SharedInt2% = 0
  SharedInt3% = 2
  DrawVectorText "Esc", 8, 130
  DrawVectorText "F4", 8, 100
  DrawVectorText "F2", 60, 100
  DrawVectorText "F3", 60, 130
  DrawVectorText "S", 230, 90
  DrawVectorText "P", 230, 120
  DrawVectorText "M", 275, 450
  DrawVectorText "X", 275, 60
  DrawVectorText "V", 275, 90
  DrawVectorText "L", 275, 120
  DrawVectorText "E", 275, 420
  DrawVectorText "F", 275, 390
  DrawVectorText "C", 275, 300
  DrawVectorText "T", 275, 330
  DrawVectorText "G", 230, 330
  DrawVectorText "B", 275, 360
  DrawVectorText "W", 615, 365
  DrawVectorText "D", 230, 60
  DrawVectorText "N", 275, 8
  DrawVectorText "Y", 615, 450
  DrawVectorText "H", 615, 400
END SUB

' -----------------------------------------------------------------------------
' DrawShipDetailPanel - Render full ship specs, weapons, cargo, and mission panel
' -----------------------------------------------------------------------------
SUB DrawShipDetailPanel (Arg%)
  STATIC ModInt30%, ModStr10$(), ModInt31%(), ModInt32%()
  IF ModInt30% = 0 THEN
    ModInt30% = 1
    DIM ModStr10$(6)
    DIM ModInt31%(18)
    DIM ModInt32%(18)
  END IF
  SharedInt3% = 1
  SharedInt4% = 0
  SharedInt5% = 8
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 6
      ModStr10$(Idx%) = "xx"
    NEXT Idx%
    FOR Idx% = 1 TO 18
      ModInt31%(Idx%) = -1
    NEXT Idx%
  END IF
  IF ModInt31%(18) <> CurShip.Credits THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Credits))
    SharedInt2% = 10
    SharedInt3% = 1
    DrawBarHook ModInt32%(18), 220, 260
    DrawVectorText TmpStr$, 220, 260
    ModInt31%(18) = CurShip.Credits
    ModInt32%(18) = IsValidChar%(TmpStr$)
  END IF
  TmpStr$ = RTRIM$(LTRIM$(CurShip.ShipName))
  IF ModStr10$(1) <> TmpStr$ THEN
    SharedInt3% = 0
    SharedInt2% = 14
    DrawBarHook IsValidChar%(ModStr10$(1)), 20, 10
    DrawVectorText TmpStr$, 20, 10
    ModStr10$(1) = TmpStr$
    SharedInt3% = 1
  END IF
  TmpStr$ = RTRIM$(LTRIM$(CurHull.HullName))
  IF ModStr10$(2) <> TmpStr$ THEN
    SharedInt2% = 15
    SharedInt3% = 0
    DrawBarHook IsValidChar%(ModStr10$(2)), 5, 30
    DrawVectorText TmpStr$, 5, 30
    ModStr10$(2) = TmpStr$
    SharedInt3% = 1
  END IF
  IF ModInt31%(1) <> CurShip.ShipId THEN
    TmpStr$ = "ID#" + STR$(CurShip.ShipId)
    DrawBarHook ModInt32%(1), 5, 50
    ModInt32%(1) = IsValidChar%(TmpStr$)
    SharedInt2% = 14
    DrawVectorText TmpStr$, 5, 50
    ModInt31%(1) = CurShip.ShipId
  END IF
  SharedInt2% = 10
  IF ModInt31%(2) <> CurShip.Neutronium THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Neutronium)) + " KT Neutronium"
    DrawBarHook ModInt32%(2), 50, 160
    ModInt32%(2) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 50, 160
    ModInt31%(2) = CurShip.Neutronium
  END IF
  TmpStr$ = RTRIM$(LTRIM$(CurEngine.EngineName))
  IF ModStr10$(3) <> TmpStr$ THEN
    DrawBarHook IsValidChar%(ModStr10$(3)), 100, 180
    DrawVectorText TmpStr$, 100, 180
    ModStr10$(3) = TmpStr$
  END IF
  IF ModInt31%(3) <> CurShip.BeamCount OR ModStr10$(5) <> CurBeam.BeamName THEN
    TmpStr$ = LTRIM$(STR$(CurShip.BeamCount)) + " " + RTRIM$(CurBeam.BeamName) + "s"
    IF CurShip.BeamCount = 1 THEN
      TmpStr$ = STR$(CurShip.BeamCount) + " " + RTRIM$(CurBeam.BeamName)
    END IF
    IF CurShip.BeamCount = 0 THEN
      TmpStr$ = "No Main Weapon"
    END IF
    DrawBarHook ModInt32%(3), 100, 200
    ModInt32%(3) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 200
    ModInt31%(3) = CurShip.BeamCount
    ModStr10$(5) = CurBeam.BeamName
  END IF
  IF ModInt31%(15) <> CurShip.Bays THEN
    IF ModInt31%(15) < 1 AND CurShip.Bays > 0 THEN
      SharedInt3% = 0
      TmpStr$ = "Bays:"
      DrawBarHook ModInt32%(15), 5, 220
      ModInt32%(15) = IsValidChar%(TmpStr$)
      SharedInt2% = 7
      DrawVectorText TmpStr$, 5, 220
      TmpStr$ = "Number of Fighters:"
      DrawBarHook ModInt32%(16), 5, 240
      ModInt32%(16) = IsValidChar%(TmpStr$)
      DrawVectorText TmpStr$, 5, 240
      SharedInt3% = 1
      SharedInt2% = 10
      TmpStr$ = LTRIM$(STR$(CurShip.Bays)) + " Fighter Bays"
      IF CurShip.Bays = 1 THEN
        TmpStr$ = "1 Fighter Bay"
      END IF
      DrawBarHook ModInt32%(4), 100, 220
      ModInt32%(4) = IsValidChar%(TmpStr$) + 2
      DrawVectorText TmpStr$, 100, 220
    END IF
    IF CurShip.Bays = 0 THEN
      SharedInt3% = 0
      TmpStr$ = "Tubes:"
      DrawBarHook ModInt32%(15), 5, 220
      ModInt32%(15) = IsValidChar%(TmpStr$)
      SharedInt2% = 7
      DrawVectorText TmpStr$, 5, 220
      TmpStr$ = "Number of Torpedoes:"
      DrawBarHook ModInt32%(16), 5, 240
      ModInt32%(16) = IsValidChar%(TmpStr$)
      DrawVectorText TmpStr$, 5, 240
      SharedInt3% = 1
      SharedInt2% = 10
      TmpStr$ = LTRIM$(STR$(CurShip.TorpCount)) + " " + RTRIM$(CurTorp.TorpName) + "s"
      IF CurShip.TorpCount = 1 THEN
        TmpStr$ = "1 " + RTRIM$(CurTorp.TorpName)
      END IF
      IF CurShip.TorpCount = 0 THEN
        TmpStr$ = "No Torpedo Tubes"
      END IF
      DrawBarHook ModInt32%(4), 100, 220
      ModInt32%(4) = IsValidChar%(TmpStr$) + 2
      DrawVectorText TmpStr$, 100, 220
      ModInt31%(4) = CurShip.TorpCount
    END IF
    ModInt31%(15) = CurShip.Bays
  ELSEIF CurShip.Bays = 0 THEN
    IF ModInt31%(4) <> CurShip.TorpCount OR ModStr10$(6) <> CurTorp.TorpName THEN
      TmpStr$ = LTRIM$(STR$(CurShip.TorpCount)) + " " + RTRIM$(CurTorp.TorpName) + "s"
      IF CurShip.TorpCount = 1 THEN
        TmpStr$ = "1 " + RTRIM$(CurTorp.TorpName)
      END IF
      IF CurShip.TorpCount = 0 THEN
        TmpStr$ = "No Torpedo Tubes"
      END IF
      DrawBarHook ModInt32%(4), 100, 220
      ModInt32%(4) = IsValidChar%(TmpStr$) + 3
      DrawVectorText TmpStr$, 100, 220
      ModInt31%(4) = CurShip.TorpCount
      ModStr10$(6) = CurTorp.TorpName
    END IF
  ELSEIF ModInt31%(15) <> CurShip.Bays THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Bays)) + " Fighter Bays"
    IF CurShip.Bays = 1 THEN
      TmpStr$ = "1 Fighter Bay"
    END IF
    DrawBarHook ModInt32%(4), 100, 220
    ModInt32%(4) = IsValidChar%(TmpStr$) + 3
    DrawVectorText TmpStr$, 100, 220
    ModInt31%(15) = CurShip.Bays
  END IF
  IF ModInt31%(5) <> CurShip.Ammo THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Ammo))
    DrawBarHook ModInt32%(5), 210, 240
    ModInt32%(5) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 210, 240
    ModInt31%(5) = CurShip.Ammo
  END IF
  SharedInt2% = 12
  IF ModInt31%(6) <> CurShip.Damage THEN
    IF CurShip.Damage < 2 THEN
      TmpStr$ = "None"
      SharedInt2% = 10
    ELSE
      TmpStr$ = LTRIM$(STR$(CurShip.Damage)) + " %"
    END IF
    DrawBarHook ModInt32%(6), 100, 260
    ModInt32%(6) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 260
    ModInt31%(6) = CurShip.Damage
  END IF
  SharedInt2% = 10
  IF ModInt31%(7) <> CurShip.Crew THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Crew))
    DrawBarHook ModInt32%(7), 100, 280
    ModInt32%(7) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 280
    ModInt31%(7) = CurShip.Crew
  END IF
  IF ModInt31%(8) <> CurShip.Colonists THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Colonists)) + " clans"
    IF CurShip.Colonists = 1 THEN
      TmpStr$ = "1 clan"
    END IF
    IF CurShip.Colonists = 0 THEN
      TmpStr$ = "none"
    END IF
    DrawBarHook ModInt32%(8), 100, 300
    ModInt32%(8) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 300
    ModInt31%(8) = CurShip.Colonists
  END IF
  IF ModInt31%(9) <> CurShip.Supplies THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Supplies)) + " KTS"
    DrawBarHook ModInt32%(9), 100, 320
    ModInt32%(9) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 320
    ModInt31%(9) = CurShip.Supplies
  END IF
  IF ModInt31%(10) <> CurShip.Tritanium THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Tritanium)) + " KTS"
    DrawBarHook ModInt32%(10), 100, 340
    ModInt32%(10) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 340
    ModInt31%(10) = CurShip.Tritanium
  END IF
  IF ModInt31%(11) <> CurShip.Duranium THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Duranium)) + " KTS"
    DrawBarHook ModInt32%(11), 100, 360
    ModInt32%(11) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 100, 360
    ModInt31%(11) = CurShip.Duranium
  END IF
  IF ModInt31%(12) <> CurShip.Molybdenum THEN
    TmpStr$ = LTRIM$(STR$(CurShip.Molybdenum)) + " KTS"
    DrawBarHook ModInt32%(12), 120, 380
    ModInt32%(12) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 120, 380
    ModInt31%(12) = CurShip.Molybdenum
  END IF
  IF CurShip.FriendlyCode <> ModStr10$(4) THEN
    DrawBarHook IsValidChar%(ModStr10$(4)), 150, 400
    DrawVectorText CurShip.FriendlyCode, 150, 400
    ModStr10$(4) = CurShip.FriendlyCode
  END IF
  IF ModInt31%(13) <> CurShip.PrimaryEnemy THEN
    SharedInt2% = 12
    IF CurShip.PrimaryEnemy = 0 THEN
      SharedInt2% = 10
    END IF
    DrawBarHook 110, 150, 420
    DrawVectorText GetRaceName$(CurShip.PrimaryEnemy, 3), 150, 420
    ModInt31%(13) = CurShip.PrimaryEnemy
    SharedInt2% = 10
  END IF
  IF ModInt31%(14) <> CurShip.Mission THEN
    DrawBarHook ModInt32%(14), 80, 440
    ModInt32%(14) = IsValidChar%(MissionName$(CurShip.Mission))
    DrawVectorText MissionName$(CurShip.Mission), 80, 440
    ModInt31%(14) = CurShip.Mission + CurShip.TowTarget + CurShip.InterceptTarget
  END IF
  SharedInt3% = 0
  IF ModInt31%(17) <> CurHull.PicId THEN
    LoadResourcePic 100, 55, CurHull.PicId, 1, Arg%, 1
    ModInt31%(17) = CurHull.PicId
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
    UpdateShipChart 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' CalcShipMassAndFuel - Compute current ship mass and fuel required for waypoint
' -----------------------------------------------------------------------------
SUB CalcShipMassAndFuel
  DIM RecPos&, RecPos2&
  IF SharedInt21% <> 0 THEN
    TmpVal% = SharedInt21%
    SaveShipRec SharedInt19%(SharedInt21%)
    LINE (300, 1)-(639, 300), 0, BF
    LINE (300, 1)-(639, 300), 14, B
    TmpVal2% = SharedInt13%(SharedInt21%)
    TmpVal3% = SharedInt14%(SharedInt21%)
    GOSUB SubLoc30
    DO
      MouseSetPos TmpVal4%, TmpVal5%
      MouseGetStatus TmpVal6%, 0, 0
      MouseShow TmpVal7%, 0, 0
      KeyIn$ = INKEY$
      IF CHR$(27) = KeyIn$ THEN
        UpdateShipChart 2
        EXIT SUB
      END IF
      IF TmpVal4% <> 0 OR TmpVal5% <> 0 THEN
        GOSUB SubLoc31
        TmpVal2% = TmpVal2% + TmpVal4%
        TmpVal3% = TmpVal3% - TmpVal5%
        GOSUB SubLoc30
      END IF
      IF TmpVal7% > 0 OR TmpVal6% > 0 OR CHR$(13) = KeyIn$ THEN
        GOSUB SubLoc32
      END IF
    LOOP
SubLoc30:
    FOR Idx% = 1 TO 500
      TmpVal8% = SharedInt8%(Idx%) - TmpVal2%
      IF ABS(TmpVal8%) < 165 THEN
        TmpVal9% = SharedInt9%(Idx%) - TmpVal3%
        IF ABS(TmpVal9%) < 145 THEN
          PSET (TmpVal8% + 469, 150 - TmpVal9%), 15
          PSET (TmpVal8% + 470, 150 - TmpVal9%), 15
          IF SharedInt10%(Idx%) = CurPlayer% THEN
            CIRCLE (TmpVal8% + 469, 150 - TmpVal9%), 4!, 9
          END IF
        END IF
      END IF
    NEXT Idx%
    FOR Idx% = 1 TO 500
      IF SharedInt15%(Idx%) = CurPlayer% THEN
        TmpVal8% = SharedInt13%(Idx%) - TmpVal2%
        IF ABS(TmpVal8%) < 165 THEN
          TmpVal9% = SharedInt14%(Idx%) - TmpVal3%
          IF ABS(TmpVal9%) < 145 THEN
            TmpVal10% = 0
            TmpVal11% = 0
            DO WHILE TmpVal10% = 0 AND TmpVal11% < 500
              TmpVal11% = TmpVal11% + 1
              IF SharedInt13%(Idx%) = SharedInt8%(TmpVal11%) THEN
                IF SharedInt14%(Idx%) = SharedInt9%(TmpVal11%) THEN
                  TmpVal10% = 1
                END IF
              END IF
            LOOP
            IF TmpVal10% = 1 THEN
              CIRCLE (TmpVal8% + 469, 150 - TmpVal9%), 5!, 10
            ELSE
              PSET (TmpVal8% + 469, 150 - TmpVal9%), 10
              PSET (TmpVal8% + 470, 150 - TmpVal9%), 10
            END IF
          END IF
        END IF
        IF TmpVal8% = 0 AND TmpVal9% = 0 THEN
          SOUND 1700, 1!
        END IF
      END IF
    NEXT Idx%
    LINE (469, 144)-(469, 156), 12
    LINE (463, 150)-(475, 150), 12
    RETURN
SubLoc31:
    FOR Idx% = 1 TO 500
      TmpVal8% = SharedInt8%(Idx%) - TmpVal2%
      IF ABS(TmpVal8%) < 165 THEN
        TmpVal9% = SharedInt9%(Idx%) - TmpVal3%
        IF ABS(TmpVal9%) < 145 THEN
          PSET (TmpVal8% + 469, 150 - TmpVal9%), 0
          PSET (TmpVal8% + 470, 150 - TmpVal9%), 0
          IF SharedInt10%(Idx%) = CurPlayer% THEN
            CIRCLE (TmpVal8% + 469, 150 - TmpVal9%), 4!, 0
          END IF
        END IF
      END IF
    NEXT Idx%
    FOR Idx% = 1 TO 500
      IF SharedInt15%(Idx%) = CurPlayer% THEN
        TmpVal8% = SharedInt13%(Idx%) - TmpVal2%
        IF ABS(TmpVal8%) < 165 THEN
          TmpVal9% = SharedInt14%(Idx%) - TmpVal3%
          IF ABS(TmpVal9%) < 145 THEN
            TmpVal10% = 0
            TmpVal11% = 0
            DO WHILE TmpVal10% = 0 AND TmpVal11% < 500
              TmpVal11% = TmpVal11% + 1
              IF SharedInt13%(Idx%) = SharedInt8%(TmpVal11%) THEN
                IF SharedInt14%(Idx%) = SharedInt9%(TmpVal11%) THEN
                  TmpVal10% = 1
                END IF
              END IF
            LOOP
            IF TmpVal10% = 1 THEN
              CIRCLE (TmpVal8% + 469, 150 - TmpVal9%), 5!, 0
            ELSE
              PSET (TmpVal8% + 469, 150 - TmpVal9%), 0
              PSET (TmpVal8% + 470, 150 - TmpVal9%), 0
            END IF
          END IF
        END IF
      END IF
    NEXT Idx%
    RETURN
SubLoc32:
    TmpVal12% = 1000
    TmpVal10% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt15%(Idx%) = CurPlayer% THEN
        RecPos& = SharedInt13%(Idx%) - TmpVal2%
        IF ABS(RecPos&) < 165& THEN
          RecPos2& = SharedInt14%(Idx%) - TmpVal3%
          IF ABS(RecPos2&) < 145& THEN
            TmpVal13% = SQR(RecPos& ^ 2# + RecPos2& ^ 2#)
            IF TmpVal13% < TmpVal12% THEN
              TmpVal12% = TmpVal13%
              TmpVal10% = Idx%
            END IF
          END IF
        END IF
      END IF
    NEXT Idx%
    IF TmpVal10% > 0 THEN
      TmpVal11% = 1
      TmpVal2% = SharedInt13%(TmpVal10%)
      TmpVal3% = SharedInt14%(TmpVal10%)
      FOR Idx% = 1 TO 500
        IF SharedInt15%(Idx%) = CurPlayer% AND Idx% <> TmpVal10% AND SharedInt13%(Idx%) = TmpVal2% THEN
          IF SharedInt14%(Idx%) = TmpVal3% THEN
            TmpVal11% = TmpVal11% + 1
          END IF
        END IF
      NEXT Idx%
      TmpVal14% = 1
      SelectShipDialog TmpVal2%, TmpVal3%, TmpVal14%
      IF TmpVal14% <> 999 THEN
        UpdateShipChart 2
        DrawMiniStarMap 1
        DrawShipDetailPanel 1
        EXIT SUB
      ELSE
        SharedInt21% = TmpVal%
        LoadShipRec SharedInt19%(SharedInt21%)
        LoadHullSpec CurShip.HullId
        DrawMiniStarMap 1
        IF CurShip.TorpType > 0 THEN
          LoadTorpSpec CurShip.TorpType
        END IF
        IF CurShip.BeamType > 0 THEN
          LoadBeamSpec CurShip.BeamType
        END IF
        LINE (300, 1)-(639, 300), 0, BF
        LINE (300, 1)-(639, 300), 14, B
        GOSUB SubLoc30
      END IF
    END IF
    RETURN
  END IF
END SUB
