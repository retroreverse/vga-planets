' =============================================================================
' PLANETS2.BAS - VGA Planets Startup, Full Star Chart & Subspace Comms
'
' Handles race selection on startup, full-screen interactive star chart,
' cargo beam-up/down controls, and outgoing subspace message composition.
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
DECLARE SUB SaveSessionFiles ()
DECLARE SUB ClearMainPane ()
DECLARE SUB ClearStatusPane ()
DECLARE SUB DrawVcrIndicator ()
DECLARE SUB DrawMainMenuBar ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB LoadBaseRec (Arg%)
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadPlanetRec (Arg%)
DECLARE SUB LoadShipRec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE SUB MouseSetPos (Arg%, Arg2%)
DECLARE SUB MouseGetStatus (Arg%, Arg2%, Arg3%)
DECLARE SUB MouseShow (Arg%, Arg2%, Arg3%)
DECLARE FUNCTION LoginPlayer% ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB FinalizeSaveFiles ()
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SelectShipDialog (Arg%, Arg2%, Arg3%)
DECLARE SUB ShowPopupNotice (Arg%, Arg2%)
DECLARE SUB DrawMiniStarMap (Arg%)
DECLARE SUB DrawShipStarChart (Arg%)
DECLARE SUB UpdateShipChart (Arg%)
DECLARE SUB DrawShipNavPanel ()
DECLARE SUB DrawShipDetailPanel (Arg%)
DECLARE SUB DrawPlanetEconFrame ()
DECLARE SUB DrawPlanetEconData (Arg%)
DECLARE SUB DrawPlanetMainFrame ()
DECLARE SUB DrawPlanetDetailPanel (Arg%)
DECLARE SUB ShowStarbaseOverview ()
DECLARE SUB SelectRaceStartup ()
DECLARE SUB HandleCargoTransferKey (TextArg$)
DECLARE SUB RunFullStarChart (Arg%, Arg2%)
DECLARE SUB ComposeMessageScreen ()
DECLARE SUB DrawBaseMainFrame ()
DECLARE SUB DrawBaseDetailPanel (Arg%)
COMMON SHARED CurPlanet AS PlanetRec, CurBase AS BaseRec, CurShip AS ShipRec, CurHull AS HullSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, CurEngine AS EngineSpecRec, TargetList() AS TargetRec
COMMON SHARED SharedInt%(), SharedInt2%, SharedInt3%, SharedInt4%, SharedInt5%, SharedLong&(), SharedInt6%(), SharedInt7%()
COMMON SHARED SharedInt8%(), SharedInt9%(), SharedInt10%(), UnusedSlot22%, UnusedSlot11%, SharedInt13%(), SharedInt14%(), SharedInt15%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), CurPlayer%, SharedInt19%(), SharedInt20%(), SharedInt21%, SharedInt22%
COMMON SHARED UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%, SharedInt23%, SharedInt24%, UnusedSlot26%, UnusedSlot27%
COMMON SHARED SharedInt27%(), SharedInt28%(), SharedInt29%(), UnusedSlot5%, SharedInt30%(), UnusedSlot12%, UnusedSlot13%, UnusedSlot28%
COMMON SHARED SharedInt34%, UnusedSlot15%, UnusedSlot16%, UnusedSlot29%, UnusedSlot30%, UnusedSlot6%, SharedInt37%, UnusedSlot25%
COMMON SHARED SharedInt39%, GameDir$, UnusedSlot7%, UnusedSlot21%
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
DIM UnusedSlot31%, UnusedSlot32%, UnusedSlot33%, UnusedSlot34%, UnusedSlot35%, UnusedSlot36%, UnusedSlot37%, UnusedSlot38%
DIM UnusedSlot39%, UnusedSlot40%, UnusedSlot41%, UnusedSlot42%, UnusedSlot43%, UnusedSlot44%, UnusedSlot45%, UnusedSlot46%
DIM UnusedSlot47%, UnusedSlot48%, UnusedSlot49%, UnusedSlot50%, UnusedSlot51%, UnusedSlot52%, UnusedSlot53%, UnusedSlot54%
DIM UnusedSlot55%, UnusedSlot56%, UnusedSlot57%, UnusedSlot58%, UnusedSlot59%, UnusedSlot60%, UnusedSlot61%, UnusedSlot62%
DIM UnusedSlot63%, UnusedSlot64%, UnusedSlot65%

' -----------------------------------------------------------------------------
' SelectRaceStartup - Display VGA Planets title screen and race selection menu
' -----------------------------------------------------------------------------
SUB SelectRaceStartup
  DIM ArrA%(11)
LocLbl:
  CLS
  LINE (1, 1)-(639, 479), 13, BF
  LINE (1, 1)-(639, 479), 7, B
  SharedInt2% = 14
  SharedInt3% = 0
  SharedInt4% = 0
  DrawVectorText "Select your race", 30, 20
  SharedInt2% = 0
  DrawVectorText "VGA Planets Version 3.00", 352, 103
  IF SharedInt34% < 7 THEN
    DrawVectorText " (a shareware program)", 352, 133
  ELSE
    DrawVectorText " (a registered program)", 352, 133
  END IF
  DrawVectorText "   by Tim Wisseman", 352, 163
  DrawVectorText "   all rights reserved", 352, 193
  SharedInt2% = 15
  DrawVectorText "VGA Planets Version 3.00", 350, 100
  SharedInt2% = 7
  IF SharedInt34% < 7 THEN
    DrawVectorText " (a shareware program)", 350, 130
  ELSE
    DrawVectorText " (a registered program)", 350, 130
  END IF
  DrawVectorText "   by Tim Wisseman", 350, 160
  DrawVectorText "   all rights reserved", 350, 190
  LINE (340, 90)-(590, 230), 0, B
  LINE (339, 89)-(591, 231), 11, B
  LINE (330, 75)-(605, 80), 8, BF
  LINE (325, 75)-(330, 240), 8, BF
  LINE (324, 74)-(605, 246), 0, B
  LINE (325, 240)-(604, 245), 11, BF
  LINE (599, 80)-(604, 240), 11, BF
  SharedInt2% = 12
  DrawVectorText "exit program", 370, 450
  TmpVal% = 0
  FileNum% = FREEFILE
  OPEN GameDir$ + "init.tmp" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    TmpVal2% = Idx% * 2 - 1
    GET #FileNum%, TmpVal2%, ArrA%(Idx%)
    IF ArrA%(Idx%) = 1 THEN
      TmpVal% = 1
    END IF
  NEXT Idx%
  CLOSE #FileNum%
  IF TmpVal% = 0 THEN
    LINE (300, 300)-(620, 440), 0, BF
    LINE (300, 300)-(620, 440), 7, B
    LOCATE 20, 40
    COLOR 10
    PRINT "NO PLAYER DATA FILES FOUND";
    LOCATE 21, 40
    PRINT "you must UNPACK your .RST file";
    LOCATE 22, 40
    PRINT "from the game HOST or";
    LOCATE 23, 40
    PRINT "please read the READ.ME file";
    LOCATE 24, 40
    PRINT "for more information if";
    LOCATE 25, 40
    PRINT "you are a new user";
  END IF
  FOR Idx% = 1 TO 11
    TmpVal3% = Idx% * 35 + 50
    SharedInt4% = 2
    SharedInt3% = 2
    SharedInt5% = 8
    SharedInt2% = 0
    TmpStr$ = LTRIM$(STR$(Idx%))
    IF Idx% = 10 THEN
      TmpStr$ = "A"
    END IF
    IF Idx% = 11 THEN
      TmpStr$ = "B"
    END IF
    DrawVectorText TmpStr$, 30, TmpVal3%
    IF Idx% = 1 THEN
      DrawVectorText "Esc", 310, 450
      DrawVectorText "C", 600, 450
      DrawVectorText "M", 550, 450
    END IF
    IF ArrA%(Idx%) = 1 THEN
      SharedInt2% = 10
    ELSE
      SharedInt2% = 11
    END IF
    SharedInt4% = 0
    SharedInt3% = 0
    TmpStr$ = GetRaceName$(Idx%, 2)
    DrawVectorText TmpStr$, 80, TmpVal3%
  NEXT Idx%
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    TmpStr2$ = KeyIn$
    IF TmpStr2$ <> "1" AND TmpStr2$ <> "2" AND TmpStr2$ <> "3" AND TmpStr2$ <> "4" AND TmpStr2$ <> "5" AND TmpStr2$ <> "6" AND TmpStr2$ <> "7" AND TmpStr2$ <> "8" AND TmpStr2$ <> "9" THEN GOTO LocLbl2
    TmpVal4% = VAL(KeyIn$)
    IF ArrA%(TmpVal4%) = 1 THEN
      CurPlayer% = TmpVal4%
      IF LoginPlayer% THEN EXIT SUB
    END IF
    GOTO LocLbl3
