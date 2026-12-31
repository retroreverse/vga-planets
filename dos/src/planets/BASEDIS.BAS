' =============================================================================
' BASEDIS.BAS - VGA Planets Starbase Command & Construction Screens
'
' Manages starbase component construction (hulls, engines, beams, torpedoes,
' fighters), ship repair/recycling, and build order queues.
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
DECLARE SUB ClearMainPane ()
DECLARE SUB ClearStatusPane ()
DECLARE SUB DrawMainMenuBar ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
DECLARE SUB LoadBaseRec (Arg%)
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec (Arg%)
DECLARE SUB LoadShipRec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec (Arg%)
DECLARE SUB SavePlanetRec (Arg%)
DECLARE SUB SaveShipRec (Arg%)
DECLARE SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawBarHook (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawShipBuildFrame ()
DECLARE SUB RunShipAssembly (Arg%)
DECLARE SUB ListShipsAtPoint (Arg%)
DECLARE SUB SelectShipAtBase ()
DECLARE FUNCTION IsValidChar% (TextArg$)
DECLARE SUB DrawMiniStarMap (Arg%)
DECLARE SUB DrawShipStarChart (Arg%)
DECLARE SUB UpdateShipChart (Arg%)
DECLARE SUB ShowVisualScan (Arg%)
DECLARE SUB DrawShipNavPanel ()
DECLARE SUB DrawShipDetailPanel (Arg%)
DECLARE SUB SelectBaseMission ()
DECLARE SUB BuildBaseDefense ()
DECLARE SUB UpgradeBaseTech ()
DECLARE SUB ClearBuildSubPane ()
DECLARE SUB DrawPlanetEconFrame ()
DECLARE SUB DrawPlanetEconData (Arg%)
DECLARE SUB HandlePlanetChartKey (TextArg$)
DECLARE SUB DrawHullBuildPanel (Arg%)
DECLARE SUB DrawPlanetStarChart (Arg%)
DECLARE SUB UpdatePlanetChart (Arg%)
DECLARE SUB DrawPlanetMainFrame ()
DECLARE SUB DrawPlanetDetailPanel (Arg%)
DECLARE SUB SelectPlanetDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB RecycleShipDialog ()
DECLARE SUB DrawTubeBuildFrame ()
DECLARE SUB DrawTubeBuildPanel (Arg%)
DECLARE SUB RunFullStarChart (Arg%, Arg2%)
DECLARE SUB CancelShipBuild (Arg%)
DECLARE SUB DrawBaseMainFrame ()
DECLARE SUB DrawBaseDetailPanel (Arg%)
DECLARE SUB DrawBeamBuildFrame ()
DECLARE SUB DrawBeamBuildPanel (Arg%)
DECLARE FUNCTION BaseMissionName$ (Arg%)
DECLARE SUB SelectBaseDialog (Arg%)
DECLARE SUB BuildFightersScreen ()
DECLARE SUB ShowBuildOrderSummary ()
DECLARE SUB DrawEngineBuildFrame ()
DECLARE SUB DrawEngineBuildPanel (Arg%)
DECLARE SUB DrawTorpBuildFrame ()
DECLARE SUB DrawTorpBuildPanel (Arg%)
DECLARE SUB FixRefitShipDialog ()
DECLARE SUB HandleBaseScreenKey (TextArg$)
DECLARE SUB HandleBeamBuildKey (TextArg$)
DECLARE SUB HandleEngineBuildKey (TextArg$)
DECLARE SUB HandleTorpBuildKey (TextArg$)
DECLARE SUB HandleHullBuildKey (TextArg$)
DECLARE SUB DrawHullBuildFrame ()
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, CurHull AS HullSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, CurEngine AS EngineSpecRec, TargetList() AS TargetRec
COMMON SHARED UnusedSlot8 AS STRING * 46, SharedInt2%, SharedInt3%, SharedInt4%, SharedInt5%, UnusedSlot9 AS STRING * 138, SharedInt8%(), SharedInt9%()
COMMON SHARED SharedInt10%(), UnusedSlot22%, UnusedSlot11%, SharedInt13%(), SharedInt14%(), UnusedSlot66 AS STRING * 184, CurPlayer%, SharedInt19%()
COMMON SHARED SharedInt20%(), SharedInt21%, SharedInt22%, UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%, UnusedSlot24%
COMMON SHARED SharedInt24%, SharedInt25%, SharedInt26%, UnusedSlot67 AS STRING * 46, SharedInt28%(), SharedInt29%(), SharedInt41%, UnusedSlot68 AS STRING * 46
COMMON SHARED SharedInt31%, SharedInt32%, SharedInt33%, SharedInt34%, UnusedSlot69 AS STRING * 20, SharedInt43%, UnusedSlot21%

' -----------------------------------------------------------------------------
' CancelShipBuild - Confirm and cancel current starbase ship build order
' -----------------------------------------------------------------------------
SUB CancelShipBuild (Arg%)
  SharedInt3% = 0
  SharedInt5% = 0
  IF CurBase.BuildHull = 0 THEN
    Arg% = 1
  ELSE
    LINE (310, 10)-(629, 100), 0, BF
    LINE (310, 10)-(629, 100), 14, B
    SharedInt2% = 12
    SharedInt3% = 0
    DrawVectorText "Cancel Construction of", 320, 15
    SharedInt2% = 14
    LoadHullSpec SharedInt29%(CurBase.BuildHull)
    DrawVectorText RTRIM$(CurHull.HullName), 320, 35
    SharedInt2% = 15
    DrawVectorText "(y/n):", 340, 55
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    Arg% = 0
    IF KeyIn$ = "y" OR KeyIn$ = "Y" THEN
      Arg% = 1
    ELSE
      DrawPlanetStarChart 2
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawBaseMainFrame - Draw main starbase command screen frame and portrait
' -----------------------------------------------------------------------------
SUB DrawBaseMainFrame
  ClearMainPane
  CLS
  SharedInt2% = 7
  SharedInt5% = 13
  SharedInt3% = 0
  SharedInt4% = 0
  LINE (1, 1)-(639, 479), 13, BF
  LINE (1, 1)-(639, 479), 7, B
  LINE (300, 1)-(639, 300), 0, BF
  LINE (300, 1)-(639, 300), 7, B
  LINE (300, 300)-(639, 350), 7, B
  LoadResourcePic 100, 55, 23, 1, 0, 1
  SharedInt2% = 7
  DrawVectorText "Scan:", 310, 305
  DrawVectorText "Distance:", 310, 325
  DrawVectorText "Defense:", 10, 165
  DrawVectorText "Damage:", 10, 185
  LINE (1, 225)-(300, 225), 0
  DrawVectorText "Fighters:", 10, 205
  DrawVectorText "[ Tech Levels ]", 30, 230
  DrawVectorText "Hulls: ", 10, 250
  DrawVectorText "Engines:", 10, 270
  DrawVectorText "Weapons:", 10, 290
  DrawVectorText "Torpedoes:", 10, 310
  DrawVectorText "Primary Orders:", 40, 425
  SharedInt2% = 15
  DrawVectorText "( Starbase and space dock )", 5, 30
  SharedInt3% = 2
  SharedInt2% = 0
  SharedInt4% = 2
  SharedInt5% = 11
  DrawVectorText "L", 275, 60
  DrawVectorText "H", 230, 60
  DrawVectorText "S", 230, 90
  DrawVectorText "V", 275, 90
  DrawVectorText "X", 275, 120
  DrawVectorText "D", 275, 170
  DrawVectorText "T", 275, 240
  DrawVectorText "F4", 10, 100
  DrawVectorText "F1", 60, 100
  DrawVectorText "Esc", 10, 130
  DrawVectorText "F2", 60, 130
  DrawVectorText "B", 10, 455
  LINE (40, 450)-(200, 450), 0
  DrawVectorText "P", 10, 425
  LINE (70, 420)-(200, 420), 0
  DrawVectorText "F", 10, 395
  DrawVectorText "R", 40, 395
  LINE (70, 390)-(200, 390), 0
  TmpStr$ = "< F5 = Planet >"
  DrawVectorText TmpStr$, 310, 365
  TmpStr$ = "< F6 = Econ >"
  DrawVectorText TmpStr$, 487, 365
  DrawVectorText "< F9 = Build Fighters >", 10, 335
  DrawVectorText "< F10 = Build Torpedoes >", 10, 365
END SUB

' -----------------------------------------------------------------------------
' DrawBaseDetailPanel - Render starbase tech levels, defense, fighters, and orders
' -----------------------------------------------------------------------------
SUB DrawBaseDetailPanel (Arg%)
  STATIC ModInt50%(), ModInt51%(), ModInt52%
  IF ModInt52% = 0 THEN
    ModInt52% = 1
    DIM ModInt50%(13)
    DIM ModInt51%(13)
  END IF
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 13
      ModInt50%(Idx%) = -9
    NEXT Idx%
  END IF
  SharedInt4% = 0
  SharedInt3% = 0
  SharedInt5% = 13
  TmpVal% = CurBase.BuildHull
  IF TmpVal% <> ModInt50%(1) THEN
    IF TmpVal% = 0 THEN
      LINE (40, 455)-(500, 475), 13, BF
      SharedInt2% = 7
      DrawVectorText "Build new ship", 40, 455
    ELSE
      IF ModInt50%(1) < 1 THEN
        LINE (40, 455)-(520, 475), 13, BF
        SharedInt2% = 10
        DrawVectorText "Now building:", 40, 455
      ELSE
        LINE (200, 455)-(520, 475), 13, BF
      END IF
      CurBase.BuildHull = TmpVal%
      LoadHullSpec SharedInt29%(TmpVal%)
      TmpStr$ = RTRIM$(CurHull.HullName)
      SharedInt2% = 14
      DrawVectorText TmpStr$, 205, 455
      SharedInt2% = 7
    END IF
    ModInt50%(1) = TmpVal%
  END IF
  IF ModInt50%(2) <> SharedInt22% THEN
    SharedInt5% = 13
    SharedInt3% = 0
    DrawBarHook ModInt51%(2), 15, 5
    SharedInt2% = 14
    TmpStr2$ = GetPlanetName$(SharedInt22%)
    DrawVectorText TmpStr2$, 15, 5
    ModInt51%(2) = IsValidChar%(TmpStr2$)
    ModInt50%(2) = SharedInt22%
  END IF
  IF ModInt50%(3) <> CurBase.Defense THEN
    DrawBarHook ModInt51%(3), 100, 165
    TmpStr2$ = LTRIM$(STR$(CurBase.Defense))
    ModInt51%(3) = IsValidChar%(TmpStr2$)
    SharedInt2% = 10
    DrawVectorText TmpStr2$, 100, 165
    ModInt50%(3) = CurBase.Defense
  END IF
  IF ModInt50%(4) <> CurBase.Damage THEN
    DrawBarHook ModInt51%(4), 100, 185
    TmpStr2$ = LTRIM$(STR$(CurBase.Damage))
    ModInt51%(4) = IsValidChar%(TmpStr2$)
    SharedInt2% = 10
    IF CurBase.Damage > 10 THEN
      SharedInt2% = 12
    END IF
    DrawVectorText TmpStr2$, 100, 185
    ModInt50%(4) = CurBase.Damage
  END IF
  SharedInt2% = 10
  IF ModInt50%(5) <> CurBase.EngineTech THEN
    DrawBarHook ModInt51%(5), 150, 270
    TmpStr2$ = "LEVEL" + STR$(CurBase.EngineTech)
    ModInt51%(5) = IsValidChar%(TmpStr2$)
    DrawVectorText TmpStr2$, 150, 270
    ModInt50%(5) = CurBase.EngineTech
  END IF
  IF ModInt50%(6) <> CurBase.TorpTech THEN
    DrawBarHook ModInt51%(6), 150, 310
    TmpStr2$ = "LEVEL" + STR$(CurBase.TorpTech)
    ModInt51%(6) = IsValidChar%(TmpStr2$)
    DrawVectorText TmpStr2$, 150, 310
    ModInt50%(6) = CurBase.TorpTech
  END IF
  IF ModInt50%(7) <> CurBase.BeamTech THEN
    DrawBarHook ModInt51%(7), 150, 290
    TmpStr2$ = "LEVEL" + STR$(CurBase.BeamTech)
    ModInt51%(7) = IsValidChar%(TmpStr2$)
    DrawVectorText TmpStr2$, 150, 290
    ModInt50%(7) = CurBase.BeamTech
  END IF
  IF ModInt50%(8) <> CurBase.HullTech THEN
    DrawBarHook ModInt51%(8), 150, 250
    TmpStr2$ = "LEVEL" + STR$(CurBase.HullTech)
    ModInt51%(8) = IsValidChar%(TmpStr2$)
    DrawVectorText TmpStr2$, 150, 250
    ModInt50%(8) = CurBase.HullTech
  END IF
  IF ModInt50%(9) <> CurBase.Fighters THEN
    DrawBarHook ModInt51%(9), 100, 205
    TmpStr2$ = LTRIM$(STR$(CurBase.Fighters))
    ModInt51%(9) = IsValidChar%(TmpStr2$)
    DrawVectorText TmpStr2$, 100, 205
    ModInt50%(9) = CurBase.Fighters
  END IF
  IF ModInt50%(10) <> CurBase.BaseMission THEN
    DrawBarHook ModInt51%(10), 205, 425
    TmpStr2$ = BaseMissionName$(CurBase.BaseMission)
    ModInt51%(10) = IsValidChar%(TmpStr2$)
    SharedInt2% = 10
    DrawVectorText TmpStr2$, 205, 425
    ModInt50%(10) = CurBase.BaseMission
  END IF
  IF ModInt50%(11) <> CurBase.RecycleShipId THEN
    Idx% = CurBase.RecycleShipId
    IF Idx% > 0 THEN
      IF SharedInt19%(Idx%) > 0 THEN
        SharedInt21% = Idx%
        LoadShipRec SharedInt19%(Idx%)
        TmpStr2$ = LTRIM$(RTRIM$(CurShip.ShipName))
        DrawBarHook ModInt51%(11), 205, 395
        ModInt51%(11) = IsValidChar%(TmpStr2$)
        SharedInt2% = 14
        DrawVectorText TmpStr2$, 205, 395
        ModInt50%(11) = Idx%
      END IF
    ELSE
      DrawBarHook ModInt51%(11), 205, 395
      ModInt50%(11) = Idx%
    END IF
  END IF
  IF ModInt50%(12) <> CurBase.RecycleAction THEN
    SharedInt2% = 7
    ModInt50%(12) = CurBase.RecycleAction
    IF CurBase.RecycleAction = 1 THEN
      DrawBarHook ModInt51%(12), 70, 395
      TmpStr2$ = "Fix Ship:"
      DrawVectorText TmpStr2$, 70, 395
      ModInt51%(12) = IsValidChar%(TmpStr2$)
    ELSE
      DrawBarHook ModInt51%(12), 70, 395
      TmpStr2$ = "Recycle :"
      DrawVectorText TmpStr2$, 70, 395
      ModInt51%(12) = IsValidChar%(TmpStr2$)
    END IF
  END IF
  IF ModInt50%(13) <> CurPlanet.PlanetId THEN
    TmpStr2$ = "ID#" + STR$(CurPlanet.PlanetId)
    DrawBarHook ModInt51%(13), 5, 50
    ModInt51%(13) = IsValidChar%(TmpStr2$)
    SharedInt2% = 14
    DrawVectorText TmpStr2$, 5, 50
    ModInt50%(13) = CurPlanet.PlanetId
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
    UpdatePlanetChart 0
    DrawPlanetStarChart 2
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawBeamBuildFrame - Draw starship beam weapon construction screen layout
' -----------------------------------------------------------------------------
SUB DrawBeamBuildFrame
  CLS
  ClearMainPane
  SharedInt31% = 10
  LINE (1, 1)-(639, 36), 13, BF
  LINE (1, 1)-(639, 36), 7, B
  LINE (1, 1)-(639, 479), 7, B
  LINE (1, 1)-(250, 410), 7, B
  LINE (1, 410)-(639, 479), 13, BF
  LINE (1, 410)-(639, 479), 7, B
  SharedInt4% = 0
  SharedInt2% = 7
  SharedInt3% = 0
  DrawVectorText "TECH LEVELS 1 to" + STR$(CurBase.BeamTech), 10, 12
  SharedInt2% = 14
  DrawVectorText "STARSHIP BEAM WEAPON CONSTRUCTION", 260, 12
  LINE (2, 221)-(249, 221), 7
  LINE (250, 315)-(639, 315), 7
  SharedInt2% = 8
  DrawVectorText "   [ This Weapon ]      [ Planet ]", 260, 319
  SharedInt2% = 7
  DrawVectorText "COST:", 260, 335
  DrawVectorText "TRITANIUM:", 260, 351
  DrawVectorText "DURANIUM:", 260, 367
  DrawVectorText "MOLYBDENUM:", 260, 383
  SharedInt2% = 9
  DrawVectorText "YOU NOW HAVE :", 10, 235
  DrawVectorText "OF THESE WEAPONS", 10, 251
  SharedInt4% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  SharedInt3% = 2
  DrawVectorText "~", 10, 455
  DrawVectorText "|", 10, 420
  DrawVectorText "ESC", 260, 420
  DrawVectorText " + ", 260, 455
  DrawVectorText "H", 450, 420
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 0
  DrawVectorText "Build one of these weapons", 320, 455
  DrawVectorText "Quit", 320, 420
  DrawVectorText "Help", 490, 420
  LINE (500, 316)-(500, 409), 8
  COLOR 7
  LOCATE 20, 6
  PRINT "Tech Level:";
  LOCATE 19, 6
  PRINT "Mass:";
  LINE (399, 49)-(601, 251), 7, B
  LINE (398, 48)-(602, 252), 7, B
  SharedInt2% = 7
  DrawVectorText "Weapon Power", 260, 80
  DrawVectorText "Range", 460, 260
  SharedInt2% = 9
  DrawVectorText "----KILL----", 260, 100
  DrawVectorText "( anti-life )", 260, 120
  SharedInt2% = 12
  DrawVectorText "---DESTROY--", 260, 160
  DrawVectorText "( anti-ship )", 260, 180
END SUB

' -----------------------------------------------------------------------------
' DrawBeamBuildPanel - Render beam weapon icon, specs, stock, and planet costs
' -----------------------------------------------------------------------------
SUB DrawBeamBuildPanel (Arg%)
  STATIC ModInt53%(), ModInt54%, ModInt55%, ModLong10&, ModInt56%
  DIM Idx!
  IF ModInt55% = 0 THEN
    ModInt55% = 1
    DIM ModInt53%(10)
  END IF
  IF Arg% = 0 THEN
    FOR Idx2% = 1 TO 10
      ModInt53%(Idx2%) = 2
    NEXT Idx2%
    ModLong10& = 0&
  END IF
  IF CurPlanet.Credits <> ModLong10& THEN
    GOSUB SubLoc
    ModLong10& = CurPlanet.Credits
  END IF
  GOSUB SubLoc2
  IF TmpVal% <> ModInt54% THEN
    Arg% = 0
    FOR Idx2% = 1 TO 10
      ModInt53%(Idx2%) = 2
    NEXT Idx2%
    LINE (2, 37)-(249, 220), 0, BF
    ModInt54% = TmpVal%
  END IF
  IF TmpVal% < 1 THEN
    LINE (2, 37)-(249, 220), 0, BF
    ClearStatusPane
    GOSUB SubLoc3
    EXIT SUB
  END IF
  IF SharedInt31% > TmpVal% THEN
    SharedInt31% = TmpVal%
  END IF
  IF SharedInt31% < 1 THEN
    SharedInt31% = 1
  END IF
  GOSUB SubLoc4
  IF SharedInt32% > 0 THEN
    LoadBeamSpec SharedInt32%
  END IF
  IF Arg% = 0 OR ModInt56% <> SharedInt32% THEN
    ModInt56% = SharedInt32%
    LOCATE 20, 18
    TmpStr$ = LTRIM$(STR$(CurBeam.TechLevel)) + " "
    COLOR 10
    PRINT TmpStr$;
    LINE (400, 50)-(600, 250), 0, BF
    TmpVal2% = 400
    TmpVal3% = 250
    TmpVal4% = 250
    FOR Idx! = 0! TO 1.56 STEP .1
      TmpVal5% = Idx! * 126 + 401
      TmpVal6% = 249 - COS(Idx!) * CurBeam.DamagePower * 3.5
      PSET (TmpVal5%, TmpVal6%), 12
      IF Idx! > 0! THEN
        LINE (TmpVal2%, TmpVal3%)-(TmpVal5%, TmpVal6%), 12
      END IF
      TmpVal3% = TmpVal6%
      TmpVal6% = 249 - COS(Idx!) * CurBeam.KillPower * 3.5
      PSET (TmpVal5%, TmpVal6%), 10
      IF Idx! > 0! THEN
        LINE (TmpVal2%, TmpVal4%)-(TmpVal5%, TmpVal6%), 9
      END IF
      TmpVal2% = TmpVal5%
      TmpVal4% = TmpVal6%
    NEXT Idx!
    LINE (30, 316)-(249, 409), 0, BF
    TmpVal5% = 70
    TmpVal6% = 350
    FOR Idx2% = 1 TO 10
      IF SharedInt32% >= Idx2% THEN
        SELECT CASE Idx2%
        CASE 1
          PSET (TmpVal5%, TmpVal6%), 0
          DRAW "c7nr20d20r20u20d10c12r70c9nu5nd5c12r10"
        CASE 2
          PSET (TmpVal5%, TmpVal6%), 0
          DRAW "c12br20bd9r30d2l30"
        CASE 3
          PSET (TmpVal5%, TmpVal6% - 10), 0
          DRAW "c7d40r80u40l80d40u15c12r125u10l125bu15br80c14e20f25d30g25h20c7u40"
        CASE 4
          CIRCLE (TmpVal5% + 30, TmpVal6% + 10), 20!, 12
          PSET (TmpVal5% + 5, TmpVal6% - 5), 0
          DRAW "c15r60d30l60u30r60c10e20d70h20"
        CASE 5
          PSET (TmpVal5% + 7, TmpVal6% + 2), 0
          DRAW "c12r30d16l30u16r30u2f10g10u8br8r10d1l10u2r10"
        CASE 6
          CIRCLE (TmpVal5% - 10, TmpVal6% + 10), 12!, 12
          PSET (TmpVal5% - 10, TmpVal6% + 10), 0
          DRAW "br10c15r120c11ne10nf10d3l125bu6r125"
        CASE 7
          PSET (TmpVal5%, TmpVal6% - 10), 0
          DRAW "c13bd4r125bd32l125"
        CASE 8
          PSET (TmpVal5% + 8, TmpVal6% - 2), 0
          DRAW "c8r70nf12d24ne12l70u24r13bd1c14r40d22l40u22"
        CASE 9
          CIRCLE (TmpVal5% - 10, TmpVal6% + 10), 15!, 9
          PSET (TmpVal5% - 10, TmpVal6% + 10), 0
          DRAW "br10bu6c9r90bd12l90"
        CASE 10
          PSET (TmpVal5% + 8, TmpVal6% - 2)
          DRAW "br30c10u10r10d44l10u44"
        END SELECT
      END IF
    NEXT Idx2%
    COLOR 10
    LOCATE 22, 41
    PRINT SPACE$(20);
    LOCATE 22, 41
    PRINT CurBeam.CostCredits; " MegaCredits";
    LOCATE 23, 51
    PRINT SPACE$(10);
    LOCATE 23, 51
    PRINT CurBeam.CostTrit; " kts";
    LOCATE 24, 51
    PRINT SPACE$(10);
    LOCATE 24, 51
    PRINT CurBeam.CostDur; " kts";
    LOCATE 25, 51
    PRINT SPACE$(10);
    LOCATE 25, 51
    PRINT CurBeam.CostMoly; " kts";
    LOCATE 18, 6
    COLOR 10
    PRINT CurBeam.BeamName;
    LOCATE 19, 17
    PRINT CurBeam.Mass; " Kilotons ";
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc2:
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    LoadBeamSpec Idx2%
    GOSUB SubLoc5
    IF TmpVal7% = 1 THEN
      TmpVal% = TmpVal% + 1
      SharedInt32% = Idx2%
    END IF
  NEXT Idx2%
  RETURN
SubLoc4:
  TmpVal8% = 4
  COLOR 8
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    IF ModInt53%(Idx2%) > 0 THEN
      LoadBeamSpec Idx2%
      GOSUB SubLoc5
      IF TmpVal7% = 1 THEN
        LOCATE TmpVal8%, 2
        TmpVal% = TmpVal% + 1
        IF SharedInt31% = TmpVal% THEN
          COLOR 10
          SharedInt32% = Idx2%
          PRINT SPACE$(29);
          LOCATE TmpVal8%, 2
          PRINT CurBeam.BeamName;
          ModInt53%(Idx2%) = 2
        ELSE
          IF ModInt53%(Idx2%) = 2 THEN
            COLOR 8
            PRINT SPACE$(29);
            LOCATE TmpVal8%, 2
            PRINT CurBeam.BeamName;
            ModInt53%(Idx2%) = 1
          END IF
        END IF
        TmpVal8% = TmpVal8% + 1
      ELSE
        ModInt53%(Idx2%) = 0
      END IF
    END IF
  NEXT Idx2%
  LINE (200, 235)-(249, 255), 0, BF
  TmpStr$ = LTRIM$(STR$(CurBase.BeamStock(SharedInt32%)))
  SharedInt2% = 15
  DrawVectorText TmpStr$, 201, 235
  RETURN
SubLoc5:
  TmpVal7% = 0
  IF CurBeam.TechLevel <= CurBase.BeamTech THEN
    IF CurBeam.CostTrit <= CurPlanet.SurfTrit THEN
      IF CurBeam.CostDur <= CurPlanet.SurfDur THEN
        IF CurBeam.CostMoly <= CurPlanet.SurfMoly THEN
          IF CurBeam.CostCredits <= CurPlanet.Credits THEN
            TmpVal7% = 1
          ELSE
            TmpVal9% = 1
          END IF
        ELSE
          TmpVal10% = 1
        END IF
      ELSE
        TmpVal11% = 1
      END IF
    ELSE
      TmpVal12% = 1
    END IF
  END IF
  RETURN
SubLoc3:
  COLOR 12
  LOCATE 4, 2
  PRINT "You are unable to build";
  LOCATE 5, 2
  PRINT "any more beam weapons engines.";
  LOCATE 6, 2
  PRINT "You have a shortage of ";
  TmpVal8% = 7
  LOCATE TmpVal8%, 4
  IF TmpVal12% = 1 THEN
    PRINT "Tritanium";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal11% = 1 THEN
    PRINT "Duranium";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal10% = 1 THEN
    PRINT "Molybdenum";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal9% = 1 THEN
    PRINT "Credits"
  END IF
  RETURN
SubLoc:
  IF Arg% = 1 AND ModLong10& = CurPlanet.Credits THEN
    ModLong10& = CurPlanet.Credits
    RETURN
  END IF
  COLOR 10
  LOCATE 22, 64
  PRINT SPACE$(15);
  LOCATE 22, 64
  PRINT CurPlanet.Credits; " MC";
  LOCATE 23, 64
  PRINT SPACE$(15);
  LOCATE 23, 64
  PRINT CurPlanet.SurfTrit; " kts";
  LOCATE 24, 64
  PRINT SPACE$(15);
  LOCATE 24, 64
  PRINT CurPlanet.SurfDur; " kts";
  LOCATE 25, 64
  PRINT SPACE$(15);
  LOCATE 25, 64
  PRINT CurPlanet.SurfMoly; " kts";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' BaseMissionName$ - Return display name for starbase primary mission ID
' -----------------------------------------------------------------------------
FUNCTION BaseMissionName$ (Arg%)
  SELECT CASE Arg%
  CASE 1
    TmpStr$ = "Refuel"
  CASE 2
    TmpStr$ = "Max Defense!"
  CASE 3
    TmpStr$ = "Load Torps Onto Ships"
  CASE 4
    TmpStr$ = "Unload All Freighters"
  CASE 5
    TmpStr$ = "Repair Base"
  CASE 6
    TmpStr$ = "Force a surrender"
  END SELECT
  BaseMissionName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' SelectBaseDialog - Scrollable list dialog to pick one of the player's bases
' -----------------------------------------------------------------------------
SUB SelectBaseDialog (Arg%)
  SharedInt4% = 0
  SharedInt3% = 0
  LINE (310, 26)-(629, 300), 0, BF
  LINE (310, 26)-(629, 300), 14, B
  SharedInt2% = 14
  DrawVectorText "Choose starbase", 340, 31
  SharedInt2% = 7
  DrawVectorText "up and down arrows", 320, 51
  DrawVectorText "scroll through your starbases", 320, 71
  DrawVectorText "<enter> to select", 320, 91
  TmpVal% = 0
  TmpVal2% = SharedInt22% + 1
  TmpVal3% = 0
  DO WHILE TmpVal% < 500 AND TmpVal3% = 0
    IF TmpVal2% > 500 THEN
      TmpVal2% = 1
    END IF
    TmpVal% = TmpVal% + 1
    IF SharedInt28%(TmpVal2%) > 0 AND SharedInt20%(TmpVal2%) > 0 AND SharedInt10%(TmpVal2%) = CurPlayer% THEN
      TmpVal3% = TmpVal2%
    END IF
    TmpVal2% = TmpVal2% + 1
  LOOP
  SharedInt22% = TmpVal3%
  IF SharedInt22% <> 0 THEN
    COLOR 15
    LOCATE 9, 45
    PRINT "ID number : "; SharedInt22%; "   ";
    LOCATE 10, 45
    PRINT STRING$(30, 32);
    LOCATE 10, 45
    PRINT GetPlanetName$(SharedInt22%);
    LOCATE 11, 45
    PRINT "Starbase"
    KeyIn$ = ""
    DO WHILE CHR$(13) <> KeyIn$
      KeyIn$ = INKEY$
      IF CHR$(27) = KeyIn$ THEN
        Arg% = 999
        EXIT SUB
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        TmpVal% = 0
        TmpVal2% = SharedInt22%
        TmpVal3% = 0
        DO WHILE TmpVal% < 500 AND TmpVal3% = 0
          TmpVal% = TmpVal% + 1
          TmpVal2% = TmpVal2% - 1
          IF TmpVal2% < 1 THEN
            TmpVal2% = 500
          END IF
          IF SharedInt28%(TmpVal2%) > 0 THEN
            TmpVal3% = 1
            SharedInt22% = TmpVal2%
            LOCATE 9, 45
            PRINT "ID number : "; SharedInt22%; "   ";
            LOCATE 10, 45
            PRINT STRING$(30, 32);
            LOCATE 10, 45
            PRINT GetPlanetName$(SharedInt22%);
            LOCATE 11, 45
          END IF
        LOOP
      END IF
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        TmpVal% = 0
        TmpVal2% = SharedInt22%
        TmpVal3% = 0
        DO WHILE TmpVal% < 500 AND TmpVal3% = 0
          TmpVal% = TmpVal% + 1
          TmpVal2% = TmpVal2% + 1
          IF TmpVal2% > 500 THEN
            TmpVal2% = 1
          END IF
          IF SharedInt28%(TmpVal2%) > 0 THEN
            TmpVal3% = 1
            SharedInt22% = TmpVal2%
            LOCATE 9, 45
            PRINT "ID number : "; SharedInt22%; "   ";
            LOCATE 10, 47
            PRINT STRING$(30, 32);
            LOCATE 10, 45
            PRINT GetPlanetName$(SharedInt22%);
          END IF
        LOOP
      END IF
    LOOP
    LoadPlanetRec SharedInt20%(SharedInt22%)
    LoadBaseRec SharedInt28%(SharedInt22%)
    DrawMiniStarMap 2
  END IF
END SUB

' -----------------------------------------------------------------------------
' BuildFightersScreen - Interactive screen to construct starbase fighters
' -----------------------------------------------------------------------------
SUB BuildFightersScreen
  GOSUB SubLoc6
  DO
    GOSUB SubLoc7
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF KeyIn$ = "+" THEN
      GOSUB SubLoc8
    END IF
    IF CHR$(27) = KeyIn$ THEN EXIT SUB
    IF KeyIn$ = "h" OR KeyIn$ = "H" THEN
      ShowHelpScreen 26, 26
      GOSUB SubLoc6
      ClearStatusPane
    END IF
  LOOP
SubLoc8:
  COLOR 12
  IF CurBase.Fighters < 60 THEN
    IF CurPlanet.Credits >= 100& THEN
      IF CurPlanet.SurfTrit >= 3& THEN
        IF CurPlanet.SurfMoly >= 2& THEN
          CurBase.Fighters = CurBase.Fighters + 1
          CurPlanet.Credits = CurPlanet.Credits - 100&
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - 3&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - 2&
        ELSE
          LOCATE 20, 10
          PRINT "Not enough Molybdenum";
        END IF
      ELSE
        LOCATE 21, 10
        PRINT "Not enough Tritanium";
      END IF
    ELSE
      LOCATE 22, 10
      PRINT "Not enough Credits";
    END IF
  ELSE
    LOCATE 23, 10
    PRINT "The starbase has room for only 60 fighters";
  END IF
  RETURN
SubLoc7:
  COLOR 10
  LOCATE 16, 22
  PRINT SPACE$(8);
  LOCATE 16, 22
  PRINT CurPlanet.Credits;
  LOCATE 17, 22
  PRINT SPACE$(8);
  LOCATE 17, 22
  PRINT CurPlanet.SurfTrit;
  LOCATE 18, 22
  PRINT SPACE$(8);
  LOCATE 18, 22
  PRINT CurPlanet.SurfDur;
  LOCATE 19, 22
  PRINT SPACE$(8);
  LOCATE 19, 22
  PRINT CurPlanet.SurfMoly;
  COLOR 15
  LOCATE 4, 29
  PRINT SPACE$(4);
  LOCATE 4, 29
  PRINT CurBase.Fighters;
  RETURN
SubLoc6:
  CLS
  LINE (1, 1)-(639, 479), 10, B
  LINE (2, 440)-(638, 478), 13, BF
  LINE (2, 440)-(638, 478), 11, B
  SELECT CASE CurPlayer%
  CASE 1
    LoadResourcePic 360, 50, 34, 0, 1, 1
  CASE 2
    LoadResourcePic 360, 50, 81, 0, 1, 1
  CASE 3, 4
    LoadResourcePic 360, 50, 82, 0, 1, 1
  CASE 5
    LoadResourcePic 360, 50, 80, 0, 1, 1
  CASE 6
    LoadResourcePic 360, 50, 92, 0, 1, 1
  CASE 7
    LoadResourcePic 360, 50, 96, 0, 1, 1
  CASE 8
    LoadResourcePic 360, 50, 111, 0, 1, 1
  CASE 9
    LoadResourcePic 360, 50, 125, 0, 1, 1
  CASE 10
    LoadResourcePic 360, 50, 130, 0, 1, 1
  CASE 11
    LoadResourcePic 360, 50, 145, 0, 1, 1
  END SELECT
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 14
  TmpStr$ = GetRaceName$(CurPlayer%, 3) + " Fighter Construction"
  DrawVectorText TmpStr$, 180, 10
  SharedInt2% = 7
  DrawVectorText "Build a fighter", 80, 450
  DrawVectorText "Help", 330, 450
  SharedInt2% = 12
  DrawVectorText "exit", 470, 450
  SharedInt5% = 8
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt2% = 0
  DrawVectorText " + ", 30, 450
  DrawVectorText "Esc", 430, 450
  DrawVectorText "H", 300, 450
  LOCATE 10, 10
  COLOR 7
  PRINT "Cost:";
  LOCATE 9, 15
  PRINT "Fighter";
  LOCATE 11, 10
  PRINT "Tritanium:";
  LOCATE 12, 10
  PRINT "Duranium:";
  LOCATE 13, 10
  PRINT "Molybdenum:";
  COLOR 10
  LOCATE 10, 22
  PRINT "100 Megacredits";
  LOCATE 11, 22
  PRINT " 3 Kilotons";
  LOCATE 12, 22
  PRINT " 0 Kilotons";
  LOCATE 13, 22
  PRINT " 2 Kilotons";
  LOCATE 15, 15
  COLOR 7
  PRINT "Planet";
  LOCATE 16, 10
  COLOR 7
  PRINT "Funds:";
  LOCATE 17, 10
  PRINT "Tritanium:";
  LOCATE 18, 10
  PRINT "Duranium:";
  LOCATE 19, 10
  PRINT "Molybdenum:";
  COLOR 9
  LOCATE 4, 10
  PRINT "This starbase has: ";
  LOCATE 5, 10
  PRINT "fighters in storage";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ShowBuildOrderSummary - Display summary of currently queued ship construction order
' -----------------------------------------------------------------------------
SUB ShowBuildOrderSummary
  CLS
  TmpVal% = 20
  TmpVal2% = 5
  COLOR 14
  LOCATE TmpVal2%, TmpVal%
  PRINT "     [ Starship construction order ]";
  COLOR 10
  TmpVal2% = TmpVal2% + 2
  IF CurBase.BuildHull > 0 THEN
    LoadHullSpec SharedInt29%(CurBase.BuildHull)
    LOCATE TmpVal2%, TmpVal%
    PRINT "HULL TYPE: "; CurHull.HullName;
    TmpVal2% = TmpVal2% + 1
  END IF
  TmpVal3% = CurBase.BuildEngine
  IF TmpVal3% > 0 THEN
    TmpVal4% = CurHull.MaxEngines
    TmpVal5% = CurBase.EngineStock(TmpVal3%)
    LoadEngineSpec TmpVal3%
    LOCATE TmpVal2%, TmpVal%
    PRINT "ENGINE TYPE: "; CurEngine.EngineName; "   X  "; TmpVal4%;
    TmpVal2% = TmpVal2% + 1
  END IF
  TmpVal3% = CurBase.BuildBeamType
  IF TmpVal3% > 0 AND CurBase.BuildBeamCount > 0 THEN
    LoadBeamSpec TmpVal3%
    LOCATE TmpVal2%, TmpVal%
    PRINT "WEAPON TYPE: "; CurBeam.BeamName; "   X  "; CurBase.BuildBeamCount;
    TmpVal2% = TmpVal2% + 1
  END IF
  TmpVal3% = CurBase.BuildTorpType
  IF TmpVal3% > 0 AND CurBase.BuildTorpCount > 0 THEN
    LoadTorpSpec TmpVal3%
    LOCATE TmpVal2%, TmpVal%
    PRINT "TORPEDO TYPE: "; CurTorp.TorpName; "  X  "; CurBase.BuildTorpCount;
    TmpVal2% = TmpVal2% + 1
  END IF
  IF CurBase.BuildUnused > 0 THEN
    LOCATE TmpVal2%, TmpVal%
    PRINT "FIGHTER BAYS : "; CurBase.BuildUnused;
    TmpVal2% = TmpVal2% + 1
  END IF
  TmpVal2% = TmpVal2% + 1
  COLOR 7
  LOCATE TmpVal2%, TmpVal%
  PRINT "Ship will be completed next turn";
  TmpVal2% = TmpVal2% + 1
  LOCATE TmpVal2%, TmpVal%
  PRINT "(one month)";
  TmpVal6% = SharedInt34%
  TmpVal7% = 2
  IF TmpVal6% > TmpVal7% + 5 THEN
    SCREEN 0
    DO
    LOOP
  END IF
  IF TmpVal4% > TmpVal5% OR TmpVal4% < CurHull.MaxEngines THEN
    CLS
    TmpVal2% = 5
    LOCATE TmpVal2%, TmpVal%
    COLOR 12
    PRINT "    [ Your plan has been rejected! ]";
    TmpVal2% = TmpVal2% + 2
    LOCATE TmpVal2%, TmpVal%
    PRINT "HULL TYPE: "; CurHull.HullName;
    TmpVal2% = TmpVal2% + 1
    LOCATE TmpVal2%, TmpVal%
    IF CurHull.MaxEngines > 1 THEN
      PRINT "REQUIRES: "; CurHull.MaxEngines; "  Engines";
    END IF
    IF CurHull.MaxEngines = 1 THEN
      PRINT "REQUIRES: 1 Engine";
    END IF
    TmpVal2% = TmpVal2% + 2
    LOCATE TmpVal2%, TmpVal%
    IF TmpVal4% > 0 THEN
      PRINT "Your plan called for: "; TmpVal4%; " "; RTRIM$(CurEngine.EngineName); " engines";
    END IF
    IF TmpVal4% = 0 THEN
      PRINT "Your plan had no engines!";
    END IF
    TmpVal2% = TmpVal2% + 1
    LOCATE TmpVal2%, TmpVal%
    IF TmpVal4% > TmpVal5% THEN
      PRINT "You only have "; TmpVal5%; " of these engines.";
    END IF
    ClearBuildSubPane
  END IF
  DO WHILE INKEY$ = ""
  LOOP
  SharedInt41% = 1
  SharedInt24% = 5
  DrawBaseMainFrame
  DrawBaseDetailPanel 0
END SUB

' -----------------------------------------------------------------------------
' DrawEngineBuildFrame - Draw starship engine construction screen layout
' -----------------------------------------------------------------------------
SUB DrawEngineBuildFrame
  CLS
  ClearMainPane
  SharedInt31% = 9
  LINE (1, 1)-(639, 36), 13, BF
  LINE (1, 1)-(639, 36), 7, B
  LINE (1, 1)-(639, 479), 7, B
  LINE (1, 1)-(250, 410), 7, B
  LINE (1, 410)-(639, 479), 13, BF
  LINE (1, 410)-(639, 479), 7, B
  SharedInt4% = 0
  SharedInt2% = 7
  SharedInt3% = 0
  TmpStr$ = "TECH LEVELS 1 to" + STR$(CurBase.EngineTech)
  DrawVectorText TmpStr$, 10, 12
  SharedInt2% = 14
  DrawVectorText "STARSHIP ENGINE CONSTRUCTION", 260, 12
  SharedInt2% = 7
  DrawVectorText "Fuel used", 300, 100
  DrawVectorText "   per   ", 300, 120
  DrawVectorText "lightyear", 300, 140
  DrawVectorText "traveled", 300, 160
  LINE (399, 49)-(601, 251), 7, B
  FOR Idx% = 1 TO 9
    TmpStr$ = LTRIM$(STR$(Idx%))
    TmpVal% = 20 * Idx% + 396
    DrawVectorText TmpStr$, TmpVal%, 260
  NEXT Idx%
  DrawVectorText "Warpfactor", 440, 280
  LINE (2, 221)-(249, 221), 7
  LINE (250, 315)-(639, 315), 7
  SharedInt2% = 8
  DrawVectorText "   [ This Engine ]      [ Planet ]", 260, 319
  SharedInt2% = 7
  DrawVectorText "COST:", 260, 335
  DrawVectorText "TRITANIUM:", 260, 351
  DrawVectorText "DURANIUM:", 260, 367
  DrawVectorText "MOLYBDENUM:", 260, 383
  SharedInt2% = 9
  DrawVectorText "YOU NOW HAVE :", 10, 235
  DrawVectorText "OF THESE ENGINES", 10, 251
  SharedInt4% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  SharedInt3% = 2
  DrawVectorText "~", 10, 455
  DrawVectorText "|", 10, 420
  DrawVectorText "ESC", 260, 420
  DrawVectorText " + ", 260, 455
  DrawVectorText "H", 450, 420
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 0
  DrawVectorText "Build one of these engines", 320, 455
  DrawVectorText "Quit", 320, 420
  LINE (500, 316)-(500, 409), 8
  COLOR 7
  LOCATE 20, 6
  PRINT "Tech Level:";
  DrawVectorText "Help", 490, 420
END SUB

' -----------------------------------------------------------------------------
' DrawEngineBuildPanel - Render engine icon, fuel curve, stock, and planet costs
' -----------------------------------------------------------------------------
SUB DrawEngineBuildPanel (Arg%)
  STATIC ModInt57%(), ModInt58%, ModInt59%, ModLong11&, ModInt60%
  DIM Idx&, RecPos&
  IF ModInt59% = 0 THEN
    ModInt59% = 1
    DIM ModInt57%(9)
  END IF
  IF Arg% = 0 THEN
    FOR Idx2% = 1 TO 9
      ModInt57%(Idx2%) = 2
    NEXT Idx2%
    ModLong11& = 0&
  END IF
  IF CurPlanet.Credits <> ModLong11& THEN
    GOSUB SubLoc9
    ModLong11& = CurPlanet.Credits
  END IF
  GOSUB SubLoc10
  IF TmpVal% <> ModInt58% THEN
    Arg% = 0
    FOR Idx2% = 1 TO 9
      ModInt57%(Idx2%) = 2
    NEXT Idx2%
    LINE (2, 37)-(249, 220), 0, BF
    ModInt58% = TmpVal%
  END IF
  IF TmpVal% < 1 THEN
    LINE (2, 37)-(249, 220), 0, BF
    ClearStatusPane
    GOSUB SubLoc11
    EXIT SUB
  END IF
  IF SharedInt31% > TmpVal% THEN
    SharedInt31% = TmpVal%
  END IF
  IF SharedInt31% < 1 THEN
    SharedInt31% = 1
  END IF
  GOSUB SubLoc12
  LoadEngineSpec SharedInt32%
  IF Arg% = 0 OR ModInt60% <> SharedInt32% THEN
    ModInt60% = SharedInt32%
    LINE (50, 335)-(200, 395), 0, BF
    TmpStr$ = ""
    FOR Idx2% = 1 TO 10
      PSET (52, 346), 0
      IF CurEngine.TechLevel >= Idx2% THEN
        SELECT CASE Idx2%
        CASE 1
          TmpStr$ = TmpStr$ + "c10r100d35l100u35c14f15d5g15br60c10d10r20u55l20d55"
        CASE 2
          TmpStr$ = TmpStr$ + "c12bu25l45u5r45"
        CASE 3
          TmpStr$ = TmpStr$ + "c10u25l10d55r10"
        CASE 4
          TmpStr$ = TmpStr$ + "r50u55l50"
        CASE 5
          TmpStr$ = TmpStr$ + "r20d27c9ne27nf28ng28nh27"
        CASE 6
          TmpStr$ = TmpStr$ + "c12r25d1l90u1r65"
        CASE 7
          TmpStr$ = TmpStr$ + "bu7c10l70d15r70"
        CASE 8
          TmpStr$ = TmpStr$ + "d15c9r10u45l30d45r30"
        CASE 10
          TmpStr$ = TmpStr$ + "c12r3u45l5d45l3"
        END SELECT
      END IF
    NEXT Idx2%
    DRAW TmpStr$
    LOCATE 20, 18
    TmpStr$ = LTRIM$(STR$(CurEngine.TechLevel)) + " "
    COLOR 10
    PRINT TmpStr$;
    LOCATE 19, 6
    PRINT CurEngine.EngineName;
    LINE (400, 50)-(600, 250), 0, BF
    TmpVal2% = 400
    TmpVal3% = 250
    FOR Idx& = 1 TO 9&
      RecPos& = CurEngine.FuelFactor(Idx&) / (Idx& ^ 2# * 100) * 20
      TmpVal4% = Idx& * 20& + 400&
      TmpVal5% = 250& - RecPos&
      LINE (TmpVal2%, TmpVal3%)-(TmpVal4%, TmpVal5%), 12
      LINE (TmpVal2% + 1, TmpVal3%)-(TmpVal4% + 1, TmpVal5%), 12
      TmpVal2% = TmpVal4%
      TmpVal3% = TmpVal5%
    NEXT Idx&
    LINE (TmpVal4%, TmpVal5%)-(600, 50), 12
    LINE (TmpVal4% + 1, TmpVal5%)-(600, 51), 12
    COLOR 10
    LOCATE 22, 41
    PRINT SPACE$(20);
    LOCATE 22, 41
    PRINT CurEngine.CostCredits; " MegaCredits";
    LOCATE 23, 51
    PRINT SPACE$(10);
    LOCATE 23, 51
    PRINT CurEngine.CostTrit; " kt's";
    LOCATE 24, 51
    PRINT SPACE$(10);
    LOCATE 24, 51
    PRINT CurEngine.CostDur; " kt's";
    LOCATE 25, 51
    PRINT SPACE$(10);
    LOCATE 25, 51
    PRINT CurEngine.CostMoly; " kt's";
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc10:
  TmpVal% = 0
  FOR Idx2% = 1 TO 9
    LoadEngineSpec Idx2%
    GOSUB SubLoc13
    IF TmpVal6% = 1 THEN
      TmpVal% = TmpVal% + 1
      SharedInt32% = Idx2%
    END IF
  NEXT Idx2%
  RETURN
SubLoc12:
  TmpVal7% = 4
  COLOR 8
  TmpVal% = 0
  FOR Idx2% = 1 TO 9
    IF ModInt57%(Idx2%) > 0 THEN
      LoadEngineSpec Idx2%
      GOSUB SubLoc13
      IF TmpVal6% = 1 THEN
        LOCATE TmpVal7%, 2
        TmpVal% = TmpVal% + 1
        IF SharedInt31% = TmpVal% THEN
          COLOR 10
          SharedInt32% = Idx2%
          PRINT SPACE$(29);
          LOCATE TmpVal7%, 2
          PRINT CurEngine.EngineName;
          ModInt57%(Idx2%) = 2
        ELSE
          IF ModInt57%(Idx2%) = 2 THEN
            COLOR 8
            PRINT SPACE$(29);
            LOCATE TmpVal7%, 2
            PRINT CurEngine.EngineName;
            ModInt57%(Idx2%) = 1
          END IF
        END IF
        TmpVal7% = TmpVal7% + 1
      ELSE
        ModInt57%(Idx2%) = 0
      END IF
    END IF
  NEXT Idx2%
  LINE (200, 235)-(249, 255), 0, BF
  TmpStr$ = LTRIM$(STR$(CurBase.EngineStock(SharedInt32%)))
  SharedInt2% = 15
  DrawVectorText TmpStr$, 201, 235
  RETURN
SubLoc13:
  TmpVal6% = 0
  IF CurEngine.TechLevel <= CurBase.EngineTech THEN
    IF CurEngine.CostTrit <= CurPlanet.SurfTrit THEN
      IF CurEngine.CostDur <= CurPlanet.SurfDur THEN
        IF CurEngine.CostMoly <= CurPlanet.SurfMoly THEN
          IF CurEngine.CostCredits <= CurPlanet.Credits THEN
            TmpVal6% = 1
          ELSE
            TmpVal8% = 1
          END IF
        ELSE
          TmpVal9% = 1
        END IF
      ELSE
        TmpVal10% = 1
      END IF
    ELSE
      TmpVal11% = 1
    END IF
  END IF
  RETURN
SubLoc11:
  COLOR 12
  LOCATE 4, 2
  PRINT "You are unable to build";
  LOCATE 5, 2
  PRINT "any more engines. You have a";
  LOCATE 6, 2
  PRINT "shortage of ";
  TmpVal7% = 7
  LOCATE TmpVal7%, 4
  IF TmpVal11% = 1 THEN
    PRINT "Tritanium  ";
    TmpVal7% = TmpVal7% + 1
    LOCATE TmpVal7%, 4
  END IF
  IF TmpVal10% = 1 THEN
    PRINT "Duranium  ";
    TmpVal7% = TmpVal7% + 1
    LOCATE TmpVal7%, 4
  END IF
  IF TmpVal9% = 1 THEN
    PRINT "Molybdenum  ";
    TmpVal7% = TmpVal7% + 1
    LOCATE TmpVal7%, 4
  END IF
  IF TmpVal8% = 1 THEN
    PRINT "Credits  "
  END IF
  RETURN
SubLoc9:
  IF Arg% = 1 AND ModLong11& = CurPlanet.Credits THEN
    ModLong11& = CurPlanet.Credits
    RETURN
  END IF
  COLOR 10
  LOCATE 22, 64
  PRINT SPACE$(15);
  LOCATE 22, 64
  PRINT CurPlanet.Credits; " MC";
  LOCATE 23, 64
  PRINT SPACE$(15);
  LOCATE 23, 64
  PRINT CurPlanet.SurfTrit; " kt's";
  LOCATE 24, 64
  PRINT SPACE$(15);
  LOCATE 24, 64
  PRINT CurPlanet.SurfDur; " kt's";
  LOCATE 25, 64
  PRINT SPACE$(15);
  LOCATE 25, 64
  PRINT CurPlanet.SurfMoly; " kt's";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' DrawTorpBuildFrame - Draw torpedo ammunition construction screen layout
' -----------------------------------------------------------------------------
SUB DrawTorpBuildFrame
  CLS
  ClearMainPane
  LINE (1, 1)-(639, 36), 13, BF
  LINE (1, 1)-(639, 36), 7, B
  LINE (1, 1)-(639, 479), 7, B
  LINE (1, 1)-(250, 410), 7, B
  LINE (1, 410)-(639, 479), 13, BF
  LINE (1, 410)-(639, 479), 7, B
  SharedInt4% = 0
  SharedInt2% = 7
  SharedInt3% = 0
  DrawVectorText "TECH LEVELS 1 to" + STR$(CurBase.TorpTech), 10, 12
  SharedInt2% = 14
  DrawVectorText "TORPEDO CONSTRUCTION", 260, 12
  LINE (2, 221)-(249, 221), 7
  LINE (250, 315)-(639, 315), 7
  SharedInt2% = 8
  DrawVectorText " [ This Torpedo ]       [ Planet ]", 260, 319
  SharedInt2% = 7
  DrawVectorText "COST:", 260, 335
  DrawVectorText "TRITANIUM:", 260, 351
  DrawVectorText "DURANIUM:", 260, 367
  DrawVectorText "MOLYBDENUM:", 260, 383
  SharedInt2% = 9
  DrawVectorText "YOU NOW HAVE :", 10, 235
  DrawVectorText "OF THESE TORPEDOES", 10, 251
  SharedInt4% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  SharedInt3% = 2
  DrawVectorText "~", 10, 455
  DrawVectorText "|", 10, 420
  DrawVectorText "ESC", 260, 420
  DrawVectorText " + ", 260, 455
  DrawVectorText "H", 450, 420
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 0
  DrawVectorText "Build one of these torpedoes", 320, 455
  DrawVectorText "Quit", 320, 420
  DrawVectorText "Help", 490, 420
  LINE (500, 316)-(500, 409), 8
  COLOR 7
  LOCATE 20, 6
  PRINT "Tech Level:";
  LOCATE 19, 6
  PRINT "Mass:";
  LINE (399, 49)-(601, 251), 7, B
  LINE (398, 48)-(602, 252), 7, B
  SharedInt2% = 7
  DrawVectorText "Weapon Power", 260, 80
  DrawVectorText "Range", 460, 260
  SharedInt2% = 9
  DrawVectorText "----KILL----", 260, 100
  DrawVectorText "( anti-life )", 260, 120
  SharedInt2% = 12
  DrawVectorText "---DESTROY--", 260, 160
  DrawVectorText "( anti-ship )", 260, 180
END SUB

' -----------------------------------------------------------------------------
' DrawTorpBuildPanel - Render torpedo specs, stock, and planet mineral costs
' -----------------------------------------------------------------------------
SUB DrawTorpBuildPanel (Arg%)
  STATIC ModInt61%(), ModInt62%, ModInt63%, ModLong12&, ModInt64%
  DIM Idx!
  IF ModInt63% = 0 THEN
    ModInt63% = 1
    DIM ModInt61%(10)
  END IF
  IF Arg% = 0 THEN
    FOR Idx2% = 1 TO 10
      ModInt61%(Idx2%) = 2
    NEXT Idx2%
    ModLong12& = 0&
  END IF
  IF CurPlanet.Credits <> ModLong12& THEN
    GOSUB SubLoc14
    ModLong12& = CurPlanet.Credits
  END IF
  GOSUB SubLoc15
  IF TmpVal% <> ModInt62% THEN
    Arg% = 0
    FOR Idx2% = 1 TO 10
      ModInt61%(Idx2%) = 2
    NEXT Idx2%
    LINE (2, 37)-(249, 220), 0, BF
    ModInt62% = TmpVal%
  END IF
  IF TmpVal% < 1 THEN
    LINE (2, 37)-(249, 220), 0, BF
    ClearStatusPane
    GOSUB SubLoc16
    EXIT SUB
  END IF
  IF SharedInt31% > TmpVal% THEN
    SharedInt31% = TmpVal%
  END IF
  IF SharedInt31% < 1 THEN
    SharedInt31% = 1
  END IF
  GOSUB SubLoc17
  IF SharedInt32% > 0 THEN
    LoadTorpSpec SharedInt32%
  END IF
  IF Arg% = 0 OR ModInt64% <> SharedInt32% THEN
    ModInt64% = SharedInt32%
    LOCATE 20, 18
    TmpStr$ = LTRIM$(STR$(CurTorp.TechLevel)) + " "
    COLOR 10
    PRINT TmpStr$;
    LINE (400, 50)-(600, 250), 0, BF
    TmpVal2% = 400
    TmpVal3% = 250
    TmpVal4% = 250
    FOR Idx! = 0! TO 3.14 STEP .1
      TmpVal5% = Idx! * 63 + 401
      TmpVal6% = 249 - SIN(Idx!) * CurTorp.DamagePower * Idx! * 1.9
      PSET (TmpVal5%, TmpVal6%), 12
      LINE (TmpVal2%, TmpVal3%)-(TmpVal5%, TmpVal6%), 12
      TmpVal3% = TmpVal6%
      TmpVal6% = 249 - SIN(Idx!) * CurTorp.KillPower * Idx! * 1.9
      PSET (TmpVal5%, TmpVal6%), 10
      LINE (TmpVal2%, TmpVal4%)-(TmpVal5%, TmpVal6%), 9
      TmpVal2% = TmpVal5%
      TmpVal4% = TmpVal6%
    NEXT Idx!
    COLOR 10
    LOCATE 22, 41
    PRINT SPACE$(20);
    LOCATE 22, 41
    PRINT CurTorp.TorpCost; " MegaCredits";
    LOCATE 23, 51
    PRINT " 1 kt's";
    LOCATE 24, 51
    PRINT " 1 kt's";
    LOCATE 25, 51
    PRINT " 1 kt's";
    LOCATE 18, 6
    COLOR 10
    PRINT CurTorp.TorpName;
    LOCATE 19, 17
    PRINT " 1 Kiloton";
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc15:
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    LoadTorpSpec Idx2%
    GOSUB SubLoc18
    IF TmpVal7% = 1 THEN
      TmpVal% = TmpVal% + 1
      SharedInt32% = Idx2%
    END IF
  NEXT Idx2%
  RETURN
SubLoc17:
  TmpVal8% = 4
  COLOR 8
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    IF ModInt61%(Idx2%) > 0 THEN
      LoadTorpSpec Idx2%
      GOSUB SubLoc18
      IF TmpVal7% = 1 THEN
        LOCATE TmpVal8%, 2
        TmpVal% = TmpVal% + 1
        IF SharedInt31% = TmpVal% THEN
          COLOR 10
          SharedInt32% = Idx2%
          PRINT SPACE$(29);
          LOCATE TmpVal8%, 2
          PRINT CurTorp.TorpName;
          ModInt61%(Idx2%) = 2
        ELSE
          IF ModInt61%(Idx2%) = 2 THEN
            COLOR 8
            PRINT SPACE$(29);
            LOCATE TmpVal8%, 2
            PRINT CurTorp.TorpName;
            ModInt61%(Idx2%) = 1
          END IF
        END IF
        TmpVal8% = TmpVal8% + 1
      ELSE
        ModInt61%(Idx2%) = 0
      END IF
    END IF
  NEXT Idx2%
  LINE (200, 235)-(249, 255), 0, BF
  TmpStr$ = LTRIM$(STR$(CurBase.TorpStock(SharedInt32%)))
  SharedInt2% = 15
  DrawVectorText TmpStr$, 201, 235
  RETURN
SubLoc18:
  TmpVal7% = 0
  IF CurTorp.TechLevel <= CurBase.TorpTech THEN
    IF CurPlanet.SurfTrit >= 1& THEN
      IF CurPlanet.SurfDur >= 1& THEN
        IF CurPlanet.SurfMoly >= 1& THEN
          IF CurTorp.TorpCost <= CurPlanet.Credits THEN
            TmpVal7% = 1
          ELSE
            TmpVal9% = 1
          END IF
        ELSE
          TmpVal10% = 1
        END IF
      ELSE
        TmpVal11% = 1
      END IF
    ELSE
      TmpVal12% = 1
    END IF
  END IF
  RETURN
SubLoc16:
  COLOR 12
  LOCATE 4, 2
  PRINT "You are unable to build";
  LOCATE 5, 2
  PRINT "any more torpedoes.";
  LOCATE 6, 2
  PRINT "You have a shortage of ";
  TmpVal8% = 7
  LOCATE TmpVal8%, 4
  IF TmpVal12% = 1 THEN
    PRINT "Tritanium";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal11% = 1 THEN
    PRINT "Duranium";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal10% = 1 THEN
    PRINT "Molybdenum";
    TmpVal8% = TmpVal8% + 1
    LOCATE TmpVal8%, 4
  END IF
  IF TmpVal9% = 1 THEN
    PRINT "Credits"
  END IF
  RETURN
SubLoc14:
  IF Arg% = 1 AND ModLong12& = CurPlanet.Credits THEN
    ModLong12& = CurPlanet.Credits
    RETURN
  END IF
  COLOR 10
  LOCATE 22, 64
  PRINT SPACE$(15);
  LOCATE 22, 64
  PRINT CurPlanet.Credits; " MC";
  LOCATE 23, 64
  PRINT SPACE$(15);
  LOCATE 23, 64
  PRINT CurPlanet.SurfTrit; " kt's";
  LOCATE 24, 64
  PRINT SPACE$(15);
  LOCATE 24, 64
  PRINT CurPlanet.SurfDur; " kt's";
  LOCATE 25, 64
  PRINT SPACE$(15);
  LOCATE 25, 64
  PRINT CurPlanet.SurfMoly; " kt's";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' FixRefitShipDialog - Select a ship in orbit to fix or recycle at the starbase
' -----------------------------------------------------------------------------
SUB FixRefitShipDialog
  SharedInt4% = 0
  SharedInt3% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 14
  DrawVectorText "Fix/Refit Starship", 340, 15
  SelectShipAtBase
  CurBase.RecycleShipId = 0
  CurBase.RecycleAction = 0
  IF SharedInt21% <> 0 THEN
    CurBase.RecycleShipId = SharedInt21%
    CurBase.RecycleAction = 1
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt3% = 2
    SharedInt5% = 8
    SharedInt2% = 0
    SharedInt4% = 2
    DrawVectorText "Esc", 340, 260
    SharedInt3% = 0
    SharedInt4% = 0
    SharedInt2% = 12
    DrawVectorText "exit", 400, 260
    IF CurShip.TorpCount > 0 THEN
      TmpVal% = CurBase.TorpStock(CurShip.TorpType)
      SharedInt3% = 2
      SharedInt5% = 8
      SharedInt2% = 0
      SharedInt4% = 2
      DrawVectorText " + ", 340, 230
      DrawVectorText " - ", 340, 200
      SharedInt3% = 0
      SharedInt4% = 0
      SharedInt2% = 10
      DrawVectorText "add a torpedo", 400, 230
      DrawVectorText "minus a torpedo", 400, 200
      SharedInt2% = 14
      DrawVectorText "Torpedoes", 340, 15
      DrawBaseDetailPanel 1
      DO
        LOCATE 6, 45
        COLOR 9
        TmpVal% = CurBase.TorpStock(CurShip.TorpType)
        PRINT "This base has "; TmpVal%; "    ";
        LOCATE 7, 45
        PRINT RTRIM$(CurTorp.TorpName); " torpedoes"
        GOSUB SubLoc19
        KeyIn$ = ""
        DO WHILE KeyIn$ = ""
          KeyIn$ = INKEY$
        LOOP
        IF KeyIn$ = "+" THEN
          IF CheckCargoLimit% > 0 AND TmpVal% > 0 THEN
            CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) - 1
            CurShip.Ammo = CurShip.Ammo + 1
            DrawBaseDetailPanel 1
          END IF
        END IF
        IF KeyIn$ = "-" AND CurShip.Ammo > 0 AND CurBase.TorpStock(CurShip.TorpType) < 32000 THEN
          CurShip.Ammo = CurShip.Ammo - 1
          CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) + 1
          DrawBaseDetailPanel 1
        END IF
        IF CHR$(27) = KeyIn$ THEN
          SaveShipRec SharedInt19%(SharedInt21%)
          EXIT SUB
        END IF
      LOOP
    END IF
    IF CurShip.Bays > 0 THEN
      SharedInt3% = 2
      SharedInt5% = 8
      SharedInt2% = 0
      SharedInt4% = 2
      IF CurBase.Fighters > 0 THEN
        DrawVectorText " + ", 340, 230
      END IF
      DrawVectorText " - ", 340, 200
      SharedInt3% = 0
      SharedInt4% = 0
      SharedInt2% = 10
      IF CurBase.Fighters > 0 THEN
        DrawVectorText "add a fighter", 400, 230
      END IF
      DrawVectorText "minus a fighter", 400, 200
      SharedInt2% = 14
      DrawVectorText "Add Fighters", 340, 15
      DrawBaseDetailPanel 1
      DO
        LOCATE 6, 45
        COLOR 9
        TmpVal2% = CurBase.Fighters
        PRINT "This base has "; TmpVal2%; "    ";
        LOCATE 7, 45
        PRINT GetRaceName$(CurPlayer%, 3); " Fighters";
        GOSUB SubLoc19
        KeyIn$ = ""
        DO WHILE KeyIn$ = ""
          KeyIn$ = INKEY$
        LOOP
        IF KeyIn$ = "+" THEN
          IF CheckCargoLimit% > 0 AND TmpVal2% > 0 THEN
            CurBase.Fighters = CurBase.Fighters - 1
            CurShip.Ammo = CurShip.Ammo + 1
            DrawBaseDetailPanel 1
          END IF
        END IF
        IF KeyIn$ = "-" AND CurShip.Ammo > 0 AND CurBase.Fighters < 60 THEN
          CurShip.Ammo = CurShip.Ammo - 1
          CurBase.Fighters = CurBase.Fighters + 1
          DrawBaseDetailPanel 1
        END IF
        IF CHR$(27) = KeyIn$ THEN
          SaveShipRec SharedInt19%(SharedInt21%)
          EXIT SUB
        END IF
      LOOP
    END IF
    EXIT SUB
