' =============================================================================
' PLANDIS.BAS - VGA Planets Planet Command & Economy Screens
'
' Displays planetary minerals, population, climate, tax/structure controls,
' starbase founding, and hull/launcher construction views.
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
DECLARE SUB ClearMainPane ()
DECLARE SUB ClearStatusPane ()
DECLARE SUB DrawMainMenuBar ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
DECLARE SUB LoadBaseRec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec (Arg%)
DECLARE SUB LoadShipRec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SavePlanetRec (Arg%)
DECLARE SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB PlanetTransporterMenu ()
DECLARE SUB DrawBarHook (Arg%, Arg2%, Arg3%)
DECLARE SUB DrawShipBuildFrame ()
DECLARE SUB RunShipAssembly (Arg%)
DECLARE SUB EditFriendlyCode (Arg%)
DECLARE SUB ListShipsAtPoint (Arg%)
DECLARE SUB SelectShipAtBase ()
DECLARE FUNCTION IsValidChar% (TextArg$)
DECLARE SUB DrawMiniStarMap (Arg%)
DECLARE SUB DrawShipStarChart (Arg%)
DECLARE SUB UpdateShipChart (Arg%)
DECLARE SUB ShowVisualScan (Arg%)
DECLARE SUB DrawShipNavPanel ()
DECLARE SUB DrawShipDetailPanel (Arg%)
DECLARE SUB OrderNewStarbase ()
DECLARE SUB SelectBaseMission ()
DECLARE SUB BuildBaseDefense ()
DECLARE SUB EditTaxRates ()
DECLARE SUB UpgradeBaseTech ()
DECLARE SUB ClearBuildSubPane ()
DECLARE SUB DrawPlanetEconFrame ()
DECLARE SUB DrawPlanetEconData (Arg%)
DECLARE FUNCTION ClimateDesc$ ()
DECLARE FUNCTION HappinessDesc$ (Arg%)
DECLARE SUB HandlePlanetEconKey (TextArg$)
DECLARE SUB HandlePlanetChartKey (TextArg$)
DECLARE SUB HandlePlanetScreenKey (TextArg$)
DECLARE SUB HandleTubeBuildKey (TextArg$)
DECLARE FUNCTION NativeRaceName$ ()
DECLARE FUNCTION NativeGovName$ ()
DECLARE SUB DrawHullBuildPanel (Arg%)
DECLARE FUNCTION CalcMaxStructures% ()
DECLARE SUB DrawPlanetStarChart (Arg%)
DECLARE SUB UpdatePlanetChart (Arg%)
DECLARE SUB DrawPlanetMainFrame ()
DECLARE SUB DrawPlanetDetailPanel (Arg%)
DECLARE SUB SelectPlanetDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB RecycleShipDialog ()
DECLARE SUB DrawPlanetPicFrame ()
DECLARE SUB ShowStarbaseOverview ()
DECLARE SUB DrawTubeBuildFrame ()
DECLARE SUB DrawTubeBuildPanel (Arg%)
DECLARE SUB RunFullStarChart (Arg%, Arg2%)
DECLARE SUB DrawBaseMainFrame ()
DECLARE SUB DrawBaseDetailPanel (Arg%)
DECLARE SUB DrawBeamBuildFrame ()
DECLARE SUB DrawBeamBuildPanel (Arg%)
DECLARE FUNCTION BaseMissionName$ (Arg%)
DECLARE SUB SelectBaseDialog (Arg%)
DECLARE SUB DrawEngineBuildFrame ()
DECLARE SUB DrawEngineBuildPanel (Arg%)
DECLARE SUB DrawHullBuildFrame ()
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, CurHull AS HullSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, CurEngine AS EngineSpecRec, TargetList() AS TargetRec
COMMON SHARED SharedInt%(), SharedInt2%, SharedInt3%, SharedInt4%, SharedInt5%, UnusedSlot9 AS STRING * 138, SharedInt8%(), SharedInt9%()
COMMON SHARED SharedInt10%(), UnusedSlot22%, SharedInt12%, SharedInt13%(), SharedInt14%(), SharedInt15%(), UnusedSlot23 AS STRING * 46, SharedInt17%()
COMMON SHARED SharedInt18%(), CurPlayer%, SharedInt19%(), SharedInt20%(), SharedInt21%, SharedInt22%, UnusedSlot%, UnusedSlot2%
COMMON SHARED UnusedSlot3%, UnusedSlot4%, UnusedSlot24%, SharedInt24%, SharedInt25%, SharedInt26%, SharedInt27%(), SharedInt28%()
COMMON SHARED SharedInt29%(), UnusedSlot5%, SharedInt30%(), SharedInt31%, SharedInt32%, SharedInt33%, SharedInt34%, UnusedSlot15%
COMMON SHARED UnusedSlot16%, SharedInt35%, SharedInt36%, UnusedSlot6%, UnusedSlot17%, UnusedSlot25%, UnusedSlot18%, UnusedSlot19%
COMMON SHARED UnusedSlot20%, SharedInt43%, UnusedSlot21%

' -----------------------------------------------------------------------------
' OrderNewStarbase - Verify resources and queue construction of a new starbase
' -----------------------------------------------------------------------------
SUB OrderNewStarbase
  IF CurPlanet.BuildBase = 0 AND SharedInt28%(SharedInt22%) <= 0 THEN
    LINE (310, 10)-(629, 300), 0, BF
    LINE (310, 10)-(629, 300), 14, B
    SharedInt2% = 7
    SharedInt3% = 0
    SharedInt4% = 0
    IF CurPlanet.BuildBase > 0 THEN
      SharedInt2% = 10
      DrawVectorText "Starbase is under", 320, 85
      DrawVectorText "construction, it", 320, 105
      DrawVectorText "will be completed", 320, 125
      DrawVectorText "next turn", 320, 145
      DO WHILE INKEY$ = ""
      LOOP
      EXIT SUB
    END IF
    DrawVectorText "Build a Starbase", 340, 35
    DrawVectorText "Cost:", 320, 65
    DrawVectorText "Tritanium: ", 320, 85
    DrawVectorText "Duranium", 320, 105
    DrawVectorText "Molybdenum", 320, 125
    SharedInt2% = 15
    DrawVectorText "Begin construction", 360, 160
    SharedInt2% = 12
    DrawVectorText "exit", 360, 190
    SharedInt2% = 10
    DrawVectorText "900 Megacredits", 390, 65
    DrawVectorText "402 Kilotons", 450, 85
    DrawVectorText "120 Kilotons", 450, 105
    DrawVectorText "340 Kilotons", 450, 125
    SharedInt4% = 2
    SharedInt3% = 2
    SharedInt5% = 8
    SharedInt2% = 0
    DrawVectorText "B", 320, 160
    DrawVectorText "Esc", 320, 190
    SharedInt2% = 12
    SharedInt4% = 0
    SharedInt3% = 0
    DO
      KeyIn$ = ""
      DO WHILE KeyIn$ = ""
        KeyIn$ = INKEY$
      LOOP
      IF CHR$(27) = KeyIn$ THEN EXIT SUB
      IF KeyIn$ = "B" OR KeyIn$ = "b" THEN
        TmpStr$ = ""
        IF CurPlanet.Credits >= 900& THEN
          IF CurPlanet.SurfTrit >= 402& THEN
            IF CurPlanet.SurfDur >= 120& THEN
              IF CurPlanet.SurfMoly >= 340& THEN
                CurPlanet.BuildBase = 1
                CurPlanet.Credits = CurPlanet.Credits - 900&
                CurPlanet.SurfTrit = CurPlanet.SurfTrit - 402&
                CurPlanet.SurfDur = CurPlanet.SurfDur - 120&
                CurPlanet.SurfMoly = CurPlanet.SurfMoly - 340&
                SOUND 1000, 1!
                DrawPlanetDetailPanel 1
                EXIT SUB
              ELSE
                TmpStr$ = "Not enough Molybdenum"
              END IF
            ELSE
              TmpStr$ = "Not enough Duranium"
            END IF
          ELSE
            TmpStr$ = "Not enough Tritanium"
          END IF
        ELSE
          TmpStr$ = "You are lacking funds"
        END IF
        DrawVectorText TmpStr$, 320, 250
        DO WHILE INKEY$ = ""
        LOOP
        EXIT SUB
      END IF
    LOOP
  END IF
END SUB

' -----------------------------------------------------------------------------
' SelectBaseMission - Prompt player to choose starbase primary mission
' -----------------------------------------------------------------------------
SUB SelectBaseMission
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt5% = 0
  DrawVectorText "Primary Base Mission", 340, 35
  SharedInt2% = 12
  FOR Idx% = 1 TO 6
    TmpVal% = Idx% * 20 + 60
    TmpStr$ = STR$(Idx%) + " : " + BaseMissionName$(Idx%)
    DrawVectorText TmpStr$, 330, TmpVal%
  NEXT Idx%
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  CurBase.BaseMission = VAL(KeyIn$)
  IF CurBase.BaseMission > 6 OR CurBase.BaseMission < 1 THEN
    CurBase.BaseMission = 1
  END IF
  DrawPlanetStarChart 2
  DrawBaseDetailPanel 1
END SUB

' -----------------------------------------------------------------------------
' BuildBaseDefense - Interactive screen to build starbase defense posts
' -----------------------------------------------------------------------------
SUB BuildBaseDefense
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt4% = 0
  DrawVectorText "Base Defense", 340, 35
  SharedInt2% = 9
  DrawVectorText "Max Defense: 200", 330, 80
  SharedInt2% = 10
  DrawVectorText "Cost per Unit  : 10 mc", 330, 110
  DrawVectorText "Duranium needed: 1 kt", 330, 130
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  DrawVectorText " + ", 360, 160
  DrawVectorText "Esc", 360, 195
  LOCATE 15, 43
  COLOR 11
  PRINT "Planet:";
  LOCATE 16, 43
  PRINT "Planet:";
  GOSUB SubLoc
  DO
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF CHR$(27) = KeyIn$ THEN EXIT SUB
    IF KeyIn$ = "+" AND CurBase.Defense < 200 AND CurPlanet.Credits > 9& AND CurPlanet.SurfDur > 0& THEN
      CurPlanet.Credits = CurPlanet.Credits - 10&
      CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
      CurBase.Defense = CurBase.Defense + 1
      GOSUB SubLoc
      DrawBaseDetailPanel 1
    END IF
    KeyIn$ = ""
  LOOP
SubLoc:
  COLOR 10
  IF CurPlanet.Credits < 10& THEN
    COLOR 12
  END IF
  LOCATE 15, 52
  PRINT SPACE$(26);
  LOCATE 15, 52
  PRINT LTRIM$(STR$(CurPlanet.Credits)) + " Megacredits";
  COLOR 10
  IF CurPlanet.SurfDur < 1& THEN
    COLOR 12
  END IF
  LOCATE 16, 52
  PRINT SPACE$(26);
  LOCATE 16, 52
  PRINT LTRIM$(STR$(CurPlanet.SurfDur)) + " Duranium";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' EditTaxRates - Interactive screen to adjust colonist and native tax rates
' -----------------------------------------------------------------------------
SUB EditTaxRates
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt5% = 0
  SharedInt4% = 0
  DrawVectorText "Change Tax Rates", 350, 35
  SharedInt2% = 10
  DrawVectorText "Raise Colonist Taxes", 360, 95
  DrawVectorText "Lower Colonist Taxes", 360, 125
  DrawVectorText "Raise Native Taxes", 360, 155
  DrawVectorText "Lower Native Taxes", 360, 185
  SharedInt2% = 12
  DrawVectorText "exit", 370, 215
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  DrawVectorText "1", 320, 95
  DrawVectorText "2", 320, 125
  DrawVectorText "3", 320, 155
  DrawVectorText "4", 320, 185
  DrawVectorText "Esc", 320, 215
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    SELECT CASE KeyIn$
    CASE CHR$(27)
      EXIT SUB
    CASE "1"
      IF CurPlanet.ColTax < 100 THEN
        CurPlanet.ColTax = CurPlanet.ColTax + 1
        DrawPlanetDetailPanel 1
      END IF
    CASE "2"
      IF CurPlanet.ColTax > 0 THEN
        CurPlanet.ColTax = CurPlanet.ColTax - 1
        DrawPlanetDetailPanel 1
      END IF
    CASE "3"
      IF CurPlanet.NativeTax < 100 THEN
        CurPlanet.NativeTax = CurPlanet.NativeTax + 1
        DrawPlanetDetailPanel 1
      END IF
    CASE "4"
      IF CurPlanet.NativeTax > 0 THEN
        CurPlanet.NativeTax = CurPlanet.NativeTax - 1
        DrawPlanetDetailPanel 1
      END IF
    END SELECT
  LOOP
END SUB