LocLbl2:
    IF TmpStr2$ = "A" OR TmpStr2$ = "a" THEN
      IF ArrA%(10) = 1 THEN
        CurPlayer% = 10
        IF LoginPlayer% THEN EXIT SUB
      END IF
    ELSEIF TmpStr2$ = "B" OR TmpStr2$ = "b" THEN
      IF ArrA%(11) = 1 THEN
        CurPlayer% = 11
        IF LoginPlayer% THEN EXIT SUB
      END IF
    ELSE
      IF TmpStr2$ = "C" OR TmpStr2$ = "c" THEN
        IF SharedInt37% = 1 THEN
          SharedInt37% = 0
        ELSE
          SharedInt37% = 1
        END IF
        BEEP
        GOTO LocLbl
      END IF
      IF TmpStr2$ = "M" OR TmpStr2$ = "m" THEN
        SharedInt2% = 10
        LINE (400, 400)-(620, 435), 13, BF
        IF SharedInt39% = 0 THEN
          DrawVectorText "Sticky Mouse ON", 400, 400
          SharedInt39% = 1
        ELSE
          DrawVectorText "Sticky Mouse OFF", 400, 400
          SharedInt39% = 0
        END IF
      ELSEIF CHR$(27) = TmpStr2$ THEN
        IF SharedInt34% > SQR(49!) THEN
          VerifyRegStrings
          END
        END IF
        VerifyRegStrings
        LOCATE 25, 17
        COLOR 15
        PRINT "<<< SAVING AND ENCRYPTING DATA >>>";
        SaveSessionFiles
        FinalizeSaveFiles
        LOCATE 25, 17
        PRINT "                                  ";
        StartupHook
        END
        GOTO LocLbl3
      END IF
    END IF
LocLbl3:
  LOOP
END SUB