SubLoc19:
    LOCATE 8, 45
    PRINT "You have room for "; CheckCargoLimit%; "more   ";
    LOCATE 9, 45
    PRINT "On: ";
    COLOR 14
    PRINT CurShip.ShipName;
    COLOR 9
    LOCATE 10, 45
    PRINT "You have: ";
    COLOR 15
    PRINT CurShip.Ammo; "   "
    COLOR 9
    LOCATE 11, 45
    PRINT "aboard this ship"
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' HandleBaseScreenKey - Dispatch keyboard commands on the starbase command screen
' -----------------------------------------------------------------------------
SUB HandleBaseScreenKey (TextArg$)
  HandlePlanetChartKey TextArg$
  SELECT CASE TextArg$
  CASE CHR$(0) + CHR$(67)
    BuildFightersScreen
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
  CASE CHR$(0) + CHR$(68)
    SharedInt24% = 11
    DrawTorpBuildFrame
    DrawTorpBuildPanel 0
    DrawTorpBuildPanel 1
  CASE "F", "f"
    FixRefitShipDialog
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
  CASE "R", "r"
    RecycleShipDialog
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
  CASE "P", "p"
    SelectBaseMission
  CASE "t", "T"
    UpgradeBaseTech
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
  CASE "d", "D"
    BuildBaseDefense
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
  CASE CHR$(0) + CHR$(62)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    SharedInt21% = 0
    SharedInt24% = 3
    RunFullStarChart SharedInt8%(SharedInt22%), SharedInt9%(SharedInt22%)
  CASE CHR$(27)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    SharedInt21% = 0
    SharedInt24% = 2
    DrawMainMenuBar
  CASE CHR$(0) + CHR$(59)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt19%(Idx%) > 0 THEN
        TmpVal2% = Idx%
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      TmpVal3% = 0
      SelectShipDialog 0, 0, TmpVal3%
      IF TmpVal3% = 999 THEN
        SharedInt22% = TmpVal%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        LoadBaseRec SharedInt28%(SharedInt22%)
        DrawPlanetStarChart 2
        EXIT SUB
      END IF
      DrawShipNavPanel
      DrawShipDetailPanel 0
      SharedInt24% = 1
      UpdateShipChart 2
      DrawShipStarChart 0
    END IF
    TextArg$ = ""
  CASE "S", "s"
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt19%(Idx%) > 0 AND SharedInt13%(Idx%) = SharedInt8%(SharedInt22%) THEN
        IF SharedInt14%(Idx%) = SharedInt9%(SharedInt22%) THEN
          TmpVal2% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      TmpVal3% = 1
      SelectShipDialog SharedInt8%(SharedInt22%), SharedInt9%(SharedInt22%), TmpVal3%
      IF TmpVal3% = 999 THEN
        SharedInt22% = TmpVal%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        LoadBaseRec SharedInt28%(SharedInt22%)
        DrawPlanetStarChart 2
        EXIT SUB
      END IF
      DrawShipNavPanel
      DrawShipDetailPanel 0
      SharedInt24% = 1
      UpdateShipChart 2
      DrawShipStarChart 0
    END IF
    TextArg$ = ""
  CASE CHR$(0) + CHR$(60)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    SharedInt24% = 4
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
      SharedInt22% = TmpVal%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      LoadBaseRec SharedInt28%(SharedInt22%)
      DrawPlanetStarChart 2
      EXIT SUB
    END IF
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  CASE CHR$(0) + CHR$(63)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  CASE CHR$(0) + CHR$(64)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    SharedInt24% = 12
    DrawPlanetEconFrame
    DrawPlanetEconData 0
  CASE "V", "v"
    ShowVisualScan 2
    DrawPlanetStarChart 2
  CASE "L", "l"
    ListShipsAtPoint 2
    DrawPlanetStarChart 2
  CASE "B", "b"
    CancelShipBuild TmpVal2%
    IF TmpVal2% = 1 THEN
      SharedInt24% = 6
      DrawShipBuildFrame
      RunShipAssembly 0
      RunShipAssembly 1
    END IF
  CASE CHR$(0) + CHR$(61)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    TmpVal3% = 0
    SelectBaseDialog TmpVal3%
    IF TmpVal3% = 999 THEN
      SharedInt22% = TmpVal%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      LoadBaseRec SharedInt28%(SharedInt22%)
      DrawPlanetStarChart 2
      EXIT SUB
    END IF
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
    UpdatePlanetChart 1
  CASE "+", CHR$(0) + CHR$(73)
    SOUND 100, 1!
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    TmpVal2% = 0
    Idx% = SharedInt22% + 1
    DO WHILE TmpVal2% = 0
      IF Idx% > 500 THEN
        Idx% = 1
      END IF
      IF SharedInt28%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
        SharedInt22% = Idx%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        LoadBaseRec SharedInt28%(SharedInt22%)
        TmpVal2% = 1
      END IF
      Idx% = Idx% + 1
    LOOP
    DrawMiniStarMap 2
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
    UpdatePlanetChart 1
  CASE "-", CHR$(0) + CHR$(81)
    SOUND 100, 1!
    SavePlanetRec SharedInt20%(SharedInt22%)
    SaveBaseRec SharedInt28%(SharedInt22%)
    TmpVal2% = 0
    Idx% = SharedInt22% - 1
    DO WHILE TmpVal2% = 0
      IF Idx% < 1 THEN
        Idx% = 500
      END IF
      IF SharedInt28%(Idx%) > 0 AND SharedInt10%(Idx%) = CurPlayer% THEN
        SharedInt22% = Idx%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        LoadBaseRec SharedInt28%(SharedInt22%)
        TmpVal2% = 1
      END IF
      Idx% = Idx% - 1
    LOOP
    DrawMiniStarMap 2
    DrawBaseDetailPanel 1
    DrawPlanetStarChart 2
    UpdatePlanetChart 1
  CASE "h", "H"
    ShowHelpScreen 65, 69
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
  CASE "X", "x"
    IF SharedInt43% > 0 AND SharedInt10%(SharedInt43%) = CurPlayer% AND SharedInt20%(SharedInt43%) > 0 AND SharedInt28%(SharedInt22%) > 0 THEN
      SavePlanetRec SharedInt20%(SharedInt22%)
      SaveBaseRec SharedInt28%(SharedInt22%)
      SharedInt22% = SharedInt43%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      DrawMiniStarMap 2
      SharedInt25% = 0
      SharedInt26% = 0
      IF SharedInt28%(SharedInt22%) > 0 THEN
        LoadBaseRec SharedInt28%(SharedInt22%)
        DrawBaseDetailPanel 0
      ELSE
        SharedInt24% = 4
        DrawPlanetMainFrame
        DrawPlanetDetailPanel 0
      END IF
    END IF
  END SELECT