' -----------------------------------------------------------------------------
' UpgradeBaseTech - Interactive screen to upgrade starbase tech levels
' -----------------------------------------------------------------------------
SUB UpgradeBaseTech
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt4% = 0
  DrawVectorText "Upgrade Tech Levels", 340, 35
  DrawVectorText "Choose Area to Upgrade", 320, 65
  SharedInt2% = 10
  DrawVectorText "Hull", 360, 95
  DrawVectorText "Engines", 360, 125
  DrawVectorText "Main Weapons (beam)", 360, 155
  DrawVectorText "Torpedo Launchers", 360, 185
  SharedInt2% = 12
  DrawVectorText "exit", 370, 215
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  DrawVectorText "1", 320, 95
  DrawVectorText "2", 320, 125
  DrawVectorText "3", 320, 155
  DrawVectorText "4", 320, 185
  DrawVectorText "Esc", 320, 215
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt3% = 0
  SharedInt4% = 0
  DrawVectorText "Upgrade Tech Levels", 345, 35
  SharedInt2% = 9
  TmpStr$ = "Maximum Tech Level:" + STR$(SharedInt34%)
  DrawVectorText TmpStr$, 320, 65
  TmpVal% = VAL(KeyIn$)
  IF TmpVal% < 1 OR TmpVal% > 4 THEN EXIT SUB
  SELECT CASE TmpVal%
  CASE 1
    TmpStr$ = "Hull Tech Level:"
    TmpVal2% = CurBase.HullTech
  CASE 2
    TmpStr$ = "Engine Tech Level:"
    TmpVal2% = CurBase.EngineTech
  CASE 3
    TmpStr$ = "Beam Weapon Tech Level:"
    TmpVal2% = CurBase.BeamTech
  CASE 4
    TmpStr$ = "Torpedo Tech Level:"
    TmpVal2% = CurBase.TorpTech
  END SELECT
  TmpStr$ = TmpStr$ + STR$(TmpVal2%)
  LOCATE 9, 43
  COLOR 10
  PRINT TmpStr$;
  LOCATE 18, 43
  COLOR 7
  PRINT "Planet:";
  COLOR 10
  PRINT CurPlanet.Credits; " Megacredits";
  TmpVal3% = 100 * TmpVal2%
  IF TmpVal2% < SharedInt34% THEN
    LOCATE 10, 43
    PRINT "Cost go to tech level "; TmpVal2% + 1;
    LOCATE 11, 43
    PRINT TmpVal3%; " Megacredits";
  ELSE
    LOCATE 12, 43
    PRINT "You are at the maximum";
    LOCATE 13, 43
    PRINT "known to your race.";
  END IF
  SharedInt2% = 10
  IF TmpVal3% <= CurPlanet.Credits AND TmpVal2% < SharedInt34% THEN
    DrawVectorText "Raise Tech Level", 390, 190
  END IF
  SharedInt2% = 12
  DrawVectorText "exit", 390, 225
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt2% = 0
  IF TmpVal3% <= CurPlanet.Credits AND TmpVal2% < SharedInt34% THEN
    DrawVectorText " + ", 330, 190
  END IF
  DrawVectorText "Esc", 330, 225
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
  IF KeyIn$ = "+" AND TmpVal3% <= CurPlanet.Credits AND TmpVal2% < SharedInt34% THEN
    SELECT CASE TmpVal%
    CASE 1
      CurBase.HullTech = CurBase.HullTech + 1
    CASE 2
      CurBase.EngineTech = CurBase.EngineTech + 1
    CASE 3
      CurBase.BeamTech = CurBase.BeamTech + 1
    CASE 4
      CurBase.TorpTech = CurBase.TorpTech + 1
    END SELECT
    CurPlanet.Credits = CurPlanet.Credits - TmpVal3%
    SOUND 1000, 1!
    DrawBaseDetailPanel 1
  END IF
END SUB

' -----------------------------------------------------------------------------
' ClearBuildSubPane - Clear sub-panel region on starbase construction screen
' -----------------------------------------------------------------------------
SUB ClearBuildSubPane
  CurBase.BuildHull = 0
  CurBase.BuildEngine = 0
  CurBase.BuildBeamType = 0
  CurBase.BuildTorpType = 0
  CurBase.BuildTorpCount = 0
  CurBase.BuildBeamCount = 0
  CurBase.BuildUnused = 0
  FOR Idx% = 1 TO 4
    SharedInt30%(Idx%) = 0
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' DrawPlanetEconFrame - Draw planet economy screen (mines, factories, defense, taxes)
' -----------------------------------------------------------------------------
SUB DrawPlanetEconFrame
  DIM RecPos&
  CLS
  ClearMainPane
  LINE (1, 1)-(639, 479), 7, B
  LINE (2, 2)-(638, 29), 13, BF
  LINE (2, 30)-(638, 30), 7
  SharedInt3% = 0
  SharedInt4% = 0
  SharedInt2% = 7
  DrawVectorText "Factories, Mining, Supplies, Defense and Taxes", 33, 7
  SharedInt2% = 14
  DrawVectorText GetPlanetName$(SharedInt22%), 10, 40
  LoadResourcePic 280, 50, 37, 0, 0, 0
  LoadResourcePic 280, 150, 36, 0, 0, 0
  LoadResourcePic 280, 250, 35, 0, 0, 0
  TmpVal% = CalcMaxStructures%
  LoadResourcePic 100, 55, TmpVal%, 0, 0, 1
  SharedInt2% = 7
  DrawVectorText "Mines:", 410, 60
  DrawVectorText "Max:", 410, 80
  DrawVectorText "Cost:", 410, 100
  DrawVectorText "Factories:", 410, 160
  DrawVectorText "Max:", 410, 180
  DrawVectorText "Cost:", 410, 200
  DrawVectorText "Defense:", 410, 260
  DrawVectorText "Max:", 410, 280
  DrawVectorText "Cost:", 410, 300
  DrawVectorText "Supplies:", 10, 140
  DrawVectorText "Funds:", 10, 160
  DrawVectorText "Colonist Tax Rate:", 10, 180
  IF CurPlanet.NativeClans > 0& THEN
    DrawVectorText "Native Tax Rate:", 10, 200
  END IF
  DrawVectorText "Build Mine", 450, 365
  DrawVectorText "Build Factory", 450, 395
  DrawVectorText "Build Defense Post", 450, 425
  DrawVectorText "Help", 450, 455
  DrawVectorText "Raise Colonist Taxes", 50, 230
  DrawVectorText "Lower Colonist Taxes", 50, 260
  IF CurPlanet.NativeClans > 0& THEN
    DrawVectorText "Raise Native Taxes", 50, 290
  END IF
  IF CurPlanet.NativeClans > 0& THEN
    DrawVectorText "Lower Native Taxes", 50, 320
  END IF
  DrawVectorText "Sell 1 Supply Unit", 50, 350
  DrawVectorText "Sell 10 Supply Units", 50, 380
  DrawVectorText "Sell 100 Supply Units", 50, 410
  SharedInt2% = 10
  TmpStr$ = "and one supply unit"
  DrawVectorText TmpStr$, 410, 120
  DrawVectorText TmpStr$, 410, 220
  DrawVectorText TmpStr$, 410, 320
  RecPos& = CurPlanet.ColClans
  IF RecPos& <= 200& THEN
    TmpVal2% = RecPos&
  ELSE
    TmpVal2% = SQR(RecPos& - 200&) + 200#
  END IF
  TmpStr$ = LTRIM$(STR$(TmpVal2%))
  DrawVectorText TmpStr$, 500, 80
  DrawVectorText "4 Megacredits", 470, 100
  IF RecPos& <= 100& THEN
    TmpVal2% = RecPos&
  ELSE
    TmpVal2% = SQR(RecPos& - 100&) + 100#
  END IF
  TmpStr$ = LTRIM$(STR$(TmpVal2%))
  DrawVectorText TmpStr$, 500, 180
  DrawVectorText "3 Megacredits", 470, 200
  IF RecPos& <= 50& THEN
    TmpVal2% = RecPos&
  ELSE
    TmpVal2% = SQR(RecPos& - 50&) + 50#
  END IF
  TmpStr$ = LTRIM$(STR$(TmpVal2%))
  DrawVectorText TmpStr$, 500, 280
  DrawVectorText "10 Megacredits", 470, 300
  SharedInt3% = 2
  SharedInt5% = 8
  SharedInt4% = 2
  SharedInt2% = 0
  DrawVectorText "M", 400, 365
  DrawVectorText "F", 400, 395
  DrawVectorText "D", 400, 425
  DrawVectorText "H", 400, 455
  DrawVectorText "F4", 550, 8
  IF SharedInt28%(SharedInt22%) > 0 THEN
    DrawVectorText "F3", 500, 8
  END IF
  DrawVectorText "Esc", 600, 8
  DrawVectorText "1", 10, 230
  DrawVectorText "2", 10, 260
  IF CurPlanet.NativeClans > 0& THEN
    DrawVectorText "3", 10, 290
  END IF
  IF CurPlanet.NativeClans > 0& THEN
    DrawVectorText "4", 10, 320
  END IF
  DrawVectorText "5", 10, 350
  DrawVectorText "6", 10, 380
  DrawVectorText "7", 10, 410
END SUB