' -----------------------------------------------------------------------------
' HandleCargoTransferKey - Process beam-up/beam-down keys in cargo transporter
' -----------------------------------------------------------------------------
SUB HandleCargoTransferKey (TextArg$)
  SELECT CASE TextArg$
  CASE CHR$(0) + CHR$(59)
    IF CurShip.Neutronium < CurHull.MaxFuel THEN
      IF CurPlanet.SurfNeut > 0& THEN
        TmpStr$ = "Beamed up one Kiloton Neutronium"
        CurShip.Neutronium = CurShip.Neutronium + 1
        CurPlanet.SurfNeut = CurPlanet.SurfNeut - 1&
      ELSE
        TmpStr$ = "Planet is out of Neutronium"
      END IF
    ELSE
      TmpStr$ = "Fuel tank is full"
    END IF
  CASE CHR$(0) + CHR$(84)
    IF CurHull.MaxFuel + 100 > CurShip.Neutronium THEN
      IF CurPlanet.SurfNeut > 99& THEN
        TmpStr$ = "Beamed up Neutronium"
        FOR Idx% = 1 TO 100
          IF CurShip.Neutronium < CurHull.MaxFuel THEN
            CurShip.Neutronium = CurShip.Neutronium + 1
            CurPlanet.SurfNeut = CurPlanet.SurfNeut - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CurShip.Neutronium < CurHull.MaxFuel AND CurPlanet.SurfNeut > 0&
          CurPlanet.SurfNeut = CurPlanet.SurfNeut - 1&
          CurShip.Neutronium = CurShip.Neutronium + 1
        LOOP
        IF CurPlanet.SurfNeut = 0& THEN
          TmpStr$ = "Planet is out of Neutronium"
        END IF
      END IF
    ELSE
      DO WHILE CurShip.Neutronium < CurHull.MaxFuel AND CurPlanet.SurfNeut > 0&
        CurPlanet.SurfNeut = CurPlanet.SurfNeut - 1&
        CurShip.Neutronium = CurShip.Neutronium + 1
      LOOP
      IF CurPlanet.SurfNeut = 0& THEN
        TmpStr$ = "Planet is out of Neutronium"
      ELSE
        TmpStr$ = "Fuel tank is full"
      END IF
    END IF
  CASE "1"
    IF CurShip.Neutronium >= 1 THEN
      CurShip.Neutronium = CurShip.Neutronium - 1
      CurPlanet.SurfNeut = CurPlanet.SurfNeut + 1&
      TmpStr$ = "Beamed down one Kiloton Neutronium"
    ELSE
      TmpStr$ = "All Neutronium is unloaded"
    END IF
  CASE "!", CHR$(0) + CHR$(120)
    IF CurShip.Neutronium >= 100 THEN
      CurShip.Neutronium = CurShip.Neutronium - 100
      CurPlanet.SurfNeut = CurPlanet.SurfNeut + 100&
      TmpStr$ = "Beamed down 100 Kilotons Neutronium"
    ELSE
      TmpStr$ = "All Neutronium is unloaded"
      CurPlanet.SurfNeut = CurShip.Neutronium + CurPlanet.SurfNeut
      CurShip.Neutronium = 0
    END IF
  CASE CHR$(0) + CHR$(85)
    IF CheckCargoLimit% > 99 THEN
      IF CurPlanet.SurfTrit > 99& THEN
        TmpStr$ = "Beamed up Tritanium"
        FOR Idx% = 1 TO 100
          IF CheckCargoLimit% > 0 THEN
            CurShip.Tritanium = CurShip.Tritanium + 1
            CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CheckCargoLimit% > 0 AND CurPlanet.SurfTrit > 0&
          CurShip.Tritanium = CurShip.Tritanium + 1
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
        LOOP
        IF CurPlanet.SurfTrit = 0& THEN
          TmpStr$ = "Planet is out of Tritanium"
        END IF
      END IF
    ELSE
      DO WHILE CheckCargoLimit% > 0 AND CurPlanet.SurfTrit > 0&
        CurShip.Tritanium = CurShip.Tritanium + 1
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
      LOOP
      IF CurPlanet.SurfTrit = 0& THEN
        TmpStr$ = "Planet is out of Tritanium"
      ELSE
        TmpStr$ = "No more cargo room"
      END IF
    END IF
  CASE CHR$(0) + CHR$(60)
    IF CheckCargoLimit% > 0 THEN
      IF CurPlanet.SurfTrit > 0& THEN
        TmpStr$ = "Beamed up one Kiloton Tritanium"
        CurShip.Tritanium = CurShip.Tritanium + 1
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - 1&
      ELSE
        TmpStr$ = "Planet is out of Tritanium"
      END IF
    ELSE
      TmpStr$ = "Ship is out of cargo room"
    END IF
  CASE "2"
    IF CurShip.Tritanium >= 1 THEN
      CurShip.Tritanium = CurShip.Tritanium - 1
      CurPlanet.SurfTrit = CurPlanet.SurfTrit + 1&
      TmpStr$ = "Beamed down one Kiloton Tritanium"
    ELSE
      TmpStr$ = "All Tritanium is unloaded"
    END IF
  CASE "@", CHR$(0) + CHR$(121)
    IF CurShip.Tritanium >= 100 THEN
      CurShip.Tritanium = CurShip.Tritanium - 100
      CurPlanet.SurfTrit = CurPlanet.SurfTrit + 100&
      TmpStr$ = "Beamed down 100 Kilotons Tritanium"
    ELSE
      CurPlanet.SurfTrit = CurShip.Tritanium + CurPlanet.SurfTrit
      CurShip.Tritanium = 0
      TmpStr$ = "All Tritanium is unloaded"
    END IF
  CASE CHR$(0) + CHR$(61)
    IF CheckCargoLimit% > 0 THEN
      IF CurPlanet.SurfDur > 0& THEN
        TmpStr$ = "Beamed up one Kiloton Duranium"
        CurShip.Duranium = CurShip.Duranium + 1
        CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
      ELSE
        IF CurPlanet.SurfDur = 0& THEN
          TmpStr$ = "Planet is out of Duranium"
        END IF
      END IF
    ELSE
      TmpStr$ = "Ship is out of cargo room"
    END IF
  CASE CHR$(0) + CHR$(86)
    IF CheckCargoLimit% > 99 THEN
      IF CurPlanet.SurfDur > 99& THEN
        TmpStr$ = "Beamed up Duranium"
        FOR Idx% = 1 TO 100
          IF CheckCargoLimit% > 0 THEN
            CurShip.Duranium = CurShip.Duranium + 1
            CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CurPlanet.SurfDur > 0& AND CheckCargoLimit% > 0
          CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
          CurShip.Duranium = CurShip.Duranium + 1
        LOOP
        IF CurPlanet.SurfDur = 0& THEN
          TmpStr$ = "Planet is out of Duranium"
        END IF
      END IF
    ELSE
      DO WHILE CurPlanet.SurfDur > 0& AND CheckCargoLimit% > 0
        CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
        CurShip.Duranium = CurShip.Duranium + 1
      LOOP
      IF CurPlanet.SurfDur = 0& THEN
        TmpStr$ = "Planet is out of Duranium"
      ELSE
        TmpStr$ = "No more cargo room"
      END IF
    END IF
  CASE "3"
    IF CurShip.Duranium >= 1 THEN
      CurShip.Duranium = CurShip.Duranium - 1
      CurPlanet.SurfDur = CurPlanet.SurfDur + 1&
      TmpStr$ = "Beamed down one Kiloton Duranium"
    ELSE
      TmpStr$ = "All Duranium is unloaded"
    END IF
  CASE "#", CHR$(0) + CHR$(122)
    IF CurShip.Duranium >= 100 THEN
      CurShip.Duranium = CurShip.Duranium - 100
      CurPlanet.SurfDur = CurPlanet.SurfDur + 100&
      TmpStr$ = "Beamed down 100 Kilotons Duranium"
    ELSE
      CurPlanet.SurfDur = CurShip.Duranium + CurPlanet.SurfDur
      CurShip.Duranium = 0
      TmpStr$ = "All Duranium is unloaded"
    END IF
  CASE CHR$(0) + CHR$(62)
    IF CheckCargoLimit% > 0 THEN
      IF CurPlanet.SurfMoly > 0& THEN
        TmpStr$ = "Beamed up one Kiloton Molybdenum"
        CurShip.Molybdenum = CurShip.Molybdenum + 1
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
      ELSE
        TmpStr$ = "Planet is out of Molybdenum"
      END IF
    ELSE
      TmpStr$ = "Ship is out of cargo room"
    END IF
  CASE CHR$(0) + CHR$(87)
    IF CheckCargoLimit% > 99 THEN
      IF CurPlanet.SurfMoly > 99& THEN
        TmpStr$ = "Beamed up Molybdenum"
        FOR Idx% = 1 TO 100
          IF CheckCargoLimit% > 0 THEN
            CurShip.Molybdenum = CurShip.Molybdenum + 1
            CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CurPlanet.SurfMoly > 0& AND CheckCargoLimit% > 0
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
          CurShip.Molybdenum = CurShip.Molybdenum + 1
        LOOP
        IF CurPlanet.SurfMoly = 0& THEN
          TmpStr$ = "Planet is out of Molybdenum"
        END IF
      END IF
    ELSE
      DO WHILE CurPlanet.SurfMoly > 0& AND CheckCargoLimit% > 0
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - 1&
        CurShip.Molybdenum = CurShip.Molybdenum + 1
      LOOP
      IF CurPlanet.SurfMoly = 0& THEN
        TmpStr$ = "Planet is out of Molybdenum"
      ELSE
        TmpStr$ = "Ship is out of cargo room"
      END IF
    END IF
  CASE "4"
    IF CurShip.Molybdenum >= 1 THEN
      CurShip.Molybdenum = CurShip.Molybdenum - 1
      CurPlanet.SurfMoly = CurPlanet.SurfMoly + 1&
      TmpStr$ = "Beamed down one Kiloton Molybdenum"
    ELSE
      TmpStr$ = "All Molybdenum is unloaded"
    END IF
  CASE "$", CHR$(0) + CHR$(123)
    IF CurShip.Molybdenum >= 100 THEN
      CurShip.Molybdenum = CurShip.Molybdenum - 100
      CurPlanet.SurfMoly = CurPlanet.SurfMoly + 100&
      TmpStr$ = "Beamed down 100 Kilotons Molybdenum"
    ELSE
      CurPlanet.SurfMoly = CurShip.Molybdenum + CurPlanet.SurfMoly
      CurShip.Molybdenum = 0
      TmpStr$ = "All Molybdenum is unloaded"
    END IF
  CASE CHR$(0) + CHR$(63)
    IF CheckCargoLimit% > 0 THEN
      IF CurPlanet.Supplies > 0& THEN
        TmpStr$ = "Beamed up one Kiloton Supplies"
        CurShip.Supplies = CurShip.Supplies + 1
        CurPlanet.Supplies = CurPlanet.Supplies - 1&
      ELSE
        TmpStr$ = "Planet is out of Supplies"
      END IF
    ELSE
      TmpStr$ = "Ship is out of cargo room"
    END IF
  CASE CHR$(0) + CHR$(88)
    IF CheckCargoLimit% > 99 THEN
      IF CurPlanet.Supplies > 99& THEN
        TmpStr$ = "Beamed up Supplies"
        FOR Idx% = 1 TO 100
          IF CheckCargoLimit% > 0 THEN
            CurShip.Supplies = CurShip.Supplies + 1
            CurPlanet.Supplies = CurPlanet.Supplies - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CurPlanet.Supplies > 0& AND CheckCargoLimit% > 0
          CurShip.Supplies = CurShip.Supplies + 1
          CurPlanet.Supplies = CurPlanet.Supplies - 1&
        LOOP
        IF CurPlanet.Supplies = 0& THEN
          TmpStr$ = "Planet is out of Supplies"
        END IF
      END IF
    ELSE
      DO WHILE CurPlanet.Supplies > 0& AND CheckCargoLimit% > 0
        CurShip.Supplies = CurShip.Supplies + 1
        CurPlanet.Supplies = CurPlanet.Supplies - 1&
      LOOP
      IF CurPlanet.Supplies = 0& THEN
        TmpStr$ = "Planet is out of Supplies"
      ELSE
        TmpStr$ = "Ship is out of cargo room"
      END IF
    END IF
  CASE "5"
    IF CurShip.Supplies >= 1 THEN
      CurShip.Supplies = CurShip.Supplies - 1
      CurPlanet.Supplies = CurPlanet.Supplies + 1&
      TmpStr$ = "Beamed down one Supply Unit"
    ELSE
      TmpStr$ = "All Supplies are unloaded"
    END IF
  CASE "%", CHR$(0) + CHR$(124)
    IF CurShip.Supplies >= 100 THEN
      CurShip.Supplies = CurShip.Supplies - 100
      CurPlanet.Supplies = CurPlanet.Supplies + 100&
      TmpStr$ = "Beamed down 100 Kilotons Supplies"
    ELSE
      CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
      CurShip.Supplies = 0
      TmpStr$ = "All Supplies are unloaded"
    END IF
  CASE CHR$(0) + CHR$(64)
    IF CheckCargoLimit% > 0 THEN
      IF CurPlanet.ColClans > 0& THEN
        TmpStr$ = "Beamed up 100 colonists (one clan)"
        CurShip.Colonists = CurShip.Colonists + 1
        CurPlanet.ColClans = CurPlanet.ColClans - 1&
      ELSE
        TmpStr$ = "There are no more colonists on the planet"
      END IF
    ELSE
      TmpStr$ = "Ship is out of cargo room"
    END IF
  CASE CHR$(0) + CHR$(89)
    IF CheckCargoLimit% > 99 THEN
      IF CurPlanet.ColClans > 99& THEN
        TmpStr$ = "Beamed up 10000 colonists"
        FOR Idx% = 1 TO 100
          IF CheckCargoLimit% > 0 THEN
            CurShip.Colonists = CurShip.Colonists + 1
            CurPlanet.ColClans = CurPlanet.ColClans - 1&
          END IF
        NEXT Idx%
      ELSE
        DO WHILE CurPlanet.ColClans > 0& AND CheckCargoLimit% > 0
          CurPlanet.ColClans = CurPlanet.ColClans - 1&
          CurShip.Colonists = CurShip.Colonists + 1
        LOOP
        IF CurPlanet.ColClans = 0& THEN
          TmpStr$ = "No more colonists"
        END IF
      END IF
    ELSE
      DO WHILE CurPlanet.ColClans > 0& AND CheckCargoLimit% > 0
        CurPlanet.ColClans = CurPlanet.ColClans - 1&
        CurShip.Colonists = CurShip.Colonists + 1
      LOOP
      IF CurPlanet.ColClans = 0& THEN
        TmpStr$ = "No more colonists"
      ELSE
        TmpStr$ = "Ship is out of cargo room"
      END IF
    END IF
  CASE "6"
    IF CurShip.Colonists >= 1 THEN
      CurShip.Colonists = CurShip.Colonists - 1
      CurPlanet.ColClans = CurPlanet.ColClans + 1&
      TmpStr$ = "Beamed down 100 colonists (one clan)"
    ELSE
      TmpStr$ = "There are no colonists aboard"
    END IF
  CASE "^", CHR$(0) + CHR$(125)
    IF CurShip.Colonists >= 100 THEN
      CurShip.Colonists = CurShip.Colonists - 100
      CurPlanet.ColClans = CurPlanet.ColClans + 100&
      TmpStr$ = "Beamed down 10000 colonists"
    ELSE
      CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
      CurShip.Colonists = 0
      TmpStr$ = "There are no colonists aboard"
    END IF
  CASE "7"
    IF CurShip.Credits > 0 THEN
      CurShip.Credits = CurShip.Credits - 1
      CurPlanet.Credits = CurPlanet.Credits + 1&
    END IF
  CASE "&", CHR$(0) + CHR$(126)
    IF CurShip.Credits > 100 THEN
      CurShip.Credits = CurShip.Credits - 100
      CurPlanet.Credits = CurPlanet.Credits + 100&
    ELSE
      CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
      CurShip.Credits = 0
    END IF
  CASE CHR$(0) + CHR$(65)
    IF CurPlanet.Credits > 0& AND CurShip.Credits < 10000 THEN
      CurShip.Credits = CurShip.Credits + 1
      CurPlanet.Credits = CurPlanet.Credits - 1&
    END IF
  CASE CHR$(0) + CHR$(90)
    IF CurPlanet.Credits > 99& AND CurShip.Credits < 9901 THEN
      CurPlanet.Credits = CurPlanet.Credits - 100&
      CurShip.Credits = CurShip.Credits + 100
    ELSE
      DO WHILE CurPlanet.Credits > 0& AND CurShip.Credits < 10000
        CurPlanet.Credits = CurPlanet.Credits - 1&
        CurShip.Credits = CurShip.Credits + 1
      LOOP
    END IF
  END SELECT