END SUB

' -----------------------------------------------------------------------------
' HandleBeamBuildKey - Dispatch keyboard commands on beam weapon build screen
' -----------------------------------------------------------------------------
SUB HandleBeamBuildKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 17, 18
    DrawBeamBuildFrame
    DrawBeamBuildPanel 0
  CASE CHR$(27)
    IF CurBase.BuildBeamType > 0 THEN
      LoadBeamSpec CurBase.BuildBeamType
    END IF
    SharedInt24% = 6
    DrawShipBuildFrame
    RunShipAssembly 0
    RunShipAssembly 1
  CASE CHR$(0) + CHR$(72)
    IF SharedInt31% > 1 THEN
      SharedInt31% = SharedInt31% - 1
    END IF
    DrawBeamBuildPanel 1
  CASE CHR$(0) + CHR$(80)
    SharedInt31% = SharedInt31% + 1
    DrawBeamBuildPanel 1
  CASE "+"
    GOSUB SubLoc20
  CASE CHR$(0) + CHR$(65)
    IF CurBase.BuildBeamType > 0 THEN
      LoadBeamSpec CurBase.BuildBeamType
    END IF
    SharedInt33% = 0
    SharedInt24% = 7
  CASE CHR$(0) + CHR$(66)
    IF CurBase.BuildBeamType > 0 THEN
      LoadBeamSpec CurBase.BuildBeamType
    END IF
    DrawEngineBuildFrame
    DrawEngineBuildPanel 0
    SharedInt24% = 8
  CASE CHR$(0) + CHR$(68)
    IF CurBase.BuildBeamType > 0 THEN
      LoadBeamSpec CurBase.BuildBeamType
    END IF
    DrawTubeBuildFrame
    DrawTubeBuildPanel 0
    SharedInt24% = 10
  END SELECT
  EXIT SUB