' -----------------------------------------------------------------------------
' DrawPlanetEconData - Populate planet economy numbers and growth projections
' -----------------------------------------------------------------------------
SUB DrawPlanetEconData (Arg%)
  STATIC ModInt33%, ModLong7&(), ModInt34%(), Spare%
  DIM Spare2%, Spare3%
  IF ModInt33% = 0 THEN
    ModInt33% = 1
    DIM ModLong7&(7)
    DIM ModInt34%(7)
  END IF
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 7
      ModLong7&(Idx%) = -1&
    NEXT Idx%
  END IF
  SharedInt4% = 0
  SharedInt3% = 0
  SharedInt2% = 10
  SharedInt5% = 0
  IF ModLong7&(1) <> CurPlanet.Mines THEN
    DrawBarHook ModInt34%(1), 500, 60
    TmpStr$ = LTRIM$(STR$(CurPlanet.Mines))
    ModInt34%(1) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 500, 60
    ModLong7&(1) = CurPlanet.Mines
  END IF
  IF ModLong7&(2) <> CurPlanet.Factories THEN
    DrawBarHook ModInt34%(2), 500, 160
    TmpStr$ = LTRIM$(STR$(CurPlanet.Factories))
    ModInt34%(2) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 500, 160
    ModLong7&(2) = CurPlanet.Factories
  END IF
  IF ModLong7&(3) <> CurPlanet.Defense THEN
    DrawBarHook ModInt34%(3), 500, 260
    TmpStr$ = LTRIM$(STR$(CurPlanet.Defense))
    ModInt34%(3) = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 500, 260
    ModLong7&(3) = CurPlanet.Defense
  END IF
  IF ModLong7&(4) <> CurPlanet.Supplies THEN
    DrawBarHook ModInt34%(4), 100, 140
    TmpStr$ = LTRIM$(STR$(CurPlanet.Supplies)) + " Kilotons"
    DrawVectorText TmpStr$, 100, 140
    ModInt34%(4) = IsValidChar%(TmpStr$)
    ModLong7&(4) = CurPlanet.Supplies
  END IF
  IF ModLong7&(5) <> CurPlanet.Credits THEN
    DrawBarHook ModInt34%(5), 100, 160
    TmpStr$ = LTRIM$(STR$(CurPlanet.Credits)) + " MC"
    DrawVectorText TmpStr$, 100, 160
    ModInt34%(5) = IsValidChar%(TmpStr$)
    ModLong7&(5) = CurPlanet.Credits
  END IF
  IF ModLong7&(6) <> CurPlanet.ColTax THEN
    DrawBarHook ModInt34%(6), 200, 180
    TmpStr$ = LTRIM$(STR$(CurPlanet.ColTax)) + "%"
    DrawVectorText TmpStr$, 200, 180
    ModInt34%(6) = IsValidChar%(TmpStr$)
    ModLong7&(6) = CurPlanet.ColTax
  END IF
  IF ModLong7&(7) <> CurPlanet.NativeTax AND CurPlanet.NativeClans > 0& THEN
    DrawBarHook ModInt34%(7), 200, 200
    TmpStr$ = LTRIM$(STR$(CurPlanet.NativeTax)) + "%"
    DrawVectorText TmpStr$, 200, 200
    ModInt34%(7) = IsValidChar%(TmpStr$)
    ModLong7&(7) = CurPlanet.NativeTax
  END IF
  TmpVal% = CLNG(1000# - SQR(CurPlanet.ColClans) - 80 * CurPlanet.ColTax - ABS(50 - CurPlanet.Temp) * 3 - (CurPlanet.Factories + CurPlanet.Mines) \ 3) \ 100&
  LOCATE 28, 2
  PRINT SPACE$(45);
  LOCATE 28, 2
  COLOR 7
  PRINT "Colonists: ";
  COLOR 10
  GOSUB SubLoc2
  TmpVal2% = CurPlanet.ColClans * (CurPlanet.ColTax / 10!) / 100#
  IF CurPlayer% = 1 THEN
    TmpVal2% = TmpVal2% * 2
  END IF
  IF CurPlanet.ColHappy < 40 THEN
    TmpVal2% = 0
  END IF
  TmpStr$ = TmpStr$ + STR$(TmpVal2%) + " MC"
  PRINT TmpStr$;
  IF CurPlanet.NativeClans > 0& THEN
    TmpVal% = CLNG(1000# - SQR(CurPlanet.NativeClans) - 85 * CurPlanet.NativeTax - (CurPlanet.Factories + CurPlanet.Mines) \ 2 - (10 - CurPlanet.NativeGov) * 50) \ 100&
    LOCATE 29, 2
    PRINT SPACE$(45);
    LOCATE 29, 2
    COLOR 7
    PRINT "  Natives: ";
    COLOR 10
    GOSUB SubLoc2
    TmpVal2% = CurPlanet.NativeClans * (CurPlanet.NativeTax / 10!) * (CurPlanet.NativeGov / 5!) / 100#
    IF CurPlanet.NativeRace = 6 THEN
      TmpVal2% = TmpVal2% * 2
    END IF
    IF TmpVal2% > CurPlanet.ColClans THEN
      TmpVal2% = CurPlanet.ColClans
    END IF
    IF CurPlanet.NativeHappy < 40 THEN
      TmpVal2% = 0
    END IF
    TmpStr$ = TmpStr$ + STR$(TmpVal2%) + " MC"
    PRINT TmpStr$;
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
    DrawPlanetPicFrame
  END IF
  EXIT SUB
SubLoc2:
  SELECT CASE TmpVal%
  CASE IS < -5
    COLOR 12
    TmpStr$ = "Hate you!"
  CASE IS < 0
    COLOR 12
    TmpStr$ = "Are angry at you!"
  CASE 0
    TmpStr$ = "Are undecided about you"
  CASE IS < 5
    TmpStr$ = "Like your leadership"
  CASE IS > 4
    TmpStr$ = "Love you!"
  END SELECT
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ClimateDesc$ - Return climate description string for planet temperature
' -----------------------------------------------------------------------------
FUNCTION ClimateDesc$
  SELECT CASE CurPlanet.Temp
  CASE IS < 16
    TmpStr$ = "( Desert World )"
  CASE IS < 36
    TmpStr$ = "( Tropical World )"
  CASE IS < 61
    TmpStr$ = "( Temperate - warm )"
  CASE IS < 86
    TmpStr$ = "( Temperate - cool )"
  CASE ELSE
    TmpStr$ = "( Arctic World )"
  END SELECT
  ClimateDesc$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' HappinessDesc$ - Return happiness mood string for colonist/native morale
' -----------------------------------------------------------------------------
FUNCTION HappinessDesc$ (Arg%)
  SELECT CASE Arg%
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
  HappinessDesc$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' HandlePlanetEconKey - Dispatch keyboard commands on planet economy screen
' -----------------------------------------------------------------------------
SUB HandlePlanetEconKey (TextArg$)
  SELECT CASE TextArg$
  CASE CHR$(27)
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
    DrawPlanetStarChart 2
    EXIT SUB
  CASE "1"
    IF CurPlanet.ColTax < 100 THEN
      CurPlanet.ColTax = CurPlanet.ColTax + 1
    END IF
  CASE "2"
    IF CurPlanet.ColTax > 0 THEN
      CurPlanet.ColTax = CurPlanet.ColTax - 1
    END IF
  CASE "3"
    IF CurPlanet.NativeClans > 0& AND CurPlanet.NativeTax < 100 THEN
      CurPlanet.NativeTax = CurPlanet.NativeTax + 1
    END IF
  CASE "4"
    IF CurPlanet.NativeClans > 0& AND CurPlanet.NativeTax > 0 THEN
      CurPlanet.NativeTax = CurPlanet.NativeTax - 1
    END IF
  CASE "5"
    IF CurPlanet.Supplies > 0& THEN
      CurPlanet.Supplies = CurPlanet.Supplies - 1&
      CurPlanet.Credits = CurPlanet.Credits + 1&
    END IF
  CASE "6"
    IF CurPlanet.Supplies >= 10& THEN
      CurPlanet.Supplies = CurPlanet.Supplies - 10&
      CurPlanet.Credits = CurPlanet.Credits + 10&
    END IF
  CASE "7"
    IF CurPlanet.Supplies >= 100& THEN
      CurPlanet.Supplies = CurPlanet.Supplies - 100&
      CurPlanet.Credits = CurPlanet.Credits + 100&
    END IF
  CASE "M", "m"
    IF CurPlanet.ColClans <= 200& THEN
      TmpVal% = CurPlanet.ColClans
    ELSE
      TmpVal% = SQR(CurPlanet.ColClans - 200&) + 200#
    END IF
    IF CurPlanet.Mines < TmpVal% AND CurPlanet.Credits >= 4& AND CurPlanet.Supplies > 0& THEN
      CurPlanet.Mines = CurPlanet.Mines + 1
      CurPlanet.Credits = CurPlanet.Credits - 4&
      CurPlanet.Supplies = CurPlanet.Supplies - 1&
    END IF
  CASE "F", "f"
    IF CurPlanet.ColClans <= 100& THEN
      TmpVal% = CurPlanet.ColClans
    ELSE
      TmpVal% = SQR(CurPlanet.ColClans - 100&) + 100#
    END IF
    IF CurPlanet.Factories < TmpVal% AND CurPlanet.Credits >= 3& AND CurPlanet.Supplies > 0& THEN
      CurPlanet.Factories = CurPlanet.Factories + 1
      CurPlanet.Credits = CurPlanet.Credits - 3&
      CurPlanet.Supplies = CurPlanet.Supplies - 1&
    END IF
  CASE "D", "d"
    IF CurPlanet.ColClans <= 50& THEN
      TmpVal% = CurPlanet.ColClans
    ELSE
      TmpVal% = SQR(CurPlanet.ColClans - 50&) + 50#
    END IF
    IF CurPlanet.Defense < TmpVal% AND CurPlanet.Credits >= 10& AND CurPlanet.Supplies > 0& THEN
      CurPlanet.Defense = CurPlanet.Defense + 1
      CurPlanet.Credits = CurPlanet.Credits - 10&
      CurPlanet.Supplies = CurPlanet.Supplies - 1&
    END IF
  CASE "H", "h"
    ShowHelpScreen 34, 36
    DrawPlanetEconFrame
    DrawPlanetEconData 0
  CASE CHR$(0) + CHR$(61)
    IF SharedInt22% > 0 AND SharedInt28%(SharedInt22%) > 0 THEN
      SharedInt24% = 5
      LoadBaseRec SharedInt28%(SharedInt22%)
      DrawBaseMainFrame
      DrawBaseDetailPanel 0
    END IF
    EXIT SUB
  CASE CHR$(0) + CHR$(62)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SharedInt24% = 3
    RunFullStarChart SharedInt8%(SharedInt22%), SharedInt9%(SharedInt22%)
    EXIT SUB
  END SELECT
  DrawPlanetEconData 1
END SUB

' -----------------------------------------------------------------------------
' HandlePlanetChartKey - Dispatch keyboard commands for planet chart navigation
' -----------------------------------------------------------------------------
SUB HandlePlanetChartKey (TextArg$)
  SELECT CASE TextArg$
  CASE CHR$(0) + CHR$(77)
    SharedInt25% = SharedInt25% + 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE CHR$(0) + CHR$(80)
    SharedInt26% = SharedInt26% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE CHR$(0) + CHR$(75)
    SharedInt25% = SharedInt25% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE CHR$(0) + CHR$(72)
    SharedInt26% = SharedInt26% + 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "8"
    SharedInt26% = SharedInt26% + 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "7"
    SharedInt26% = SharedInt26% + 1
    SharedInt25% = SharedInt25% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "9"
    SharedInt26% = SharedInt26% + 1
    SharedInt25% = SharedInt25% + 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "2"
    SharedInt26% = SharedInt26% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "1"
    SharedInt25% = SharedInt25% - 1
    SharedInt26% = SharedInt26% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "3"
    SharedInt25% = SharedInt25% + 1
    SharedInt26% = SharedInt26% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "4"
    SharedInt25% = SharedInt25% - 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "6"
    SharedInt25% = SharedInt25% + 1
    SharedInt12% = 1
    DrawPlanetStarChart 1
  CASE "5"
    DrawPlanetStarChart 1
    SharedInt12% = 0
  END SELECT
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
END SUB

' -----------------------------------------------------------------------------
' HandlePlanetScreenKey - Dispatch keyboard commands on main planet command screen
' -----------------------------------------------------------------------------
SUB HandlePlanetScreenKey (TextArg$)
  HandlePlanetChartKey TextArg$
  SELECT CASE TextArg$
  CASE "B", "b"
    DrawPlanetEconFrame
    DrawPlanetEconData 0
    SharedInt24% = 12
  CASE "R", "r"
    EditTaxRates
    DrawPlanetStarChart 2
  CASE "t", "T"
    PlanetTransporterMenu
    DrawPlanetStarChart 2
  CASE CHR$(27)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SharedInt24% = 2
    DrawMainMenuBar
    TmpStr$ = ""
    SharedInt21% = 0
  CASE CHR$(0) + CHR$(66)
    ShowStarbaseOverview
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
    DrawPlanetStarChart 2
  CASE CHR$(0) + CHR$(65)
    OrderNewStarbase
    DrawPlanetStarChart 2
  CASE CHR$(0) + CHR$(64)
    IF SharedInt22% > 0 AND SharedInt28%(SharedInt22%) > 0 THEN
      SharedInt24% = 5
      LoadBaseRec SharedInt28%(SharedInt22%)
      DrawBaseMainFrame
      DrawBaseDetailPanel 0
    END IF
  CASE CHR$(0) + CHR$(62)
    SavePlanetRec SharedInt20%(SharedInt22%)
    SharedInt24% = 3
    RunFullStarChart SharedInt8%(SharedInt22%), SharedInt9%(SharedInt22%)
    EXIT SUB
  CASE CHR$(0) + CHR$(61)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt28%(Idx%) > 0 THEN
        TmpVal2% = Idx%
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      TmpVal3% = 0
      SelectBaseDialog TmpVal3%
      IF TmpVal3% = 999 THEN
        SharedInt22% = TmpVal%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        DrawPlanetStarChart 2
        EXIT SUB
      END IF
      DrawBaseMainFrame
      DrawBaseDetailPanel 0
      SharedInt24% = 5
    END IF
    TextArg$ = ""
  CASE CHR$(0) + CHR$(59)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    TmpVal2% = 0
    FOR Idx% = 1 TO 500
      IF SharedInt19%(Idx%) > 0 THEN
        TmpVal2% = Idx%
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      SelectShipDialog 0, 0, TmpVal3%
      IF TmpVal3% = 999 THEN
        SharedInt22% = TmpVal%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        DrawPlanetStarChart 2
        EXIT SUB
      END IF
      ClearMainPane
      DrawShipNavPanel
      DrawShipDetailPanel 0
      SharedInt24% = 1
      UpdateShipChart 2
      DrawShipStarChart 0
      ClearStatusPane
    END IF
    TextArg$ = ""
  CASE "S", "s"
    SavePlanetRec SharedInt20%(SharedInt22%)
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
      TmpVal% = SharedInt22%
      SelectShipDialog SharedInt8%(SharedInt22%), SharedInt9%(SharedInt22%), TmpVal3%
      IF TmpVal3% = 999 THEN
        SharedInt22% = TmpVal%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        DrawPlanetStarChart 2
        EXIT SUB
      END IF
      ClearMainPane
      DrawShipNavPanel
      DrawShipDetailPanel 0
      SharedInt24% = 1
      UpdateShipChart 2
      DrawShipStarChart 0
      ClearStatusPane
    END IF
    TextArg$ = ""
  CASE CHR$(0) + CHR$(60)
    TmpVal% = SharedInt22%
    SavePlanetRec SharedInt20%(SharedInt22%)
    TmpVal3% = 0
    SelectPlanetDialog 0, 0, TmpVal3%
    IF TmpVal3% = 999 THEN
      SharedInt22% = TmpVal%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      DrawPlanetStarChart 2
      EXIT SUB
    END IF
    SharedInt25% = 0
    SharedInt26% = 0
    DrawPlanetDetailPanel 1
    DrawPlanetStarChart 2
    UpdatePlanetChart 0
  CASE "+", CHR$(0) + CHR$(73)
    SOUND 100, 1!
    SavePlanetRec SharedInt20%(SharedInt22%)
    Idx% = SharedInt22% + 1
    TmpVal2% = 0
    DO WHILE TmpVal2% = 0
      IF Idx% > 500 THEN
        Idx% = 1
      END IF
      IF SharedInt10%(Idx%) = CurPlayer% AND SharedInt20%(Idx%) > 0 THEN
        SharedInt22% = Idx%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        TmpVal2% = 1
      END IF
      Idx% = Idx% + 1
    LOOP
    SharedInt25% = 0
    SharedInt26% = 0
    DrawMiniStarMap 2
    DrawPlanetDetailPanel 0
    DrawPlanetStarChart 2
    UpdatePlanetChart 0
    ClearStatusPane
  CASE "-", CHR$(0) + CHR$(81)
    SOUND 100, 1!
    SavePlanetRec SharedInt20%(SharedInt22%)
    Idx% = SharedInt22% - 1
    TmpVal2% = 0
    DO WHILE TmpVal2% = 0
      IF Idx% < 1 THEN
        Idx% = 500
      END IF
      IF SharedInt10%(Idx%) = CurPlayer% AND SharedInt20%(Idx%) > 0 THEN
        SharedInt22% = Idx%
        LoadPlanetRec SharedInt20%(SharedInt22%)
        TmpVal2% = 1
      END IF
      Idx% = Idx% - 1
    LOOP
    SharedInt25% = 0
    SharedInt26% = 0
    DrawMiniStarMap 2
    DrawPlanetDetailPanel 0
    DrawPlanetStarChart 2
    UpdatePlanetChart 0
    ClearStatusPane
  CASE "X", "x"
    IF SharedInt43% > 0 AND SharedInt10%(SharedInt43%) = CurPlayer% AND SharedInt20%(SharedInt43%) > 0 THEN
      SavePlanetRec SharedInt20%(SharedInt22%)
      SharedInt22% = SharedInt43%
      LoadPlanetRec SharedInt20%(SharedInt22%)
      SharedInt25% = 0
      SharedInt26% = 0
      DrawMiniStarMap 2
      DrawPlanetDetailPanel 0
      DrawPlanetStarChart 2
      UpdatePlanetChart 0
      ClearStatusPane
    END IF
  CASE "V", "v"
    ShowVisualScan 2
    DrawPlanetStarChart 2
  CASE "L", "l"
    ListShipsAtPoint 2
    DrawPlanetStarChart 2
  CASE "f", "F"
    EditFriendlyCode 2
  CASE "h", "H"
    ShowHelpScreen 39, 41
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
  END SELECT
END SUB

' -----------------------------------------------------------------------------
' HandleTubeBuildKey - Dispatch keyboard commands on torpedo launcher build screen
' -----------------------------------------------------------------------------
SUB HandleTubeBuildKey (TextArg$)
  SELECT CASE TextArg$
  CASE "h", "H"
    ShowHelpScreen 11, 13
    DrawTubeBuildFrame
    DrawTubeBuildPanel 0
  CASE CHR$(27)
    IF CurBase.BuildTorpType > 0 THEN
      LoadTorpSpec CurBase.BuildTorpType
    END IF
    DrawShipBuildFrame
    RunShipAssembly 0
    SharedInt24% = 6
  CASE CHR$(0) + CHR$(72)
    IF SharedInt31% > 1 THEN
      SharedInt31% = SharedInt31% - 1
    END IF
    DrawTubeBuildPanel 1
  CASE CHR$(0) + CHR$(80)
    SharedInt31% = SharedInt31% + 1
    DrawTubeBuildPanel 1
  CASE "+"
    GOSUB SubLoc3
  CASE CHR$(0) + CHR$(65)
    IF CurBase.BuildTorpType > 0 THEN
      LoadTorpSpec CurBase.BuildTorpType
    END IF
    SharedInt33% = 0
    DrawHullBuildFrame
    DrawHullBuildPanel 0
    SharedInt24% = 7
  CASE CHR$(0) + CHR$(66)
    IF CurBase.BuildTorpType > 0 THEN
      LoadTorpSpec CurBase.BuildTorpType
    END IF
    DrawEngineBuildFrame
    DrawEngineBuildPanel 0
    SharedInt24% = 8
  CASE CHR$(0) + CHR$(67)
    IF CurBase.BuildTorpType > 0 THEN
      LoadTorpSpec CurBase.BuildTorpType
    END IF
    DrawBeamBuildFrame
    DrawBeamBuildPanel 0
    SharedInt24% = 9
  END SELECT
  EXIT SUB
SubLoc3:
  IF SharedInt32% > 0 AND SharedInt32% < 11 THEN
    LoadTorpSpec SharedInt32%
    IF CurTorp.TechLevel <= CurBase.TorpTech AND CurTorp.CostTrit <= CurPlanet.SurfTrit AND CurTorp.CostDur <= CurPlanet.SurfDur AND CurTorp.CostMoly <= CurPlanet.SurfMoly AND CurTorp.TubeCost <= CurPlanet.Credits THEN
      CurBase.TubeStock(SharedInt32%) = CurBase.TubeStock(SharedInt32%) + 1
      CurPlanet.Credits = CurPlanet.Credits - CurTorp.TubeCost
      CurPlanet.SurfMoly = CurPlanet.SurfMoly - CurTorp.CostMoly
      CurPlanet.SurfDur = CurPlanet.SurfDur - CurTorp.CostDur
      CurPlanet.SurfTrit = CurPlanet.SurfTrit - CurTorp.CostTrit
      SOUND 2000, 1!
      DrawTubeBuildPanel 1
      LINE (200, 235)-(249, 255), 0, BF
      TextArg$ = LTRIM$(STR$(CurBase.TubeStock(SharedInt32%)))
      SharedInt2% = 15
      DrawVectorText TextArg$, 201, 235
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' NativeRaceName$ - Return native race name for native type code 0..9
' -----------------------------------------------------------------------------
FUNCTION NativeRaceName$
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
  NativeRaceName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' NativeGovName$ - Return native government name for government code 0..9
' -----------------------------------------------------------------------------
FUNCTION NativeGovName$
  SELECT CASE CurPlanet.NativeGov
  CASE 0
    TmpStr$ = "None"
  CASE 1
    TmpStr$ = "Anarchy"
  CASE 2
    TmpStr$ = "Pre-Tribal"
  CASE 3
    TmpStr$ = "Early-Tribal"
  CASE 4
    TmpStr$ = "Tribal"
  CASE 5
    TmpStr$ = "Feudal"
  CASE 6
    TmpStr$ = "Monarchy"
  CASE 7
    TmpStr$ = "Representative"
  CASE 8
    TmpStr$ = "Participatory"
  CASE 9
    TmpStr$ = "Unity"
  END SELECT
  NativeGovName$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' DrawHullBuildPanel - Render hull build costs, stock, and planet mineral totals
' -----------------------------------------------------------------------------
SUB DrawHullBuildPanel (Arg%)
  STATIC ModInt35%, ModInt36%(), ModInt37%, ModInt38%
  DIM Spare%, Spare2%
  IF ModInt37% = 0 THEN
    ModInt37% = 1
    DIM ModInt36%(20)
  END IF
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 20
      ModInt36%(Idx%) = 2
    NEXT Idx%
    ModInt35% = 0
    SharedInt33% = 0
  END IF
  GOSUB SubLoc4
  GOSUB SubLoc5
  IF TmpVal% <> ModInt38% THEN
    FOR Idx% = 1 TO 20
      ModInt36%(Idx%) = 2
    NEXT Idx%
    LINE (2, 37)-(249, 409), 0, BF
    Arg% = 0
    ModInt38% = TmpVal%
  END IF
  IF TmpVal% < 1 THEN
    LINE (2, 37)-(249, 409), 0, BF
    ClearStatusPane
    GOSUB SubLoc6
    EXIT SUB
  END IF
  IF SharedInt31% > TmpVal% THEN
    SharedInt31% = TmpVal%
  END IF
  IF SharedInt31% < 1 THEN
    SharedInt31% = 1
  END IF
  GOSUB SubLoc7
  LoadHullSpec SharedInt29%(SharedInt32%)
  LoadResourcePic 260, 40, CurHull.PicId, 0, Arg%, 1
  SharedInt33% = CurHull.PicId
  IF ModInt35% <> SharedInt32% OR Arg% = 0 THEN
    ModInt35% = SharedInt32%
    LOCATE 10, 41
    PRINT SPACE$(30);
    LOCATE 10, 41
    COLOR 10
    PRINT CurHull.HullName;
    LOCATE 11, 53
    PRINT SPACE$(20);
    LOCATE 11, 53
    PRINT CurHull.Mass; " Kiloton's";
    LOCATE 12, 53
    PRINT SPACE$(20);
    LOCATE 12, 53
    PRINT CurHull.MaxFuel; " Kiloton's";
    LOCATE 13, 53
    PRINT SPACE$(20);
    LOCATE 13, 53
    PRINT CurHull.MaxCargo; " Kiloton's";
    LOCATE 16, 41
    PRINT SPACE$(30);
    LOCATE 16, 41
    IF CurHull.MaxBeams <> 1 THEN
      PRINT CurHull.MaxBeams; " Banks Max (beam weapon)";
    ELSE
      PRINT "1 Bank Max (beam weapon)";
    END IF
    LOCATE 17, 41
    PRINT SPACE$(30);
    LOCATE 17, 41
    IF CurHull.MaxBays > 0 THEN
      IF CurHull.MaxBays > 1 THEN
        PRINT CurHull.MaxBays; " Fighter Bays";
      ELSE
        PRINT " 1 Fighter Bay";
      END IF
    ELSE
      IF CurHull.MaxTorps > 1 THEN
        PRINT CurHull.MaxTorps; " Torpedo Launchers";
      ELSE
        IF CurHull.MaxTorps = 1 THEN
          PRINT " 1 Torpedo Launcher";
        END IF
      END IF
    END IF
    LOCATE 20, 41
    PRINT SPACE$(20);
    LOCATE 20, 41
    PRINT CurHull.CostCredits; " MegaCredits";
    LOCATE 21, 51
    PRINT SPACE$(10);
    LOCATE 21, 51
    PRINT CurHull.CostTrit; " kt's";
    LOCATE 22, 51
    PRINT SPACE$(10);
    LOCATE 22, 51
    PRINT CurHull.CostDur; " kt's";
    LOCATE 23, 51
    PRINT SPACE$(10);
    LOCATE 23, 51
    PRINT CurHull.CostMoly; " kt's";
    LOCATE 4, 64
    PRINT SPACE$(16);
    LOCATE 4, 64
    PRINT CurHull.TechLevel; " (this hull)";
    LOCATE 5, 65
    PRINT SPACE$(6);
    LOCATE 5, 65
    SELECT CASE CurHull.MaxEngines
    CASE 1
      TmpStr$ = "ONE"
    CASE 2
      TmpStr$ = "TWO"
    CASE 3
      TmpStr$ = "THREE"
    CASE 4
      TmpStr$ = "FOUR"
    CASE 5
      TmpStr$ = "FIVE"
    CASE 6
      TmpStr$ = "SIX"
    CASE 7
      TmpStr$ = "SEVEN"
    CASE 8
      TmpStr$ = "EIGHT"
    CASE 9
      TmpStr$ = "NINE"
    CASE 10
      TmpStr$ = "TEN"
    END SELECT
    PRINT TmpStr$;
    LOCATE 6, 64
    PRINT SPACE$(8);
    LOCATE 6, 64
    PRINT CurHull.MaxCrew;
  END IF
  TmpStr$ = STR$(CurBase.HullStock(SharedInt32%))
  SharedInt2% = 15
  LINE (475, 109)-(550, 125), 0, BF
  DrawVectorText TmpStr$, 470, 109
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc7:
  TmpVal2% = 4
  COLOR 8
  TmpVal% = 0
  FOR Idx% = 1 TO 20
    IF ModInt36%(Idx%) > 0 AND SharedInt29%(Idx%) > 0 THEN
      LoadHullSpec SharedInt29%(Idx%)
      GOSUB SubLoc8
      IF TmpVal3% = 1 THEN
        LOCATE TmpVal2%, 2
        TmpVal% = TmpVal% + 1
        IF SharedInt31% = TmpVal% THEN
          COLOR 10
          PRINT SPACE$(29);
          LOCATE TmpVal2%, 2
          PRINT CurHull.HullName;
          SharedInt32% = Idx%
          ModInt36%(SharedInt32%) = 2
        ELSE
          IF ModInt36%(Idx%) = 2 THEN
            COLOR 8
            PRINT SPACE$(29);
            LOCATE TmpVal2%, 2
            PRINT CurHull.HullName;
            ModInt36%(Idx%) = 1
          END IF
        END IF
        TmpVal2% = TmpVal2% + 1
      ELSE
        ModInt36%(Idx%) = 0
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc5:
  TmpVal% = 0
  FOR Idx% = 1 TO 20
    IF SharedInt29%(Idx%) > 0 THEN
      LoadHullSpec SharedInt29%(Idx%)
      GOSUB SubLoc8
      IF TmpVal3% = 1 THEN
        TmpVal% = TmpVal% + 1
        SharedInt32% = Idx%
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc8:
  TmpVal3% = 0
  IF CurHull.TechLevel <= CurBase.HullTech THEN
    IF CurHull.CostTrit <= CurPlanet.SurfTrit THEN
      IF CurHull.CostDur <= CurPlanet.SurfDur THEN
        IF CurHull.CostMoly <= CurPlanet.SurfMoly THEN
          IF CurHull.CostCredits <= CurPlanet.Credits THEN
            TmpVal3% = 1
          ELSE
            TmpVal4% = 1
          END IF
        ELSE
          TmpVal5% = 1
        END IF
      ELSE
        TmpVal6% = 1
      END IF
    ELSE
      TmpVal7% = 1
    END IF
  END IF
  RETURN
SubLoc6:
  COLOR 12
  LOCATE 10, 2
  PRINT "You are unable to build";
  LOCATE 11, 2
  PRINT "any more hulls. You have a";
  LOCATE 12, 2
  PRINT "shortage of ";
  TmpVal2% = 14
  LOCATE TmpVal2%, 4
  IF TmpVal7% = 1 THEN
    PRINT "Tritanium";
    TmpVal2% = TmpVal2% + 1
    LOCATE TmpVal2%, 4
  END IF
  IF TmpVal6% = 1 THEN
    PRINT "Duranium";
    TmpVal2% = TmpVal2% + 1
    LOCATE TmpVal2%, 4
  END IF
  IF TmpVal5% = 1 THEN
    PRINT "Molybdenum";
    TmpVal2% = TmpVal2% + 1
    LOCATE TmpVal2%, 4
  END IF
  IF TmpVal4% = 1 THEN
    PRINT "Credits"
  END IF
  RETURN
SubLoc4:
  IF Arg% = 1 AND TmpVal8% = CurPlanet.Credits THEN
    TmpVal8% = CurPlanet.Credits
    RETURN
  END IF
  COLOR 10
  LOCATE 20, 64
  PRINT SPACE$(15);
  LOCATE 20, 64
  PRINT CurPlanet.Credits; " MC";
  LOCATE 21, 64
  PRINT SPACE$(15);
  LOCATE 21, 64
  PRINT CurPlanet.SurfTrit; " kt's";
  LOCATE 22, 64
  PRINT SPACE$(15);
  LOCATE 22, 64
  PRINT CurPlanet.SurfDur; " kt's";
  LOCATE 23, 64
  PRINT SPACE$(15);
  LOCATE 23, 64
  PRINT CurPlanet.SurfMoly; " kt's";
  RETURN
END SUB

' -----------------------------------------------------------------------------
' CalcMaxStructures% - Compute max mines/factories/defense allowed by population
' -----------------------------------------------------------------------------
FUNCTION CalcMaxStructures%
  TmpVal% = (CurPlanet.Temp + SharedInt22%) MOD 14
  SELECT CASE TmpVal%
  CASE 0
    TmpVal2% = 1
  CASE 1
    TmpVal2% = 39
  CASE 2
    TmpVal2% = 40
  CASE 3
    TmpVal2% = 41
  CASE 4
    TmpVal2% = 42
  CASE 5
    TmpVal2% = 2
  CASE 6
    TmpVal2% = 3
  CASE 7
    TmpVal2% = 4
  CASE 8
    TmpVal2% = 24
  CASE 9
    TmpVal2% = 25
  CASE 10
    TmpVal2% = 26
  CASE 11
    TmpVal2% = 27
  CASE 12
    TmpVal2% = 43
  CASE ELSE
    TmpVal2% = 28
  END SELECT
  CalcMaxStructures% = TmpVal2%
END FUNCTION

' -----------------------------------------------------------------------------
' DrawPlanetStarChart - Render local star chart centered on current planet
' -----------------------------------------------------------------------------
SUB DrawPlanetStarChart (Arg%)
  STATIC ModInt39%, ModInt40%
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  IF SharedInt36% = 1 THEN
    SharedInt36% = 0
    TmpVal% = SharedInt8%(SharedInt22%) + SharedInt25%
    TmpVal2% = SharedInt9%(SharedInt22%) + SharedInt26%
    TmpVal3% = 1000
    TmpVal4% = 0
    FOR Idx% = 1 TO 500
      RecPos& = SharedInt8%(Idx%) - TmpVal%
      RecPos2& = SharedInt9%(Idx%) - TmpVal2%
      RecPos4& = SharedInt8%(Idx%) - SharedInt8%(SharedInt22%)
      RecPos3& = SharedInt9%(Idx%) - SharedInt9%(SharedInt22%)
      IF ABS(RecPos4&) < 165& AND ABS(RecPos3&) < 145& THEN
        TmpVal5% = SQR(RecPos& ^ 2# + RecPos2& ^ 2#)
        IF TmpVal5% < TmpVal3% THEN
          TmpVal3% = TmpVal5%
          TmpVal4% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal4% > 0 THEN
      SharedInt25% = SharedInt8%(TmpVal4%) - SharedInt8%(SharedInt22%)
      SharedInt26% = SharedInt9%(TmpVal4%) - SharedInt9%(SharedInt22%)
    END IF
  END IF
  IF SharedInt36% = 2 THEN
    SharedInt36% = 0
    TmpVal% = SharedInt8%(SharedInt22%) + SharedInt25%
    TmpVal2% = SharedInt9%(SharedInt22%) + SharedInt26%
    TmpVal3% = 1000
    TmpVal4% = 0
    FOR Idx% = 1 TO 500
      RecPos& = SharedInt13%(Idx%) - TmpVal%
      RecPos2& = SharedInt14%(Idx%) - TmpVal2%
      RecPos4& = SharedInt8%(SharedInt22%) - SharedInt13%(Idx%)
      RecPos3& = SharedInt9%(SharedInt22%) - SharedInt14%(Idx%)
      IF ABS(RecPos4&) < 165& AND ABS(RecPos3&) < 145& THEN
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
      SharedInt25% = SharedInt13%(TmpVal4%) - SharedInt8%(SharedInt22%)
      SharedInt26% = SharedInt14%(TmpVal4%) - SharedInt9%(SharedInt22%)
    END IF
  END IF
  IF Arg% = 2 THEN
    LINE (300, 1)-(639, 300), 0, BF
    LINE (300, 1)-(639, 300), 7, B
  END IF
  LINE (470, 150)-(ModInt39% + 470, 150 - ModInt40%), 0
  CIRCLE (ModInt39% + 470, 150 - ModInt40%), 4!, 0
  LINE (470, 150)-(SharedInt25% + 470, 150 - SharedInt26%), 10
  CIRCLE (SharedInt25% + 470, 150 - SharedInt26%), 4!, 10
  CIRCLE (470, 150), 4!, 9
  ModInt39% = SharedInt25%
  ModInt40% = SharedInt26%
  TmpVal4% = 0
  FOR Idx% = 1 TO 50
    TmpVal7% = SharedInt8%(SharedInt17%(Idx%)) - SharedInt8%(SharedInt22%)
    TmpVal8% = SharedInt9%(SharedInt17%(Idx%)) - SharedInt9%(SharedInt22%)
    IF ABS(TmpVal7%) < 165 AND ABS(TmpVal8%) < 145 THEN
      PSET (TmpVal7% + 469, 150 - TmpVal8%), 15
      PSET (TmpVal7% + 470, 150 - TmpVal8%), 15
      IF SharedInt10%(SharedInt17%(Idx%)) = CurPlayer% THEN
        CIRCLE (TmpVal7% + 470, 150 - TmpVal8%), 4!, 9
      END IF
      IF SharedInt25% = TmpVal7% AND SharedInt26% = TmpVal8% AND TmpVal4% = 0 THEN
        IF SharedInt25% <> 0 AND SharedInt26% <> 0 THEN
          SOUND 2500, 1!
        END IF
        UpdatePlanetChart 1
        TmpVal4% = -1
        CIRCLE (SharedInt25% + 470, 150 - SharedInt26%), 4!, 14
        IF SharedInt10%(SharedInt17%(Idx%)) = CurPlayer% AND SharedInt17%(Idx%) <> SharedInt22% THEN
          SharedInt3% = 2
          SharedInt2% = 10
          SharedInt4% = 2
          SharedInt5% = 11
          DrawVectorText "X", 275, 120
          SharedInt43% = SharedInt17%(Idx%)
        ELSE
          SharedInt3% = 2
          SharedInt2% = 8
          SharedInt4% = 2
          SharedInt5% = 11
          DrawVectorText "X", 275, 120
          SharedInt43% = 0
        END IF
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 50
    TmpVal7% = SharedInt13%(SharedInt18%(Idx%)) - SharedInt8%(SharedInt22%)
    TmpVal8% = SharedInt14%(SharedInt18%(Idx%)) - SharedInt9%(SharedInt22%)
    IF ABS(TmpVal7%) < 165 AND ABS(TmpVal8%) < 145 THEN
      IF SharedInt27%(SharedInt18%(Idx%)) <> 1 THEN
        IF SharedInt15%(SharedInt18%(Idx%)) = CurPlayer% THEN
          IF SharedInt27%(SharedInt18%(Idx%)) = 2 THEN
            CIRCLE (TmpVal7% + 470, 150 - TmpVal8%), 5!, 10
          ELSE
            PSET (TmpVal7% + 469, 150 - TmpVal8%), 10
            PSET (TmpVal7% + 470, 150 - TmpVal8%), 10
          END IF
        ELSE
          PSET (TmpVal7% + 469, 150 - TmpVal8%), 12
          PSET (TmpVal7% + 470, 150 - TmpVal8%), 12
        END IF
      END IF
      IF TmpVal7% = SharedInt25% AND TmpVal8% = SharedInt26% AND TmpVal4% = 0 THEN
        IF SharedInt25% <> 0 AND SharedInt26% <> 0 THEN
          SOUND 1700, 1!
        END IF
        UpdatePlanetChart 1
        TmpVal4% = -1
        CIRCLE (SharedInt25% + 470, 150 - SharedInt26%), 4!, 14
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' UpdatePlanetChart - Redraw planet star chart cursor and nearby object readout
' -----------------------------------------------------------------------------
SUB UpdatePlanetChart (Arg%)
  STATIC ModStr11$, ModStr12$, ModInt41%, ModInt42%
  IF Arg% = 0 THEN
    ModStr11$ = ""
    ModStr12$ = ""
  END IF
  SharedInt3% = 1
  SharedInt2% = 10
  SharedInt4% = 0
  TmpStr$ = "Deep Space"
  FOR Idx% = 1 TO 500
    TmpVal% = SharedInt8%(Idx%) - SharedInt8%(SharedInt22%)
    TmpVal2% = SharedInt9%(Idx%) - SharedInt9%(SharedInt22%)
    IF SharedInt25% = TmpVal% AND SharedInt26% = TmpVal2% THEN
      TmpStr$ = GetPlanetName$(Idx%)
      TmpVal3% = -1
    END IF
  NEXT Idx%
  IF TmpVal3% = 0 THEN
    FOR Idx% = 1 TO SharedInt35%
      TmpVal% = TargetList(Idx%).PosX - SharedInt8%(SharedInt22%)
      TmpVal4% = TargetList(Idx%).PosY
      TmpVal2% = TmpVal4% - SharedInt9%(SharedInt22%)
      IF SharedInt25% = TmpVal% AND SharedInt26% = TmpVal2% THEN
        TmpStr$ = TargetList(Idx%).ShipName
        TmpVal3% = -1
      END IF
    NEXT Idx%
    IF TmpVal3% = 0 THEN
      FOR Idx% = 1 TO 500
        TmpVal% = SharedInt13%(Idx%) - SharedInt8%(SharedInt22%)
        TmpVal2% = SharedInt14%(Idx%) - SharedInt9%(SharedInt22%)
        IF SharedInt25% = TmpVal% AND SharedInt26% = TmpVal2% AND SharedInt15%(Idx%) > 0 THEN
          TmpStr$ = "A " + GetRaceName$(SharedInt15%(Idx%), 3) + " ship"
          TmpVal3% = -1
          IF SharedInt15%(Idx%) = CurPlayer% AND SharedInt19%(Idx%) > 0 THEN
            LoadShipRec SharedInt19%(Idx%)
            SharedInt21% = Idx%
            TmpStr$ = LTRIM$(RTRIM$(CurShip.ShipName))
          END IF
        END IF
      NEXT Idx%
    END IF
  END IF
  TmpStr$ = LTRIM$(RTRIM$(TmpStr$))
  IF TmpStr$ <> ModStr11$ THEN
    SharedInt5% = 11
    IF SharedInt24% = 5 THEN
      SharedInt5% = 13
    END IF
    DrawBarHook ModInt41%, 405, 305
    ModInt41% = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 405, 305
    ModStr11$ = TmpStr$
  END IF
  TmpVal5% = SQR(SharedInt25% ^ 2! + SharedInt26% ^ 2!) * 100
  TmpVal6% = TmpVal5% \ 100
  TmpStr2$ = LTRIM$(STR$(TmpVal5% \ 100))
  TmpStr3$ = "0" + LTRIM$(STR$(TmpVal5% - (TmpVal5% \ 100) * 100))
  TmpStr4$ = RIGHT$(TmpStr3$, 2)
  TmpStr$ = TmpStr2$ + "." + TmpStr4$ + " Light Years"
  IF TmpStr$ <> ModStr12$ THEN
    SharedInt5% = 11
    IF SharedInt24% = 5 THEN
      SharedInt5% = 13
    END IF
    DrawBarHook ModInt42%, 405, 325
    ModInt42% = IsValidChar%(TmpStr$)
    DrawVectorText TmpStr$, 405, 325
    ModStr12$ = TmpStr$
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawPlanetMainFrame - Draw main planet overview frame and labels
' -----------------------------------------------------------------------------
SUB DrawPlanetMainFrame
  SharedInt2% = 7
  SharedInt5% = 11
  SharedInt3% = 0
  SharedInt4% = 0
  ClearMainPane
  CLS
  LINE (1, 1)-(639, 479), 11, BF
  LINE (1, 1)-(639, 479), 7, B
  LINE (300, 1)-(639, 300), 0, BF
  LINE (300, 1)-(639, 300), 7, B
  LINE (300, 300)-(639, 479), 7, B
  SharedInt2% = 7
  DrawVectorText "Mineral Mines:", 10, 160
  DrawVectorText "Factories:", 10, 180
  DrawVectorText "Defense:", 10, 200
  DrawVectorText "Neutronium:", 10, 220
  DrawVectorText "Tritanium:", 10, 240
  DrawVectorText "Duranium:", 10, 260
  DrawVectorText "Molybdenum:", 10, 280
  DrawVectorText "Supplies:", 10, 300
  DrawVectorText "Native race:", 10, 320
  DrawVectorText "Government:", 10, 340
  DrawVectorText "Native population:", 10, 360
  DrawVectorText "Native tax rate:", 10, 380
  DrawVectorText "Natives are:", 10, 400
  DrawVectorText "Colony population:", 10, 420
  DrawVectorText "Colonists tax rate:", 10, 440
  DrawVectorText "Colonists are:", 10, 460
  DrawVectorText "Scan:", 310, 305
  DrawVectorText "Distance:", 310, 325
  DrawVectorText "Friendly code:", 310, 350
  DrawVectorText "Funds:", 310, 375
  SharedInt3% = 2
  SharedInt2% = 0
  SharedInt4% = 2
  SharedInt5% = 8
  DrawVectorText "R", 275, 445
  DrawVectorText "T", 275, 260
  DrawVectorText "B", 275, 180
  DrawVectorText "F", 615, 350
  DrawVectorText "L", 275, 60
  DrawVectorText "V", 275, 90
  DrawVectorText "F2", 230, 120
  DrawVectorText "F4", 10, 100
  DrawVectorText "F1", 60, 100
  DrawVectorText "H", 230, 60
  DrawVectorText "S", 230, 90
  DrawVectorText "Esc", 10, 130
  DrawVectorText "F3", 60, 130
  DrawVectorText "< F8 = Mining Survey >", 315, 440
END SUB

' -----------------------------------------------------------------------------
' DrawPlanetDetailPanel - Render planet minerals, population, natives, and climate
' -----------------------------------------------------------------------------
SUB DrawPlanetDetailPanel (Arg%)
  STATIC ModLong8&(), ModInt43%(), ModInt44%, ModStr13$, ModInt45%
  IF ModInt44% = 0 THEN
    DIM ModLong8&(1 TO 22)
    DIM ModInt43%(1 TO 22)
    ModInt44% = 1
  END IF
  SharedInt5% = 11
  IF Arg% = 0 THEN
    FOR Idx% = 1 TO 22
      ModLong8&(Idx%) = -1&
    NEXT Idx%
    ModStr13$ = ""
  END IF
  SharedInt2% = 14
  SharedInt3% = 0
  SharedInt4% = 0
  IF ModLong8&(1) <> SharedInt22% THEN
    DrawBarHook ModInt43%(1), 10, 5
    TmpStr$ = GetPlanetName$(SharedInt22%)
    DrawVectorText TmpStr$, 10, 5
    ModLong8&(1) = SharedInt22%
    ModInt43%(1) = IsValidChar%(TmpStr$)
  END IF
  SharedInt2% = 15
  IF ModLong8&(2) <> CurPlanet.Temp THEN
    DrawBarHook ModInt43%(2), 10, 27
    TmpStr$ = ClimateDesc$
    DrawVectorText TmpStr$, 10, 27
    ModLong8&(2) = CurPlanet.Temp
    ModInt43%(2) = IsValidChar%(TmpStr$)
  END IF
  SharedInt3% = 2
  SharedInt2% = 14
  IF ModLong8&(3) <> SharedInt22% THEN
    LINE (5, 55)-(95, 85), 11, BF
    TmpStr$ = "#" + STR$(SharedInt22%)
    DrawVectorText TmpStr$, 10, 65
    ModLong8&(3) = SharedInt22%
  END IF
  SharedInt2% = 10
  SharedInt3% = 1
  IF ModLong8&(4) <> CurPlanet.Mines THEN
    DrawBarHook ModInt43%(4), 150, 160
    TmpStr$ = LTRIM$(STR$(CurPlanet.Mines))
    DrawVectorText TmpStr$, 150, 160
    ModInt43%(4) = IsValidChar%(TmpStr$)
    ModLong8&(4) = CurPlanet.Mines
  END IF
  IF ModLong8&(5) <> CurPlanet.Factories THEN
    DrawBarHook ModInt43%(5), 150, 180
    TmpStr$ = LTRIM$(STR$(CurPlanet.Factories))
    DrawVectorText TmpStr$, 150, 180
    ModInt43%(5) = IsValidChar%(TmpStr$)
    ModLong8&(5) = CurPlanet.Factories
  END IF
  IF ModLong8&(6) <> CurPlanet.Defense THEN
    DrawBarHook ModInt43%(6), 150, 200
    TmpStr$ = LTRIM$(STR$(CurPlanet.Defense))
    DrawVectorText TmpStr$, 150, 200
    ModInt43%(6) = IsValidChar%(TmpStr$)
    ModLong8&(6) = CurPlanet.Defense
  END IF
  IF ModLong8&(7) <> CurPlanet.SurfNeut THEN
    DrawBarHook ModInt43%(7), 130, 220
    TmpStr$ = LTRIM$(STR$(CurPlanet.SurfNeut)) + " KT's"
    DrawVectorText TmpStr$, 130, 220
    ModInt43%(7) = IsValidChar%(TmpStr$)
    ModLong8&(7) = CurPlanet.SurfNeut
  END IF
  IF ModLong8&(8) <> CurPlanet.SurfTrit THEN
    DrawBarHook ModInt43%(8), 130, 240
    TmpStr$ = LTRIM$(STR$(CurPlanet.SurfTrit)) + " KT's"
    DrawVectorText TmpStr$, 130, 240
    ModInt43%(8) = IsValidChar%(TmpStr$)
    ModLong8&(8) = CurPlanet.SurfTrit
  END IF
  IF ModLong8&(9) <> CurPlanet.SurfDur THEN
    DrawBarHook ModInt43%(9), 130, 260
    TmpStr$ = LTRIM$(STR$(CurPlanet.SurfDur)) + " KT's"
    DrawVectorText TmpStr$, 130, 260
    ModInt43%(9) = IsValidChar%(TmpStr$)
    ModLong8&(9) = CurPlanet.SurfDur
  END IF
  IF ModLong8&(10) <> CurPlanet.SurfMoly THEN
    DrawBarHook ModInt43%(10), 130, 280
    TmpStr$ = LTRIM$(STR$(CurPlanet.SurfMoly)) + " KT's"
    DrawVectorText TmpStr$, 130, 280
    ModInt43%(10) = IsValidChar%(TmpStr$)
    ModLong8&(10) = CurPlanet.SurfMoly
  END IF
  IF ModLong8&(11) <> CurPlanet.Supplies THEN
    DrawBarHook ModInt43%(11), 130, 300
    TmpStr$ = LTRIM$(STR$(CurPlanet.Supplies)) + " KT's"
    DrawVectorText TmpStr$, 130, 300
    ModInt43%(11) = IsValidChar%(TmpStr$)
    ModLong8&(11) = CurPlanet.Supplies
  END IF
  IF ModLong8&(12) <> CurPlanet.NativeRace THEN
    LINE (1, 319)-(300, 319), 7
    TmpStr$ = NativeRaceName$
    DrawBarHook ModInt43%(12), 130, 320
    IF CurPlanet.NativeClans > 0& THEN
      DrawVectorText TmpStr$, 130, 320
    END IF
    ModInt43%(12) = IsValidChar%(TmpStr$)
    ModLong8&(12) = CurPlanet.NativeRace
  END IF
  IF ModLong8&(13) <> CurPlanet.NativeGov THEN
    TmpStr$ = NativeGovName$
    DrawBarHook ModInt43%(13), 130, 340
    IF CurPlanet.NativeClans > 0& THEN
      DrawVectorText TmpStr$, 130, 340
    END IF
    ModInt43%(13) = IsValidChar%(TmpStr$)
    ModLong8&(13) = CurPlanet.NativeGov
  END IF
  IF ModLong8&(14) <> CurPlanet.NativeClans THEN
    DrawBarHook ModInt43%(14), 180, 360
    TmpStr$ = LTRIM$(STR$(CurPlanet.NativeClans)) + "00"
    IF CurPlanet.NativeClans > 0& THEN
      DrawVectorText TmpStr$, 180, 360
    END IF
    ModInt43%(14) = IsValidChar%(TmpStr$)
    ModLong8&(14) = CurPlanet.NativeClans
  END IF
  IF ModLong8&(15) <> CurPlanet.NativeTax THEN
    DrawBarHook ModInt43%(15), 200, 380
    IF CurPlanet.NativeClans > 0& THEN
      TmpStr$ = LTRIM$(STR$(CurPlanet.NativeTax)) + " %"
      DrawVectorText TmpStr$, 200, 380
    END IF
    ModInt43%(15) = IsValidChar%(TmpStr$)
    ModLong8&(15) = CurPlanet.NativeTax
  END IF
  IF ModLong8&(16) <> CurPlanet.NativeHappy THEN
    DrawBarHook ModInt43%(16), 140, 400
    TmpVal% = CurPlanet.NativeHappy
    TmpStr$ = HappinessDesc$(TmpVal%)
    IF CurPlanet.NativeClans > 0& THEN
      DrawVectorText TmpStr$, 140, 400
    END IF
    SharedInt2% = 10
    ModInt43%(16) = IsValidChar%(TmpStr$)
    ModLong8&(16) = CurPlanet.NativeHappy
  END IF
  IF ModLong8&(17) <> CurPlanet.ColClans THEN
    DrawBarHook ModInt43%(17), 180, 420
    LINE (1, 419)-(300, 419), 7
    TmpStr$ = LTRIM$(STR$(CurPlanet.ColClans)) + "00"
    DrawVectorText TmpStr$, 180, 420
    ModInt43%(17) = IsValidChar%(TmpStr$)
    ModLong8&(17) = CurPlanet.ColClans
  END IF
  IF ModLong8&(18) <> CurPlanet.ColTax THEN
    DrawBarHook ModInt43%(18), 200, 440
    TmpStr$ = LTRIM$(STR$(CurPlanet.ColTax)) + " %"
    DrawVectorText TmpStr$, 200, 440
    ModInt43%(18) = IsValidChar%(TmpStr$)
    ModLong8&(18) = CurPlanet.ColTax
  END IF
  IF ModLong8&(19) <> CurPlanet.ColHappy THEN
    DrawBarHook ModInt43%(19), 140, 460
    TmpVal% = CurPlanet.ColHappy
    TmpStr$ = HappinessDesc$(TmpVal%)
    DrawVectorText TmpStr$, 140, 460
    SharedInt2% = 10
    ModInt43%(19) = IsValidChar%(TmpStr$)
    ModLong8&(19) = CurPlanet.ColHappy
  END IF
  IF CurPlanet.FriendlyCode <> ModStr13$ THEN
    DrawBarHook ModInt45%, 450, 350
    TmpStr$ = CurPlanet.FriendlyCode
    ModInt45% = IsValidChar%(TmpStr$)
    ModStr13$ = TmpStr$
    LINE (300, 344)-(611, 344), 7
    LINE (300, 369)-(611, 369), 7
    DrawVectorText TmpStr$, 450, 350
  END IF
  IF ModLong8&(20) <> CurPlanet.Credits THEN
    DrawBarHook ModInt43%(20), 380, 375
    TmpStr$ = LTRIM$(STR$(CurPlanet.Credits)) + " Megacredits"
    DrawVectorText TmpStr$, 380, 375
    ModInt43%(20) = IsValidChar%(TmpStr$)
    ModLong8&(20) = CurPlanet.Credits
    LINE (300, 400)-(639, 400), 7
  END IF
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt2% = 0
  SharedInt5% = 8
  IF ModLong8&(21) <> SGN(SharedInt28%(SharedInt22%)) + CurPlanet.BuildBase THEN
    IF SharedInt28%(SharedInt22%) THEN
      LINE (350, 404)-(630, 430), 11, BF
      DrawVectorText "< F6 = Starbase >", 315, 410
    ELSEIF CurPlanet.BuildBase = 0 THEN
      LINE (350, 404)-(630, 430), 11, BF
      DrawVectorText "< F7 = Build Starbase >", 315, 410
    ELSE
      LINE (350, 404)-(630, 430), 11, BF
      SharedInt2% = 10
      DrawVectorText "Starbase under construction", 315, 410
    END IF
    ModLong8&(21) = SGN(SharedInt28%(SharedInt22%)) + CurPlanet.BuildBase
  END IF
  TmpVal2% = CalcMaxStructures%
  IF ModLong8&(22) <> TmpVal2% THEN
    LoadResourcePic 100, 55, TmpVal2%, 1, Arg%, 1
    DrawPlanetPicFrame
    ModLong8&(22) = TmpVal2%
  END IF
  IF ModInt43%(22) <> CurPlanet.Temp THEN
    DrawPlanetPicFrame
    ModInt43%(22) = CurPlanet.Temp
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
    UpdatePlanetChart 0
    DrawPlanetStarChart 2
  END IF
  SharedInt5% = 11
END SUB

' -----------------------------------------------------------------------------
' SelectPlanetDialog - Scrollable list dialog to pick one of the player's planets
' -----------------------------------------------------------------------------
SUB SelectPlanetDialog (Arg%, Arg2%, Arg3%)
  TmpVal% = Arg%
  TmpVal2% = Arg2%
  TmpVal3% = SharedInt22% + 1
  TmpVal4% = 0
  TmpVal5% = 0
  IF Arg3% = 1 THEN
    DO WHILE TmpVal4% = 0 AND TmpVal5% < 500
      IF TmpVal3% > 500 THEN
        TmpVal3% = 1
      END IF
      IF SharedInt8%(TmpVal3%) = TmpVal% AND SharedInt9%(TmpVal3%) = TmpVal2% THEN
        IF SharedInt10%(TmpVal3%) = CurPlayer% THEN
          TmpVal4% = TmpVal3%
        END IF
      END IF
      TmpVal5% = TmpVal5% + 1
      TmpVal3% = TmpVal3% + 1
    LOOP
  ELSE
    DO WHILE TmpVal4% = 0 AND TmpVal5% < 500
      IF TmpVal3% > 500 THEN
        TmpVal3% = 1
      END IF
      IF SharedInt10%(TmpVal3%) = CurPlayer% THEN
        TmpVal4% = TmpVal3%
      END IF
      TmpVal5% = TmpVal5% + 1
      TmpVal3% = TmpVal3% + 1
    LOOP
  END IF
  SharedInt22% = TmpVal4%
  IF SharedInt22% <> 0 THEN
    IF Arg3% = 1 THEN
      LoadPlanetRec SharedInt20%(SharedInt22%)
      DrawMiniStarMap 2
      EXIT SUB
    END IF
    SharedInt4% = 0
    SharedInt3% = 0
    LINE (310, 26)-(629, 300), 0, BF
    LINE (310, 26)-(629, 300), 14, B
    SharedInt2% = 14
    DrawVectorText "Choose planet to view", 340, 31
    SharedInt2% = 7
    DrawVectorText "up and down arrows", 320, 51
    DrawVectorText "scroll through your planets", 320, 71
    DrawVectorText "<enter> to select", 320, 91
    COLOR 15
    TmpVal3% = SharedInt22%
    GOSUB SubLoc9
    KeyIn$ = ""
    DO WHILE CHR$(13) <> KeyIn$
      KeyIn$ = INKEY$
      IF CHR$(27) = KeyIn$ THEN
        Arg3% = 999
        EXIT SUB
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        TmpVal5% = 0
        TmpVal3% = SharedInt22%
        TmpVal4% = 0
        DO WHILE TmpVal5% < 500 AND TmpVal4% = 0
          TmpVal5% = TmpVal5% + 1
          TmpVal3% = TmpVal3% - 1
          IF TmpVal3% < 1 THEN
            TmpVal3% = 500
          END IF
          IF SharedInt20%(TmpVal3%) > 0 AND SharedInt10%(TmpVal3%) = CurPlayer% THEN
            GOSUB SubLoc9
          END IF
        LOOP
      END IF
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        TmpVal5% = 0
        TmpVal3% = SharedInt22%
        TmpVal4% = 0
        DO WHILE TmpVal5% < 500 AND TmpVal4% = 0
          TmpVal5% = TmpVal5% + 1
          TmpVal3% = TmpVal3% + 1
          IF TmpVal3% > 500 THEN
            TmpVal3% = 1
          END IF
          IF SharedInt20%(TmpVal3%) > 0 AND SharedInt10%(TmpVal3%) = CurPlayer% THEN
            GOSUB SubLoc9
          END IF
        LOOP
      END IF
    LOOP
    LoadPlanetRec SharedInt20%(SharedInt22%)
    DrawMiniStarMap 2
    EXIT SUB
SubLoc9:
    TmpVal4% = 1
    SharedInt22% = TmpVal3%
    LoadPlanetRec SharedInt20%(SharedInt22%)
    LOCATE 9, 42
    PRINT STRING$(35, 32)
    LOCATE 9, 42
    PRINT "Planet ID number : "; SharedInt22%; "   ";
    IF SharedInt28%(TmpVal3%) > 0 THEN
      PRINT " <BASE>"
    END IF
    LOCATE 10, 42
    PRINT STRING$(35, 32);
    LOCATE 10, 42
    PRINT GetPlanetName$(SharedInt22%);
    LOCATE 12, 42
    PRINT STRING$(35, 32);
    LOCATE 12, 42
    PRINT "Colonists : "; RTRIM$(STR$(CurPlanet.ColClans)); "00  TAX : "; CurPlanet.ColTax;
    LOCATE 13, 42
    PRINT STRING$(35, 32);
    LOCATE 13, 42
    PRINT HappinessDesc$(CurPlanet.ColHappy); "  "; CurPlanet.Credits; "mc  Supplies:"; CurPlanet.Supplies;
    LOCATE 14, 42
    PRINT STRING$(35, 32);
    LOCATE 15, 42
    PRINT STRING$(35, 32);
    IF CurPlanet.NativeClans > 0& THEN
      LOCATE 14, 42
      PRINT "Natives   : "; RTRIM$(STR$(CurPlanet.NativeClans)) + "00  TAX : "; CurPlanet.NativeTax;
      LOCATE 15, 42
      PRINT HappinessDesc$(CurPlanet.NativeHappy); "  "; NativeRaceName$; " "; NativeGovName$; " ";
    END IF
    LOCATE 16, 42
    PRINT STRING$(35, 32);
    LOCATE 16, 42
    PRINT CurPlanet.SurfNeut; "N"; CurPlanet.SurfTrit; "T"; CurPlanet.SurfDur; "D"; CurPlanet.SurfMoly; "M";
    LOCATE 17, 42
    PRINT STRING$(35, 32);
    LOCATE 17, 42
    PRINT CurPlanet.CoreNeut; "N"; CurPlanet.CoreTrit; "T"; CurPlanet.CoreDur; "D"; CurPlanet.CoreMoly; "M";
    LOCATE 18, 42
    PRINT STRING$(35, 32);
    LOCATE 18, 42
    PRINT "Def :"; CurPlanet.Defense; " Mines:"; CurPlanet.Mines; " Fc :"; CurPlanet.Factories
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' RecycleShipDialog - Select a ship in orbit to recycle at the starbase
' -----------------------------------------------------------------------------
SUB RecycleShipDialog
  SharedInt4% = 0
  SharedInt3% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 14
  DrawVectorText "Recycle Starship", 340, 15
  SelectShipAtBase
  CurBase.RecycleShipId = 0
  CurBase.RecycleAction = 0
  IF SharedInt21% = 0 THEN EXIT SUB
  CurBase.RecycleShipId = SharedInt21%
  CurBase.RecycleAction = 2
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
END SUB

' -----------------------------------------------------------------------------
' DrawPlanetPicFrame - Draw border frame around planet surface illustration
' -----------------------------------------------------------------------------
SUB DrawPlanetPicFrame
  TmpVal% = CurPlanet.Temp
  FOR Idx% = 1 TO 5
    SELECT CASE TmpVal%
    CASE IS > 80
      SharedInt%(Idx%, 1) = Idx% * 5 + 35
      SharedInt%(Idx%, 2) = SharedInt%(Idx%, 1)
      SharedInt%(Idx%, 3) = SharedInt%(Idx%, 1)
    CASE IS > 40
      SharedInt%(Idx%, 1) = 5 * Idx% + 10
      SharedInt%(Idx%, 2) = 5 * Idx% + SharedInt%(Idx%, 1)
      SharedInt%(Idx%, 3) = SharedInt%(Idx%, 1) + 3 * Idx%
      IF Idx% = 3 OR Idx% = 5 THEN
        SharedInt%(Idx%, 2) = SharedInt%(Idx%, 2) \ 3
        SharedInt%(Idx%, 1) = SharedInt%(Idx%, 1) \ 4
      END IF
      IF Idx% = 4 AND TmpVal% MOD 3 = 1 THEN
        SharedInt%(Idx%, 1) = 0
        SharedInt%(Idx%, 2) = 55
        SharedInt%(Idx%, 3) = 0
      END IF
      IF Idx% = 2 THEN
        SharedInt%(Idx%, 1) = 60
        SharedInt%(Idx%, 2) = 60
        SharedInt%(Idx%, 3) = 60
      END IF
    CASE ELSE
      SharedInt%(Idx%, 1) = 3 * Idx% + 40
      SharedInt%(Idx%, 2) = SharedInt%(Idx%, 1) - 5 * Idx%
      SharedInt%(Idx%, 3) = SharedInt%(Idx%, 1) - 3 * Idx%
    END SELECT
    IF SharedInt%(Idx%, 1) < 50 THEN
      SharedInt%(Idx%, 1) = SharedInt%(Idx%, 1) + TmpVal% MOD 10
    END IF
    IF SharedInt%(Idx%, 2) > 80 AND Idx% <> 2 THEN
      SharedInt%(Idx%, 2) = SharedInt%(Idx%, 2) - TmpVal% MOD 7
    END IF
    IF SharedInt%(Idx%, 1) < 50 THEN
      SharedInt%(Idx%, 1) = SharedInt%(Idx%, 1) + TmpVal% MOD 13
    END IF
    RecPos& = SharedInt%(Idx%, 1) + SharedInt%(Idx%, 2) * 65536 + SharedInt%(Idx%, 3) * 256
    PALETTE Idx%, RecPos&
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ShowStarbaseOverview - Display starbase overview, storage, and build queue
' -----------------------------------------------------------------------------
SUB ShowStarbaseOverview
  DIM RecPos&
  GOSUB SubLoc10
  DO
    FOR Idx% = 1 TO 500
      KeyIn$ = INKEY$
    NEXT Idx%
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF CHR$(27) = KeyIn$ THEN EXIT SUB
    IF KeyIn$ = "H" OR KeyIn$ = "h" THEN
      ShowHelpScreen 84, 85
      GOSUB SubLoc10
    END IF
  LOOP
SubLoc11:
  SELECT CASE RecPos&
  CASE IS < 1&
    TmpStr$ = "None"
  CASE IS < 100&
    TmpStr$ = "Very Rare"
  CASE IS < 600&
    TmpStr$ = "Rare"
  CASE IS < 1200&
    TmpStr$ = "Common"
  CASE IS < 5000&
    TmpStr$ = "Very Common"
  CASE IS >= 5000&
    TmpStr$ = "Abundant"
  END SELECT
  RETURN
SubLoc12:
  SELECT CASE CurPlanet.NativeGov
  CASE 0
    TmpStr$ = "None"
  CASE 1
    TmpStr$ = "Anarchy"
  CASE 2
    TmpStr$ = "Pre-Tribal"
  CASE 3
    TmpStr$ = "Early-Tribal"
  CASE 4
    TmpStr$ = "Tribal"
  CASE 5
    TmpStr$ = "Feudal"
  CASE 6
    TmpStr$ = "Monarchy"
  CASE 7
    TmpStr$ = "Representative"
  CASE 8
    TmpStr$ = "Participatory"
  CASE 9
    TmpStr$ = "Unity"
  END SELECT
  RETURN
SubLoc13:
  SELECT CASE RecPos&
  CASE IS < 1&
    TmpStr$ = ""
  CASE IS < 10&
    TmpStr$ = "Very Scattered"
  CASE IS < 30&
    TmpStr$ = "Scattered"
  CASE IS < 40&
    TmpStr$ = "Dispersed"
  CASE IS < 70&
    TmpStr$ = "Concentrated"
  CASE IS >= 70&
    TmpStr$ = "Large Masses"
  END SELECT
  RETURN
SubLoc14:
  FOR Idx% = 1 TO RecPos&
    TmpSng! = RND * 3.1 + .02
    TmpSng2! = RND * (TmpVal% - TmpVal2%) + TmpVal2%
    TmpVal3% = TmpVal4% + SIN(TmpSng!) * TmpSng2! * .45
    TmpVal5% = TmpVal6% + COS(TmpSng!) * TmpSng2! * .45
    PSET (TmpVal3%, TmpVal5%), TmpVal7%
  NEXT Idx%
  RETURN
SubLoc15:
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
SubLoc10:
  CLS
  ClearMainPane
  LINE (1, 1)-(639, 479), 7, B
  SharedInt4% = 0
  SharedInt3% = 0
  SharedInt2% = 14
  DrawVectorText GetPlanetName$(SharedInt22%), 10, 10
  SharedInt2% = 7
  LINE (320, 1)-(639, 32), 7, B
  DrawVectorText "Mining and Lifeform Survey", 350, 10
  TmpVal8% = CalcMaxStructures%
  LoadResourcePic 40, 55, TmpVal8%, 0, 0, 1
  LoadResourcePic 250, 40, 38, 0, 0, 0
  LoadResourcePic 465, 40, 38, 0, 0, 0
  LoadResourcePic 250, 240, 38, 0, 0, 0
  LoadResourcePic 465, 240, 38, 0, 0, 0
  SharedInt2% = 10
  DrawVectorText "Neutronium", 250, 140
  DrawVectorText "Tritanium", 465, 140
  DrawVectorText "Duranium", 250, 340
  DrawVectorText "Molybdenum", 465, 340
  IF CurPlanet.CoreNeut < 1& THEN
    CurPlanet.DensityNeut = 0
  END IF
  IF CurPlanet.CoreTrit < 1& THEN
    CurPlanet.DensityTrit = 0
  END IF
  IF CurPlanet.CoreDur < 1& THEN
    CurPlanet.DensityDur = 0
  END IF
  IF CurPlanet.CoreMoly < 1& THEN
    CurPlanet.DensityMoly = 0
  END IF
  RecPos& = CurPlanet.CoreNeut
  GOSUB SubLoc11
  DrawVectorText TmpStr$, 250, 160
  RecPos& = CurPlanet.DensityNeut
  GOSUB SubLoc13
  DrawVectorText TmpStr$, 250, 180
  RecPos& = CurPlanet.CoreTrit
  GOSUB SubLoc11
  DrawVectorText TmpStr$, 465, 160
  RecPos& = CurPlanet.DensityTrit
  GOSUB SubLoc13
  DrawVectorText TmpStr$, 465, 180
  RecPos& = CurPlanet.CoreDur
  GOSUB SubLoc11
  DrawVectorText TmpStr$, 250, 360
  RecPos& = CurPlanet.DensityDur
  GOSUB SubLoc13
  DrawVectorText TmpStr$, 250, 380
  RecPos& = CurPlanet.CoreMoly
  GOSUB SubLoc11
  DrawVectorText TmpStr$, 465, 360
  RecPos& = CurPlanet.DensityMoly
  GOSUB SubLoc13
  DrawVectorText TmpStr$, 465, 380
  IF CurPlanet.NativeClans > 0& THEN
    SharedInt2% = 9
    DrawVectorText "Native Life", 60, 200
    SharedInt2% = 7
    DrawVectorText "Population:", 10, 220
    DrawVectorText "Race:", 10, 240
    DrawVectorText "Gov:", 10, 260
    SharedInt2% = 10
    DrawVectorText STR$(CurPlanet.NativeClans) + "00", 120, 220
    GOSUB SubLoc15
    DrawVectorText TmpStr$, 90, 240
    GOSUB SubLoc12
    DrawVectorText TmpStr$, 70, 260
    LINE (1, 190)-(240, 285), 7, B
  END IF
  IF SharedInt10%(SharedInt22%) = CurPlayer% THEN
    SharedInt2% = 7
    DrawVectorText "Mines:", 10, 290
    DrawVectorText "Colonists:", 10, 310
    DrawVectorText "Neutronium:", 10, 360
    DrawVectorText "Tritanium:", 10, 380
    DrawVectorText "Duranium:", 10, 400
    DrawVectorText "Molybdenum:", 10, 420
    SharedInt2% = 10
    DrawVectorText STR$(CurPlanet.Mines), 120, 290
    DrawVectorText STR$(CurPlanet.ColClans) + "00", 120, 310
    LINE (1, 285)-(240, 335), 7, B
    DrawVectorText STR$(CurPlanet.SurfNeut) + " KT", 120, 360
    DrawVectorText STR$(CurPlanet.SurfTrit) + " KT", 120, 380
    DrawVectorText STR$(CurPlanet.SurfDur) + " KT", 120, 400
    DrawVectorText STR$(CurPlanet.SurfMoly) + " KT", 120, 420
    SharedInt2% = 9
    DrawVectorText "Ore mined", 60, 340
    LINE (1, 335)-(240, 450), 7, B
  END IF
  SharedInt2% = 12
  DrawVectorText "exit", 450, 450
  SharedInt2% = 7
  DrawVectorText "help", 450, 420
  SharedInt5% = 8
  SharedInt4% = 2
  SharedInt3% = 2
  SharedInt2% = 0
  DrawVectorText "Esc", 400, 450
  DrawVectorText "H", 400, 420
  DrawPlanetPicFrame
  ClearStatusPane
  RecPos& = SQR(CurPlanet.CoreNeut)
  TmpVal4% = 302
  TmpVal6% = 85
  TmpVal2% = 1
  TmpVal% = 100 - CurPlanet.DensityNeut * .75
  TmpVal7% = 12
  GOSUB SubLoc14
  RecPos& = SQR(CurPlanet.CoreTrit)
  TmpVal4% = 519
  TmpVal6% = 85
  TmpVal7% = 9
  TmpVal% = 100 - CurPlanet.DensityTrit * .75
  TmpVal2% = 1
  GOSUB SubLoc14
  RecPos& = SQR(CurPlanet.CoreDur)
  TmpVal4% = 302
  TmpVal6% = 285
  TmpVal7% = 14
  TmpVal% = 100 - CurPlanet.DensityDur * .75
  TmpVal2% = 1
  GOSUB SubLoc14
  RecPos& = SQR(CurPlanet.CoreMoly)
  TmpVal4% = 519
  TmpVal6% = 285
  TmpVal7% = 10
  TmpVal% = 100 - CurPlanet.DensityMoly * .75
  TmpVal2% = 1
  GOSUB SubLoc14
  RETURN
END SUB

' -----------------------------------------------------------------------------
' DrawTubeBuildFrame - Draw torpedo launcher construction screen layout
' -----------------------------------------------------------------------------
SUB DrawTubeBuildFrame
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
  DrawVectorText "TECH LEVELS 1 to" + STR$(CurBase.TorpTech), 10, 12
  SharedInt2% = 14
  DrawVectorText "TORPEDO LAUNCHER CONSTRUCTION", 260, 12
  LINE (2, 221)-(249, 221), 7
  LINE (250, 315)-(639, 315), 7
  SharedInt2% = 8
  DrawVectorText " [ This Launcher ]      [ Planet ]", 260, 319
  SharedInt2% = 7
  DrawVectorText "COST:", 260, 335
  DrawVectorText "TRITANIUM:", 260, 351
  DrawVectorText "DURANIUM:", 260, 367
  DrawVectorText "MOLYBDENUM:", 260, 383
  SharedInt2% = 9
  DrawVectorText "YOU NOW HAVE :", 10, 235
  DrawVectorText "OF THESE LAUNCHERS", 10, 251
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
' DrawTubeBuildPanel - Render torpedo launcher icon, specs, and build counts
' -----------------------------------------------------------------------------
SUB DrawTubeBuildPanel (Arg%)
  STATIC ModInt46%(), ModInt47%, ModInt48%, ModLong9&, ModInt49%
  DIM Idx!
  IF ModInt48% = 0 THEN
    ModInt48% = 1
    DIM ModInt46%(10)
  END IF
  IF Arg% = 0 THEN
    FOR Idx2% = 1 TO 10
      ModInt46%(Idx2%) = 2
    NEXT Idx2%
    ModLong9& = 0&
  END IF
  IF CurPlanet.Credits <> ModLong9& THEN
    GOSUB SubLoc16
    ModLong9& = CurPlanet.Credits
  END IF
  GOSUB SubLoc17
  IF TmpVal% <> ModInt47% THEN
    Arg% = 0
    FOR Idx2% = 1 TO 10
      ModInt46%(Idx2%) = 2
    NEXT Idx2%
    LINE (2, 37)-(249, 220), 0, BF
    ModInt47% = TmpVal%
  END IF
  IF TmpVal% < 1 THEN
    LINE (2, 37)-(249, 220), 0, BF
    ClearStatusPane
    GOSUB SubLoc18
    EXIT SUB
  END IF
  IF SharedInt31% > TmpVal% THEN
    SharedInt31% = TmpVal%
  END IF
  IF SharedInt31% < 1 THEN
    SharedInt31% = 1
  END IF
  GOSUB SubLoc19
  IF SharedInt32% > 0 THEN
    LoadTorpSpec SharedInt32%
  END IF
  IF Arg% = 0 OR ModInt49% <> SharedInt32% THEN
    ModInt49% = SharedInt32%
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
    LINE (30, 316)-(249, 409), 0, BF
    TmpVal5% = 70
    TmpVal6% = 350
    FOR Idx2% = 1 TO 10
      IF SharedInt32% >= Idx2% THEN
        PSET (TmpVal5%, TmpVal6%)
        SELECT CASE Idx2%
        CASE 1
          DRAW "c12u10nr21d21nr21u19nr131d16r131"
        CASE 2
          DRAW "c9bl5u13nr131d27r131"
        CASE 3
          DRAW "bl5bu11c10nr100bd23r100"
        CASE 4
          DRAW "bu10c14nr110d21r110"
        CASE 5
          DRAW "bu10br131c7u10nl30bd31d10l30"
        CASE 6
          DRAW "bl5c9l25u13nr25d26r25"
        CASE 7
          DRAW "br20c12u24nl30d48l30"
        CASE 8
          DRAW "br30bu13c9u3r45d3bd27d3l45u3"
        CASE 9
          DRAW "bl15c10u30r45d17bd27d17l45u30"
        CASE 10
          DRAW "bl5c14ng20h20r30d40l30"
        END SELECT
      END IF
    NEXT Idx2%
    COLOR 10
    LOCATE 22, 41
    PRINT SPACE$(20);
    LOCATE 22, 41
    PRINT CurTorp.TubeCost; " MegaCredits";
    LOCATE 23, 51
    PRINT SPACE$(10);
    LOCATE 23, 51
    PRINT CurTorp.CostTrit; " kt's";
    LOCATE 24, 51
    PRINT SPACE$(10);
    LOCATE 24, 51
    PRINT CurTorp.CostDur; " kt's";
    LOCATE 25, 51
    PRINT SPACE$(10);
    LOCATE 25, 51
    PRINT CurTorp.CostMoly; " kt's";
    LOCATE 18, 6
    COLOR 10
    PRINT CurTorp.TorpName;
    LOCATE 19, 17
    PRINT CurTorp.Mass; " Kilotons ";
  END IF
  IF Arg% = 0 THEN
    ClearStatusPane
  END IF
  EXIT SUB
SubLoc17:
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    LoadTorpSpec Idx2%
    GOSUB SubLoc20
    IF TmpVal7% = 1 THEN
      TmpVal% = TmpVal% + 1
      SharedInt32% = Idx2%
    END IF
  NEXT Idx2%
  RETURN
SubLoc19:
  TmpVal8% = 4
  COLOR 8
  TmpVal% = 0
  FOR Idx2% = 1 TO 10
    IF ModInt46%(Idx2%) > 0 THEN
      LoadTorpSpec Idx2%
      GOSUB SubLoc20
      IF TmpVal7% = 1 THEN
        LOCATE TmpVal8%, 2
        TmpVal% = TmpVal% + 1
        IF SharedInt31% = TmpVal% THEN
          COLOR 10
          SharedInt32% = Idx2%
          PRINT SPACE$(29);
          LOCATE TmpVal8%, 2
          PRINT CurTorp.TorpName;
          ModInt46%(Idx2%) = 2
        ELSE
          IF ModInt46%(Idx2%) = 2 THEN
            COLOR 8
            PRINT SPACE$(29);
            LOCATE TmpVal8%, 2
            PRINT CurTorp.TorpName;
            ModInt46%(Idx2%) = 1
          END IF
        END IF
        TmpVal8% = TmpVal8% + 1
      ELSE
        ModInt46%(Idx2%) = 0
      END IF
    END IF
  NEXT Idx2%
  LINE (200, 235)-(249, 255), 0, BF
  TmpStr$ = LTRIM$(STR$(CurBase.TubeStock(SharedInt32%)))
  SharedInt2% = 15
  DrawVectorText TmpStr$, 201, 235
  RETURN
SubLoc20:
  TmpVal7% = 0
  IF CurTorp.TechLevel <= CurBase.TorpTech THEN
    IF CurTorp.CostTrit <= CurPlanet.SurfTrit THEN
      IF CurTorp.CostDur <= CurPlanet.SurfDur THEN
        IF CurTorp.CostMoly <= CurPlanet.SurfMoly THEN
          IF CurTorp.TubeCost <= CurPlanet.Credits THEN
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
SubLoc18:
  COLOR 12
  LOCATE 4, 2
  PRINT "You are unable to build";
  LOCATE 5, 2
  PRINT "any more torp launchers.";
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
SubLoc16:
  IF Arg% = 1 AND ModLong9& = CurPlanet.Credits THEN
    ModLong9& = CurPlanet.Credits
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