END SUB

' -----------------------------------------------------------------------------
' RunFullStarChart - Interactive full-screen star chart with zoom and scanner
' -----------------------------------------------------------------------------
SUB RunFullStarChart (Arg%, Arg2%)
  DIM RecPos&, RecPos2&
  TmpVal% = Arg%
  TmpVal2% = Arg2%
  GOSUB SubLoc
  DO WHILE TmpVal3% = 0
    KeyIn$ = INKEY$
    IF SharedInt23% THEN
      MouseSetPos TmpVal4%, TmpVal5%
      IF TmpVal4% <> 0 OR TmpVal5% <> 0 THEN
        KeyIn$ = "+"
        TmpVal% = TmpVal% + TmpVal4%
        TmpVal2% = TmpVal2% - TmpVal5%
      END IF
      MouseShow TmpVal6%, TmpVal7%, TmpVal8%
      MouseGetStatus TmpVal9%, TmpVal7%, TmpVal8%
      IF TmpVal6% > 0 THEN
        GOSUB SubLoc2
      END IF
      IF TmpVal9% > 0 THEN
        GOSUB SubLoc3
      END IF
    END IF
    IF KeyIn$ <> "" THEN
      TmpStr$ = KeyIn$
      IF CHR$(27) = TmpStr$ THEN
        TmpVal3% = 1
      ELSEIF CHR$(0) + CHR$(59) = TmpStr$ THEN
        GOSUB SubLoc4
      ELSEIF CHR$(0) + CHR$(60) = TmpStr$ THEN
        GOSUB SubLoc5
      ELSEIF CHR$(0) + CHR$(61) = TmpStr$ THEN
        GOSUB SubLoc6
      ELSEIF CHR$(0) + CHR$(63) = TmpStr$ THEN
        IF TmpVal10% = 1 THEN
          GOSUB SubLoc7
        END IF
        TmpVal11% = 1
      ELSEIF CHR$(0) + CHR$(64) = TmpStr$ THEN
        GOSUB SubLoc8
      ELSE
        IF CHR$(0) + CHR$(77) = TmpStr$ THEN
          TmpVal% = TmpVal% + 1
        ELSE
          IF CHR$(0) + CHR$(80) = TmpStr$ THEN
            TmpVal2% = TmpVal2% - 1
          ELSE
            IF CHR$(0) + CHR$(75) = TmpStr$ THEN
              TmpVal% = TmpVal% - 1
            ELSE
              IF CHR$(0) + CHR$(72) = TmpStr$ THEN
                TmpVal2% = TmpVal2% + 1
              ELSEIF TmpStr$ = " " THEN
                IF TmpVal12% = 0 THEN
                  TmpVal13% = 1
                ELSE
                  TmpVal11% = 1
                END IF
              ELSEIF TmpStr$ = "S" OR TmpStr$ = "s" THEN
                GOSUB SubLoc9
                TmpVal11% = 1
                TmpVal14% = TmpVal%
                TmpVal15% = TmpVal2%
              ELSEIF TmpStr$ <> "+" THEN
                IF TmpStr$ = "h" OR TmpStr$ = "H" THEN
                  ShowHelpScreen 73, 74
                  TmpVal11% = 1
                  TmpVal12% = 0
                  GOSUB SubLoc
                ELSE
                  TmpVal11% = 1
                END IF
              END IF
            END IF
          END IF
        END IF
      END IF
      IF TmpVal11% = 1 THEN
        TmpVal11% = 0
      ELSE
        IF TmpVal12% = 1 THEN
          TmpVal12% = 0
          TmpVal16% = 0
          TmpVal17% = 0
          GOSUB SubLoc10
          GOSUB SubLoc11
        END IF
        IF TmpVal3% = 0 THEN
          IF TmpVal% < 0 THEN
            TmpVal% = 0
          END IF
          IF TmpVal% > 10000 THEN
            TmpVal% = 10000
          END IF
          IF TmpVal2% < 0 THEN
            TmpVal2% = 0
          END IF
          IF TmpVal2% > 10000 THEN
            TmpVal2% = 10000
          END IF
          GOSUB SubLoc12
          GOSUB SubLoc13
          GOSUB SubLoc14
          GOSUB SubLoc15
          TmpVal14% = TmpVal%
          TmpVal15% = TmpVal2%
          GOSUB SubLoc16
        END IF
      END IF
    END IF
    IF TmpVal13% = 1 THEN
      TmpVal13% = 0
      IF TmpVal12% = 0 THEN
        SharedInt3% = 0
        SharedInt2% = 7
        SharedInt4% = 0
        TmpStr2$ = "Now showing starships only."
        DrawVectorText TmpStr2$, 200, 370
        TmpStr2$ = "Green dots are your ships, Red are alien ships."
        DrawVectorText TmpStr2$, 100, 390
        TmpStr2$ = "Green circles are your ships in orbit"
        DrawVectorText TmpStr2$, 100, 410
        SharedInt3% = 2
        TmpVal12% = 1
      END IF
    END IF
  LOOP
  SharedInt24% = 2
  DrawMainMenuBar
  EXIT SUB