SubLoc20:
  IF SharedInt32% > 0 AND SharedInt32% < 11 THEN
    LoadBeamSpec SharedInt32%
    IF CurBeam.TechLevel <= CurBase.BeamTech AND CurBeam.CostTrit <= CurPlanet.SurfTrit AND CurBeam.CostDur <= CurPlanet.SurfDur AND CurBeam.CostMoly <= CurPlanet.SurfMoly AND CurBeam.CostCredits <= CurPlanet.Credits THEN
      CurBase.BeamStock(SharedInt32%) = CurBase.BeamStock(SharedInt32%) + 1
      CurPlanet.Credits = CurPlanet.Credits - CurBeam.CostCredits
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurBeam.CostMoly
      CurPlanet.SurfDur = CurPlanet.SurfDur - CurBeam.CostDur
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurBeam.CostTrit
      SOUND 2000, 1!
      DrawBeamBuildPanel 1
      LINE (200, 235)-(249, 255), 0, BF
      TextArg$ = LTRIM$(STR$(CurBase.BeamStock(SharedInt32%)))
      SharedInt2% = 15
      DrawVectorText TextArg$, 201, 235
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' HandleEngineBuildKey - Dispatch keyboard commands on engine build screen
' -----------------------------------------------------------------------------
SUB HandleEngineBuildKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 7, 7
    DrawEngineBuildFrame
    DrawEngineBuildPanel 0
  CASE CHR$(27)
    IF CurBase.BuildEngine > 0 THEN
      LoadEngineSpec CurBase.BuildEngine
    END IF
    DrawShipBuildFrame
    RunShipAssembly 0
    SharedInt24% = 6
  CASE CHR$(0) + CHR$(72)
    IF SharedInt31% > 1 THEN
      SharedInt31% = SharedInt31% - 1
    END IF
    DrawEngineBuildPanel 1
  CASE CHR$(0) + CHR$(80)
    SharedInt31% = SharedInt31% + 1
    DrawEngineBuildPanel 1
  CASE "+"
    GOSUB SubLoc21
  CASE CHR$(0) + CHR$(65)
    IF CurBase.BuildEngine > 0 THEN
      LoadEngineSpec CurBase.BuildEngine
    END IF
    SharedInt33% = 0
    DrawHullBuildFrame
    DrawHullBuildPanel 0
    SharedInt24% = 7
  CASE CHR$(0) + CHR$(67)
    IF CurBase.BuildEngine > 0 THEN
      LoadEngineSpec CurBase.BuildEngine
    END IF
    DrawBeamBuildFrame
    DrawBeamBuildPanel 0
    SharedInt24% = 9
  CASE CHR$(0) + CHR$(68)
    IF CurBase.BuildEngine > 0 THEN
      LoadEngineSpec CurBase.BuildEngine
    END IF
    DrawTubeBuildFrame
    DrawTubeBuildPanel 0
    SharedInt24% = 10
  END SELECT
  EXIT SUB
SubLoc21:
  IF SharedInt32% > 0 AND SharedInt32% < 10 THEN
    LoadEngineSpec SharedInt32%
    IF CurEngine.TechLevel <= CurBase.EngineTech AND CurEngine.CostTrit <= CurPlanet.SurfTrit AND CurEngine.CostDur <= CurPlanet.SurfDur AND CurEngine.CostMoly <= CurPlanet.SurfMoly AND CurEngine.CostCredits <= CurPlanet.Credits THEN
      CurBase.EngineStock(SharedInt32%) = CurBase.EngineStock(SharedInt32%) + 1
      CurPlanet.Credits = CurPlanet.Credits - CurEngine.CostCredits
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurEngine.CostMoly
      CurPlanet.SurfDur = CurPlanet.SurfDur - CurEngine.CostDur
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurEngine.CostTrit
      SOUND 2000, 1!
      DrawEngineBuildPanel 1
      LINE (200, 235)-(249, 255), 0, BF
      TextArg$ = LTRIM$(STR$(CurBase.EngineStock(SharedInt32%)))
      SharedInt2% = 15
      DrawVectorText TextArg$, 201, 235
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' HandleTorpBuildKey - Dispatch keyboard commands on torpedo build screen
' -----------------------------------------------------------------------------
SUB HandleTorpBuildKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 30, 30
    DrawTorpBuildFrame
    DrawTorpBuildPanel 0
  CASE CHR$(27)
    IF CurBase.BuildTorpType > 0 THEN
      LoadTorpSpec CurBase.BuildTorpType
    END IF
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
    SharedInt24% = 5
  CASE CHR$(0) + CHR$(72)
    IF SharedInt31% > 1 THEN
      SharedInt31% = SharedInt31% - 1
    END IF
    DrawTorpBuildPanel 1
  CASE CHR$(0) + CHR$(80)
    SharedInt31% = SharedInt31% + 1
    DrawTorpBuildPanel 1
  CASE "+"
    GOSUB SubLoc22
  END SELECT
  EXIT SUB