SubLoc13:
  TmpVal18% = 0
  FOR Idx% = 1 TO 500
    TmpVal19% = SharedInt8%(Idx%) - TmpVal%
    IF ABS(TmpVal19%) < 315 THEN
      TmpVal20% = SharedInt9%(Idx%) - TmpVal2%
      IF ABS(TmpVal20%) < 170 THEN
        PSET (TmpVal19% + 320, 175 - TmpVal20%), 15
        IF SharedInt10%(Idx%) = CurPlayer% THEN
          CIRCLE (TmpVal19% + 320, 175 - TmpVal20%), 3!, 9
        END IF
        IF TmpVal19% = 0 AND TmpVal20% = 0 AND TmpVal12% = 0 THEN
          TmpVal17% = 12
          GOSUB SubLoc10
          TmpVal12% = 1
          SharedInt2% = 10
          SharedInt4% = 2
          SharedInt5% = 8
          DrawVectorText GetPlanetName$(Idx%), 20, 360
          SharedInt2% = 7
          TmpStr2$ = "( X :" + STR$(TmpVal%) + " )"
          DrawVectorText TmpStr2$, 20, 390
          TmpStr2$ = "( Y :" + STR$(TmpVal2%) + " )"
          DrawVectorText TmpStr2$, 170, 390
          TmpStr2$ = "Planet #" + STR$(Idx%)
          DrawVectorText TmpStr2$, 400, 360
          IF SharedInt10%(Idx%) = CurPlayer% THEN
            TmpVal21% = Idx%
            SharedInt2% = 0
            TmpStr3$ = "< F2 =  Planet >"
            DrawVectorText TmpStr3$, 305, 390
            TmpStr3$ = "< F6 = Econ >"
            DrawVectorText TmpStr3$, 492, 390
            TmpStr3$ = "< F5 =  Mining Survey >"
            DrawVectorText TmpStr3$, 390, 420
            TmpVal10% = 1
            IF SharedInt28%(Idx%) > 0 THEN
              TmpStr3$ = "< F3 = BASE >"
              DrawVectorText TmpStr3$, 215, 420
            END IF
          END IF
          IF SharedInt23% THEN
            MouseSetPos TmpVal4%, TmpVal5%
          END IF
          FOR Idx2% = 1 TO 100
            KeyIn$ = INKEY$
          NEXT Idx2%
          TmpVal18% = Idx%
        END IF
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc15:
  FOR Idx% = 1 TO 500
    TmpVal19% = SharedInt8%(Idx%) - TmpVal14%
    IF ABS(TmpVal19%) < 315 THEN
      TmpVal20% = SharedInt9%(Idx%) - TmpVal15%
      IF ABS(TmpVal20%) < 170 THEN
        IF SharedInt10%(Idx%) = CurPlayer% THEN
          CIRCLE (TmpVal19% + 320, 175 - TmpVal20%), 3!, 0
        END IF
        PSET (TmpVal19% + 320, 175 - TmpVal20%), 0
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc10:
  LINE (2, 175)-(290, 175), TmpVal17%
  LINE (638, 175)-(350, 175), TmpVal17%
  LINE (290, 150)-(290, 200), TmpVal17%
  LINE (350, 150)-(350, 200), TmpVal17%
  LINE (290, 150)-(318, 173), TmpVal17%
  LINE (290, 200)-(318, 177), TmpVal17%
  LINE (350, 150)-(322, 173), TmpVal17%
  LINE (350, 200)-(322, 177), TmpVal17%
  RETURN