SubLoc22:
  IF SharedInt32% > 0 AND SharedInt32% < 11 THEN
    LoadTorpSpec SharedInt32%
    IF CurTorp.TechLevel <= CurBase.TorpTech AND CurPlanet.SurfTrit >= 1& AND CurPlanet.SurfDur >= 1& AND CurPlanet.SurfMoly >= 1& AND CurTorp.TorpCost <= CurPlanet.Credits THEN
      CurBase.TorpStock(SharedInt32%) = CurBase.TorpStock(SharedInt32%) + 1
      CurPlanet.Credits = CurPlanet.Credits - CurTorp.TorpCost
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
      CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
      DrawTorpBuildPanel 1
      LINE (200, 235)-(249, 255), 0, BF
      TextArg$ = LTRIM$(STR$(CurBase.TorpStock(SharedInt32%)))
      SharedInt2% = 15
      DrawVectorText TextArg$, 201, 235
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' HandleHullBuildKey - Dispatch keyboard commands on hull build screen
' -----------------------------------------------------------------------------
SUB HandleHullBuildKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 1, 3
    DrawHullBuildFrame
    DrawHullBuildPanel 0
  CASE CHR$(27)
    IF CurBase.BuildHull > 0 THEN
      LoadHullSpec SharedInt29%(CurBase.BuildHull)
    END IF
    DrawShipBuildFrame
    RunShipAssembly 0
    SharedInt24% = 6
  CASE CHR$(0) + CHR$(72)
    IF SharedInt31% > 1 THEN
      SharedInt31% = SharedInt31% - 1
    END IF
    DrawHullBuildPanel 1
  CASE CHR$(0) + CHR$(80)
    SharedInt31% = SharedInt31% + 1
    DrawHullBuildPanel 1
  CASE "+"
    GOSUB SubLoc23
    DrawHullBuildPanel 0
  CASE CHR$(0) + CHR$(66)
    IF CurBase.BuildHull > 0 THEN
      LoadHullSpec SharedInt29%(CurBase.BuildHull)
    END IF
    DrawEngineBuildFrame
    DrawEngineBuildPanel 0
    SharedInt24% = 8
  CASE CHR$(0) + CHR$(67)
    IF CurBase.BuildHull > 0 THEN
      LoadHullSpec SharedInt29%(CurBase.BuildHull)
    END IF
    DrawBeamBuildFrame
    DrawBeamBuildPanel 0
    SharedInt24% = 9
  CASE CHR$(0) + CHR$(68)
    IF CurBase.BuildHull > 0 THEN
      LoadHullSpec SharedInt29%(CurBase.BuildHull)
    END IF
    DrawTubeBuildFrame
    DrawTubeBuildPanel 0
    SharedInt24% = 10
  END SELECT
  EXIT SUB