SubLoc14:
  FOR Idx% = 1 TO 500
    IF SharedInt15%(Idx%) THEN
      TmpVal19% = SharedInt13%(Idx%) - TmpVal%
      IF ABS(TmpVal19%) < 315 THEN
        TmpVal20% = SharedInt14%(Idx%) - TmpVal2%
        IF ABS(TmpVal20%) < 170 AND SharedInt27%(Idx%) <> 1 THEN
          IF TmpVal19% = 0 AND TmpVal20% = 0 THEN
            IF SharedInt27%(Idx%) = 2 THEN
              TmpVal22% = Idx%
              SharedInt2% = 0
              IF TmpVal12% = 1 AND TmpVal10% = 0 THEN
                TmpStr3$ = "< F5 =  Mining Survey >"
                DrawVectorText TmpStr3$, 390, 420
                TmpVal10% = 1
              END IF
              IF TmpVal12% = 1 AND SharedInt15%(Idx%) = CurPlayer% AND SharedInt19%(Idx%) > 0 THEN
                SharedInt21% = Idx%
                LoadShipRec SharedInt19%(Idx%)
                TmpStr2$ = RTRIM$(CurShip.ShipName)
                TmpVal16% = Idx%
                SharedInt2% = 0
                TmpStr3$ = "< F1 =  Starship >"
                DrawVectorText TmpStr3$, 20, 420
              END IF
            END IF
            IF TmpVal12% = 0 THEN
              TmpVal12% = 1
              TmpVal17% = 12
              GOSUB SubLoc10
              SharedInt2% = 7
              TmpStr2$ = "ID #" + STR$(Idx%)
              DrawVectorText TmpStr2$, 400, 360
              TmpStr2$ = "Mass : " + STR$(SharedInt16%(Idx%)) + " KT"
              DrawVectorText TmpStr2$, 400, 390
              TmpStr2$ = "( X :" + STR$(TmpVal%) + " )"
              DrawVectorText TmpStr2$, 20, 390
              TmpStr2$ = "( Y :" + STR$(TmpVal2%) + " )"
              DrawVectorText TmpStr2$, 200, 390
              IF SharedInt23% THEN
                MouseSetPos TmpVal4%, TmpVal5%
              END IF
              FOR Idx2% = 1 TO 100
                KeyIn$ = INKEY$
              NEXT Idx2%
              TmpStr2$ = GetRaceName$(SharedInt15%(Idx%), 3) + " Starship"
              SharedInt2% = 14
              DrawVectorText TmpStr2$, 20, 360
              SharedInt2% = 7
            END IF
            IF SharedInt15%(Idx%) = CurPlayer% AND SharedInt19%(Idx%) > 0 THEN
              SharedInt21% = Idx%
              LoadShipRec SharedInt19%(Idx%)
              TmpStr2$ = RTRIM$(CurShip.ShipName)
              TmpVal16% = Idx%
              SharedInt2% = 0
              TmpStr3$ = "< F1 =  Starship >"
              DrawVectorText TmpStr3$, 20, 420
            END IF
          ELSE
            IF SharedInt27%(Idx%) = 0 THEN
              PSET (TmpVal19% + 320, 175 - TmpVal20%), 12
            END IF
            IF SharedInt27%(Idx%) = 2 THEN
              CIRCLE (TmpVal19% + 320, 175 - TmpVal20%), 4!, 10
            ELSE
              IF SharedInt15%(Idx%) = CurPlayer% THEN
                PSET (TmpVal19% + 320, 175 - TmpVal20%), 10
              END IF
            END IF
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc12:
  FOR Idx% = 1 TO 500
    IF SharedInt15%(Idx%) THEN
      TmpVal19% = SharedInt13%(Idx%) - TmpVal14%
      IF ABS(TmpVal19%) < 315 THEN
        TmpVal20% = SharedInt14%(Idx%) - TmpVal15%
        IF ABS(TmpVal20%) < 170 THEN
          PSET (TmpVal19% + 320, 175 - TmpVal20%), 0
          IF SharedInt27%(Idx%) = 2 THEN
            CIRCLE (TmpVal19% + 320, 175 - TmpVal20%), 4!, 0
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  RETURN
SubLoc4:
  IF TmpVal16% > 0 AND TmpVal12% = 1 AND SharedInt19%(TmpVal16%) > 0 THEN
    SelectShipDialog TmpVal%, TmpVal2%, 1
    IF CurShip.BeamType > 0 THEN
      LoadBeamSpec CurShip.BeamType
    END IF
    IF CurShip.Bays = 0 AND CurShip.TorpType > 0 THEN
      LoadTorpSpec CurShip.TorpType
    END IF
    LoadEngineSpec CurShip.EngineId
    DrawMiniStarMap 1
    SharedInt24% = 1
    ClearMainPane
    DrawShipNavPanel
    DrawShipDetailPanel 0
    DrawShipStarChart 0
    SharedInt4% = 0
    UpdateShipChart 2
    ClearStatusPane
    EXIT SUB
  END IF
  RETURN
SubLoc5:
  IF TmpVal21% > 0 AND TmpVal12% = 1 AND SharedInt20%(TmpVal21%) > 0 THEN
    LoadPlanetRec SharedInt20%(TmpVal21%)
    SharedInt22% = TmpVal21%
    DrawMiniStarMap 2
    SharedInt24% = 4
    DrawPlanetMainFrame
    DrawPlanetDetailPanel 0
    EXIT SUB
  END IF
  RETURN
SubLoc8:
  IF TmpVal21% > 0 AND TmpVal12% = 1 AND SharedInt20%(TmpVal21%) > 0 THEN
    LoadPlanetRec SharedInt20%(TmpVal21%)
    SharedInt22% = TmpVal21%
    DrawMiniStarMap 2
    SharedInt24% = 12
    DrawPlanetEconFrame
    DrawPlanetEconData 0
    EXIT SUB
  END IF
  RETURN
SubLoc6:
  IF TmpVal21% > 0 AND TmpVal12% = 1 AND SharedInt20%(TmpVal21%) > 0 AND SharedInt28%(TmpVal21%) > 0 THEN
    LoadPlanetRec SharedInt20%(TmpVal21%)
    SharedInt22% = TmpVal21%
    LoadBaseRec SharedInt28%(TmpVal21%)
    DrawMiniStarMap 2
    SharedInt24% = 5
    DrawBaseMainFrame
    DrawBaseDetailPanel 0
    EXIT SUB
  END IF
  RETURN
SubLoc7:
  IF TmpVal10% = 1 AND TmpVal12% = 1 THEN
    FOR Idx% = 1 TO 500
      IF SharedInt20%(Idx%) > 0 AND SharedInt8%(Idx%) = TmpVal% AND SharedInt9%(Idx%) = TmpVal2% THEN
        LoadPlanetRec SharedInt20%(Idx%)
        SharedInt22% = Idx%
        ShowStarbaseOverview
        TmpVal12% = 0
        GOSUB SubLoc
      END IF
    NEXT Idx%
  END IF
  RETURN
SubLoc16:
  LINE (319, 175)-(315, 175), 12
  LINE (321, 175)-(325, 175), 12
  LINE (320, 174)-(320, 170), 12
  LINE (320, 176)-(320, 180), 12
  RETURN
SubLoc9:
  SharedInt3% = 0
  LINE (310, 10)-(629, 300), 0, BF
  LINE (310, 10)-(629, 300), 14, B
  SharedInt2% = 7
  SharedInt4% = 0
  DrawVectorText "Search for a planet", 340, 35
  DrawVectorText "Enter the planet number", 330, 55
  DrawVectorText "of the planet you", 330, 75
  DrawVectorText "wish to find:", 330, 95
  ShowPopupNotice 501, TmpVal5%
  IF TmpVal5% > 0 AND TmpVal5% < 501 THEN
    TmpVal% = SharedInt8%(TmpVal5%)
    TmpVal2% = SharedInt9%(TmpVal5%)
  ELSE
    SharedInt2% = 12
    DrawVectorText "[ Sorry, Planet numbers", 330, 160
    DrawVectorText "range from 1 to 500 ONLY ]", 330, 185
    KeyIn2$ = ""
    DO WHILE KeyIn2$ = ""
      KeyIn2$ = INKEY$
    LOOP
  END IF
  TmpVal14% = TmpVal% - 1
  LINE (1, 1)-(639, 350), 7, B
  LINE (2, 2)-(638, 349), 0, BF
  SharedInt3% = 2
  GOSUB SubLoc11
  TmpVal12% = 0
  GOSUB SubLoc13
  GOSUB SubLoc14
  GOSUB SubLoc16
  RETURN