SubLoc23:
  IF SharedInt32% > 0 AND SharedInt32% < 21 THEN
    LoadHullSpec SharedInt29%(SharedInt32%)
    IF CurHull.TechLevel <= CurBase.HullTech AND CurHull.CostTrit <= CurPlanet.SurfTrit AND CurHull.CostDur <= CurPlanet.SurfDur AND CurHull.CostMoly <= CurPlanet.SurfMoly AND CurHull.CostCredits <= CurPlanet.Credits THEN
      CurBase.HullStock(SharedInt32%) = CurBase.HullStock(SharedInt32%) + 1
      CurPlanet.Credits = CurPlanet.Credits - CurHull.CostCredits
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurHull.CostMoly
      CurPlanet.SurfDur = CurPlanet.SurfDur - CurHull.CostDur
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurHull.CostTrit
      SOUND 2000, 1!
      DrawHullBuildPanel 1
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawHullBuildFrame - Draw starship hull construction screen layout
' -----------------------------------------------------------------------------
SUB DrawHullBuildFrame
  CLS
  ClearMainPane
  LINE (1, 1)-(639, 36), 13, BF
  LINE (1, 1)-(639, 36), 7, B
  LINE (1, 1)-(639, 479), 7, B
  LINE (1, 1)-(250, 410), 7, B
  LINE (1, 410)-(639, 479), 13, BF
  LINE (1, 410)-(639, 479), 7, B
  SharedInt4% = 0
  SharedInt2% = 7
  SharedInt3% = 0
  DrawVectorText "TECH LEVELS 1 to" + STR$(CurBase.HullTech), 10, 12
  DrawVectorText "HULL:", 260, 143
  SharedInt2% = 14
  DrawVectorText "STARSHIP HULL CONSTRUCTION", 260, 12
  SharedInt2% = 7
  DrawVectorText "MASS (EMPTY):", 260, 159
  DrawVectorText "Max FUEL:", 260, 175
  DrawVectorText "Max CARGO:", 260, 191
  LINE (250, 213)-(639, 213), 7
  SharedInt2% = 8
  DrawVectorText "[ Weapon Banks ]", 320, 223
  SharedInt2% = 7
  DrawVectorText "Main:", 260, 239
  DrawVectorText "Aux:", 260, 255
  LINE (250, 275)-(639, 275), 7
  SharedInt2% = 8
  DrawVectorText "    [ This Hull ]       [ Planet ]", 260, 287
  SharedInt2% = 7
  DrawVectorText "COST:", 260, 303
  DrawVectorText "TRITANIUM:", 260, 319
  DrawVectorText "DURANIUM:", 260, 335
  DrawVectorText "MOLYBDENUM:", 260, 351
  LINE (500, 276)-(500, 409), 8
  DrawVectorText "TECH LEVEL:", 380, 45
  DrawVectorText "ENGINES:", 380, 61
  DrawVectorText "CREW:", 380, 77
  SharedInt2% = 9
  DrawVectorText "YOU HAVE:", 380, 109
  DrawVectorText "HULLS OF THIS TYPE", 380, 125
  SharedInt4% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  SharedInt3% = 2
  DrawVectorText "~", 10, 455
  DrawVectorText "|", 10, 420
  DrawVectorText "ESC", 260, 420
  DrawVectorText " + ", 260, 455
  DrawVectorText "H", 450, 420
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 0
  DrawVectorText "Build one of these hulls", 320, 455
  DrawVectorText "Quit", 320, 420
  DrawVectorText "Help", 490, 420
END SUB