SubLoc2:
  TmpVal23% = 10000
  TmpVal24% = 1
  FOR Idx% = 1 TO 500
    IF SharedInt15%(Idx%) > 0 AND SharedInt15%(Idx%) < 12 AND SharedInt27%(Idx%) <> 1 THEN
      RecPos& = SharedInt13%(Idx%) - TmpVal%
      RecPos2& = SharedInt14%(Idx%) - TmpVal2%
      TmpVal25% = ABS(RecPos&) + ABS(RecPos2&)
      IF TmpVal23% > TmpVal25% THEN
        TmpVal24% = Idx%
        TmpVal23% = TmpVal25%
      END IF
    END IF
  NEXT Idx%
  TmpVal% = SharedInt13%(TmpVal24%)
  TmpVal2% = SharedInt14%(TmpVal24%)
  KeyIn$ = " "
  MouseSetPos TmpVal4%, TmpVal5%
  RETURN
SubLoc3:
  TmpVal23% = 10000
  TmpVal24% = 1
  FOR Idx% = 1 TO 500
    RecPos& = SharedInt8%(Idx%) - TmpVal%
    RecPos2& = SharedInt9%(Idx%) - TmpVal2%
    TmpVal25% = ABS(RecPos&) + ABS(RecPos2&)
    IF TmpVal23% > TmpVal25% THEN
      TmpVal24% = Idx%
      TmpVal23% = TmpVal25%
    END IF
  NEXT Idx%
  TmpVal% = SharedInt8%(TmpVal24%)
  TmpVal2% = SharedInt9%(TmpVal24%)
  KeyIn$ = " "
  MouseSetPos TmpVal4%, TmpVal5%
  RETURN
SubLoc11:
  LINE (2, 352)-(638, 445), 8, BF
  LINE (2, 352)-(638, 445), 9, B
  PAINT (400, 400), TmpStr4$, 9
  LINE (2, 352)-(638, 445), 0, B
  LINE (2, 352)-(638, 445), 8, B
  FOR Idx3% = 1 TO 635 STEP 20
    LINE (Idx3%, 353)-(639 - Idx3%, 444), 8, , 5186
  NEXT Idx3%
  FOR Idx4% = 353 TO 444 STEP 10
    LINE (2, Idx4%)-(638, 797 - Idx4%), 8, , 5186
  NEXT Idx4%
  TmpVal10% = 0
  RETURN
SubLoc:
  CLS
  IF SharedInt23% THEN
    MouseShow TmpVal6%, TmpVal7%, TmpVal8%
    MouseGetStatus TmpVal9%, TmpVal7%, TmpVal8%
  END IF
  ClearMainPane
  TmpStr4$ = CHR$(0) + CHR$(0) + CHR$(0) + CHR$(85) + CHR$(0) + CHR$(0) + CHR$(0) + CHR$(170)
  LINE (1, 352)-(639, 479), 9, B
  PAINT (400, 400), TmpStr4$, 9
  GOSUB SubLoc11
  LINE (1, 1)-(639, 479), 8, B
  SharedInt2% = 0
  SharedInt3% = 2
  SharedInt4% = 2
  SharedInt5% = 8
  DrawVectorText "|", 20, 455
  DrawVectorText "~", 50, 455
  DrawVectorText "{", 80, 455
  DrawVectorText "}", 110, 455
  DrawVectorText "H", 170, 455
  TmpStr2$ = "< Esc = EXIT >"
  DrawVectorText TmpStr2$, 487, 455
  TmpStr2$ = "< S = Search >"
  DrawVectorText TmpStr2$, 250, 455
  GOSUB SubLoc13
  GOSUB SubLoc14
  GOSUB SubLoc16
  TmpVal14% = TmpVal%
  TmpVal15% = TmpVal2%
  TmpVal3% = 0
  ClearStatusPane
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ComposeMessageScreen - Interactive subspace message editor writing to MESS*.DAT
' -----------------------------------------------------------------------------
SUB ComposeMessageScreen
  DIM ArrA$(15)
  DIM RecPos&, FixedBuf AS STRING * 1
  TmpStr$ = "MESS" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  IF TmpVal% >= 50 THEN
    SharedInt3% = 2
    SharedInt2% = 12
    SharedInt5% = 11
    SharedInt4% = 2
    DrawVectorText "Sorry, 50 Message Limit", 230, 200
    EXIT SUB
  END IF
  CLOSE #FileNum%
  LINE (210, 22)-(638, 370), 13, BF
  LINE (210, 24)-(570, 370), 0, BF
  LINE (210, 24)-(570, 370), 7, B
  FOR Idx% = 1 TO 15
    ArrA$(Idx%) = STRING$(40, 32)
  NEXT Idx%
  LOCATE 3, 30
  COLOR 12
  PRINT "Select race to send message to";
  COLOR 10
  FOR Idx2% = 1 TO 11
    TmpVal2% = Idx2% + 5
    KeyIn$ = LTRIM$(STR$(Idx2%))
    IF Idx2% = 10 THEN
      KeyIn$ = "A"
    END IF
    IF Idx2% = 11 THEN
      KeyIn$ = "B"
    END IF
    KeyIn$ = KeyIn$ + " : " + GetRaceName$(Idx2%, 2)
    LOCATE TmpVal2%, 30
    PRINT KeyIn$;
  NEXT Idx2%
  LOCATE 17, 30
  PRINT "U : Universal"
  Idx3% = 0
  DO WHILE Idx3% = 0
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    TmpStr2$ = KeyIn$
    IF TmpStr2$ <> "1" AND TmpStr2$ <> "2" AND TmpStr2$ <> "3" AND TmpStr2$ <> "4" AND TmpStr2$ <> "5" AND TmpStr2$ <> "6" AND TmpStr2$ <> "7" AND TmpStr2$ <> "8" AND TmpStr2$ <> "9" THEN GOTO LocLbl4
    Idx3% = VAL(KeyIn$)
    GOTO LocLbl5
LocLbl4:
    IF TmpStr2$ <> "A" AND TmpStr2$ <> "a" THEN GOTO LocLbl6
    Idx3% = 10
    GOTO LocLbl5
LocLbl6:
    IF TmpStr2$ <> "B" AND TmpStr2$ <> "b" THEN GOTO LocLbl7
    Idx3% = 11
    GOTO LocLbl5
LocLbl7:
    IF TmpStr2$ <> "U" AND TmpStr2$ <> "u" THEN GOTO LocLbl8
    TmpVal3% = 1
    Idx3% = 1
    GOTO LocLbl5
LocLbl8:
    IF CHR$(27) = TmpStr2$ THEN GOTO LocLbl9
LocLbl5:
  LOOP
  TmpVal4% = 1
  TmpVal5% = 1
  LINE (210, 24)-(570, 370), 0, BF
  LINE (210, 24)-(570, 370), 7, B
  LOCATE 3, 30
  COLOR 14
  PRINT "**** Send Subspace Message ****";
  LOCATE 4, 30
  PRINT "FROM: "; GetRaceName$(CurPlayer%, 1);
  LOCATE 5, 30
  TmpStr3$ = "TO: " + GetRaceName$(Idx3%, 1)
  IF TmpVal3% = 1 THEN
    TmpStr3$ = "Universal Message" + CHR$(13)
  END IF
  PRINT TmpStr3$
  COLOR 8
  LOCATE 21, 30
  PRINT " < F10 > when you are finished";
  LOCATE 22, 30
  PRINT " < Esc > to abort (no message)";
  DO
    KeyIn$ = INKEY$
    LOCATE TmpVal4% + 5, TmpVal5% + 29
    COLOR TmpVal6%
    PRINT CHR$(177);
    TmpVal6% = TmpVal6% + 1
    IF TmpVal6% > 15 THEN
      TmpVal6% = 6
    END IF
    IF KeyIn$ <> "" THEN
      IF ASC(KeyIn$) > 31 AND TmpVal5% <= 40 THEN
        MID$(ArrA$(TmpVal4%), TmpVal5%, 1) = KeyIn$
        LOCATE TmpVal4% + 5, TmpVal5% + 29
        COLOR 10
        PRINT KeyIn$;
        IF TmpVal5% = 40 THEN
          IF TmpVal4% < 15 THEN
            TmpVal5% = 0
            TmpVal4% = TmpVal4% + 1
          END IF
        END IF
        IF TmpVal5% < 40 THEN
          TmpVal5% = TmpVal5% + 1
        END IF
      END IF
      IF CHR$(13) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal4% < 15 THEN
          TmpVal4% = TmpVal4% + 1
        END IF
        TmpVal5% = 1
        IF TmpVal5% > 40 THEN
          TmpVal5% = 40
        END IF
      END IF
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal4% > 1 THEN
          TmpVal4% = TmpVal4% - 1
        END IF
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal4% < 15 THEN
          TmpVal4% = TmpVal4% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(75) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal5% > 1 THEN
          TmpVal5% = TmpVal5% - 1
        END IF
      END IF
      IF CHR$(8) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal5% > 1 THEN
          TmpVal5% = TmpVal5% - 1
        END IF
        COLOR 10
        FOR Idx% = TmpVal5% TO 39
          MID$(ArrA$(TmpVal4%), Idx%, 1) = MID$(ArrA$(TmpVal4%), Idx% + 1, 1)
          LOCATE TmpVal4% + 5, Idx% + 29
          PRINT MID$(ArrA$(TmpVal4%), Idx%, 1);
        NEXT Idx%
        MID$(ArrA$(TmpVal4%), 40, 1) = " "
        LOCATE TmpVal4% + 5, 69
        PRINT " ";
      END IF
      IF CHR$(0) + CHR$(77) = KeyIn$ THEN
        GOSUB SubLoc17
        IF TmpVal5% < 40 THEN
          TmpVal5% = TmpVal5% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(71) = KeyIn$ THEN
        GOSUB SubLoc17
        TmpVal5% = 1
      END IF
      IF CHR$(0) + CHR$(79) = KeyIn$ THEN
        GOSUB SubLoc17
        FOR Idx% = 1 TO 40
          IF MID$(ArrA$(TmpVal4%), Idx%, 1) <> CHR$(32) THEN
            TmpVal5% = Idx%
          END IF
        NEXT Idx%
        IF TmpVal5% < 40 THEN
          TmpVal5% = TmpVal5% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(68) = KeyIn$ THEN
        LINE (210, 22)-(638, 370), 13, BF
        SharedInt3% = 2
        SharedInt2% = 12
        SharedInt5% = 11
        SharedInt4% = 2
        DrawVectorText "Sending Message", 230, 200
        GOSUB SubLoc18
        LINE (210, 22)-(638, 370), 13, BF
        EXIT SUB
      END IF
      IF CHR$(27) = KeyIn$ THEN
        LINE (210, 22)-(638, 370), 13, BF
        EXIT SUB
      END IF
      IF CHR$(0) + CHR$(83) = KeyIn$ THEN
        COLOR 10
        FOR Idx% = TmpVal5% TO 39
          MID$(ArrA$(TmpVal4%), Idx%, 1) = MID$(ArrA$(TmpVal4%), Idx% + 1, 1)
          LOCATE TmpVal4% + 5, Idx% + 29
          PRINT MID$(ArrA$(TmpVal4%), Idx%, 1);
        NEXT Idx%
        MID$(ArrA$(TmpVal4%), 40, 1) = " "
        LOCATE TmpVal4% + 5, 69
        PRINT " ";
      END IF
      IF CHR$(0) + CHR$(82) = KeyIn$ AND TmpVal5% < 39 THEN
        COLOR 10
        FOR Idx% = 40 TO TmpVal5% + 1 STEP -1
          MID$(ArrA$(TmpVal4%), Idx%, 1) = MID$(ArrA$(TmpVal4%), Idx% - 1, 1)
          LOCATE TmpVal4% + 5, Idx% + 29
          PRINT MID$(ArrA$(TmpVal4%), Idx%, 1);
        NEXT Idx%
        MID$(ArrA$(TmpVal4%), TmpVal5%, 1) = " "
        GOSUB SubLoc17
      END IF
    END IF
  LOOP
SubLoc17:
  LOCATE TmpVal4% + 5, TmpVal5% + 29
  COLOR 10
  PRINT MID$(ArrA$(TmpVal4%), TmpVal5%, 1);
  RETURN
SubLoc18:
  TmpStr3$ = ""
  FOR Idx% = 1 TO 15
    ArrA$(Idx%) = RTRIM$(ArrA$(Idx%)) + CHR$(13)
    TmpStr3$ = TmpStr3$ + ArrA$(Idx%)
  NEXT Idx%
  TmpStr$ = "MESS" + LTRIM$(STR$(CurPlayer%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  IF TmpVal3% = 0 THEN
    GOSUB SubLoc19
  ELSE
    TmpStr3$ = "  <<< Universal Message >>>" + CHR$(13) + TmpStr3$
    FOR Idx3% = 1 TO 11
      GOSUB SubLoc19
    NEXT Idx3%
  END IF
  CLOSE #FileNum%
  RETURN
SubLoc19:
  GET #FileNum%, 1&, TmpVal%
  IF TmpVal% < 50 THEN
    TmpVal% = TmpVal% + 1
    PUT #FileNum%, 1&, TmpVal%
    DrawVectorText "Message Number " + STR$(TmpVal%), 230, 230
    TmpVal7% = (TmpVal% - 1) * 10 + 3
    TmpVal8% = (TmpVal% - 1) * 10 + 7
    TmpVal9% = (TmpVal% - 1) * 10 + 9
    TmpVal10% = (TmpVal% - 1) * 10 + 11
    IF TmpVal% = 1 THEN
      RecPos& = 503&
    ELSE
      Idx2% = TmpVal7% - 10
      GET #FileNum%, Idx2%, RecPos&
      Idx2% = TmpVal8% - 10
      GET #FileNum%, Idx2%, TmpVal11%
      RecPos& = TmpVal11% + RecPos&
    END IF
    TmpVal11% = LEN(TmpStr3$)
    PUT #FileNum%, TmpVal7%, RecPos&
    PUT #FileNum%, TmpVal8%, TmpVal11%
    PUT #FileNum%, TmpVal9%, CurPlayer%
    PUT #FileNum%, TmpVal10%, Idx3%
    Idx% = 1
    DO
      IF Idx% > TmpVal11% THEN EXIT DO
      FixedBuf = CHR$(ASC(MID$(TmpStr3$, Idx%, 1)) + 13)
      PUT #FileNum%, RecPos&, FixedBuf
      RecPos& = RecPos& + 1&
      Idx% = Idx% + 1
    LOOP
  END IF
  RETURN
LocLbl9:
  LINE (210, 22)-(638, 370), 13, BF
  DrawVcrIndicator
END SUB
