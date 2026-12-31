' =============================================================================
' HOST.BAS - VGA Planets Host 3.20 Main Turn Engine
'
' Orchestrates the full host turn sequence: turn ingestion, movement, mines,
' towing, cloaking, transfers, messages, and ship/planet/base I/O.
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
  Pad83 AS STRING * 2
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
TYPE EngineSpecRec
  EngineName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Pad28 AS STRING * 2
  FuelFactor(1 TO 9) AS LONG
END TYPE
TYPE BeamSpecRec
  BeamName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  Pad30 AS STRING * 2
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
  Pad32 AS STRING * 2
  KillPower AS INTEGER
  DamagePower AS INTEGER
END TYPE
TYPE VcrRec
  Seed AS LONG
  Signature AS INTEGER
  RightTemp AS INTEGER
  BattleType AS INTEGER
  LeftMass AS INTEGER
  LeftName AS STRING * 20
  LeftDamage AS INTEGER
  LeftCrew AS INTEGER
  LeftId AS INTEGER
  LeftRace AS INTEGER
  LeftPic AS INTEGER
  LeftHull AS INTEGER
  LeftBeamType AS INTEGER
  LeftBeamCount AS INTEGER
  LeftBays AS INTEGER
  LeftTorpType AS INTEGER
  LeftAmmo AS INTEGER
  RightName AS STRING * 20
  RightDamage AS INTEGER
  RightCrew AS INTEGER
  RightId AS INTEGER
  RightRace AS INTEGER
  RightPic AS INTEGER
  RightHull AS INTEGER
  RightBeamType AS INTEGER
  RightBeamCount AS INTEGER
  RightBays AS INTEGER
  RightTorpType AS INTEGER
  RightAmmo AS INTEGER
  LeftShields AS INTEGER
  RightShields AS INTEGER
END TYPE
TYPE HostConfigRec
  RecycleRate AS INTEGER
  LargeMeteorOdds AS INTEGER
  AllowMines AS INTEGER
  AllowAlchemy AS INTEGER
  DeleteOldMsgs AS INTEGER
  DisablePasswords AS INTEGER
  GroundKillRatio(0 TO 11) AS INTEGER
  GroundDefRatio(0 TO 11) AS INTEGER
  FreeBaseFighters(0 TO 11) AS INTEGER
  RaceMiningRate(0 TO 11) AS INTEGER
  RaceTaxRate(0 TO 11) AS INTEGER
  RebelsBuildFighters AS INTEGER
  ColoniesBuildFighters AS INTEGER
  RobotsBuildFighters AS INTEGER
  CloakFailRate AS INTEGER
  RobCloakedShips AS INTEGER
  ScanRange AS INTEGER
  DarkSenseRange AS INTEGER
  AllowHiss AS INTEGER
  AllowRebelGround AS INTEGER
  AllowSuperRefit AS INTEGER
  AllowWebMines AS INTEGER
  CloakFuelBurn AS INTEGER
  SensorRange AS INTEGER
  AllowNewNatives AS INTEGER
  AllowPlanetsAttack AS INTEGER
  BorgAssimRate AS INTEGER
  WebDecayRate AS INTEGER
  MineDecayRate AS INTEGER
  MaxMineRadius AS INTEGER
  TransuraniumRate AS INTEGER
  StructDecayRate AS INTEGER
  ClimateLimitsPop AS INTEGER
  AllowNoFuelMove AS INTEGER
  MineHitOdds AS INTEGER
  WebHitOdds AS INTEGER
  MineScanRange AS INTEGER
  MinesDestroyMines AS INTEGER
  AllowEngineShield AS INTEGER
  EngineShieldPct AS INTEGER
  ColFighterSweepRate AS INTEGER
  ColFighterSweepWeb AS INTEGER
  MineSweepRate AS INTEGER
  WebSweepRate AS INTEGER
  HissEffectRate AS INTEGER
  RobFailOdds AS INTEGER
  PlanetsAttackRebels AS INTEGER
  PlanetsAttackKlingons AS INTEGER
  MineSweepRange AS INTEGER
  WebSweepRange AS INTEGER
  AllowScienceMissions AS INTEGER
  CloakedMineHitOdds AS INTEGER
  DamageForCloakFail AS INTEGER
  AllowFedCrewBonus AS INTEGER
  SmallMeteorOdds AS INTEGER
  SmallMinNeut AS LONG
  SmallMinDur AS LONG
  SmallMinTrit AS LONG
  SmallMinMoly AS LONG
  SmallMaxNeut AS INTEGER
  SmallMaxNeutHi AS INTEGER
  SmallMaxDur AS LONG
  SmallMaxTrit AS LONG
  SmallMaxMoly AS LONG
  LargeMeteorCount AS INTEGER
  LargeMinNeut AS LONG
  LargeMinDur AS LONG
  LargeMinTrit AS LONG
  LargeMinMoly AS LONG
  LargeMaxNeut AS LONG
  LargeMaxDur AS LONG
  LargeMaxTrit AS LONG
  LargeMaxMoly AS LONG
  SendMeteorMsgs AS INTEGER
  AllowOneEngineTow AS INTEGER
  AllowHyperjump AS INTEGER
  ClimateDeathRate AS INTEGER
  AllowGravityWells AS INTEGER
  CrystalsPreferDesert AS INTEGER
  MinesDestroyWebs AS INTEGER
  ClimateLimitsPop2 AS INTEGER
  MaxPlanetIncome AS LONG
  IonStormActivity AS INTEGER
  AllowChunneling AS INTEGER
  AllowDeluxeSuperSpy AS INTEGER
  IonStormsHideMines AS INTEGER
  AllowGloryDevice AS INTEGER
  AllowAntiCloak AS INTEGER
  AllowGamblingShips AS INTEGER
  AllowCloakedAttack AS INTEGER
  AllowShipCloning AS INTEGER
  AllowBoardingParties AS INTEGER
  AllowImperialAssault AS INTEGER
  RamScoopFuelPerLY AS INTEGER
  AllowBuildFighters AS INTEGER
  AllowBioscanners AS INTEGER
  HullTechNotSlowed AS INTEGER
END TYPE
TYPE UfoRec
  ColorCode AS INTEGER
  InfoBlock AS STRING * 60
  PosX AS INTEGER
  PosY AS INTEGER
  WarpHeading AS STRING * 4
  PlanetRange AS INTEGER
  ShipRange AS INTEGER
  RadiusType AS STRING * 4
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
END TYPE
DECLARE SUB RunAlchemyShips ()
DECLARE SUB RunStarbaseOps ()
DECLARE SUB QueueBufferedMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE SUB BuildStarbaseShips ()
DECLARE SUB BuildNewStarbases ()
DECLARE FUNCTION HostRand100% ()
DECLARE SUB ChecksumBaseRec (LongArg&)
DECLARE SUB ApplyMineHit (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB ChecksumPlanetRec (LongArg&)
DECLARE SUB ChecksumShipRec (LongArg&)
DECLARE FUNCTION CheckTurnTimestamp% ()
DECLARE SUB ClearStatusLine ()
DECLARE SUB DeleteOldRstFiles ()
DECLARE SUB DeleteOldTrnFiles ()
DECLARE SUB RunSpyExploration ()
DECLARE FUNCTION HostRandBit% ()
DECLARE SUB FlushMsgBuffer (Arg%)
DECLARE SUB AppendMsgBuffer (TextArg$)
DECLARE SUB WritePlayerMsg (Arg%, TextArg$)
DECLARE SUB CountPlayerMsgs (Arg%)
DECLARE SUB LogTrnSizeError (LongArg&)
DECLARE SUB ScanEnemyTargets ()
DECLARE SUB ReadTrnHeader (LongArg&, Arg%)
DECLARE SUB RunGatherMissions ()
DECLARE SUB HostNoOpHook ()
DECLARE SUB RunMineLaying ()
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE SUB InitNewShipRec ()
DECLARE SUB DecayAndCollideMines ()
DECLARE SUB UpdateMineCodes ()
DECLARE SUB MoveAllShips ()
DECLARE SUB CheckMinefieldTransit (Arg%)
DECLARE SUB RunHyperjumps ()
DECLARE SUB RunTowingAndIntercept ()
DECLARE SUB AddMinefieldUnits (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB MergeMinefield (Arg%, Arg2%, Arg3%)
DECLARE SUB RunNativeGrowth ()
DECLARE SUB GenerateTurnTimestamp ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB HostPauseHook ()
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE FUNCTION ShipRaceSuffix$ (Arg%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB CheckRegContinuum ()
DECLARE SUB SaveHostTables ()
DECLARE SUB SaveBaseRec ()
DECLARE SUB RunSensorSweep ()
DECLARE SUB CacheShipCoords ()
DECLARE SUB LogTrnOpcode (Arg%)
DECLARE SUB RunImperialAssault ()
DECLARE SUB SavePlanetRec ()
DECLARE SUB ExtractTurnFiles ()
DECLARE SUB SaveShipRec ()
DECLARE FUNCTION GetStormName$ (Arg%)
DECLARE SUB RunShipSurrender ()
DECLARE SUB EnforceRegPenalty (Arg%, Arg2%)
DECLARE SUB RunShipToShipTransfer ()
DECLARE SUB CommitTurnTimestamp ()
DECLARE SUB RunWebDraining ()
DECLARE SUB RunShipRepairs ()
DECLARE SUB LoadVcrDataPath ()
DECLARE SUB VcrStatusHook (Arg%, Arg2%)
DECLARE SUB ProcessTurnFile (LongArg&)
DECLARE SUB MergeAllMessages ()
DECLARE SUB GenerateResultFiles ()
DECLARE SUB RunSpecialMissions ()
DECLARE SUB UpdateGenTimestamp (TextArg$)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB RunPlanetaryProd ()
DECLARE SUB RunShipToShipCombat ()
DECLARE SUB RunShipToPlanetCombat ()
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB RunPlanetUnloads ()
DECLARE SUB RunBeamTransferCodes ()
DECLARE SUB CheckCheatDetect ()
DECLARE SUB ReportConfigDiff ()
DECLARE SUB RunChunneling ()
DECLARE SUB RunShipCloning ()
DECLARE SUB RunColonizeAndDisasm ()
DECLARE SUB RunGloryDevices ()
DECLARE SUB ValidateTurnFile (Arg%)
DECLARE SUB SendPriorityPoints ()
DECLARE SUB LoadAllHostFiles ()
DECLARE SUB WriteScoreLog ()
DECLARE SUB RunMineSweeping ()
DECLARE SUB RunTerraforming ()
DECLARE SUB CalcAllShipMasses ()
DECLARE SUB RunSuperRefit ()
DECLARE SUB UniverseMassCheck2 ()
DECLARE SUB UniverseMassCheck1 ()
DECLARE SUB RunIonStorms ()
DECLARE SUB RunLokiAntiCloak ()
DECLARE SUB RunMeteorImpacts ()
DECLARE SUB INTERRUPT (N%, I AS RegType, O AS RegType)
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED SharedInt%, SharedInt2%, TargetList() AS TargetRec, SharedInt3%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt7%()
COMMON SHARED ShipClk%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), PlanX%(), PlanY%(), PlanOwn%(), BaseOwn%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), SharedInt21%(), HostCfg AS HostConfigRec, SharedInt22%()
COMMON SHARED SharedInt23%(), MineOwn%(), MineUnits&(), MineFC() AS STRING * 3, MineFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt26%(), SharedInt27%(), SharedInt28%, SharedInt29%(), SharedInt30%(), SharedInt31%()
COMMON SHARED SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%(), SharedInt39%()
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, SharedInt40%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt41%()
COMMON SHARED CurUfo AS UfoRec
  DIM ModVar AS RegType
  DIM TargetList(50) AS TargetRec
  DIM SharedInt3%(20, 11)
  DIM ShipX%(500)
  DIM ShipY%(500)
  DIM ShipOwn%(500)
  DIM SharedInt7%(500)
  DIM ShipClk%(500)
  DIM SharedInt9%(500)
  DIM SharedInt10%(500)
  DIM SharedInt11%(500)
  DIM PlanX%(500)
  DIM PlanY%(500)
  DIM PlanOwn%(500)
  DIM BaseOwn%(500)
  DIM SharedInt16%(11)
  DIM SharedInt17%(11)
  DIM SharedInt18%(11)
  DIM SharedInt19%(11)
  DIM SharedInt20%(11)
  DIM SharedInt21%(11)
  DIM SharedInt22%(500)
  DIM SharedInt23%(500)
  DIM MineUnits&(500)
  DIM MineOwn%(500)
  DIM MineFC(500) AS STRING * 3
  DIM SharedLong18&(11, 11)
  DIM SharedVar3(11) AS STRING * 25
  DIM SharedVar4(11) AS STRING * 25
  DIM SharedInt26%(500)
  DIM SharedLong&(11)
  DIM SharedLong2&(11)
  DIM SharedLong3&(11)
  DIM SharedLong4&(11)
  DIM SharedLong5&(11)
  DIM SharedLong6&(11)
  DIM SharedLong7&(11)
  DIM SharedLong8&(11)
  DIM SharedLong9&(11)
  DIM SharedLong10&(11)
  DIM SharedLong11&(11)
  DIM SharedLong12&(11)
  DIM SharedLong13&(11)
  DIM SharedLong14&(11)
  DIM SharedLong15&(11)
  DIM SharedLong16&(11)
  DIM SharedInt27%(30)
  DIM SharedInt29%(50)
  DIM SharedInt30%(50)
  DIM SharedInt31%(50)
  DIM SharedInt32%(50)
  DIM SharedInt33%(50)
  DIM SharedInt34%(50)
  DIM SharedInt35%(50)
  DIM SharedInt36%(50)
  DIM SharedInt37%(50)
  DIM SharedInt38%(50)
  DIM SharedInt39%(11)
  DIM SharedLong19&(11)
  DIM SharedVar5(11) AS STRING * 25
  DIM SharedVar6(11) AS STRING * 25
  DIM SharedLong20&(11)
  DIM MineFlg%(500)
  DIM SharedVar7(500) AS STRING * 3
  DIM SharedVar8(500) AS STRING * 3
  DIM SharedInt41%(11)
  ModVar.ax = 20736
  INTERRUPT 33, ModVar, ModVar
  DEF SEG = ModVar.bx
  ModInt% = PEEK(92)
  ModInt2% = PEEK(93)
  DEF SEG
  IF ModInt% <> 80 OR ModInt2% <> 75 THEN
    END 1
  END IF
  DIM ModLong&, ModLong2&, ModVar2 AS STRING * 1
  STACK 12000&
  SharedInt27%(14) = FREEFILE
  OPEN GameDir$ + "HOST.LOG" FOR BINARY AS #SharedInt27%(14)
  COLOR 10
  PRINT " Basic Error Trap ON"
  ON ERROR GOTO MainLbl
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN
    GameDir$ = LTRIM$(RTRIM$(GameDir$))
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  ModInt3% = FREEFILE
  OPEN "PATH.DAT" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  OPEN "PATH.DAT" FOR BINARY AS #ModInt3%
  IF LEN(GameDir$) > 0 THEN
    FOR ModLong2& = 1 TO LEN(GameDir$)
      ModVar2 = MID$(GameDir$, ModLong2&, 1)
      PUT #ModInt3%, ModLong2&, ModVar2
    NEXT ModLong2&
  END IF
  CLOSE #ModInt3%
  LoadVcrDataPath
  ModInt4% = 0
  IF LEN(DIR$(GameDir$ + "PDATA.HST")) < 1 THEN
    ModInt4% = 1
  END IF
  IF LEN(DIR$(GameDir$ + "SHIP.HST")) < 1 THEN
    ModInt4% = 1
  END IF
  IF LEN(DIR$(GameDir$ + "BDATA.HST")) < 1 THEN
    ModInt4% = 1
  END IF
  IF ModInt4% = 1 THEN
    PRINT "NO UNIVERSE DATA FOUND!"
    PRINT "HOST UNABLE TO RUN"
    END
  END IF
  SharedVar2 = CHR$(13)
  RANDOMIZE TIMER
  ModStr$ = ""
  PrintHostLog ModStr$
  ModStr2$ = ""
  PrintHostLog ModStr2$
  IF LEN(GameDir$) = 0 THEN
    ModStr3$ = " Processing files in current directory"
    PrintHostLog ModStr3$
  ELSE
    PrintHostLog " Processing files in : " + GameDir$
  END IF
  ModStr4$ = ""
  PrintHostLog ModStr4$
  OPEN GameDir$ + "ERROR.LOG" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  OPEN GameDir$ + "REG.LOG" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  OPEN GameDir$ + "HOSTMESS.TXT" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  CLOSE #SharedInt27%(14)
  OPEN GameDir$ + "HOST.LOG" FOR OUTPUT AS #SharedInt27%(14)
  CLOSE #SharedInt27%(14)
  GOSUB SubMain
  ModStr5$ = SharedVar2 + CHR$(10)
  ModStr6$ = ModStr5$ + ModStr5$ + " VGA Planets(tm)"
  ModStr6$ = ModStr6$ + " HOST Program [ Version 3.21 ]" + ModStr5$
  ModStr6$ = ModStr6$ + " Copyright (c) 1995 by Tim Wisseman" + ModStr5$
  ModStr6$ = ModStr6$ + " All rights reserved" + ModStr5$ + ModStr5$
  ModStr6$ = ModStr6$ + " HOST.EXE is a Freeware program " + ModStr5$
  ModStr6$ = ModStr6$ + ModStr5$
  PrintHostLog ModStr6$
  ModStr6$ = ""
  ModStr7$ = "Free Memory: " + STR$(FRE(-1)) + " Bytes"
  PrintHostLog ModStr7$
  COLOR 7
  ModStr8$ = "Host error log:" + SharedVar2 + CHR$(10)
  ModInt3% = FREEFILE
  OPEN GameDir$ + "ERROR.LOG" FOR BINARY AS #ModInt3%
  ModInt5% = LEN(ModStr8$)
  ModInt6% = 1
  FOR ModLong2& = 1 TO ModInt5%
    ModVar2 = MID$(ModStr8$, ModLong2&, 1)
    PUT #ModInt3%, ModInt6%, ModVar2
    ModInt6% = ModInt6% + 1
  NEXT ModLong2&
  CLOSE #ModInt3%
  ModStr8$ = " **********************" + CHR$(13) + "  " + DATE$ + "   " + TIME$ + CHR$(13)
  ModInt7% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #ModInt7%
  GET #ModInt7%, 19&, SharedInt40%
  CLOSE #ModInt7%
  ModStr8$ = ModStr8$ + "   Turn Number: " + STR$(SharedInt40% + 1) + "  " + CHR$(13) + "  "
  WriteErrorLog ModStr8$
  FOR ModLong2& = 1 TO 500&
    SharedInt10%(ModLong2&) = 100
    SharedInt11%(ModLong2&) = 100
  NEXT ModLong2&
  GenerateTurnTimestamp
  LoadAllHostFiles
  UniverseMassCheck1
  DeleteOldRstFiles
  ClearStatusLine
  FOR CurShipId% = 1 TO 11
    SharedInt21%(CurShipId%) = 1
    IF SharedInt16%(CurShipId%) = 1 THEN
      ModStr9$ = ""
      PrintHostLog ModStr9$
      ModStr10$ = "*** Searching for commands for " + GetRaceName$(CurShipId%, 1) + " ***"
      PrintHostLog ModStr10$
      SharedInt39%(CurShipId%) = -1
      IF CheckTurnTimestamp% THEN
        SharedInt39%(CurShipId%) = 0
        ValidateTurnFile ModInt8%
        IF ModInt8% = 1 THEN
          LogTrnSizeError ModLong&
          ModStr11$ = STR$(ModLong&) + " commands"
          PrintHostLog ModStr11$
          IF ModLong& > 0& THEN
            ModStr12$ = "NOW performing commands..."
            PrintHostLog ModStr12$
            FOR ModLong2& = 1 TO ModLong&
              ProcessTurnFile ModLong2&
            NEXT ModLong2&
          ELSE
            ModStr13$ = "No command OPPS found"
            PrintHostLog ModStr13$
          END IF
        END IF
      ELSE
        SharedInt21%(CurShipId%) = 0
      END IF
      IF HostCfg.DisablePasswords = 1 THEN
        ModStr14$ = "NOPASSWORD"
        UpdateGenTimestamp ModStr14$
      END IF
    END IF
  NEXT CurShipId%
  ModStr15$ = ""
  PrintHostLog ModStr15$
  ModStr16$ = "FREE MEMORY : " + STR$(FRE(-1))
  PrintHostLog ModStr16$
  ModStr17$ = ""
  PrintHostLog ModStr17$
  CheckRegContinuum
  ReportConfigDiff
  UniverseMassCheck2
  IF LEN(DIR$("AUXHOST1.EXE")) > 0 OR LEN(DIR$("AUXHOST1.BAT")) > 0 OR LEN(DIR$(GameDir$ + "AUXHOST1.INI")) THEN
    SaveHostTables
    FOR ModLong2& = 1 TO 14&
      CLOSE #SharedInt27%(ModLong2&)
    NEXT ModLong2&
    IF LEN(DIR$("AUXHOST1.EXE")) > 0 THEN
      ModStr6$ = "AUXHOST1.EXE " + GameDir$
      SHELL ModStr6$
    END IF
    IF LEN(DIR$("AUXHOST1.BAT")) > 0 THEN
      ModStr6$ = "AUXHOST1.BAT " + GameDir$
      SHELL ModStr6$
    END IF
    IF LEN(DIR$(GameDir$ + "AUXHOST1.INI")) > 0 THEN
      ModInt3% = FREEFILE
      OPEN GameDir$ + "Auxhost1.ini" FOR BINARY AS #ModInt3%
      ModStr18$ = ""
      FOR ModLong2& = 1 TO LOF(ModInt3%)
        GET #ModInt3%, ModLong2&, ModVar2
        IF ASC(ModVar2) = 13 THEN
          IF ModStr18$ > "" THEN
            SHELL ModStr18$
            ModStr18$ = ""
          END IF
        ELSE
          IF ASC(ModVar2) <> 10 THEN
            ModStr18$ = ModStr18$ + ModVar2
          END IF
        END IF
      NEXT ModLong2&
      IF ModStr18$ > "" THEN
        SHELL ModStr18$
        ModStr18$ = ""
      END IF
      CLOSE #ModInt3%
    END IF
    GOSUB SubMain
    LoadAllHostFiles
  END IF
  DeleteOldTrnFiles
  FOR ModLong2& = 1 TO 500&
    ModLong3& = ShipOwn%(ModLong2&) + ModLong3&
  NEXT ModLong2&
  ModLong3& = ModLong3& + TIMER
  RANDOMIZE ModLong3&
  RunMeteorImpacts
  RunSensorSweep
  IF HostCfg.AllowDeluxeSuperSpy = 1 THEN
    RunImperialAssault
  END IF
  UpdateMineCodes
  RunSpecialMissions
  RunPlanetUnloads
  RunShipToShipTransfer
  RunBeamTransferCodes
  RunGatherMissions
  IF HostCfg.AllowAlchemy = 1 THEN
    RunAlchemyShips
  ELSE
    ModStr19$ = " Alchemy ships DISABLED"
    PrintHostLog ModStr19$
  END IF
  RunMineLaying
  IF HostCfg.IonStormActivity > 0 THEN
    RunIonStorms
  END IF
  RunMineSweeping
  DecayAndCollideMines
  UpdateMineCodes
  RunWebDraining
  CheckCheatDetect
  RunShipRepairs
  BuildStarbaseShips
  IF HostCfg.AllowShipCloning = 1 THEN
    RunShipCloning
  END IF
  RunSuperRefit
  RunShipSurrender
  CalcAllShipMasses
  RunTowingAndIntercept
  RunHyperjumps
  MoveAllShips
  IF HostCfg.AllowGloryDevice = 1 THEN
    RunGloryDevices
  END IF
  IF HostCfg.AllowChunneling = 1 THEN
    RunChunneling
  END IF
  IF HostCfg.AllowAntiCloak = 1 THEN
    RunLokiAntiCloak
  END IF
  RunStarbaseOps
  CalcAllShipMasses
  RunNativeGrowth
  RunColonizeAndDisasm
  IF LEN(DIR$(GameDir$ + "AUXBATT.INI")) > 0 THEN
    ModStr20$ = "Using AUXBATT.INI for Combat"
    PrintHostLog ModStr20$
    SaveHostTables
    FOR ModLong2& = 1 TO 14&
      CLOSE #SharedInt27%(ModLong2&)
    NEXT ModLong2&
    ModInt3% = FREEFILE
    OPEN GameDir$ + "AUXBATT.INI" FOR BINARY AS #ModInt3%
    ModStr18$ = ""
    FOR ModLong2& = 1 TO LOF(ModInt3%)
      GET #ModInt3%, ModLong2&, ModVar2
      IF ASC(ModVar2) = 13 THEN
        IF ModStr18$ > "" THEN
          SHELL ModStr18$
          ModStr18$ = ""
        END IF
      ELSE
        IF ASC(ModVar2) <> 10 THEN
          ModStr18$ = ModStr18$ + ModVar2
        END IF
      END IF
    NEXT ModLong2&
    IF ModStr18$ > "" THEN
      SHELL ModStr18$
      ModStr18$ = ""
    END IF
    CLOSE #ModInt3%
    GOSUB SubMain
    LoadAllHostFiles
    CalcAllShipMasses
  ELSE
    RunShipToShipCombat
    CalcAllShipMasses
    RunShipToPlanetCombat
  END IF
  RunTerraforming
  RunPlanetaryProd
  BuildStarbaseShips
  CalcAllShipMasses
  CacheShipCoords
  RunSpyExploration
  WriteScoreLog
  SendPriorityPoints
  IF LEN(DIR$("AUXHOST2.EXE")) > 0 OR LEN(DIR$("AUXHOST2.BAT")) > 0 OR LEN(DIR$(GameDir$ + "AUXHOST2.INI")) > 0 THEN
    SaveHostTables
    FOR ModLong2& = 1 TO 14&
      CLOSE #SharedInt27%(ModLong2&)
    NEXT ModLong2&
    IF LEN(DIR$("AUXHOST2.EXE")) > 0 THEN
      ModStr6$ = "AUXHOST2.EXE " + GameDir$
      SHELL ModStr6$
    END IF
    IF LEN(DIR$("AUXHOST2.BAT")) > 0 THEN
      ModStr6$ = "AUXHOST2.BAT " + GameDir$
      SHELL ModStr6$
    END IF
    IF LEN(DIR$(GameDir$ + "AUXHOST2.INI")) > 0 THEN
      ModInt3% = FREEFILE
      OPEN GameDir$ + "Auxhost2.ini" FOR BINARY AS #ModInt3%
      ModStr18$ = ""
      FOR ModLong2& = 1 TO LOF(ModInt3%)
        GET #ModInt3%, ModLong2&, ModVar2
        IF ASC(ModVar2) = 13 THEN
          IF ModStr18$ > "" THEN
            SHELL ModStr18$
            ModStr18$ = ""
          END IF
        ELSE
          IF ASC(ModVar2) <> 10 THEN
            ModStr18$ = ModStr18$ + ModVar2
          END IF
        END IF
      NEXT ModLong2&
      IF ModStr18$ > "" THEN
        SHELL ModStr18$
        ModStr18$ = ""
      END IF
      CLOSE #ModInt3%
    END IF
    GOSUB SubMain
    LoadAllHostFiles
    CalcAllShipMasses
  END IF
  MergeAllMessages
  FOR CurShipId% = 1 TO 11
    IF SharedInt16%(CurShipId%) = 1 THEN
      ScanEnemyTargets
      GenerateResultFiles
    END IF
  NEXT CurShipId%
  SaveHostTables
  CommitTurnTimestamp
  FOR ModLong2& = 1 TO 14&
    CLOSE #SharedInt27%(ModLong2&)
  NEXT ModLong2&
  IF LEN(DIR$(GameDir$ + "MESSPNT.OLD")) > 0 THEN
    KILL GameDir$ + "MESSPNT.OLD"
  END IF
  IF LEN(DIR$(GameDir$ + "MESS.OLD")) > 0 THEN
    KILL GameDir$ + "MESS.OLD"
  END IF
  NAME GameDir$ + "MESSPNT.TMP" AS GameDir$ + "MESSPNT.OLD"
  NAME GameDir$ + "MESS.TMP" AS GameDir$ + "MESS.OLD"
  END
SubMain:
  SharedInt27%(1) = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #SharedInt27%(1)
  SharedInt27%(2) = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #SharedInt27%(2)
  SharedInt27%(3) = FREEFILE
  OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #SharedInt27%(3)
  SharedInt27%(4) = FREEFILE
  OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #SharedInt27%(4)
  SharedInt27%(6) = FREEFILE
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #SharedInt27%(6)
  SharedInt27%(7) = FREEFILE
  OPEN "ENGSPEC.DAT" FOR BINARY AS #SharedInt27%(7)
  SharedInt27%(8) = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #SharedInt27%(8)
  SharedInt27%(9) = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #SharedInt27%(9)
  SharedInt27%(10) = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #SharedInt27%(10)
  SharedInt27%(11) = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #SharedInt27%(11)
  SharedInt27%(14) = FREEFILE
  OPEN GameDir$ + "HOST.LOG" FOR BINARY AS #SharedInt27%(14)
  VcrStatusHook SharedInt27%(6), SharedInt27%(11)
  RETURN
MainLbl:
  ModStr21$ = "Fatal Program Error"
  WriteErrorLog ModStr21$
  ModStr21$ = "      Host program stopped before completion."
  WriteErrorLog ModStr21$
  ModStr21$ = "      BASIC Error number : " + STR$(ERR)
  WriteErrorLog ModStr21$
  IF ERR = 67 THEN
    ModStr21$ = "Not enough file handles!"
    WriteErrorLog ModStr21$
    ModStr21$ = "Increase FILES=?? to FILES=40 or higher in CONFIG.SYS"
    WriteErrorLog ModStr21$
    ModStr21$ = "And Reboot Computer"
    WriteErrorLog ModStr21$
  END IF
  END 1

' -----------------------------------------------------------------------------
' RunAlchemyShips - Convert supplies and fuel on refinery and alchemy ships
' -----------------------------------------------------------------------------
SUB RunAlchemyShips
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PrintHostLog "Looking for Alchemy ships..."
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.HullId = 97 AND HostCfg.AllowBuildFighters = 1 THEN
        CurShipId% = CurShip.Owner
        IF IsRegisteredHost% <> 1 THEN
          LoadHullSpec CurShip.HullId
          DO WHILE CurHull.MaxFuel > CurShip.Neutronium AND CurShip.Duranium > 0
            CurShip.Neutronium = CurShip.Neutronium + 1
            CurShip.Duranium = CurShip.Duranium - 1
          LOOP
          DO WHILE CurHull.MaxFuel > CurShip.Neutronium AND CurShip.Tritanium > 0
            CurShip.Neutronium = CurShip.Neutronium + 1
            CurShip.Tritanium = CurShip.Tritanium - 1
          LOOP
          DO WHILE CurHull.MaxFuel > CurShip.Neutronium AND CurShip.Molybdenum > 0
            CurShip.Neutronium = CurShip.Neutronium + 1
            CurShip.Molybdenum = CurShip.Molybdenum - 1
          LOOP
        END IF
      END IF
      IF CurShip.HullId = 104 AND CurShip.FriendlyCode <> "NAL" THEN
        TmpVal2% = -CurShip.Neutronium
        LoadHullSpec CurShip.HullId
        TmpVal3% = 0
        DO WHILE TmpVal3% = 0
          IF CurHull.MaxFuel > CurShip.Neutronium THEN
            IF CurShip.Supplies > 0 THEN
              IF CurShip.Duranium > 0 THEN
                CurShip.Supplies = CurShip.Supplies - 1
                CurShip.Duranium = CurShip.Duranium - 1
                CurShip.Neutronium = CurShip.Neutronium + 1
              ELSE
                IF CurShip.Tritanium > 0 THEN
                  CurShip.Supplies = CurShip.Supplies - 1
                  CurShip.Tritanium = CurShip.Tritanium - 1
                  CurShip.Neutronium = CurShip.Neutronium + 1
                ELSE
                  IF CurShip.Molybdenum > 0 THEN
                    CurShip.Supplies = CurShip.Supplies - 1
                    CurShip.Molybdenum = CurShip.Molybdenum - 1
                    CurShip.Neutronium = CurShip.Neutronium + 1
                  ELSE
                    TmpVal3% = 1
                  END IF
                END IF
              END IF
            ELSE
              TmpVal3% = 1
            END IF
          ELSE
            TmpVal3% = 1
          END IF
        LOOP
        TmpVal2% = TmpVal2% + CurShip.Neutronium
        SharedInt9%(Idx&) = SharedInt9%(Idx&) + TmpVal2% \ 100
        IF SharedInt9%(Idx&) > 25000 THEN
          SharedInt9%(Idx&) = 25000
        END IF
      END IF
      IF CurShip.HullId = 105 AND CurShip.FriendlyCode <> "NAL" THEN
        TmpVal2% = CurShip.Supplies
        TmpVal3% = 0
        DO WHILE TmpVal3% = 0
          IF CurShip.Supplies >= 9 THEN
            CurShipId% = CurShip.Owner
            IF IsRegisteredHost% = 0 THEN
              SELECT CASE CurShip.FriendlyCode
              CASE "alm"
                CurShip.Molybdenum = CurShip.Molybdenum + 3
              CASE "ald"
                CurShip.Duranium = CurShip.Duranium + 3
              CASE "alt"
                CurShip.Tritanium = CurShip.Tritanium + 3
              CASE "NAL"
                TmpVal3% = 1
              CASE ELSE
                CurShip.Duranium = CurShip.Duranium + 1
                CurShip.Tritanium = CurShip.Tritanium + 1
                CurShip.Molybdenum = CurShip.Molybdenum + 1
              END SELECT
            ELSE
              CurShip.Duranium = CurShip.Duranium + 1
              CurShip.Tritanium = CurShip.Tritanium + 1
              CurShip.Molybdenum = CurShip.Molybdenum + 1
            END IF
            IF TmpVal3% = 0 THEN
              CurShip.Supplies = CurShip.Supplies - 9
            END IF
          ELSE
            TmpVal3% = 1
          END IF
        LOOP
        TmpVal3% = 0
        CurShipId% = CurShip.Owner
        IF IsRegisteredHost% = 0 THEN
          DO WHILE TmpVal3% = 0
            IF CurShip.Supplies >= 3 THEN
              SELECT CASE CurShip.FriendlyCode
              CASE "alm"
                CurShip.Molybdenum = CurShip.Molybdenum + 1
                CurShip.Supplies = CurShip.Supplies - 3
              CASE "ald"
                CurShip.Duranium = CurShip.Duranium + 1
                CurShip.Supplies = CurShip.Supplies - 3
              CASE "alt"
                CurShip.Tritanium = CurShip.Tritanium + 1
                CurShip.Supplies = CurShip.Supplies - 3
              CASE ELSE
                TmpVal3% = 1
              END SELECT
            ELSE
              TmpVal3% = 1
            END IF
          LOOP
        END IF
        TmpVal2% = TmpVal2% - CurShip.Supplies
        SharedInt9%(Idx&) = SharedInt9%(Idx&) + TmpVal2% / 100!
        IF SharedInt9%(Idx&) > 25000 THEN
          SharedInt9%(Idx&) = 25000
        END IF
      END IF
      PUT #TmpVal%, RecPos&, CurShip
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' RunStarbaseOps - Process starbase defense, fighters, recycling, and refit missions
' -----------------------------------------------------------------------------
SUB RunStarbaseOps
  DIM Spare%, Spare2%
  PrintHostLog "Starbase functions"
  FOR Idx% = 1 TO 500
    IF BaseOwn%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      CurPlanetId% = Idx%
      LoadPlanetRec
      IF BaseOwn%(Idx%) <> CurBase.Owner THEN
        PrintHostLog "Base Ownership Data Conflict! ID#" + STR$(Idx%)
        WriteErrorLog "Base Ownership Data Conflict! ID#" + STR$(Idx%)
        CurBase.Owner = BaseOwn%(Idx%)
      END IF
      IF HostCfg.FreeBaseFighters(CurBase.Owner) > 0 THEN
        TmpVal% = HostCfg.FreeBaseFighters(CurBase.Owner)
        IF TmpVal% > 60 - CurBase.Fighters THEN
          TmpVal% = 60 - CurBase.Fighters
        END IF
        IF CurPlanet.SurfTrit \ 3& < TmpVal% THEN
          TmpVal% = CurPlanet.SurfTrit \ 3&
        END IF
        IF CurPlanet.SurfMoly \ 2& < TmpVal% THEN
          TmpVal% = CurPlanet.SurfMoly \ 2&
        END IF
        CurBase.Fighters = CurBase.Fighters + TmpVal%
        CurPlanet.SurfTrit = CurPlanet.SurfTrit - TmpVal% * 3
        CurPlanet.SurfMoly = CurPlanet.SurfMoly - TmpVal% * 2
      END IF
      SELECT CASE CurBase.BaseMission
      CASE 1
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND PlanX%(Idx%) = ShipX%(Idx2%) AND PlanY%(Idx%) = ShipY%(Idx2%) AND (PlanOwn%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
            CurBaseId% = Idx2%
            LoadShipRec
            LoadHullSpec CurShip.HullId
            DO WHILE CurPlanet.SurfNeut > 0& AND CurShip.Neutronium < CurHull.MaxFuel
              CurPlanet.SurfNeut = CurPlanet.SurfNeut - 1&
              CurShip.Neutronium = CurShip.Neutronium + 1
            LOOP
            SaveShipRec
          END IF
        NEXT Idx2%
      CASE 2
        DO WHILE CurBase.Defense < 200 AND CurPlanet.SurfDur > 0& AND CurPlanet.Credits > 9&
          CurBase.Defense = CurBase.Defense + 1
          CurPlanet.SurfDur = CurPlanet.SurfDur - 1&
          CurPlanet.Credits = CurPlanet.Credits - 10&
        LOOP
      CASE 3
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND PlanX%(Idx%) = ShipX%(Idx2%) AND PlanY%(Idx%) = ShipY%(Idx2%) AND (PlanOwn%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
            CurBaseId% = Idx2%
            LoadShipRec
            LoadHullSpec CurShip.HullId
            IF CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
              PrintHostLog "Loading torpedoes"
              DO WHILE CurBase.TorpStock(CurShip.TorpType) > 0 AND HostRand100% > 0
                CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) - 1
                CurShip.Ammo = CurShip.Ammo + 1
              LOOP
            END IF
            SaveShipRec
          END IF
        NEXT Idx2%
      CASE 4
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND PlanX%(Idx%) = ShipX%(Idx2%) AND PlanY%(Idx%) = ShipY%(Idx2%) AND (PlanOwn%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
            CurBaseId% = Idx2%
            LoadShipRec
            LoadHullSpec CurShip.HullId
            CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
            CurShip.Colonists = 0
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
            SaveShipRec
          END IF
        NEXT Idx2%
      CASE 5
        CurBase.Damage = CurBase.Damage - 5
        IF CurBase.Damage < 0 THEN
          CurBase.Damage = 0
        END IF
      END SELECT
      CurShipId% = BaseOwn%(Idx%)
      IF CurPlanet.FriendlyCode = "dmp" AND IsRegisteredHost% = 0 THEN
        FOR Idx3% = 1 TO 9
          IF CurBase.EngineStock(Idx3%) > 0 THEN
            LoadEngineSpec Idx3%
            DO WHILE CurBase.EngineStock(Idx3%) > 0
              CurPlanet.SurfMoly = CurEngine.CostMoly + CurPlanet.SurfMoly
              CurPlanet.SurfDur = CurEngine.CostDur + CurPlanet.SurfDur
              CurPlanet.SurfTrit = CurEngine.CostTrit + CurPlanet.SurfTrit
              CurBase.EngineStock(Idx3%) = CurBase.EngineStock(Idx3%) - 1
            LOOP
          END IF
        NEXT Idx3%
        FOR Idx3% = 1 TO 20
          IF CurBase.HullStock(Idx3%) > 0 THEN
            LoadHullSpec SharedInt3%(Idx3%, CurShipId%)
            DO WHILE CurBase.HullStock(Idx3%) > 0
              CurPlanet.SurfDur = CurHull.CostDur + CurPlanet.SurfDur
              CurPlanet.SurfTrit = CurHull.CostTrit + CurPlanet.SurfTrit
              CurPlanet.SurfMoly = CurHull.CostMoly + CurPlanet.SurfMoly
              CurBase.HullStock(Idx3%) = CurBase.HullStock(Idx3%) - 1
            LOOP
          END IF
        NEXT Idx3%
        FOR Idx3% = 1 TO 10
          IF CurBase.TubeStock(Idx3%) > 0 THEN
            LoadTorpSpec Idx3%
            DO WHILE CurBase.TubeStock(Idx3%) > 0
              CurPlanet.SurfDur = CurTorp.CostDur + CurPlanet.SurfDur
              CurPlanet.SurfTrit = CurTorp.CostTrit + CurPlanet.SurfTrit
              CurPlanet.SurfMoly = CurTorp.CostMoly + CurPlanet.SurfMoly
              CurBase.TubeStock(Idx3%) = CurBase.TubeStock(Idx3%) - 1
            LOOP
          END IF
        NEXT Idx3%
        FOR Idx3% = 1 TO 10
          IF CurBase.BeamStock(Idx3%) > 0 THEN
            LoadBeamSpec Idx3%
            DO WHILE CurBase.BeamStock(Idx3%) > 0
              CurPlanet.SurfDur = CurBeam.CostDur + CurPlanet.SurfDur
              CurPlanet.SurfTrit = CurBeam.CostTrit + CurPlanet.SurfTrit
              CurPlanet.SurfMoly = CurBeam.CostMoly + CurPlanet.SurfMoly
              CurBase.BeamStock(Idx3%) = CurBase.BeamStock(Idx3%) - 1
            LOOP
          END IF
        NEXT Idx3%
        CurBase.BuildHull = 0
        CurBase.BuildEngine = 0
        CurBase.BuildBeamType = 0
        CurBase.BuildBeamCount = 0
        CurBase.BuildTorpType = 0
        CurBase.BuildTorpCount = 0
        CurBase.BuildUnused = 0
      END IF
      SavePlanetRec
      SaveBaseRec
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' QueueBufferedMsg - Append a formatted message to BUFFPNT.TMP and BUFF.TMP
' -----------------------------------------------------------------------------
SUB QueueBufferedMsg (Arg%, TextArg$, Arg2%, TextArg2$)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, Spare%
  TmpStr$ = "(-" + TextArg$ + RIGHT$("000" + LTRIM$(STR$(Arg2%)), 3) + ")"
  TmpStr$ = TmpStr$ + TextArg2$
  IF Arg% > 11 OR Arg% < 1 THEN
    EXIT SUB
  END IF
  IF TmpStr$ = "" THEN
    EXIT SUB
  END IF
  FileNum% = FREEFILE
  OPEN "BUFFPNT.TMP" FOR BINARY AS #FileNum%
  IF LOF(FileNum%) > 0& THEN
    GET #FileNum%, 1&, TmpVal%
  ELSE
    TmpVal% = 0
  END IF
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
  FileNum% = FREEFILE
  OPEN "BUFF.TMP" FOR BINARY AS #FileNum%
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
' BuildStarbaseShips - Build queued starships at starbases using priority build points
' -----------------------------------------------------------------------------
SUB BuildStarbaseShips
  PrintHostLog "Checking for new ship building"
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 449&, TmpVal%
  CLOSE #FileNum%
  TmpVal2% = 1
  TmpVal3% = 0
  TmpVal4% = 0
  DO WHILE TmpVal4% < 500 AND TmpVal2% > 0
    TmpVal4% = TmpVal4% + 1
    TmpVal2% = 0
    TmpVal5% = 0
    FOR Idx% = 1 TO 11
      IF SharedInt41%(Idx%) > 20 THEN
        IF SharedInt41%(Idx%) > TmpVal5% THEN
          TmpVal5% = SharedInt41%(Idx%)
          TmpVal2% = Idx%
        END IF
      END IF
    NEXT Idx%
    IF TmpVal2% > 0 THEN
      FOR Idx2% = 1 TO 500
        TmpVal% = TmpVal% + 1
        IF TmpVal% > 500 THEN
          TmpVal% = 1
        END IF
        IF BaseOwn%(TmpVal%) = TmpVal2% THEN
          TurnNum% = TmpVal%
          LoadBaseRec
          IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
            PrintHostLog "Building priority build point ship"
            GOSUB SubLoc
            SharedInt41%(TmpVal2%) = SharedInt41%(TmpVal2%) - TmpVal6%
            EXIT FOR
          END IF
        END IF
      NEXT Idx2%
    END IF
  LOOP
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 449&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% > 500 THEN
    TmpVal% = 1
  END IF
  IF TmpVal% < 0 THEN
    TmpVal% = 0
  END IF
  TmpVal7% = TmpVal%
  TmpVal2% = 0
  TmpVal4% = 0
  TmpVal3% = 0
  DO WHILE TmpVal4% < 500 AND TmpVal2% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% > 500 THEN
      TmpVal% = 1
    END IF
    TmpVal4% = TmpVal4% + 1
    IF BaseOwn%(TmpVal%) > 0 THEN
      TurnNum% = TmpVal%
      LoadBaseRec
      IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
        TmpVal8% = 0
        FOR Idx3% = 1 TO 500
          IF ShipX%(Idx3%) = PlanX%(TmpVal%) AND ShipY%(Idx3%) = PlanY%(TmpVal%) AND ShipOwn%(Idx3%) = PlanOwn%(TmpVal%) AND ShipOwn%(Idx3%) <> 5 AND ShipOwn%(Idx3%) <> 7 THEN
            IF LCASE$(SharedVar7(Idx3%)) = "cln" THEN
              TmpVal8% = 1
            END IF
            IF SharedVar7(Idx3%) = "NcL" THEN
              TmpVal8% = 1
            END IF
            IF TmpVal8% = 1 THEN EXIT FOR
          END IF
        NEXT Idx3%
        IF TmpVal8% = 0 THEN
          PrintHostLog "Building queued ship"
          GOSUB SubLoc
        ELSE
          PrintHostLog "Starship build delayed by cloning"
        END IF
      END IF
    END IF
  LOOP
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 449&, TmpVal7%
  CLOSE #FileNum%
  EXIT SUB
SubLoc:
  IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
    TmpVal9% = SharedInt3%(CurBase.BuildHull, BaseOwn%(TmpVal%))
    LoadHullSpec TmpVal9%
    TmpVal6% = (CurHull.Mass + 50) \ 50
    TmpVal10% = CurBase.BuildEngine
    TmpVal11% = CurBase.EngineStock(TmpVal10%)
    IF TmpVal10% > 0 AND TmpVal9% > 0 AND TmpVal9% < 106 AND CurHull.MaxEngines <= TmpVal11% THEN
      TmpVal12% = CurBase.BuildBeamType
      TmpVal13% = CurBase.BuildBeamCount
      TmpVal14% = CurBase.BuildTorpType
      TmpVal15% = CurBase.BuildTorpCount
      TmpVal16% = CurBase.BuildUnused
      IF CurHull.MaxBeams < TmpVal13% THEN
        TmpVal13% = CurHull.MaxBeams
        IF TmpVal13% = 0 THEN
          TmpVal12% = 0
        END IF
      END IF
      IF TmpVal15% > CurHull.MaxTorps THEN
        TmpVal15% = CurHull.MaxTorps
        IF TmpVal15% = 0 THEN
          TmpVal14% = 0
        END IF
      END IF
      IF TmpVal14% > 0 THEN
        LoadTorpSpec TmpVal14%
        IF CurBase.TubeStock(TmpVal14%) < TmpVal15% THEN
          TmpVal14% = 0
          TmpVal15% = 0
        END IF
      END IF
      IF TmpVal12% > 0 THEN
        LoadBeamSpec TmpVal12%
        IF CurBase.BeamStock(TmpVal12%) < TmpVal13% THEN
          TmpVal12% = 0
          TmpVal13% = 0
        END IF
      END IF
      IF TmpVal16% > CurHull.MaxBays THEN
        TmpVal16% = CurHull.MaxBays
      END IF
      Idx3% = 0
      FOR Idx4% = 500 TO 1 STEP -1
        IF ShipOwn%(Idx4%) = 0 THEN
          Idx3% = Idx4%
        END IF
      NEXT Idx4%
      IF Idx3% = 0 THEN
        TmpStr$ = "WARNING: ALL 500 SHIP SLOTS ARE FULL!!!"
        TmpVal6% = 0
        WriteErrorLog TmpStr$
        TmpVal2% = -1
      ELSE
        ShipOwn%(Idx3%) = BaseOwn%(TmpVal%)
        InitNewShipRec
        CurShip.ShipId = Idx3%
        CurShip.Owner = BaseOwn%(TmpVal%)
        StrBuf$ = STRING$(3, BaseOwn%(TmpVal%) + 64)
        CurShip.FriendlyCode = StrBuf$
        SharedVar7(Idx3%) = StrBuf$
        CurShip.HullId = TmpVal9%
        CurShip.EngineId = TmpVal10%
        CurShip.BeamType = TmpVal12%
        CurShip.BeamCount = TmpVal13%
        CurShip.TorpType = TmpVal14%
        CurShip.TorpCount = TmpVal15%
        CurShip.Crew = CurHull.MaxCrew
        CurShip.Bays = CurHull.MaxBays
        CurShip.PosX = PlanX%(TmpVal%)
        CurShip.PosY = PlanY%(TmpVal%)
        CurShip.Owner = PlanOwn%(TmpVal%)
        ShipX%(Idx3%) = CurShip.PosX
        ShipY%(Idx3%) = CurShip.PosY
        ShipOwn%(Idx3%) = PlanOwn%(TmpVal%)
        CurShip.ShipName = RTRIM$(LTRIM$(CurHull.HullName)) + STR$(Idx3%)
        CurBaseId% = Idx3%
        SaveShipRec
        CurBase.HullStock(CurBase.BuildHull) = CurBase.HullStock(CurBase.BuildHull) - 1
        IF TmpVal10% > 0 THEN
          CurBase.EngineStock(TmpVal10%) = CurBase.EngineStock(TmpVal10%) - CurHull.MaxEngines
        END IF
        IF TmpVal12% > 0 AND TmpVal13% > 0 THEN
          CurBase.BeamStock(TmpVal12%) = CurBase.BeamStock(TmpVal12%) - TmpVal13%
        END IF
        IF TmpVal14% > 0 AND TmpVal15% > 0 THEN
          CurBase.TubeStock(TmpVal14%) = CurBase.TubeStock(TmpVal14%) - TmpVal15%
        END IF
        IF TmpVal16% > 0 THEN
          CurBase.Fighters = CurBase.Fighters - TmpVal16%
        END IF
        CurBase.BuildHull = 0
        CurBase.BuildEngine = 0
        CurBase.BuildBeamType = 0
        CurBase.BuildBeamCount = 0
        CurBase.BuildTorpType = 0
        CurBase.BuildTorpCount = 0
        CurBase.BuildUnused = 0
        SaveBaseRec
        TmpStr$ = "<<< Space Dock Message >>>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "A new " + CurHull.HullName + SharedVar2
        TmpStr$ = TmpStr$ + "Has been constructed" + SharedVar2
        TmpStr$ = TmpStr$ + "at " + GetPlanetName$(TmpVal%) + SharedVar2
        TmpStr$ = TmpStr$ + "space dock." + SharedVar2
        SendPlayerMsg BaseOwn%(TmpVal%), "d0", TmpVal%, TmpStr$
        TmpVal7% = TmpVal%
      END IF
    ELSE
      TmpStr$ = "ERROR: Player" + STR$(BaseOwn%(TmpVal%)) + " Tryed to build a ship without an engine"
      WriteErrorLog TmpStr$
      CurBase.BuildHull = 0
      CurBase.BuildEngine = 0
      CurBase.BuildBeamType = 0
      CurBase.BuildBeamCount = 0
      CurBase.BuildTorpType = 0
      CurBase.BuildTorpCount = 0
      CurBase.BuildUnused = 0
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' BuildNewStarbases - Complete construction of newly ordered planetary starbases
' -----------------------------------------------------------------------------
SUB BuildNewStarbases
  IF BaseOwn%(CurPlanetId%) <> CurShipId% THEN
    TmpStr$ = "<<< Planet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "A new starbase has been" + SharedVar2
    TmpStr$ = TmpStr$ + "constructed at" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(CurPlanetId%) + SharedVar2
    SendPlayerMsg CurShipId%, "d0", CurPlanetId%, TmpStr$
    BaseOwn%(CurPlanetId%) = CurShipId%
    CurBase.BaseId = CurPlanetId%
    CurBase.Owner = CurShipId%
    CurBase.Defense = 0
    CurBase.Damage = 0
    CurBase.EngineTech = 1
    CurBase.HullTech = 1
    CurBase.BeamTech = 1
    CurBase.TorpTech = 1
    LoadPlanetRec
    SharedLong9&(CurShipId%) = SharedLong9&(CurShipId%) - 340&
    SharedLong13&(CurShipId%) = SharedLong13&(CurShipId%) - 402&
    SharedLong7&(CurShipId%) = SharedLong7&(CurShipId%) - 120&
    SELECT CASE CurPlanet.NativeRace
    CASE 1
      CurBase.HullTech = 10
      SharedLong&(CurShipId%) = SharedLong&(CurShipId%) + 3600&
    CASE 7
      CurBase.BeamTech = 10
      SharedLong&(CurShipId%) = SharedLong&(CurShipId%) + 3600&
    CASE 8
      CurBase.EngineTech = 10
      SharedLong&(CurShipId%) = SharedLong&(CurShipId%) + 3600&
    CASE 9
      CurBase.TorpTech = 10
      SharedLong&(CurShipId%) = SharedLong&(CurShipId%) + 3600&
    END SELECT
    FOR Idx% = 1 TO 9
      CurBase.EngineStock(Idx%) = 0
    NEXT Idx%
    FOR Idx% = 1 TO 20
      CurBase.HullStock(Idx%) = 0
    NEXT Idx%
    FOR Idx% = 1 TO 10
      CurBase.BeamStock(Idx%) = 0
      CurBase.TubeStock(Idx%) = 0
      CurBase.TorpStock(Idx%) = 0
    NEXT Idx%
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
  END IF
END SUB

' -----------------------------------------------------------------------------
' HostRand100% - Return pseudo-random integer in 1..100 for host events
' -----------------------------------------------------------------------------
FUNCTION HostRand100%
  TmpVal% = CurHull.MaxCargo
  TmpVal% = TmpVal% - CurShip.Colonists - CurShip.Tritanium - CurShip.Duranium - CurShip.Molybdenum - CurShip.Supplies
  TmpVal% = TmpVal% - CurShip.Ammo
  IF TmpVal% < 0 THEN
    TmpVal% = 0
  END IF
  HostRand100% = TmpVal%
END FUNCTION

' -----------------------------------------------------------------------------
' ChecksumBaseRec - Compute byte checksum of current starbase record
' -----------------------------------------------------------------------------
SUB ChecksumBaseRec (LongArg&)
  RecPos& = 156&
  RecPos2& = SharedInt27%(2)
  PUT #RecPos2&, 1&, CurBase
  StrBuf$ = STRING$(RecPos&, 32)
  GET #RecPos2&, 1&, StrBuf$
  RecPos3& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos4& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos3& = RecPos3& + RecPos4&
  NEXT Idx&
  LongArg& = LongArg& + RecPos3&
END SUB

' -----------------------------------------------------------------------------
' ApplyMineHit - Apply damage and distress message when a ship strikes a mine
' -----------------------------------------------------------------------------
SUB ApplyMineHit (Arg%, Arg2%, Arg3%, Arg4%)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, Spare%, Spare2%, Spare3%, Spare4%
  Arg4% = 0
  TmpVal% = Arg3%
  RecPos5& = Arg%
  RecPos6& = Arg2%
  FOR Idx% = 1 TO 500
    IF MineOwn%(Idx%) > 0 AND MineOwn%(Idx%) <> CurShipId% AND MineUnits&(Idx%) > 0& THEN
      RecPos4& = MineUnits&(Idx%)
      RecPos& = RecPos5& - SharedInt22%(Idx%)
      RecPos2& = RecPos6& - SharedInt23%(Idx%)
      RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
      TmpVal2% = CurShip.Damage
      TmpVal3% = 100
      IF CurShip.Owner = 2 THEN
        TmpVal3% = 150
      END IF
      IF RecPos3& <= RecPos4& THEN
        Arg3% = Arg3% + 1
        IF (MineFlg%(Idx%) AND 1) = 0 THEN
          IF MineFC(Idx%) <> CurShip.FriendlyCode AND (ShipClk%(CurBaseId%) = 0 AND RND * 100 < HostCfg.MineHitOdds OR ShipClk%(CurBaseId%) = 1 AND RND * 1000 < HostCfg.CloakedMineHitOdds) THEN
            IF TmpVal% = -1 THEN
              LoadShipRec
            END IF
            LoadHullSpec CurShip.HullId
            IF CurHull.Mass > 0 THEN
              TmpVal4% = 10000! / (CurHull.Mass + 1)
              CurShip.Damage = CurShip.Damage + TmpVal4%
              TmpStr$ = "<<< DISTRESS CALL! >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID # " + STR$(CurBaseId%) + SharedVar2
              TmpStr$ = TmpStr$ + "Has struck a mine!" + SharedVar2
              TmpStr$ = TmpStr$ + "AT: (" + STR$(Arg%) + " ," + STR$(Arg2%) + " )" + SharedVar2
              TmpStr$ = TmpStr$ + "Damage is at " + STR$(CurShip.Damage) + "%" + SharedVar2
              TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(CurBaseId%)) + "," + STR$(ShipY%(CurBaseId%)) + " )" + SharedVar2
              TmpVal5% = 0
              IF CurShip.Damage < TmpVal3% THEN
                TmpVal5% = CurBaseId%
              END IF
              SendPlayerMsg CurShip.Owner, "e0", TmpVal5%, TmpStr$
              TmpStr$ = "<< MESSAGE FROM ENEMY >>" + SharedVar2 + TmpStr$
              SendPlayerMsg MineOwn%(Idx%), "e0", TmpVal5%, TmpStr$
            END IF
            SaveShipRec
          END IF
        ELSEIF MineFC(Idx%) <> CurShip.FriendlyCode AND INT(RND * 100) <= HostCfg.WebHitOdds AND CurShip.Owner <> 7 THEN
          IF TmpVal% = -1 THEN
            LoadShipRec
          END IF
          LoadHullSpec CurShip.HullId
          CurShip.Warp = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          TmpVal6% = CurShip.Neutronium \ 6
          IF TmpVal6% < 50 THEN
            TmpVal6% = 50
          END IF
          CurShip.Neutronium = CurShip.Neutronium - TmpVal6%
          IF CurShip.Neutronium < 0 THEN
            CurShip.Neutronium = 0
          END IF
          Arg4% = 1
          IF CurHull.Mass > 0 THEN
            TmpVal4% = 1000! / (CurHull.Mass + 1)
            CurShip.Damage = CurShip.Damage + TmpVal4%
            TmpStr$ = "<<< DISTRESS CALL! >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "ID # " + STR$(CurBaseId%) + SharedVar2
            TmpStr$ = TmpStr$ + "Has struck a WEB mine!" + SharedVar2
            TmpStr$ = TmpStr$ + "Damage is at " + STR$(CurShip.Damage) + "%" + SharedVar2
            TmpStr$ = TmpStr$ + "We are stuck in the web!" + SharedVar2
            TmpStr$ = TmpStr$ + "We are burning fuel to keep" + SharedVar2
            TmpStr$ = TmpStr$ + "our shields up!" + SharedVar2
            TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(CurBaseId%)) + "," + STR$(ShipY%(CurBaseId%)) + " )" + SharedVar2
            TmpVal5% = 0
            IF CurShip.Damage < TmpVal3% THEN
              TmpVal5% = CurBaseId%
            END IF
            SendPlayerMsg CurShip.Owner, "e0", TmpVal5%, TmpStr$
            TmpStr$ = "<< MESSAGE FROM ENEMY >>" + SharedVar2 + TmpStr$
            SendPlayerMsg MineOwn%(Idx%), "n0", TmpVal5%, TmpStr$
          END IF
          SaveShipRec
        END IF
        IF CurShip.Damage > TmpVal3% AND TmpVal2% < TmpVal3% THEN
          SharedInt28% = SharedInt28% + 1
          IF SharedInt28% <= 50 THEN
            SharedInt29%(SharedInt28%) = ShipX%(CurBaseId%)
            SharedInt30%(SharedInt28%) = ShipY%(CurBaseId%)
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ChecksumPlanetRec - Compute byte checksum of current planet record
' -----------------------------------------------------------------------------
SUB ChecksumPlanetRec (LongArg&)
  RecPos& = 85&
  RecPos2& = SharedInt27%(2)
  PUT #RecPos2&, 1&, CurPlanet
  StrBuf$ = STRING$(RecPos&, 32)
  GET #RecPos2&, 1&, StrBuf$
  RecPos3& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos4& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos3& = RecPos3& + RecPos4&
  NEXT Idx&
  LongArg& = LongArg& + RecPos3&
END SUB

' -----------------------------------------------------------------------------
' ChecksumShipRec - Compute byte checksum of current ship record
' -----------------------------------------------------------------------------
SUB ChecksumShipRec (LongArg&)
  RecPos& = 107&
  RecPos2& = SharedInt27%(2)
  PUT #RecPos2&, 1&, CurShip
  StrBuf$ = STRING$(RecPos&, 32)
  GET #RecPos2&, 1&, StrBuf$
  RecPos3& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos4& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos3& = RecPos3& + RecPos4&
  NEXT Idx&
  LongArg& = LongArg& + RecPos3&
END SUB

' -----------------------------------------------------------------------------
' CheckTurnTimestamp% - Verify PLAYER*.TRN timestamp against LASTTURN.HST
' -----------------------------------------------------------------------------
FUNCTION CheckTurnTimestamp%
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  IF LEN(DIR$(GameDir$ + TmpStr$)) > 0 THEN
    FileNum% = FREEFILE
    StrBuf$ = STRING$(10, 32)
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    GET #FileNum%, 1&, StrBuf$
    CLOSE #FileNum%
    IF StrBuf$ = "NCC1701AD9" THEN
      ExtractTurnFiles
      DIM FixedBuf AS STRING * 18, FixedBuf2 AS STRING * 18
    END IF
  END IF
  CheckTurnTimestamp% = 0
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FoundFile$ = DIR$(GameDir$ + TmpStr$)
  IF FoundFile$ = "" THEN
    PrintHostLog TmpStr$ + " not found."
    PrintHostLog "Player " + STR$(CurShipId%) + " has no new commands..."
    EXIT FUNCTION
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% <> CurShipId% THEN
    TmpStr2$ = "ERROR: The file " + TmpStr$ + " has been corrupted!"
    WriteErrorLog TmpStr2$
  END IF
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 7&, FixedBuf
  GET #FileNum%, 27&, TmpVal2%
  CLOSE #FileNum%
  TmpVal3% = 0
  FOR Idx% = 1 TO 18
    TmpVal3% = TmpVal3% + ASC(MID$(FixedBuf, Idx%, 1))
  NEXT Idx%
  PrintHostLog "The time stamp on the file reads."
  PrintHostLog LEFT$(FixedBuf, 10)
  PrintHostLog RIGHT$(FixedBuf, 8)
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, FixedBuf2
  CLOSE #FileNum%
  IF FixedBuf <> FixedBuf2 THEN
    TmpStr2$ = "Player #" + STR$(CurShipId%) + " .TRN file is stale!"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    A stale .TRN file is a .TRN file from a previous game turn."
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    Host can only use current .TRN files based on data from the"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    current game turn."
    WriteErrorLog TmpStr2$
  ELSE
    CheckTurnTimestamp% = 1
  END IF
  IF TmpVal3% <> TmpVal2% THEN
    TmpStr2$ = "Player #" + STR$(CurShipId%) + " .TRN is trying to cheat!"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    They are editing the .TRN file or data files in order"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    gain some advantage. They have been EXAMINED."
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    Their their .TRN file has been sterilize."
    WriteErrorLog TmpStr2$
    TmpStr2$ = "    Bad things will befall them..."
    WriteErrorLog TmpStr2$
    CheckTurnTimestamp% = 0
  END IF
END FUNCTION

' -----------------------------------------------------------------------------
' ClearStatusLine - Clear console status output line
' -----------------------------------------------------------------------------
SUB ClearStatusLine
  RecPos& = 0&
  TmpVal% = SharedInt27%(3)
  PUT #TmpVal%, 1&, RecPos&
END SUB

' -----------------------------------------------------------------------------
' DeleteOldRstFiles - Remove stale PLAYER*.RST files before generating new results
' -----------------------------------------------------------------------------
SUB DeleteOldRstFiles
  TmpStr$ = "PLAYER*.RST"
  FoundFile$ = DIR$(GameDir$ + TmpStr$)
  DO WHILE FoundFile$ <> ""
    KILL GameDir$ + FoundFile$
    PrintHostLog "REMOVING: " + GameDir$ + FoundFile$
    FoundFile$ = DIR$
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DeleteOldTrnFiles - Remove processed PLAYER*.TRN files after turn ingestion
' -----------------------------------------------------------------------------
SUB DeleteOldTrnFiles
  TmpStr$ = "PLAYER*.TRN"
  FoundFile$ = DIR$(GameDir$ + TmpStr$)
  DO WHILE FoundFile$ <> ""
    KILL GameDir$ + FoundFile$
    PrintHostLog "REMOVING: " + GameDir$ + FoundFile$
    FoundFile$ = DIR$
  LOOP
END SUB

' -----------------------------------------------------------------------------
' RunSpyExploration - Process Exploration and Super Spy missions on enemy planets
' -----------------------------------------------------------------------------
SUB RunSpyExploration
  DIM ArrA%(500)
  DIM RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&, RecPos5&, RecPos6&
  PrintHostLog "Checking For Spy Ships (exploration mission)"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      TmpVal2% = 0
      FOR Idx2% = 1 TO 500
        IF PlanX%(Idx2%) = ShipX%(Idx&) THEN
          IF PlanY%(Idx2%) = ShipY%(Idx&) THEN
            TmpVal2% = Idx2%
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal2% > 0 AND (ArrA%(TmpVal2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
        ArrA%(TmpVal2%) = ArrA%(TmpVal2%) OR CLNG(2! ^ ShipOwn%(Idx&))
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        GET #TmpVal%, RecPos&, CurShip
        TmpVal3% = 0
        IF CurShip.Owner = 3 AND CurShip.Mission = 9 THEN
          TmpVal3% = 1
        END IF
        CurPlanetId% = TmpVal2%
        LoadPlanetRec
        IF PlanOwn%(TmpVal2%) <> ShipOwn%(Idx&) THEN
          IF PlanOwn%(TmpVal2%) > 0 THEN
            TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
            GOSUB SubLoc2
            TmpStr$ = TmpStr$ + "There are enemy colonists" + SharedVar2
            TmpStr$ = TmpStr$ + "living on this planet." + SharedVar2
            TmpStr$ = TmpStr$ + "The colonists are part of the" + SharedVar2
            TmpStr$ = TmpStr$ + GetRaceName$(PlanOwn%(TmpVal2%), 3) + " race." + SharedVar2
            TmpStr$ = TmpStr$ + "Sensors show that there are" + SharedVar2
            TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans) + " enemy clans." + SharedVar2
            IF BaseOwn%(TmpVal2%) > 0 THEN
              TmpStr$ = TmpStr$ + "They have a starbase." + SharedVar2
            END IF
            SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
            IF TmpVal3% = 1 THEN
              TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
              TmpStr$ = TmpStr$ + "The planet has" + STR$(CurPlanet.Credits) + " megacredits" + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Mines) + " mineral mines" + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Factories) + " factories" + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Defense) + " defense outposts" + SharedVar2
              TmpStr$ = TmpStr$ + "The planetary friendly code is : " + CurPlanet.FriendlyCode + SharedVar2
              RecPos4& = CurPlanet.SurfNeut + CurPlanet.CoreNeut
              RecPos3& = CurPlanet.SurfMoly + CurPlanet.CoreMoly
              RecPos6& = CurPlanet.SurfTrit + CurPlanet.CoreTrit
              RecPos5& = CurPlanet.SurfDur + CurPlanet.CoreDur
              TmpStr$ = TmpStr$ + " Minerals on/in planet " + SharedVar2
              TmpStr$ = TmpStr$ + "N:" + STR$(RecPos4&) + " M:" + STR$(RecPos3&) + " T:" + STR$(RecPos6&) + " D:" + STR$(RecPos5&) + SharedVar2
              TmpStr$ = TmpStr$ + "  Megacredits : " + STR$(CurPlanet.Credits) + SharedVar2
              IF BaseOwn%(TmpVal4%) > 0 THEN
                TmpStr$ = TmpStr$ + "They have a starbase." + SharedVar2
              END IF
              SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
              IF RND < .2 THEN
                TmpStr$ = "<<< Planetary Message >>>" + SharedVar2 + SharedVar2
                TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(TmpVal2%) + SharedVar2
                TmpStr$ = TmpStr$ + "We have found " + GetRaceName$(ShipOwn%(Idx&), 3) + SharedVar2
                TmpStr$ = TmpStr$ + "spies on the planet." + SharedVar2
                TmpStr$ = TmpStr$ + "They have the planet's" + SharedVar2
                TmpStr$ = TmpStr$ + "friendly code!" + SharedVar2
                SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
              END IF
            END IF
          ELSE
            TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
            GOSUB SubLoc2
            TmpStr$ = TmpStr$ + "There are no enemy colonists" + SharedVar2
            TmpStr$ = TmpStr$ + "living on this planet." + SharedVar2
            TmpStr$ = TmpStr$ + "We are clear to colonize." + SharedVar2
            SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
          END IF
        END IF
      END IF
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc2:
  TmpStr$ = TmpStr$ + "Temp: " + STR$(100 - CurPlanet.Temp) + " "
  SELECT CASE CurPlanet.Temp
  CASE IS < 16
    TmpStr$ = TmpStr$ + "( Desert World )" + SharedVar2
  CASE IS < 36
    TmpStr$ = TmpStr$ + "( Tropical World )" + SharedVar2
  CASE IS < 61
    TmpStr$ = TmpStr$ + "( Temperate - warm )" + SharedVar2
  CASE IS < 86
    TmpStr$ = TmpStr$ + "( Temperate - cool )" + SharedVar2
  CASE ELSE
    TmpStr$ = TmpStr$ + "( Arctic World )" + SharedVar2
  END SELECT
  RETURN
END SUB

' -----------------------------------------------------------------------------
' HostRandBit% - Return pseudo-random binary flag
' -----------------------------------------------------------------------------
FUNCTION HostRandBit%
  HostRandBit% = CurHull.MaxFuel - CurShip.Neutronium
END FUNCTION

' -----------------------------------------------------------------------------
' FlushMsgBuffer - Close or reset BUFFPNT.TMP message buffer for a player
' -----------------------------------------------------------------------------
SUB FlushMsgBuffer (Arg%)
  Arg% = 0
  FileNum% = FREEFILE
  OPEN "BUFFPNT.TMP" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  IF TmpVal% > 0 THEN
    FOR Idx% = 1 TO TmpVal%
      TmpVal2% = (Idx% - 1) * 8 + 3
      GET #FileNum%, TmpVal2%, TmpVal3%
      IF TmpVal3% = CurShipId% THEN
        Arg% = Arg% + 1
      END IF
    NEXT Idx%
  END IF
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' AppendMsgBuffer - Write queued message text to BUFF.TMP and BUFFPNT.TMP
' -----------------------------------------------------------------------------
SUB AppendMsgBuffer (TextArg$)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, RecPos5&
  TmpVal% = 0
  FileNum% = FREEFILE
  OPEN "BUFFPNT.TMP" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    RecPos5& = RND * TmpVal2% + 1
    IF TmpVal2% < RecPos5& THEN
      RecPos5& = TmpVal2%
    END IF
    TmpVal3% = 0
    DO WHILE TmpVal2% >= RecPos5& AND TmpVal4% <= TmpVal2% AND TmpVal3% = 0
      TmpVal4% = TmpVal4% + 1
      RecPos5& = RecPos5& + 1&
      IF TmpVal2% < RecPos5& THEN
        RecPos5& = 1&
      END IF
      RecPos& = (RecPos5& - 1&) * 8& + 3&
      GET #FileNum%, RecPos&, TmpVal5%
      IF TmpVal5% = CurShipId% THEN
        TmpVal5% = 0
        PUT #FileNum%, RecPos&, TmpVal5%
        TmpVal3% = 1
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #FileNum%, RecPos2&, RecPos4&
        GET #FileNum%, RecPos3&, TmpVal6%
      END IF
    LOOP
  END IF
  CLOSE #FileNum%
  IF TmpVal3% = 1 THEN
    FileNum% = FREEFILE
    OPEN "BUFF.TMP" FOR BINARY AS #FileNum%
    TextArg$ = STRING$(TmpVal6%, 32)
    GET #FileNum%, RecPos4&, TextArg$
    RecPos4& = TmpVal6% + RecPos4&
    CLOSE #FileNum%
  ELSE
    WriteErrorLog "ERROR: LOST MESSAGE!"
  END IF
END SUB

' -----------------------------------------------------------------------------
' WritePlayerMsg - Write a direct message record for a target player
' -----------------------------------------------------------------------------
SUB WritePlayerMsg (Arg%, TextArg$)
  STATIC ModLong4&, ModInt9%, ModInt10%
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, RecPos5&
  TmpVal% = 0
  TmpVal2% = SharedInt27%(3)
  GET #TmpVal2%, 1&, TmpVal3%
  IF TmpVal3% > 0 THEN
    RecPos5& = 0&
    TmpVal4% = 0
    IF ModInt9% = CurShipId% THEN
      RecPos5& = ModLong4&
      TmpVal% = ModInt10%
    END IF
    DO WHILE TmpVal3% >= RecPos5& AND TmpVal4% = 0
      RecPos5& = RecPos5& + 1&
      RecPos& = (RecPos5& - 1&) * 8& + 3&
      GET #TmpVal2%, RecPos&, TmpVal5%
      IF TmpVal5% = CurShipId% THEN
        TmpVal% = TmpVal% + 1
      END IF
      IF Arg% = TmpVal% THEN
        TmpVal4% = 1
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #TmpVal2%, RecPos2&, RecPos4&
        GET #TmpVal2%, RecPos3&, TmpVal6%
      END IF
    LOOP
  END IF
  IF TmpVal4% = 1 THEN
    TmpVal2% = SharedInt27%(4)
    TextArg$ = STRING$(TmpVal6%, 32)
    GET #TmpVal2%, RecPos4&, TextArg$
    RecPos4& = TmpVal6% + RecPos4&
  ELSE
    WriteErrorLog "ERROR: LOST MESSAGE!"
  END IF
  ModLong4& = RecPos5&
  ModInt9% = CurShipId%
  ModInt10% = TmpVal%
END SUB

' -----------------------------------------------------------------------------
' CountPlayerMsgs - Count and report queued messages for a player
' -----------------------------------------------------------------------------
SUB CountPlayerMsgs (Arg%)
  DIM RecPos&, Idx&
  PrintHostLog "Searching for messages for player " + STR$(CurShipId%)
  Arg% = 0
  TmpVal% = SharedInt27%(3)
  GET #TmpVal%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    FOR Idx& = 1 TO TmpVal2%
      RecPos& = (Idx& - 1&) * 8& + 3&
      GET #TmpVal%, RecPos&, TmpVal3%
      IF TmpVal3% = CurShipId% THEN
        Arg% = Arg% + 1
      END IF
    NEXT Idx&
  END IF
  PrintHostLog STR$(Arg%) + " messages found."
END SUB

' -----------------------------------------------------------------------------
' LogTrnSizeError - Log truncated or oversized PLAYER*.TRN error
' -----------------------------------------------------------------------------
SUB LogTrnSizeError (LongArg&)
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% <> CurShipId% THEN
    WriteErrorLog "The file " + TmpStr$ + " is corrupted."
  END IF
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 3&, LongArg&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' ScanEnemyTargets - Scan nearby enemy ships for planets and ships into TARGET*.TMP
' -----------------------------------------------------------------------------
SUB ScanEnemyTargets
  DIM ArrA&(500)
  DIM BufB%(500)
  DIM BufB2%(500)
  FOR Idx% = 1 TO 500
    DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&
    ArrA&(Idx%) = 2000000000
  NEXT Idx%
  TmpStr$ = GameDir$ + "phoney.hst"
  IF LEN(DIR$(TmpStr$)) > 0 THEN
    FileNum% = FREEFILE
    OPEN TmpStr$ FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 500
      RecPos6& = (Idx% - 1) * 2 + 1
      GET #FileNum%, RecPos6&, BufB2%(Idx%)
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  PrintHostLog GetRaceName$(CurShipId%, 3) + " planets scan for enemy ships..."
  FOR Idx2% = 1 TO 500
    IF PlanOwn%(Idx2%) = CurShipId% THEN
      FOR Idx3% = 1 TO 500
        IF ShipOwn%(Idx3%) > 0 AND ShipOwn%(Idx3%) <> CurShipId% AND ShipClk%(Idx3%) = 0 THEN
          RecPos2& = ShipX%(Idx3%) - PlanX%(Idx2%)
          RecPos3& = ShipY%(Idx3%) - PlanY%(Idx2%)
          RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
          IF ArrA&(Idx3%) > RecPos& THEN
            ArrA&(Idx3%) = RecPos&
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  PrintHostLog GetRaceName$(CurShipId%, 3) + " ships scan for enemy ships..."
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) = CurShipId% THEN
      FOR Idx3% = 1 TO 500
        IF ShipOwn%(Idx3%) > 0 AND ShipOwn%(Idx3%) <> CurShipId% THEN
          RecPos2& = ShipX%(Idx3%) - ShipX%(Idx2%)
          RecPos3& = ShipY%(Idx3%) - ShipY%(Idx2%)
          RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
          IF ArrA&(Idx3%) > RecPos& THEN
            ArrA&(Idx3%) = RecPos&
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  RecPos4& = HostCfg.ScanRange
  RecPos4& = RecPos4& * RecPos4&
  TmpVal% = 0
  FOR Idx2% = 1 TO 500
    IF ArrA&(Idx2%) < RecPos4& AND ShipClk%(Idx2%) = 0 AND ShipOwn%(Idx2%) <> CurShipId% AND ShipOwn%(Idx2%) > 0 THEN
      BufB%(Idx2%) = 1
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx2%
  FOR Idx2% = 1 TO 500
    TmpVal2% = 0
    IF BufB%(Idx2%) = 1 THEN
      FOR Idx3% = 1 TO 500
        IF ShipX%(Idx2%) = PlanX%(Idx3%) AND ShipY%(Idx2%) = PlanY%(Idx3%) THEN
          IF PlanOwn%(Idx3%) <> CurShipId% THEN
            TmpVal2% = 1
            EXIT FOR
          END IF
        END IF
      NEXT Idx3%
      IF TmpVal2% = 1 THEN
        FOR Idx3% = 1 TO 500
          IF ShipOwn%(Idx3%) = CurShipId% AND ShipX%(Idx3%) = ShipX%(Idx2%) THEN
            IF ShipY%(Idx3%) = ShipY%(Idx2%) THEN
              TmpVal2% = 0
              EXIT FOR
            END IF
          END IF
        NEXT Idx3%
      END IF
    END IF
    IF TmpVal2% = 1 THEN
      BufB%(Idx2%) = 0
    END IF
  NEXT Idx2%
  TmpVal% = 0
  FOR Idx2% = 1 TO 500
    IF BufB%(Idx2%) = 1 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx2%
  PrintHostLog STR$(TmpVal%) + " contacts"
  IF SharedInt39%(CurShipId%) = 0 THEN
    DO WHILE TmpVal% > 50
      TmpVal% = 0
      RecPos& = 0&
      TmpVal2% = 0
      FOR Idx2% = 1 TO 500
        IF BufB%(Idx2%) = 1 THEN
          TmpVal% = TmpVal% + 1
          IF ArrA&(Idx2%) >= RecPos& THEN
            TmpVal2% = Idx2%
            RecPos& = ArrA&(Idx2%)
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal2% > 0 THEN
        IF BufB%(TmpVal2%) = 1 THEN
          BufB%(TmpVal2%) = 0
          TmpVal% = TmpVal% - 1
        END IF
      END IF
    LOOP
  END IF
  FileNum% = FREEFILE
  TmpStr2$ = GameDir$ + "ETEMP" + LTRIM$(STR$(CurShipId%)) + ".TMP"
  OPEN TmpStr2$ FOR BINARY AS #FileNum%
  RecPos5& = 0&
  PUT #FileNum%, 1&, RecPos5&
  SharedInt2% = TmpVal%
  TmpVal3% = 0
  FOR Idx2% = 1 TO 500
    IF BufB%(Idx2%) = 1 THEN
      TmpVal3% = TmpVal3% + 1
      CurBaseId% = Idx2%
      LoadShipRec
      GOSUB SubLoc3
      TargetList(TmpVal3%).ShipId = CurShip.ShipId
      TargetList(TmpVal3%).Owner = CurShip.Owner
      TargetList(TmpVal3%).Warp = CurShip.Warp
      IF CurShip.Neutronium = 0 THEN
        TargetList(TmpVal3%).Warp = 0
        TmpVal4% = -1
      END IF
      TargetList(TmpVal3%).PosX = CurShip.PosX
      TargetList(TmpVal3%).PosY = CurShip.PosY
      TargetList(TmpVal3%).HullId = CurShip.HullId
      IF BufB2%(Idx2%) > 0 AND BufB2%(Idx2%) <= 105 THEN
        TargetList(TmpVal3%).HullId = BufB2%(Idx2%)
      END IF
      TargetList(TmpVal3%).Heading = TmpVal4%
      TargetList(TmpVal3%).ShipName = CurShip.ShipName
      IF TmpVal3% = 50 THEN
        GOSUB SubLoc4
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal3% <> SharedInt2% THEN
    WriteErrorLog "ERROR: Ship scan counter error!"
  END IF
  CLOSE #FileNum%
  EXIT SUB
SubLoc4:
  RecPos5& = RecPos5& + 1&
  PUT #FileNum%, 1&, RecPos5&
  RecPos6& = (RecPos5& - 1&) * 34& + 5&
  FOR Idx% = 1 TO 20
    MID$(TargetList(50).ShipName, Idx%, 1) = CHR$(ASC(MID$(TargetList(50).ShipName, Idx%, 1)) XOR 155 - Idx% AND 255)
  NEXT Idx%
  PUT #FileNum%, RecPos6&, TargetList(50)
  TargetList(50).ShipId = 0
  TargetList(50).Owner = 0
  TargetList(50).Warp = 0
  TmpVal3% = 49
  SharedInt2% = 49
  RETURN
SubLoc3:
  TmpSng! = CurShip.WaypointDx
  TmpSng2! = CurShip.WaypointDy
  IF ABS(TmpSng!) >= 1! THEN
    TmpSng3! = ATN(ABS(TmpSng2!) / ABS(TmpSng!)) * 57.296
  ELSE
    TmpSng3! = 90
  END IF
  IF TmpSng! >= 0! THEN
    IF TmpSng2! >= 0! THEN
      TmpVal4% = 90 - TmpSng3!
    ELSE
      TmpVal4% = TmpSng3! + 90
    END IF
  ELSE
    IF TmpSng2! >= 0! THEN
      TmpVal4% = TmpSng3! + 270
    ELSE
      TmpVal4% = 270 - TmpSng3!
    END IF
  END IF
  IF CurShip.WaypointDx = 0 AND CurShip.WaypointDy = 0 THEN
    TmpVal4% = -1
  END IF
  IF CurShip.Warp < 1 THEN
    TmpVal4% = -1
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ReadTrnHeader - Read header fields from a player's .TRN file
' -----------------------------------------------------------------------------
SUB ReadTrnHeader (LongArg&, Arg%)
  DIM RecPos&
  RecPos2& = (LongArg& - 1&) * 4& + 25&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos2&, RecPos&
  IF RecPos& > 0& THEN
    GET #FileNum%, RecPos&, Arg%
  ELSE
    Arg% = 0
  END IF
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' RunGatherMissions - Process Beam Up Fuel/Duranium/Tritanium/Moly/Supplies missions
' -----------------------------------------------------------------------------
SUB RunGatherMissions
  DIM RecPos&, Idx&, RecPos2&
  PrintHostLog "Checking For Ships Beaming Up Minerals"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.Mission >= 11 AND CurShip.Mission < 20 THEN
        FOR Idx2% = 1 TO 500
          IF PlanX%(Idx2%) = CurShip.PosX AND PlanY%(Idx2%) = CurShip.PosY AND Idx2% <> Idx& THEN
            TmpStr$ = "<< Transporter Log >>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "Trying to beam cargo up from" + SharedVar2
            TmpVal2% = 0
            CurPlanetId% = Idx2%
            LoadPlanetRec
            IF PlanOwn%(Idx2%) = ShipOwn%(Idx&) THEN
              TmpVal2% = 1
              TmpStr$ = TmpStr$ + "our planet" + SharedVar2
            ELSE
              IF CurPlanet.FriendlyCode = CurShip.FriendlyCode THEN
                TmpVal2% = 1
              END IF
              IF PlanOwn%(Idx2%) = 0 THEN
                TmpVal2% = 1
                TmpStr$ = TmpStr$ + "an unowned planet" + SharedVar2
              ELSE
                TmpStr$ = TmpStr$ + "another race's planet" + SharedVar2
              END IF
            END IF
            IF TmpVal2% = 1 THEN
              TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + SharedVar2
              LoadHullSpec CurShip.HullId
              PrintHostLog "Beaming up minerals..."
              SELECT CASE CurShip.Mission
              CASE 11
                TmpVal3% = CurHull.MaxFuel - CurShip.Neutronium
                IF TmpVal3% > CurPlanet.SurfNeut THEN
                  TmpVal3% = CurPlanet.SurfNeut
                END IF
                CurShip.Neutronium = CurShip.Neutronium + TmpVal3%
                CurPlanet.SurfNeut = CurPlanet.SurfNeut - TmpVal3%
                TmpStr2$ = "neutronium"
              CASE 12
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfDur THEN
                  TmpVal3% = CurPlanet.SurfDur
                END IF
                CurShip.Duranium = CurShip.Duranium + TmpVal3%
                CurPlanet.SurfDur = CurPlanet.SurfDur - TmpVal3%
                TmpStr2$ = "duranium"
              CASE 13
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfTrit THEN
                  TmpVal3% = CurPlanet.SurfTrit
                END IF
                CurShip.Tritanium = CurShip.Tritanium + TmpVal3%
                CurPlanet.SurfTrit = CurPlanet.SurfTrit - TmpVal3%
                TmpStr2$ = "tritanium"
              CASE 14
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfMoly THEN
                  TmpVal3% = CurPlanet.SurfMoly
                END IF
                CurShip.Molybdenum = CurShip.Molybdenum + TmpVal3%
                CurPlanet.SurfMoly = CurPlanet.SurfMoly - TmpVal3%
                TmpStr2$ = "molybdenum"
              CASE 15
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.Supplies THEN
                  TmpVal3% = CurPlanet.Supplies
                END IF
                CurShip.Supplies = CurShip.Supplies + TmpVal3%
                CurPlanet.Supplies = CurPlanet.Supplies - TmpVal3%
                TmpStr2$ = "supplies"
              END SELECT
              SavePlanetRec
              TmpStr$ = TmpStr$ + STR$(TmpVal3%) + " KT of " + TmpStr2$ + SharedVar2
              TmpStr$ = TmpStr$ + "beamed up from the surface" + SharedVar2
              SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
              IF PlanOwn%(Idx2%) <> ShipOwn%(Idx&) AND PlanOwn%(Idx2%) > 0 THEN
                TmpStr$ = "<<< Planetary Message >>>" + SharedVar2 + SharedVar2
                TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(Idx2%) + SharedVar2
                TmpStr$ = TmpStr$ + "A " + GetRaceName$(ShipOwn%(Idx&), 3) + " ship has beamed" + SharedVar2
                TmpStr$ = TmpStr$ + STR$(TmpVal3%) + " KT of " + TmpStr2$ + SharedVar2
                TmpStr$ = TmpStr$ + "from the planets surface" + SharedVar2
                SendPlayerMsg PlanOwn%(Idx2%), "p0", Idx2%, TmpStr$
              END IF
            END IF
          END IF
        NEXT Idx2%
      END IF
      PUT #TmpVal%, RecPos&, CurShip
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' HostNoOpHook - Empty hook reserved in host turn loop
' -----------------------------------------------------------------------------
SUB HostNoOpHook
END SUB

' -----------------------------------------------------------------------------
' RunMineLaying - Process Lay Mines and Lay Web Mines ship missions
' -----------------------------------------------------------------------------
SUB RunMineLaying
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Idx&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&
  FOR Idx2% = 1 TO 500
    MineFlg%(Idx2%) = MineFlg%(Idx2%) AND 1
  NEXT Idx2%
  PrintHostLog "Checking For Ships Laying Mines"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      TmpVal2% = 0
      IF HostCfg.AllowWebMines = 1 AND CurShip.Mission = 9 AND CurShip.Owner = 7 THEN
        TmpVal2% = 1
      END IF
      IF (CurShip.Mission = 3 AND HostCfg.AllowMines = 1 OR TmpVal2% = 1) AND CurShip.TorpCount > 0 AND CurShip.Neutronium > 0 AND CurShip.Ammo > 0 THEN
        CurShipId% = CurShip.Owner
        TmpVal3% = 0
        IF IsRegisteredHost% = 0 AND LEFT$(CurShip.FriendlyCode, 2) = "mi" THEN
          TmpStr$ = RIGHT$(CurShip.FriendlyCode, 1)
          TmpVal3% = VAL(TmpStr$)
          IF TmpStr$ = "a" THEN
            TmpVal3% = 10
          END IF
          IF TmpStr$ = "b" THEN
            TmpVal3% = 11
          END IF
        END IF
        TmpVal4% = 0
        IF TmpVal2% = 0 THEN
          IF TmpVal3% = 0 THEN
            AddMinefieldUnits TmpVal4%, TmpVal5%, TmpVal6%, 1
          ELSE
            CurShipId% = TmpVal3%
            AddMinefieldUnits TmpVal4%, TmpVal5%, TmpVal6%, 1
          END IF
        ELSEIF TmpVal3% = 0 THEN
          MergeMinefield TmpVal4%, TmpVal5%, TmpVal6%
        ELSE
          CurShipId% = TmpVal3%
          MergeMinefield TmpVal4%, TmpVal5%, TmpVal6%
        END IF
        IF TmpVal2% = 1 AND TmpVal4% > 0 THEN
          IF (MineFlg%(TmpVal4%) AND 1) = 0 THEN
            TmpVal4% = 0
          END IF
        END IF
        IF TmpVal2% = 0 AND TmpVal4% > 0 THEN
          IF (MineFlg%(TmpVal4%) AND 1) = 1 THEN
            TmpVal4% = 0
          END IF
        END IF
        TmpVal7% = 0
        IF TmpVal4% = 0 OR TmpVal5% > 0 THEN
          FOR Idx2% = 500 TO 1 STEP -1
            IF MineOwn%(Idx2%) = 0 THEN
              TmpVal7% = Idx2%
            END IF
          NEXT Idx2%
          TmpVal4% = TmpVal7%
          IF TmpVal4% = 0 THEN
            EXIT SUB
          END IF
          SharedInt22%(TmpVal7%) = CurShip.PosX
          SharedInt23%(TmpVal7%) = CurShip.PosY
        END IF
        RecPos2& = CurShip.Ammo
        CurShipId% = CurShip.Owner
        IF IsRegisteredHost% = 0 THEN
          IF CurShip.FriendlyCode = "mdh" THEN
            RecPos2& = RecPos2& \ 2&
          END IF
          IF CurShip.FriendlyCode = "mdq" THEN
            RecPos2& = RecPos2& \ 4&
          END IF
          IF LEFT$(CurShip.FriendlyCode, 2) = "md" THEN
            TmpVal8% = VAL(RIGHT$(CurShip.FriendlyCode, 1))
            IF RIGHT$(CurShip.FriendlyCode, 1) = "0" THEN
              TmpVal8% = 10
            END IF
            TmpVal8% = 10 * TmpVal8%
            IF TmpVal8% > 0 THEN
              IF TmpVal8% <= RecPos2& THEN
                RecPos2& = TmpVal8%
              END IF
            END IF
          END IF
        END IF
        RecPos3& = CurShip.TorpType
        RecPos& = RecPos2& * RecPos3& * RecPos3&
        IF CurShip.Owner = 9 AND TmpVal3% = 0 THEN
          RecPos& = RecPos& * 4&
        END IF
        IF TmpVal3% = 9 AND CurShip.Owner = 9 THEN
          RecPos& = RecPos& * 4&
        END IF
        TmpVal9% = 0
        RecPos6& = HostCfg.MaxMineRadius
        RecPos6& = RecPos6& * RecPos6&
        IF MineUnits&(TmpVal4%) > RecPos6& THEN
          MineUnits&(TmpVal4%) = RecPos6&
          TmpVal9% = 1
        END IF
        RecPos7& = RecPos6& - MineUnits&(TmpVal4%)
        IF RecPos& > RecPos7& AND RecPos3& > 0& THEN
          RecPos8& = RecPos& - RecPos7&
          RecPos9& = RecPos8& / (RecPos3& * RecPos3&) - 1#
          RecPos& = RecPos& - RecPos8&
          IF CurShip.Owner = 9 THEN
            RecPos9& = RecPos9& / 4#
          END IF
          RecPos2& = RecPos2& - RecPos9&
          IF RecPos2& < 1& THEN
            RecPos2& = 0&
          END IF
          TmpVal9% = 1
        END IF
        IF MineUnits&(TmpVal4%) < 10000000 THEN
          MineUnits&(TmpVal4%) = MineUnits&(TmpVal4%) + RecPos&
        END IF
        CurShip.Ammo = CurShip.Ammo - RecPos2&
        MineOwn%(TmpVal4%) = CurShip.Owner
        IF TmpVal3% > 0 THEN
          MineOwn%(TmpVal4%) = TmpVal3%
        END IF
        IF TmpVal2% = 1 THEN
          MineFlg%(TmpVal4%) = MineFlg%(TmpVal4%) OR 1
        ELSE
          IF (MineFlg%(TmpVal4%) AND 1) = 1 THEN
            MineFlg%(TmpVal4%) = MineFlg%(TmpVal4%) - 1
          END IF
        END IF
        PUT #TmpVal%, RecPos4&, CurShip
        TmpStr2$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
        TmpStr2$ = TmpStr2$ + "From: " + CurShip.ShipName + SharedVar2
        TmpStr2$ = TmpStr2$ + "We have converted our" + SharedVar2
        IF TmpVal2% = 0 THEN
          TmpStr2$ = TmpStr2$ + "torpedoes into deep space mines" + SharedVar2
        ELSE
          TmpStr2$ = TmpStr2$ + "torpedoes into web mines" + SharedVar2
        END IF
        TmpStr2$ = TmpStr2$ + "and laid them in a field centered" + SharedVar2
        TmpStr2$ = TmpStr2$ + "at (" + STR$(SharedInt22%(TmpVal4%)) + " , " + STR$(SharedInt23%(TmpVal4%)) + " )" + SharedVar2
        TmpStr2$ = TmpStr2$ + STR$(RecPos&) + " mines were laid" + SharedVar2
        TmpStr2$ = TmpStr2$ + "Mine field ID# " + STR$(TmpVal4%) + " now contains" + SharedVar2
        TmpStr2$ = TmpStr2$ + STR$(MineUnits&(TmpVal4%)) + " mine units and is" + SharedVar2
        TmpStr2$ = TmpStr2$ + STR$(INT(SQR(MineUnits&(TmpVal4%)))) + " light years in radius" + SharedVar2
        IF TmpVal3% > 0 THEN
          TmpStr2$ = TmpStr2$ + "They are " + GetRaceName$(TmpVal3%, 3) + " style mines." + SharedVar2
        END IF
        IF TmpVal9% = 1 THEN
          TmpStr2$ = TmpStr2$ + "This mine field is at maximum size." + SharedVar2
        END IF
        SendPlayerMsg ShipOwn%(Idx&), "l0", TmpVal4%, TmpStr2$
      END IF
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' LoadBaseRec - Read current starbase record from BDATA.HST
' -----------------------------------------------------------------------------
SUB LoadBaseRec
  DIM RecPos&, RecPos2&
  RecPos& = 156&
  RecPos3& = TurnNum%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  TmpVal% = SharedInt27%(10)
  GET #TmpVal%, RecPos2&, CurBase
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
  GET #SharedInt27%(6), TmpVal2%, CurBeam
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
  GET #SharedInt27%(7), TmpVal2%, CurEngine
END SUB

' -----------------------------------------------------------------------------
' LoadHullSpec - Read hull specification from HULLSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadHullSpec (Arg%)
  IF Arg% < 1 THEN
    WriteErrorLog "ERROR! Impossible Hull specs! Player # " + STR$(CurShipId%)
    EXIT SUB
  END IF
  TmpVal% = SharedInt27%(8)
  TmpVal2% = 60
  TmpVal3% = (Arg% - 1) * TmpVal2% + 1
  GET #TmpVal%, TmpVal3%, CurHull
END SUB

' -----------------------------------------------------------------------------
' LoadPlanetRec - Read current planet record from PDATA.HST
' -----------------------------------------------------------------------------
SUB LoadPlanetRec
  DIM RecPos&
  RecPos2& = 85&
  RecPos3& = CurPlanetId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt27%(9)
  GET #TmpVal%, RecPos&, CurPlanet
  IF CurPlanet.ColClans > 250000 THEN
    CurPlanet.ColClans = 250000
  END IF
  IF CurPlanet.NativeClans > 250000 THEN
    CurPlanet.NativeClans = 250000
  END IF
END SUB

' -----------------------------------------------------------------------------
' LoadShipRec - Read current ship record from SHIP.HST
' -----------------------------------------------------------------------------
SUB LoadShipRec
  DIM RecPos&
  RecPos2& = 107&
  RecPos3& = CurBaseId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt27%(1)
  GET #TmpVal%, RecPos&, CurShip
  ShipOwn%(RecPos3&) = CurShip.Owner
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
  TmpVal3% = SharedInt27%(11)
  GET #TmpVal3%, TmpVal2%, CurTorp
END SUB

' -----------------------------------------------------------------------------
' InitNewShipRec - Initialize default fields for a newly constructed starship
' -----------------------------------------------------------------------------
SUB InitNewShipRec
  CurShip.ShipName = "New Ship"
  CurShip.ShipId = 0
  CurShip.Owner = 0
  CurShip.FriendlyCode = "AAA"
  CurShip.Warp = 0
  CurShip.WaypointDx = 0
  CurShip.WaypointDy = 0
  CurShip.PosX = 0
  CurShip.PosY = 0
  CurShip.EngineId = 0
  CurShip.HullId = 0
  CurShip.BeamType = 0
  CurShip.BeamCount = 0
  CurShip.Bays = 0
  CurShip.TorpType = 0
  CurShip.Ammo = 0
  CurShip.TorpCount = 0
  CurShip.Mission = 0
  CurShip.PrimaryEnemy = 0
  CurShip.TowTarget = 0
  CurShip.Damage = 0
  CurShip.Crew = 0
  CurShip.Colonists = 0
  CurShip.Neutronium = 0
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
END SUB

' -----------------------------------------------------------------------------
' DecayAndCollideMines - Decay minefields and resolve overlapping enemy mine explosions
' -----------------------------------------------------------------------------
SUB DecayAndCollideMines
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  PrintHostLog "Checking Mines"
  FOR Idx% = 1 TO 500
    RecPos& = MineUnits&(Idx%)
    IF RecPos& > 0& THEN
      IF (MineFlg%(Idx%) AND 1) = 0 THEN
        RecPos2& = HostCfg.MineDecayRate
      ELSE
        RecPos2& = HostCfg.WebDecayRate
      END IF
      RecPos& = RecPos& - RecPos& * RecPos2& / 100#
      MineUnits&(Idx%) = RecPos&
    END IF
    IF MineUnits&(Idx%) > 0& THEN
      MineUnits&(Idx%) = MineUnits&(Idx%) - 1&
    END IF
    IF MineUnits&(Idx%) <= 0& THEN
      MineOwn%(Idx%) = 0
    END IF
    IF MineOwn%(Idx%) < 1 OR MineOwn%(Idx%) > 12 THEN
      MineUnits&(Idx%) = 0&
    END IF
  NEXT Idx%
  IF HostCfg.MinesDestroyMines = 1 THEN
    FOR Idx% = 1 TO 499
      IF MineOwn%(Idx%) > 0 THEN
        FOR Idx2% = Idx% + 1 TO 500
          IF MineOwn%(Idx2%) > 0 AND MineOwn%(Idx%) <> MineOwn%(Idx2%) AND (HostCfg.MinesDestroyWebs <> 0 OR (MineFlg%(Idx%) AND 1) <> 1 AND (MineFlg%(Idx2%) AND 1) <> 1) THEN
            RecPos2& = SharedInt22%(Idx%) - SharedInt22%(Idx2%)
            RecPos3& = SharedInt23%(Idx%) - SharedInt23%(Idx2%)
            RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
            RecPos& = RecPos& - MineUnits&(Idx%) - MineUnits&(Idx2%)
            IF RecPos& < 0& THEN
              IF MineUnits&(Idx%) > MineUnits&(Idx2%) THEN
                MineUnits&(Idx%) = MineUnits&(Idx%) - MineUnits&(Idx2%)
                RecPos4& = MineUnits&(Idx2%)
                MineUnits&(Idx2%) = 0&
                MineOwn%(Idx2%) = 0
              ELSE
                MineUnits&(Idx2%) = MineUnits&(Idx2%) - MineUnits&(Idx%)
                RecPos4& = MineUnits&(Idx%)
                MineUnits&(Idx%) = 0&
                MineOwn%(Idx%) = 0
              END IF
              RecPos4& = RecPos4& * 2&
              TmpStr$ = "<< Long Range Sensors >>" + SharedVar2
              TmpStr$ = TmpStr$ + "Mine fields exploding!" + SharedVar2
              TmpStr$ = TmpStr$ + "Between (" + STR$(SharedInt22%(Idx%)) + "," + STR$(SharedInt23%(Idx%)) + ")" + SharedVar2
              TmpStr$ = TmpStr$ + "and (" + STR$(SharedInt22%(Idx2%)) + "," + STR$(SharedInt23%(Idx2%)) + ")" + SharedVar2
              TmpStr$ = TmpStr$ + STR$(RecPos4&) + " explosions detected!" + SharedVar2
              FOR Idx3% = 1 TO 11
                IF SharedInt16%(Idx3%) = 1 THEN
                  SendPlayerMsg Idx3%, "m0", Idx%, TmpStr$
                END IF
              NEXT Idx3%
            END IF
          END IF
        NEXT Idx2%
      END IF
    NEXT Idx%
  END IF
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF MineUnits&(Idx%) > 0& THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  PrintHostLog "There are " + STR$(TmpVal%) + " active mine fields."
END SUB

' -----------------------------------------------------------------------------
' UpdateMineCodes - Match each minefield's friendly code to its nearest planet
' -----------------------------------------------------------------------------
SUB UpdateMineCodes
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  PrintHostLog "Finding mine field friendly codes"
  FOR Idx% = 1 TO 500
    TmpVal% = 0
    IF MineOwn%(Idx%) > 0 THEN
      RecPos3& = 200000000
      FOR Idx2% = 1 TO 500
        IF PlanOwn%(Idx2%) = MineOwn%(Idx%) THEN
          RecPos& = SharedInt22%(Idx%) - PlanX%(Idx2%)
          RecPos2& = SharedInt23%(Idx%) - PlanY%(Idx2%)
          RecPos4& = RecPos& ^ 2# + RecPos2& ^ 2#
          IF RecPos4& < RecPos3& THEN
            TmpVal% = Idx2%
            RecPos3& = RecPos4&
          END IF
        END IF
      NEXT Idx2%
    END IF
    IF TmpVal% > 0 THEN
      CurPlanetId% = TmpVal%
      LoadPlanetRec
      TmpStr$ = CurPlanet.FriendlyCode
    ELSE
      TmpStr$ = CHR$(RND * 20 + 33) + CHR$(RND * 20 + 33) + CHR$(RND * 20 + 33)
    END IF
    MineFC(Idx%) = TmpStr$
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' MoveAllShips - Move starships along waypoints with fuel burn and gravity wells
' -----------------------------------------------------------------------------
SUB MoveAllShips
  DIM RecPos&, RecPos2&
  DIM ArrA%(500)
  DIM BufB%(500)
  DIM BufB2%(500)
  DIM BufB3%(500)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      DIM RecPos3&, Idx2&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.Mission = 8 AND CurShip.InterceptTarget > 0 AND (ShipOwn%(CurShip.InterceptTarget) < 1 OR CurShip.InterceptTarget = Idx%) THEN
        CurShip.InterceptTarget = 0
        SaveShipRec
      END IF
      IF CurShip.InterceptTarget > 0 AND CurShip.Mission = 8 AND ShipClk%(CurShip.InterceptTarget) = 1 THEN
        CurShip.InterceptTarget = 0
        SaveShipRec
      END IF
      IF CurShip.InterceptTarget > 0 AND CurShip.Mission = 8 AND CurShip.Warp > 0 THEN
        TmpVal% = CurShip.PosX
        TmpVal2% = CurShip.PosY
        CurBaseId% = CurShip.InterceptTarget
        TmpVal3% = CurBaseId%
        LoadShipRec
        RecPos5& = CurShip.PosX - TmpVal%
        RecPos6& = CurShip.PosY - TmpVal2%
        CurBaseId% = Idx%
        LoadShipRec
        CurShip.WaypointDx = RecPos5&
        CurShip.WaypointDy = RecPos6&
        IF ABS(CurShip.WaypointDx) > 3000 OR ABS(CurShip.WaypointDy) > 3000 THEN
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          CurShip.InterceptTarget = 0
        END IF
        IF CurShip.EngineId > 9 THEN
          TmpStr$ = "WARNING: Host Ship data file Corrupted! Fixing..."
          WriteErrorLog TmpStr$
          CurShip.EngineId = 9
        END IF
        IF CurShip.EngineId < 1 THEN
          TmpStr$ = "WARNING: Host Ship data file Corrupted! Fixing..."
          WriteErrorLog TmpStr$
          CurShip.EngineId = 1
        END IF
        LoadEngineSpec CurShip.EngineId
        IF CurShip.Warp < 10 THEN
          RecPos2& = CurEngine.FuelFactor(CurShip.Warp)
        ELSE
          RecPos2& = 0&
          CurShip.Warp = 0
          TmpStr$ = "Warning: " + CurShip.ShipName + " has bad warp speed data." + GetRaceName$(CurShip.Owner, 3)
          WriteErrorLog TmpStr$
        END IF
        RecPos& = SharedInt7%(Idx%) \ 10
        IF RecPos& < 1& THEN
          RecPos& = 1&
        END IF
        TmpVal4% = CurShip.Warp ^ 2!
        IF CurShip.HullId = 44 OR CurShip.HullId = 45 OR CurShip.HullId = 46 THEN
          TmpVal4% = TmpVal4% * 2
        END IF
        RecPos8& = CurShip.WaypointDx
        RecPos9& = CurShip.WaypointDy
        SharedInt% = INT(SQR(RecPos8& ^ 2# + RecPos9& ^ 2#))
        IF TmpVal4% > 0 THEN
          TmpSng! = SharedInt% / (TmpVal4% * 10000!)
        END IF
        IF SharedInt% <= TmpVal4% THEN
          RecPos2& = INT(RecPos2& * TmpSng! * RecPos&)
        ELSE
          RecPos2& = INT(RecPos2& * (RecPos& / 10000#))
        END IF
        IF CurShip.Neutronium < RecPos2& THEN
          IF CurShip.Neutronium > 0 THEN
            IF RecPos2& > 0& THEN
              TmpVal4% = TmpVal4% * (CurShip.Neutronium / RecPos2&)
              CurShip.Neutronium = 0
            END IF
          ELSE
            TmpVal4% = 0
          END IF
          RecPos2& = 0&
        END IF
        CurShip.Neutronium = CurShip.Neutronium - RecPos2&
        IF TmpVal3% = 0 THEN
          CurBaseId% = Idx%
          SaveShipRec
          CheckMinefieldTransit TmpVal4%
        ELSE
          ArrA%(Idx%) = TmpVal4%
          BufB%(Idx%) = CurShip.InterceptTarget
          IF BufB%(Idx%) = 0 THEN
            ArrA%(Idx%) = 0
          END IF
        END IF
        SaveShipRec
      END IF
    END IF
  NEXT Idx%
  PrintHostLog "Intercepting ships on an intercept course"
  RecPos3& = 107&
  TmpVal5% = SharedInt27%(1)
  FOR Idx2& = 1 TO 500&
    IF BufB%(Idx2&) > 0 THEN
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #TmpVal5%, RecPos4&, CurShip
      ShipX%(Idx2&) = CurShip.PosX
      ShipY%(Idx2&) = CurShip.PosY
      BufB2%(Idx2&) = ShipX%(Idx2&)
      BufB3%(Idx2&) = ShipY%(Idx2&)
    END IF
  NEXT Idx2&
  TmpVal6% = 0
  TmpVal7% = 0
  DO WHILE TmpVal6% = 0
    TmpVal6% = 1
    FOR Idx2& = 1 TO 500&
      IF ArrA%(Idx2&) > 0 THEN
        IF ArrA%(Idx2&) > 0 AND ShipX%(Idx2&) > ShipX%(BufB%(Idx2&)) THEN
          ShipX%(Idx2&) = ShipX%(Idx2&) - 1
          TmpVal6% = 0
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipX%(Idx2&) < ShipX%(BufB%(Idx2&)) THEN
          ShipX%(Idx2&) = ShipX%(Idx2&) + 1
          TmpVal6% = 0
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipY%(Idx2&) > ShipY%(BufB%(Idx2&)) THEN
          ShipY%(Idx2&) = ShipY%(Idx2&) - 1
          TmpVal6% = 0
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipY%(Idx2&) < ShipY%(BufB%(Idx2&)) THEN
          ShipY%(Idx2&) = ShipY%(Idx2&) + 1
          TmpVal6% = 0
        END IF
        CurBaseId% = Idx2&
        CurShipId% = ShipOwn%(CurBaseId%)
        ApplyMineHit ShipX%(Idx2&), ShipY%(Idx2&), -1, TmpVal8%
        IF TmpVal8% > 0 THEN
          ArrA%(Idx2&) = 0
        END IF
        RecPos5& = ShipX%(Idx2&) - BufB2%(Idx2&)
        RecPos6& = ShipY%(Idx2&) - BufB3%(Idx2&)
        RecPos7& = SQR(RecPos5& ^ 2# + RecPos6& ^ 2#)
        IF ArrA%(Idx2&) <= RecPos7& THEN
          ArrA%(Idx2&) = 0
        END IF
      END IF
    NEXT Idx2&
    TmpVal7% = TmpVal7% + 1
    IF TmpVal7% > 300 THEN
      TmpVal6% = 1
    END IF
    IF TmpVal7% MOD 10 = 0 THEN
      PRINT ".";
    END IF
  LOOP
  PRINT
  RecPos3& = 107&
  TmpVal5% = SharedInt27%(1)
  FOR Idx2& = 1 TO 500&
    IF BufB%(Idx2&) > 0 THEN
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #TmpVal5%, RecPos4&, CurShip
      CurShip.PosX = ShipX%(Idx2&)
      CurShip.PosY = ShipY%(Idx2&)
      CurShip.WaypointDx = ShipX%(BufB%(Idx2&)) - ShipX%(Idx2&)
      CurShip.WaypointDy = ShipY%(BufB%(Idx2&)) - ShipY%(Idx2&)
      PUT #TmpVal5%, RecPos4&, CurShip
    END IF
  NEXT Idx2&
END SUB

' -----------------------------------------------------------------------------
' CheckMinefieldTransit - Test moving ship path against enemy minefields and webs
' -----------------------------------------------------------------------------
SUB CheckMinefieldTransit (Arg%)
  DIM TmpSng!, RecPos&, RecPos2&, RecPos3&, RecPos4&
  TmpVal% = CurShip.Damage
  RecPos& = CurShip.PosX
  RecPos3& = CurShip.PosY
  CurShipId% = CurShip.Owner
  RecPos2& = CurShip.WaypointDx + CurShip.PosX
  RecPos4& = CurShip.WaypointDy + CurShip.PosY
  TmpSng2! = SQR((RecPos& - RecPos2&) ^ 2# + (RecPos3& - RecPos4&) ^ 2#)
  IF TmpSng2! < .0001 THEN
    EXIT SUB
  END IF
  IF Arg% < 0 THEN
    EXIT SUB
  END IF
  TmpSng3! = (RecPos2& - RecPos&) / TmpSng2!
  TmpSng4! = (RecPos4& - RecPos3&) / TmpSng2!
  TmpSng5! = RecPos&
  TmpSng6! = RecPos3&
  TmpSng! = SQR((TmpSng5! - RecPos&) ^ 2# + (TmpSng6! - RecPos3&) ^ 2#)
  DO WHILE Arg% > TmpSng! AND TmpVal2% = 0
    TmpSng5! = TmpSng5! + TmpSng3!
    TmpSng6! = TmpSng6! + TmpSng4!
    TmpSng! = SQR((TmpSng5! - RecPos&) ^ 2# + (TmpSng6! - RecPos3&) ^ 2#)
    TmpSng2! = SQR((TmpSng5! - RecPos2&) ^ 2# + (TmpSng6! - RecPos4&) ^ 2#)
    TmpVal3% = INT(TmpSng5! + .5)
    TmpVal4% = INT(TmpSng6! + .5)
    CurBaseId% = CurShip.ShipId
    ApplyMineHit TmpVal3%, TmpVal4%, TmpVal5%, TmpVal6%
    IF CurShip.Damage > TmpVal% THEN
      TmpVal% = CurShip.Damage
      LoadHullSpec CurShip.HullId
      IF CurHull.TechLevel >= HostCfg.HullTechNotSlowed THEN GOTO LocLbl
      TmpVal7% = Arg% - 10
      IF TmpVal7% > 0 THEN
        Arg% = TmpVal7%
      END IF
LocLbl:
      IF ShipClk%(CurBaseId%) > 0 THEN
        IF CurShip.Damage >= HostCfg.DamageForCloakFail THEN
          ShipClk%(CurBaseId%) = 0
        END IF
      END IF
    END IF
    IF CurShip.Damage > 150 OR CurShip.Owner <> 2 AND CurShip.Damage > 100 THEN
      TmpVal2% = 1
    END IF
    IF TmpVal6% = 1 THEN
      TmpVal2% = 1
    END IF
    IF TmpSng2! < .9 AND CurShip.Warp > 1 THEN
      TmpVal2% = 1
      TmpSng5! = RecPos2&
      TmpSng6! = RecPos4&
    END IF
  LOOP
  TmpVal3% = INT(TmpSng5!)
  TmpVal4% = INT(TmpSng6!)
  IF CurShip.HullId = 96 THEN
    IF IsRegisteredHost% = 0 THEN
      CurShip.Neutronium = CurShip.Neutronium + HostCfg.RamScoopFuelPerLY * TmpSng!
      LoadHullSpec CurShip.HullId
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        CurShip.Neutronium = CurHull.MaxFuel
      END IF
      IF CurShip.Neutronium < 0 THEN
        CurShip.Neutronium = 0
      END IF
    END IF
  END IF
  TmpVal2% = 0
  FOR Idx% = 1 TO 500
    IF ABS(TmpVal3% - PlanX%(Idx%)) = 0 THEN
      IF ABS(TmpVal4% - PlanY%(Idx%)) = 0 THEN
        TmpVal2% = 1
        EXIT FOR
      END IF
    END IF
  NEXT Idx%
  IF TmpVal2% = 0 AND HostCfg.AllowGravityWells = 1 AND CurShip.Warp > 1 THEN
    FOR Idx% = 1 TO 500
      IF ABS(TmpVal3% - PlanX%(Idx%)) <= 3 AND ABS(TmpVal4% - PlanY%(Idx%)) <= 3 THEN
        TmpSng! = SQR((TmpVal3% - PlanX%(Idx%)) ^ 2! + (TmpVal4% - PlanY%(Idx%)) ^ 2!)
        IF TmpSng! <= 3! THEN
          TmpVal3% = PlanX%(Idx%)
          TmpVal4% = PlanY%(Idx%)
        END IF
      END IF
    NEXT Idx%
  END IF
  CurShip.PosX = TmpVal3%
  CurShip.PosY = TmpVal4%
  ShipX%(CurShip.ShipId) = TmpVal3%
  ShipY%(CurShip.ShipId) = TmpVal4%
  IF Arg% > 25 THEN
    SharedInt9%(CurShip.ShipId) = SharedInt9%(CurShip.ShipId) + 1
  END IF
  IF TmpVal6% = 0 THEN
    CurShip.WaypointDx = RecPos2& - TmpVal3%
    CurShip.WaypointDy = RecPos4& - TmpVal4%
  END IF
  IF TmpVal5% > 0 AND TmpVal6% = 0 THEN
    TmpStr$ = "<<< SUBSPACE MESSAGE >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + "We have passed through a" + SharedVar2
    TmpStr$ = TmpStr$ + "mine field." + SharedVar2
    TmpStr$ = TmpStr$ + "We passed through " + STR$(TmpVal5%) + SharedVar2
    TmpStr$ = TmpStr$ + "light years of mines last turn." + SharedVar2
    SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
  END IF
END SUB

' -----------------------------------------------------------------------------
' RunHyperjumps - Process Firecloud/B200/Falcons HYP hyperjump ship movement
' -----------------------------------------------------------------------------
SUB RunHyperjumps
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, Spare2%, TmpVal%, RecPos5&
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.InterceptTarget > 0 THEN
        IF ShipOwn%(CurShip.InterceptTarget) < 1 THEN
          CurShip.InterceptTarget = 0
        END IF
      END IF
      IF (CurShip.InterceptTarget = 0 AND CurShip.TowTarget = 0 OR CurShip.Mission > 19) AND CurShip.Warp > 0 THEN
        LoadEngineSpec CurShip.EngineId
        IF CurShip.EngineId > 9 THEN
          TmpStr$ = "Host Ship data files Corrupted! FATAL ERROR!"
          WriteErrorLog TmpStr$
          CurShip.EngineId = 9
        END IF
        IF CurShip.EngineId < 1 THEN
          TmpStr$ = "Host Ship data files Corrupted! FATAL ERROR!"
          WriteErrorLog TmpStr$
          CurShip.EngineId = 1
        END IF
        IF CurShip.Warp < 10 THEN
          RecPos2& = CurEngine.FuelFactor(CurShip.Warp)
        ELSE
          RecPos2& = 0&
          CurShip.Warp = 0
          TmpStr$ = "Warning: " + CurShip.ShipName + " has bad warp speed data."
          WriteErrorLog TmpStr$
        END IF
        IF CurShip.HullId = 87 OR CurShip.HullId = 51 OR CurShip.HullId = 77 THEN
          TmpVal2% = 0
          IF CurShip.FriendlyCode = "HYP" AND HostCfg.AllowHyperjump = 1 THEN
            GOSUB SubLoc5
            IF TmpVal2% = 1 THEN
              RecPos2& = 0&
            END IF
          END IF
        END IF
        RecPos& = SharedInt7%(Idx%) \ 10
        IF RecPos& < 1& THEN
          RecPos& = 1&
        END IF
        TmpVal3% = CurShip.Warp ^ 2!
        IF CurShip.HullId = 44 OR CurShip.HullId = 45 OR CurShip.HullId = 46 THEN
          TmpVal3% = TmpVal3% * 2
        END IF
        TmpVal% = CurShip.WaypointDx
        RecPos5& = CurShip.WaypointDy
        SharedInt% = INT(SQR(TmpVal% ^ 2! + RecPos5& ^ 2#))
        IF TmpVal3% > 0 THEN
          TmpSng! = SharedInt% / (TmpVal3% * 10000!)
        END IF
        IF SharedInt% <= TmpVal3% THEN
          RecPos2& = INT(RecPos2& * TmpSng! * RecPos&)
        ELSE
          RecPos2& = INT(RecPos2& * (RecPos& / 10000#))
        END IF
        IF CurShip.Neutronium < RecPos2& THEN
          IF CurShip.Neutronium > 0 THEN
            IF RecPos2& > 0& THEN
              TmpVal3% = TmpVal3% * (CurShip.Neutronium / RecPos2&)
              CurShip.Neutronium = 0
            END IF
          ELSE
            TmpVal3% = 0
          END IF
          RecPos2& = 0&
        END IF
        CurShip.Neutronium = CurShip.Neutronium - RecPos2&
        SaveShipRec
        CheckMinefieldTransit TmpVal3%
        SaveShipRec
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc5:
  TmpSng2! = CurShip.WaypointDx
  TmpSng3! = CurShip.WaypointDy
  TmpSng4! = SQR(TmpSng2! ^ 2! + TmpSng3! ^ 2!)
  IF TmpSng4! > 20! AND CurShip.Neutronium >= 50 THEN
    TmpSng5! = 350 / TmpSng4!
    RecPos3& = INT(TmpSng2! * TmpSng5! + .4999999)
    RecPos4& = INT(TmpSng3! * TmpSng5! + .4999999)
    IF ABS(TmpSng4! - 350) < 10! THEN
      CurShip.PosX = CurShip.PosX + CurShip.WaypointDx
      CurShip.PosY = CurShip.PosY + CurShip.WaypointDy
    ELSE
      CurShip.PosX = CurShip.PosX + RecPos3&
      CurShip.PosY = CurShip.PosY + RecPos4&
    END IF
    CurShip.Warp = 0
    CurShip.WaypointDx = 0
    CurShip.WaypointDy = 0
    TmpVal4% = 0
    FOR Idx2% = 1 TO 500
      RecPos3& = CurShip.PosX
      RecPos3& = ABS(RecPos3& - PlanX%(Idx2%))
      IF RecPos3& <= 2& THEN
        RecPos4& = CurShip.PosY
        RecPos4& = ABS(RecPos4& - PlanY%(Idx2%))
        IF RecPos4& <= 2& THEN
          TmpVal4% = Idx2%
          EXIT FOR
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal4% > 0 THEN
      CurShip.PosX = PlanX%(TmpVal4%)
      CurShip.PosY = PlanY%(TmpVal4%)
    END IF
    CurShip.Neutronium = CurShip.Neutronium - 50
    ShipX%(Idx%) = CurShip.PosX
    ShipY%(Idx%) = CurShip.PosY
    SaveShipRec
    TmpVal2% = 1
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunTowingAndIntercept - Process Tow and Intercept ship movement and break-free checks
' -----------------------------------------------------------------------------
SUB RunTowingAndIntercept
  DIM TmpRec AS ShipRec, TmpRec2 AS ShipRec, RecPos&, RecPos2&, RecPos3&, RecPos4&
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.Mission = 7 AND CurShip.TowTarget > 0 AND CurShip.TowTarget < 501 AND CurShip.TowTarget <> Idx% AND ShipOwn%(CurShip.TowTarget) > 0 AND CurShip.Neutronium > 0 THEN
        TmpRec = CurShip
        CurBaseId% = TmpRec.TowTarget
        LoadShipRec
        TmpRec2 = CurShip
        IF TmpRec2.Neutronium < 25 THEN
          TmpRec2.Warp = 0
        END IF
        IF TmpRec.Neutronium < 1 THEN
          TmpRec.Warp = 0
        END IF
        IF TmpRec.PosX = TmpRec2.PosX AND TmpRec.PosY = TmpRec2.PosY THEN
          RecPos3& = TmpRec2.WaypointDx
          RecPos4& = TmpRec2.WaypointDy
          LoadHullSpec TmpRec2.HullId
          TmpVal2% = 0
          IF CurHull.MaxEngines < 2 AND HostCfg.AllowOneEngineTow = 0 THEN
            TmpVal2% = 1
          END IF
          TmpVal3% = TmpRec2.Warp * TmpRec2.Warp - SQR(RecPos3& ^ 2# + RecPos4& ^ 2#)
          TmpVal4% = TmpRec.Warp
          IF TmpRec.HullId = 44 OR TmpRec.HullId = 45 OR TmpRec.HullId = 46 THEN
            TmpVal4% = TmpVal4% * 2
          END IF
          IF TmpRec2.Warp >= TmpVal4% AND TmpVal3% < 0 AND TmpVal2% = 0 THEN
            TmpRec.TowTarget = 0
            CurShip = TmpRec
            CurBaseId% = Idx%
            SaveShipRec
            TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + TmpRec.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + " " + SharedVar2
            TmpStr$ = TmpStr$ + "Our tractor beam was overpowered" + SharedVar2
            TmpStr$ = TmpStr$ + "by " + TmpRec2.ShipName + SharedVar2
            SendPlayerMsg TmpRec.Owner, "e0", TmpRec.ShipId, TmpStr$
          ELSE
            LoadEngineSpec TmpRec.EngineId
            IF TmpRec.Warp > 0 THEN
              RecPos2& = CurEngine.FuelFactor(TmpRec.Warp)
            ELSE
              RecPos2& = 0&
            END IF
            RecPos& = SharedInt7%(Idx%) \ 10 + SharedInt7%(TmpRec.TowTarget) \ 10
            IF RecPos& < 1& THEN
              RecPos& = 1&
            END IF
            TmpVal5% = TmpRec.Warp ^ 2!
            IF TmpRec.HullId = 44 OR TmpRec.HullId = 45 OR TmpRec.HullId = 46 THEN
              TmpVal5% = TmpVal5% * 2
            END IF
            SharedInt% = INT(SQR(TmpRec.WaypointDx ^ 2! + TmpRec.WaypointDy ^ 2!))
            IF TmpVal5% > 0 THEN
              TmpSng! = SharedInt% / (TmpVal5% * 10000!)
            END IF
            IF SharedInt% <= TmpVal5% THEN
              RecPos2& = INT(RecPos2& * TmpSng! * RecPos&)
            ELSE
              RecPos2& = INT(RecPos2& * (RecPos& / 10000#))
            END IF
            IF TmpRec.Neutronium < RecPos2& THEN
              TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + TmpRec.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + " " + SharedVar2
              TmpStr$ = TmpStr$ + "We don't have enough fuel" + SharedVar2
              TmpStr$ = TmpStr$ + "to tow " + TmpRec2.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "at current speed." + SharedVar2
              SendPlayerMsg TmpRec.Owner, "e0", TmpRec.ShipId, TmpStr$
              IF TmpRec.Neutronium > 0 THEN
                IF RecPos2& > 0& THEN
                  TmpVal5% = TmpVal5% * (TmpRec.Neutronium / RecPos2&)
                  TmpRec.Neutronium = 0
                END IF
              ELSE
                TmpVal5% = 0
              END IF
              RecPos2& = 0&
            END IF
            TmpRec.Neutronium = TmpRec.Neutronium - RecPos2&
            IF HostCfg.AllowBoardingParties = 1 AND TmpRec2.Neutronium < 1 AND (TmpRec.Owner = 5 OR TmpRec.Owner = 7) AND LCASE$(TmpRec.FriendlyCode) <> "nbr" AND TmpRec2.Owner <> TmpRec.Owner THEN
              SELECT CASE TmpRec2.Owner
              CASE 1
                TmpSng2! = .9
              CASE 5
                TmpSng2! = 1
              CASE 8
                TmpSng2! = .4
              CASE 11
                TmpSng2! = .7
              CASE ELSE
                TmpSng2! = 0
              END SELECT
              TmpVal6% = TmpRec2.Owner
              TmpRec2.Owner = TmpRec.Owner
              ShipOwn%(TmpRec2.ShipId) = ShipOwn%(TmpRec.ShipId)
              TmpVal7% = TmpRec2.Crew * TmpSng2!
              TmpRec2.Crew = TmpVal7%
              TmpVal8% = (TmpRec2.Crew + TmpRec.Crew) / 2!
              IF TmpVal8% < 2 THEN
                TmpVal8% = 2
              END IF
              TmpRec.Crew = TmpVal8%
              TmpRec2.Crew = TmpVal8%
              LoadHullSpec TmpRec.HullId
              IF TmpRec.Crew > CurHull.MaxCrew THEN
                TmpVal9% = TmpRec.Crew - CurHull.MaxCrew
                TmpRec.Crew = CurHull.MaxCrew
                TmpRec2.Crew = TmpRec2.Crew + TmpVal9%
              END IF
              LoadHullSpec TmpRec2.HullId
              IF TmpRec2.Crew > CurHull.MaxCrew THEN
                TmpVal9% = TmpRec2.Crew - CurHull.MaxCrew
                TmpRec2.Crew = CurHull.MaxCrew
                TmpRec.Crew = TmpRec.Crew + TmpVal9%
              END IF
              TmpStr$ = "<<< Boarding Party! >>>" + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + TmpRec.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec.ShipId) + SharedVar2
              TmpStr$ = TmpStr$ + "We have boarded and" + SharedVar2
              TmpStr$ = TmpStr$ + "captured the ship:" + SharedVar2
              TmpStr$ = TmpStr$ + TmpRec2.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec2.ShipId) + SharedVar2
              TmpStr$ = TmpStr$ + STR$(TmpVal7%) + " of the enemy" + SharedVar2
              TmpStr$ = TmpStr$ + "have joined our ranks." + SharedVar2
              SendPlayerMsg TmpRec.Owner, "s0", TmpRec.ShipId, TmpStr$
              TmpStr$ = "<<< Boarding Party! >>>" + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + TmpRec2.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec2.ShipId) + SharedVar2
              TmpStr$ = TmpStr$ + "We have been boarded!" + SharedVar2
              TmpStr$ = TmpStr$ + "Our ship has been captured" + SharedVar2
              TmpStr$ = TmpStr$ + "by the starship :" + SharedVar2
              TmpStr$ = TmpStr$ + TmpRec.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec.ShipId) + SharedVar2
              TmpStr$ = TmpStr$ + STR$(TmpVal7%) + " of our crew" + SharedVar2
              TmpStr$ = TmpStr$ + "has turned traitor and" + SharedVar2
              TmpStr$ = TmpStr$ + "joined the enemy." + SharedVar2
              SendPlayerMsg TmpVal6%, "e0", TmpRec2.ShipId, TmpStr$
            END IF
            CurShip = TmpRec
            CurBaseId% = Idx%
            SaveShipRec
            CheckMinefieldTransit TmpVal5%
            TmpRec = CurShip
            CurBaseId% = Idx%
            SaveShipRec
            TmpRec2.PosX = TmpRec.PosX
            TmpRec2.PosY = TmpRec.PosY
            ShipX%(TmpRec2.ShipId) = TmpRec.PosX
            ShipY%(TmpRec2.ShipId) = TmpRec.PosY
            TmpRec2.WaypointDx = 0
            TmpRec2.WaypointDy = 0
            TmpRec2.Warp = 0
            TmpRec2.TowTarget = 0
            TmpRec2.InterceptTarget = 0
            CurShip = TmpRec2
            CurBaseId% = TmpRec.TowTarget
            SaveShipRec
          END IF
        ELSE
          WriteErrorLog "WARNING: Towing ship and tow target have different (X,Y) "
          TmpRec.TowTarget = 0
          CurShip = TmpRec
          CurBaseId% = Idx%
          SaveShipRec
        END IF
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' AddMinefieldUnits - Create or expand a minefield at (X,Y) for a race
' -----------------------------------------------------------------------------
SUB AddMinefieldUnits (Arg%, Arg2%, Arg3%, Arg4%)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  RecPos5& = CurShip.PosX
  RecPos6& = CurShip.PosY
  RecPos9& = 25000000
  FOR Idx% = 1 TO 500
    IF MineOwn%(Idx%) > 0 AND (MineOwn%(Idx%) <> CurShipId% AND Arg4% = 0 OR MineOwn%(Idx%) = CurShipId% AND Arg4% = 1) AND MineUnits&(Idx%) > 0& THEN
      RecPos7& = SharedInt22%(Idx%)
      RecPos8& = SharedInt23%(Idx%)
      RecPos& = RecPos5& - RecPos7&
      RecPos2& = RecPos6& - RecPos8&
      RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
      IF RecPos3& < RecPos9& THEN
        TmpVal% = Idx%
        RecPos9& = RecPos3&
      END IF
    END IF
  NEXT Idx%
  RecPos9& = SQR(RecPos9&)
  IF TmpVal% > 0 AND RecPos9& < 25000& THEN
    Arg3% = RecPos9&
    Arg% = TmpVal%
    RecPos4& = SQR(MineUnits&(TmpVal%))
    IF RecPos4& > 25000& THEN
      RecPos4& = 25000&
    END IF
    Arg2% = RecPos9& - RecPos4&
  END IF
END SUB

' -----------------------------------------------------------------------------
' MergeMinefield - Merge newly laid mines into an existing friendly minefield
' -----------------------------------------------------------------------------
SUB MergeMinefield (Arg%, Arg2%, Arg3%)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  RecPos5& = CurShip.PosX
  RecPos6& = CurShip.PosY
  RecPos9& = 25000000
  FOR Idx% = 1 TO 500
    IF MineOwn%(Idx%) > 0 AND (MineFlg%(Idx%) AND 1) > 0 AND MineUnits&(Idx%) > 0& THEN
      RecPos7& = SharedInt22%(Idx%)
      RecPos8& = SharedInt23%(Idx%)
      RecPos& = RecPos5& - RecPos7&
      RecPos2& = RecPos6& - RecPos8&
      RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
      IF RecPos3& < RecPos9& THEN
        TmpVal% = Idx%
        RecPos9& = RecPos3&
      END IF
    END IF
  NEXT Idx%
  RecPos9& = SQR(RecPos9&)
  IF TmpVal% > 0 AND RecPos9& < 25000& THEN
    Arg3% = RecPos9&
    Arg% = TmpVal%
    RecPos4& = SQR(MineUnits&(TmpVal%))
    IF RecPos4& > 25000& THEN
      RecPos4& = 25000&
    END IF
    Arg2% = RecPos9& - RecPos4&
  END IF
END SUB

' -----------------------------------------------------------------------------
' RunNativeGrowth - Process planetary native/colonist notices and updates
' -----------------------------------------------------------------------------
SUB RunNativeGrowth
  IF HostCfg.AllowNewNatives THEN
    TmpVal% = INT(RND * 500)
    IF TmpVal% < 1 THEN
      TmpVal% = 1
    END IF
    IF TmpVal% > 500 THEN
      TmpVal% = 500
    END IF
    CurPlanetId% = TmpVal%
    LoadPlanetRec
    IF CurPlanet.Owner > 0 AND CurPlanet.Owner < 13 AND (CurPlanet.NativeClans < 1& OR CurPlanet.NativeRace < 1) THEN
      TmpVal2% = INT(RND * 8) + 1
      IF TmpVal2% = 5 THEN
        TmpVal2% = 1
      END IF
      IF TmpVal2% > 9 THEN
        TmpVal2% = 9
      END IF
      IF TmpVal2% < 1 THEN
        TmpVal2% = 1
      END IF
      TmpVal3% = RND * 4000 + 2000
      CurPlanet.NativeRace = TmpVal2%
      CurPlanet.NativeClans = TmpVal3%
      CurPlanet.NativeGov = RND * 8 + 1
      TmpStr$ = "<< Planetary Message >>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + "FROM: " + GetPlanetName$(TmpVal%) + SharedVar2
      TmpStr$ = TmpStr$ + "Planet ID # " + STR$(TmpVal%) + SharedVar2
      TmpStr$ = TmpStr$ + "Native life has been" + SharedVar2
      TmpStr$ = TmpStr$ + "discovered hiding on the" + SharedVar2
      TmpStr$ = TmpStr$ + "planet!" + SharedVar2
      SendPlayerMsg CurPlanet.Owner, "p" + LTRIM$(STR$(CurPlanet.NativeRace)), TmpVal%, TmpStr$
      SavePlanetRec
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' GenerateTurnTimestamp - Create new turn timestamp and write NEXTTURN.HST
' -----------------------------------------------------------------------------
SUB GenerateTurnTimestamp
  DIM FixedBuf AS STRING * 18
  FixedBuf = DATE$ + TIME$
  PrintHostLog "New Host Time Stamp:" + FixedBuf
  TmpVal% = 0
  IF LEN(DIR$(GameDir$ + "NEXTTURN.HST")) = 0 THEN
    TmpVal% = 1
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, FixedBuf
  IF TmpVal% = 0 THEN
    GET #FileNum%, 19&, SharedInt40%
  ELSE
    SharedInt40% = 0
  END IF
  SharedInt40% = SharedInt40% + 1
  PUT #FileNum%, 19&, SharedInt40%
  CLOSE #FileNum%
  FileNum2% = SharedInt27%(10)
  IF LOF(FileNum2%) > 78002 THEN
    GET #FileNum2%, 78003, TmpVal2%
    TmpVal2% = TmpVal2% + 1
    IF SharedInt40% = 1 THEN
      TmpVal2% = 1
    END IF
    PUT #FileNum2%, 78003, TmpVal2%
  ELSE
    TmpVal2% = SharedInt40%
    PUT #FileNum2%, 78003, TmpVal2%
  END IF
  IF SharedInt40% < TmpVal2% AND SharedInt40% > 1 THEN
    TmpStr$ = "ERROR: Data fragments from old game files are in conflict"
    WriteErrorLog TmpStr$
    TmpStr$ = "       with the hosts turn counter. Fixing turn counter. . ."
    WriteErrorLog TmpStr$
    PrintHostLog STR$(TmpVal2%) + " : " + STR$(SharedInt40%)
    SharedInt40% = TmpVal2%
    FileNum2% = FREEFILE
    OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum2%
    PUT #FileNum2%, 19&, SharedInt40%
    CLOSE #FileNum2%
  END IF
END SUB

' -----------------------------------------------------------------------------
' GetPlanetName$ - Read 20-character planet name from PLANET.NM
' -----------------------------------------------------------------------------
FUNCTION GetPlanetName$ (Arg%)
  DIM FixedBuf AS STRING * 20
  IF Arg% < 1 OR Arg% > 500 THEN
    EXIT FUNCTION
  END IF
  FileNum% = FREEFILE
  OPEN "PLANET.NM" FOR BINARY AS #FileNum%
  TmpVal% = (Arg% - 1) * 20 + 1
  GET #FileNum%, TmpVal%, FixedBuf
  TmpStr$ = RTRIM$(FixedBuf)
  GetPlanetName$ = TmpStr$
  CLOSE #FileNum%
END FUNCTION

' -----------------------------------------------------------------------------
' HostPauseHook - Empty hook in host main loop
' -----------------------------------------------------------------------------
SUB HostPauseHook
END SUB

' -----------------------------------------------------------------------------
' WriteErrorLog - Append an error or warning message to ERROR.LOG
' -----------------------------------------------------------------------------
SUB WriteErrorLog (TextArg$)
  DIM FileLen&, FixedBuf AS STRING * 1
  PrintHostLog TextArg$
  FileNum% = FREEFILE
  OPEN GameDir$ + "ERROR.LOG" FOR BINARY AS #FileNum%
  FileLen& = LOF(FileNum%) + 1&
  TextArg$ = TextArg$ + SharedVar2 + CHR$(10)
  TmpVal% = LEN(TextArg$)
  FOR Idx% = 1 TO TmpVal%
    FixedBuf = MID$(TextArg$, Idx%, 1)
    PUT #FileNum%, FileLen&, FixedBuf
    FileLen& = FileLen& + 1&
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "ERROROLD.LOG" FOR BINARY AS #FileNum%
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
' SendPlayerMsg - Queue a formatted subspace message to a player
' -----------------------------------------------------------------------------
SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, Spare%
  TmpStr$ = "(-" + TextArg$ + RIGHT$("000" + LTRIM$(STR$(Arg2%)), 3) + ")"
  TmpStr$ = TmpStr$ + TextArg2$
  IF Arg% > 11 OR Arg% < 1 THEN
    EXIT SUB
  END IF
  IF TmpStr$ = "" THEN
    EXIT SUB
  END IF
  TmpVal% = SharedInt27%(3)
  GET #TmpVal%, 1&, TmpVal2%
  TmpVal2% = TmpVal2% + 1
  PUT #TmpVal%, 1&, TmpVal2%
  RecPos3& = (TmpVal2% - 1) * 8 + 3
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal3% = LEN(TmpStr$)
  IF TmpVal2% > 1 THEN
    RecPos6& = (TmpVal2% - 2) * 8 + 3
    RecPos7& = RecPos6& + 2&
    RecPos8& = RecPos7& + 4&
    GET #TmpVal%, RecPos7&, RecPos2&
    GET #TmpVal%, RecPos8&, TmpVal4%
    RecPos& = TmpVal4% + RecPos2&
  ELSE
    RecPos& = 1&
  END IF
  PUT #TmpVal%, RecPos3&, Arg%
  PUT #TmpVal%, RecPos4&, RecPos&
  PUT #TmpVal%, RecPos5&, TmpVal3%
  TmpVal% = SharedInt27%(4)
  FOR Idx% = 1 TO TmpVal3%
    IF ASC(MID$(TmpStr$, Idx%, 1)) + 13 > 254 THEN
      MID$(TmpStr$, Idx%, 1) = " "
    END IF
    MID$(TmpStr$, Idx%, 1) = CHR$(ASC(MID$(TmpStr$, Idx%, 1)) + 13)
  NEXT Idx%
  PUT #TmpVal%, RecPos&, TmpStr$
  RecPos& = RecPos& + 1&
END SUB

' -----------------------------------------------------------------------------
' ShipRaceSuffix$ - Return race/ship type suffix string for messages
' -----------------------------------------------------------------------------
FUNCTION ShipRaceSuffix$ (Arg%)
  SELECT CASE Arg%
  CASE 1 TO 9
    TmpStr$ = LTRIM$(STR$(Arg%))
  CASE 10
    TmpStr$ = "A"
  CASE 11
    TmpStr$ = "B"
  CASE 12
    TmpStr$ = "X"
  END SELECT
  ShipRaceSuffix$ = TmpStr$
END FUNCTION

' -----------------------------------------------------------------------------
' GetRaceName$ - Read race name (1=long, 2=plural, 3=adjective) from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION GetRaceName$ (Arg%, Arg2%)
  IF Arg% = 12 THEN
    GetRaceName$ = "Unknown Race"
    EXIT FUNCTION
  END IF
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
' CheckRegContinuum - Verify player registration signatures and Tim Continuum check
' -----------------------------------------------------------------------------
SUB CheckRegContinuum
  DIM ArrA%(11)
  TmpStr$ = CHR$(92) + CHR$(79) + CHR$(81) + CHR$(45) + CHR$(59) + CHR$(61)
  TmpStr$ = TmpStr$ + CHR$(62) + CHR$(67) + CHR$(60) + CHR$(59)
  FOR Idx% = 1 TO LEN(TmpStr$)
    MID$(TmpStr$, Idx%, 1) = CHR$(ASC(MID$(TmpStr$, Idx%, 1)) - 10)
  NEXT Idx%
  TmpStr2$ = CHR$(96) + CHR$(81) + CHR$(75) + CHR$(42) + CHR$(90) + CHR$(118)
  TmpStr2$ = TmpStr2$ + CHR$(107) + CHR$(120) + CHR$(111) + CHR$(126) + CHR$(125) + CHR$(42)
  TmpStr2$ = TmpStr2$ + CHR$(125) + CHR$(114) + CHR$(107) + CHR$(124) + CHR$(111)
  TmpStr2$ = TmpStr2$ + CHR$(129) + CHR$(107) + CHR$(124) + CHR$(111)
  FOR Idx% = 1 TO LEN(TmpStr2$)
    MID$(TmpStr2$, Idx%, 1) = CHR$(ASC(MID$(TmpStr2$, Idx%, 1)) - 10)
  NEXT Idx%
  IF SharedInt40% > 1 THEN
    FOR Idx2% = 1 TO 11
      IF LEFT$(SharedVar3(Idx2%), 21) <> TmpStr2$ THEN
        IF LEFT$(SharedVar4(Idx2%), 6) = TmpStr$ THEN
          PrintHostLog "Data Sector Matching DETECTED : OK"
        ELSE
          FOR Idx3% = 1 TO 11
            IF Idx2% <> Idx3% AND SharedVar3(Idx2%) = SharedVar3(Idx3%) AND SharedVar4(Idx2%) = SharedVar4(Idx3%) THEN
              TmpVal% = 0
              IF SharedLong18&(Idx2%, Idx3%) = 0& OR SharedLong18&(Idx3%, Idx3%) = 0& THEN
                TmpVal% = 1
              END IF
              IF TmpVal% = 1 AND SharedLong18&(Idx2%, Idx3%) <> SharedLong18&(Idx3%, Idx3%) THEN
                PrintHostLog ">>> The Tim continuum is active! <<<"
                ArrA%(Idx2%) = 1
                ArrA%(Idx3%) = 1
              END IF
            END IF
          NEXT Idx3%
        END IF
      END IF
    NEXT Idx2%
  END IF
  FOR Idx2% = 1 TO 11
    IF SharedInt39%(Idx2%) = 1 THEN
      IF SharedLong20&(Idx2%) <> SharedLong19&(Idx2%) THEN
        ArrA%(Idx2%) = 1
      END IF
      IF SharedVar3(Idx2%) <> SharedVar5(Idx2%) THEN
        ArrA%(Idx2%) = 1
      END IF
      IF SharedVar4(Idx2%) <> SharedVar6(Idx2%) THEN
        ArrA%(Idx2%) = 1
      END IF
    END IF
  NEXT Idx2%
  TmpStr3$ = "<<< Subspace Message >>>" + SharedVar2
  TmpStr3$ = TmpStr3$ + " This is the Tim Continuum" + SharedVar2
  TmpStr3$ = TmpStr3$ + " We are attacking the: " + SharedVar2
  TmpVal2% = 0
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      EnforceRegPenalty Idx%, SharedInt40%
      TmpStr3$ = TmpStr3$ + GetRaceName$(Idx%, 1) + SharedVar2
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF (SharedInt40% = 13 OR SharedInt40% > 24) AND TmpVal2% = 1 THEN
    FOR Idx% = 1 TO 11
      IF ArrA%(Idx%) = 0 AND SharedInt16%(Idx%) = 1 THEN
        SendPlayerMsg Idx%, "c0", 0, TmpStr3$
      END IF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' SaveHostTables - Save SHIPXY.HST, MINES.HST, XYPLAN.HST, and GREY.HST
' -----------------------------------------------------------------------------
SUB SaveHostTables
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIPXY.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, ShipX%(Idx%)
    PUT #FileNum%,, ShipY%(Idx%)
    PUT #FileNum%,, ShipOwn%(Idx%)
    PUT #FileNum%,, SharedInt7%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt22%(Idx%)
    PUT #FileNum%,, SharedInt23%(Idx%)
    PUT #FileNum%,, MineOwn%(Idx%)
    PUT #FileNum%,, MineUnits&(Idx%)
    PUT #FileNum%,, MineFlg%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, PlanX%(Idx%)
    PUT #FileNum%,, PlanY%(Idx%)
    PUT #FileNum%,, PlanOwn%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "GREY.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    TmpVal% = (Idx% - 1) * 2 + 1
    PUT #FileNum%, TmpVal%, SharedInt9%(Idx%)
  NEXT Idx%
  TmpVal2% = 16
  FOR Idx% = 1 TO 50
    TmpVal% = (Idx% - 1) * TmpVal2% + 1001
    PUT #FileNum%, TmpVal%, SharedInt31%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt32%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt33%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt34%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt36%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt37%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt38%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal% = (Idx% - 1) * 2 + 1801
    PUT #FileNum%, TmpVal%, SharedInt41%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  REDIM ShipX%(2)
  REDIM ShipY%(2)
  REDIM ShipOwn%(2)
  REDIM SharedInt7%(2)
  REDIM SharedInt22%(2)
  REDIM SharedInt23%(2)
  REDIM MineOwn%(2)
  REDIM MineUnits&(2)
  REDIM MineFlg%(2)
  REDIM PlanX%(2)
  REDIM PlanY%(2)
  REDIM PlanOwn%(2)
  REDIM SharedInt9%(2)
  REDIM SharedInt31%(2)
  REDIM SharedInt32%(2)
  REDIM SharedInt33%(2)
  REDIM SharedInt34%(2)
  REDIM SharedInt36%(2)
  REDIM SharedInt37%(2)
  REDIM SharedInt38%(2)
END SUB

' -----------------------------------------------------------------------------
' SaveBaseRec - Write current starbase record back to BDATA.HST
' -----------------------------------------------------------------------------
SUB SaveBaseRec
  DIM RecPos&
  RecPos2& = 156&
  RecPos3& = TurnNum%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt27%(10)
  PUT #TmpVal%, RecPos&, CurBase
END SUB

' -----------------------------------------------------------------------------
' RunSensorSweep - Process Sensor Sweep and Bioscan ship missions
' -----------------------------------------------------------------------------
SUB RunSensorSweep
  DIM ArrA%(500)
  DIM ArrA2%(500)
  DIM RecPos&, RecPos2&, RecPos3&, Spare%, Spare2%, RecPos4&, RecPos5&, Idx&, RecPos6&
  RANDOMIZE TIMER
  PrintHostLog "Checking For Ships Scanning For Enemy Planets"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      ShipOwn%(Idx&) = CurShip.Owner
      IF CurShip.Mission = 10 AND CurShip.Neutronium > 0 AND CurShip.Damage < HostCfg.DamageForCloakFail THEN
        ShipClk%(CurShip.ShipId) = 1
      ELSE
        ShipClk%(CurShip.ShipId) = 0
      END IF
      IF CurShip.Mission = 9 AND CurShip.Neutronium > 0 AND CurShip.Owner = 3 AND CurShip.Damage < HostCfg.DamageForCloakFail THEN
        SELECT CASE CurShip.HullId
        CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
          ShipClk%(CurShip.ShipId) = 1
        CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
          ShipClk%(CurShip.ShipId) = 1
        END SELECT
      END IF
    END IF
  NEXT Idx&
  IF HostCfg.AllowAntiCloak = 1 THEN
    RunLokiAntiCloak
  END IF
  RecPos6& = HostCfg.SensorRange
  RecPos6& = RecPos6& * RecPos6&
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      IF ShipClk%(Idx&) = 1 THEN
        TmpSng! = HostCfg.CloakFuelBurn
        LoadHullSpec CurShip.HullId
        TmpSng2! = CurHull.Mass
        TmpSng! = TmpSng! * TmpSng2! / 100
        IF HostCfg.CloakFuelBurn > TmpSng! THEN
          TmpSng! = HostCfg.CloakFuelBurn
        END IF
        CurShip.Neutronium = CurShip.Neutronium - INT(TmpSng!)
        IF CurShip.Neutronium < 0 THEN
          CurShip.Neutronium = CurShip.Neutronium + INT(TmpSng!)
          ShipClk%(Idx&) = 0
        END IF
        PUT #TmpVal%, RecPos4&, CurShip
      END IF
      IF ShipClk%(CurShip.ShipId) = 1 THEN
        TmpSng3! = HostCfg.CloakFailRate
        TmpSng3! = TmpSng3! / 100
        IF RND < TmpSng3! THEN
          ShipClk%(CurShip.ShipId) = 0
          TmpVal2% = TmpVal2% + 1
        ELSE
          TmpVal3% = TmpVal3% + 1
        END IF
      END IF
      IF CurShip.Mission = 5 THEN
        FOR Idx2% = 1 TO 500
          RecPos& = CurShip.PosX - PlanX%(Idx2%)
          RecPos2& = CurShip.PosY - PlanY%(Idx2%)
          RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
          IF RecPos3& < RecPos6& THEN
            IF (CurShip.HullId = 84 OR CurShip.HullId = 9 OR CurShip.HullId = 96) AND PlanOwn%(Idx2%) <> CurShip.Owner THEN
              CurPlanetId% = Idx2%
              LoadPlanetRec
              IF HostCfg.AllowBioscanners = 1 THEN
                GOSUB SubLoc6
              END IF
            END IF
            IF PlanOwn%(Idx2%) > 0 AND PlanOwn%(Idx2%) <> CurShip.Owner THEN
              CurPlanetId% = Idx2%
              LoadPlanetRec
              IF RND * 15 > CurPlanet.Defense AND (CurPlanet.Factories > 15 OR CurPlanet.Mines > 20) AND (ArrA%(Idx2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
                TmpVal4% = CurPlanet.Factories + CurPlanet.Mines
                TmpStr$ = "light industrial activity"
                IF TmpVal4% > 100 THEN
                  TmpStr$ = "heavy industrial activity"
                END IF
                TmpStr2$ = "<<< SENSOR SWEEP >>>" + SharedVar2
                TmpStr2$ = TmpStr2$ + "FROM: " + CurShip.ShipName + SharedVar2
                TmpStr2$ = TmpStr2$ + "Sensor sweep shows" + SharedVar2
                TmpStr2$ = TmpStr2$ + TmpStr$ + SharedVar2
                TmpStr2$ = TmpStr2$ + "On : " + GetPlanetName$(Idx2%) + SharedVar2
                TmpStr2$ = TmpStr2$ + "Planet ID# " + STR$(Idx2%) + SharedVar2
                TmpStr2$ = TmpStr2$ + "Sensors show there to be" + SharedVar2
                TmpStr2$ = TmpStr2$ + ">>> " + GetRaceName$(PlanOwn%(Idx2%), 3) + " style <<<" + SharedVar2
                TmpStr2$ = TmpStr2$ + "machines on the planet" + SharedVar2
                SendPlayerMsg CurShip.Owner, "z0", Idx2%, TmpStr2$
                ArrA%(Idx2%) = ArrA%(Idx2%) OR CLNG(2! ^ ShipOwn%(Idx&))
              END IF
            END IF
          END IF
        NEXT Idx2%
      END IF
    END IF
  NEXT Idx&
  PrintHostLog " Hconfig Cloak fail rate set to: " + STR$(HostCfg.CloakFailRate) + " %"
  PrintHostLog " Cloak fail on " + STR$(TmpVal2%) + " out of " + STR$(TmpVal2% + TmpVal3%) + " cloaked ships"
  TmpSng4! = TmpVal2%
  TmpSng5! = TmpVal3% + TmpVal2%
  IF TmpSng5! > 0! THEN
    TmpSng6! = TmpSng4! / TmpSng5! * 100
    PrintHostLog " REAL CLOAK FAIL RATE = " + STR$(TmpSng6!) + " %"
  END IF
  EXIT SUB
SubLoc6:
  IF (RND <= .2 OR CurShip.HullId = 84) AND CurPlanet.Defense < 20 AND (ArrA2%(Idx2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
    SELECT CASE CurPlanet.NativeRace
    CASE 0
      TmpStr$ = "No Native Life"
    CASE 1
      TmpStr$ = "Humanoids"
    CASE 2
      TmpStr$ = "Bovinoids"
    CASE 3
      TmpStr$ = "Reptilian"
    CASE 4
      TmpStr$ = "Avians"
    CASE 5
      TmpStr$ = "Amorphous Worms"
    CASE 6
      TmpStr$ = "Insectoids"
    CASE 7
      TmpStr$ = "Amphibians"
    CASE 8
      TmpStr$ = "Ghipsoldals"
    CASE 9
      TmpStr$ = "Siliconoids"
    CASE ELSE
      TmpStr$ = "Little Green Men"
    END SELECT
    IF CurPlanet.Owner = 8 AND CurPlanet.NativeClans > 0& THEN
      IF CurShip.Owner <> 8 AND CurShip.Owner <> 10 THEN
        TmpStr$ = "Amorphous Worms"
      END IF
    END IF
    TmpStr2$ = "<<< BIO SCANNER >>>" + SharedVar2
    TmpStr2$ = TmpStr2$ + "FROM: " + CurShip.ShipName + SharedVar2
    TmpStr2$ = TmpStr2$ + "ID #" + STR$(CurShip.ShipId) + SharedVar2
    TmpStr2$ = TmpStr2$ + "Bio Scanners show" + SharedVar2
    IF CurPlanet.NativeClans < 1& AND CurPlanet.NativeRace > 0 THEN
      TmpStr2$ = TmpStr2$ + "The dead remains of:"
    END IF
    TmpStr2$ = TmpStr2$ + TmpStr$ + SharedVar2
    TmpStr2$ = TmpStr2$ + "On : " + GetPlanetName$(Idx2%) + SharedVar2
    TmpStr2$ = TmpStr2$ + "Planet ID# " + STR$(Idx2%) + SharedVar2
    IF CurPlanet.NativeClans > 0& THEN
      TmpStr2$ = TmpStr2$ + "Sensors show" + SharedVar2
      TmpStr2$ = TmpStr2$ + STR$(CurPlanet.NativeClans) + "00 lifeforms" + SharedVar2
    END IF
    TmpStr2$ = TmpStr2$ + "Climate = " + STR$(100 - CurPlanet.Temp) + SharedVar2
    SendPlayerMsg CurShip.Owner, "z0", Idx2%, TmpStr2$
    ArrA2%(Idx2%) = ArrA2%(Idx2%) OR CLNG(2! ^ ShipOwn%(Idx&))
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' CacheShipCoords - Cache (X,Y) coordinates of all 500 ships from SHIP.HST
' -----------------------------------------------------------------------------
SUB CacheShipCoords
  DIM RecPos&, RecPos2&, Idx&
  PrintHostLog "Getting Ship (X,Y)'s"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      ShipX%(Idx&) = CurShip.PosX
      ShipY%(Idx&) = CurShip.PosY
      ShipOwn%(Idx&) = CurShip.Owner
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' LogTrnOpcode - Log decoded .TRN command opcode description
' -----------------------------------------------------------------------------
SUB LogTrnOpcode (Arg%)
  EXIT SUB
  SELECT CASE Arg%
  CASE 0
    TmpStr$ = "No OPP"
  CASE 1
    TmpStr$ = "New Friendly Code"
  CASE 2
    TmpStr$ = "New warp factor"
  CASE 3
    TmpStr$ = "New waypoint"
  CASE 4
    TmpStr$ = "New mission"
  CASE 5
    TmpStr$ = "New enemy code"
  CASE 6
    TmpStr$ = "New tow ship ID"
  CASE 7
    TmpStr$ = "New ship name"
  CASE 8
    TmpStr$ = "Unload cargo"
  CASE 9
    TmpStr$ = "Transporting cargo"
  CASE 10
    TmpStr$ = "New ship intercept ID"
  CASE 21
    TmpStr$ = "New Planet Friendly code."
  CASE ELSE
    TmpStr$ = "unknown opp #" + STR$(Arg%)
  END SELECT
  PrintHostLog TmpStr$
END SUB

' -----------------------------------------------------------------------------
' RunImperialAssault - Process Star Destroyer Imperial Assault and Rebel ground attack
' -----------------------------------------------------------------------------
SUB RunImperialAssault
  PrintHostLog "Super Spy Deluxe Planetary Friendly Change Attempts"
  FOR Idx% = 1 TO 500
    TmpVal% = 0
    TmpVal2% = 0
    IF PlanOwn%(Idx%) > 0 AND PlanOwn%(Idx%) <> 3 THEN
      FOR Idx2% = 1 TO 500
        IF ShipOwn%(Idx2%) = 3 AND ShipX%(Idx2%) = PlanX%(Idx%) AND ShipY%(Idx2%) = PlanY%(Idx%) THEN
          CurBaseId% = Idx2%
          LoadShipRec
          IF CurShip.Mission = 9 THEN
            TmpVal% = TmpVal% + 1
            IF TmpVal2% = 0 THEN
              TmpStr$ = CurShip.FriendlyCode
              TmpVal2% = Idx2%
            END IF
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal% > 0 THEN
        TmpVal3% = 20 * TmpVal%
        IF RND * 100 < TmpVal3% THEN
          CurPlanetId% = Idx%
          LoadPlanetRec
          CurPlanet.FriendlyCode = TmpStr$
          SharedVar8(Idx%) = TmpStr$
          CurBaseId% = TmpVal2%
          LoadShipRec
          TmpStr2$ = "<<< Planetary Message >>>" + SharedVar2 + SharedVar2
          TmpStr2$ = TmpStr2$ + "Distress CALL!" + SharedVar2
          TmpStr2$ = TmpStr2$ + "From: " + GetPlanetName$(Idx%) + SharedVar2
          TmpStr2$ = TmpStr2$ + "We have found " + GetRaceName$(ShipOwn%(TmpVal2%), 3) + SharedVar2
          TmpStr2$ = TmpStr2$ + "spies on the planet." + SharedVar2
          TmpStr2$ = TmpStr2$ + "They have CHANGED the planet's" + SharedVar2
          TmpStr2$ = TmpStr2$ + "friendly code!" + SharedVar2
          TmpStr2$ = TmpStr2$ + "The code is now: " + TmpStr$ + SharedVar2
          TmpStr3$ = ""
          IF CurPlanet.Defense > 30 AND RND < .2 THEN
            TmpStr2$ = TmpStr2$ + "Defense outposts using an" + SharedVar2
            TmpStr2$ = TmpStr2$ + "ion discharge overload to" + SharedVar2
            TmpStr2$ = TmpStr2$ + "decloak all ships in orbit." + SharedVar2
            TmpStr2$ = TmpStr2$ + "Ten outposts sacrificed." + SharedVar2
            TmpStr3$ = "Enemy defense outposts" + SharedVar2
            TmpStr3$ = TmpStr3$ + "are using an ion" + SharedVar2
            TmpStr3$ = TmpStr3$ + "discharge overload" + SharedVar2
            TmpStr3$ = TmpStr3$ + "to decloak all ships in orbit!" + SharedVar2
            TmpStr3$ = TmpStr3$ + "They sacrificed ten outposts." + SharedVar2
            FOR Idx2% = 1 TO 500
              IF PlanX%(Idx%) = ShipX%(Idx2%) AND PlanY%(Idx%) = ShipY%(Idx2%) THEN
                IF ShipClk%(Idx2%) > 0 THEN
                  ShipClk%(Idx2%) = 0
                END IF
              END IF
            NEXT Idx2%
            CurPlanet.Defense = CurPlanet.Defense - 10
          END IF
          SendPlayerMsg CurPlanet.Owner, "p0", Idx%, TmpStr2$
          TmpStr2$ = "<<< Spy Report >>>" + SharedVar2 + SharedVar2
          TmpStr2$ = TmpStr2$ + "From: " + CurShip.ShipName + SharedVar2
          TmpStr2$ = TmpStr2$ + "Our spy team has " + SharedVar2
          TmpStr2$ = TmpStr2$ + "changed the planetary " + SharedVar2
          TmpStr2$ = TmpStr2$ + "friendly code on: " + SharedVar2
          TmpStr2$ = TmpStr2$ + GetPlanetName$(Idx%) + " ID #" + STR$(Idx%) + SharedVar2
          TmpStr2$ = TmpStr2$ + "to: " + TmpStr$ + SharedVar2
          IF TmpStr3$ <> "" THEN
            TmpStr2$ = TmpStr2$ + TmpStr3$
          END IF
          SendPlayerMsg CurShip.Owner, "s0", TmpVal2%, TmpStr2$
          SavePlanetRec
        END IF
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SavePlanetRec - Write current planet record back to PDATA.HST
' -----------------------------------------------------------------------------
SUB SavePlanetRec
  DIM RecPos&, RecPos2&
  RecPos& = 85&
  RecPos3& = CurPlanetId%
  RecPos2& = (RecPos3& - 1&) * RecPos& + 3&
  TmpVal% = SharedInt27%(9)
  PUT #TmpVal%, RecPos2&, CurPlanet
  PlanOwn%(CurPlanetId%) = CurPlanet.Owner
END SUB

' -----------------------------------------------------------------------------
' ExtractTurnFiles - Validate and stage incoming PLAYER*.TRN files
' -----------------------------------------------------------------------------
SUB ExtractTurnFiles
  DIM FixedBuf AS STRING * 1000, RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&, RecPos5&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  IF LEN(DIR$(GameDir$ + TmpStr$)) = 0 THEN
    EXIT SUB
  END IF
  FileNum% = FREEFILE
  StrBuf$ = STRING$(10, 32)
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  RecPos3& = 11&
  RecPos4& = 15&
  GET #FileNum%, RecPos3&, RecPos&
  GET #FileNum%, RecPos4&, RecPos2&
  StrBuf2$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TTT"
  TmpStr2$ = StrBuf2$
  TmpStr3$ = TmpStr$
  GOSUB SubLoc7
  TmpVal% = 18
  FOR Idx2% = 1 TO 10
    RecPos3& = (Idx2% - 1) * 20 + TmpVal% + 1
    RecPos4& = (Idx2% - 1) * 20 + TmpVal% + 5
    RecPos5& = (Idx2% - 1) * 20 + TmpVal% + 9
    StrBuf2$ = STRING$(12, 32)
    GET #FileNum%, RecPos3&, RecPos&
    GET #FileNum%, RecPos4&, RecPos2&
    GET #FileNum%, RecPos5&, StrBuf2$
    IF RecPos& > 0& AND RecPos2& > 0& THEN
      StrBuf2$ = LTRIM$(RTRIM$(StrBuf2$))
      GOSUB SubLoc8
    END IF
  NEXT Idx2%
  CLOSE #FileNum%
  KILL GameDir$ + TmpStr3$
  NAME GameDir$ + TmpStr2$ AS GameDir$ + TmpStr3$
  EXIT SUB
SubLoc8:
  TmpVal2% = 0
  IF LEN(StrBuf2$) > 3 THEN
    TmpStr4$ = UCASE$(RIGHT$(StrBuf2$, 3))
    SELECT CASE TmpStr4$
    CASE "HST", "DAT", "INI"
      TmpVal2% = 1
    CASE "TRN", "RST", "LOG"
      TmpVal2% = 1
    CASE "BAT", ".NM", "EXT"
      TmpVal2% = 1
    END SELECT
  END IF
  IF TmpVal2% = 1 THEN
    RETURN
  END IF
  PrintHostLog "Incoming file:"
  PrintHostLog GameDir$ + StrBuf2$
SubLoc7:
  FileNum2% = FREEFILE
  OPEN GameDir$ + StrBuf2$ FOR BINARY AS #FileNum2%
  FOR Idx& = 1 TO RecPos2&
    DO
      IF RecPos2& - Idx& <= 1000& THEN EXIT DO
      RecPos3& = RecPos& + Idx& - 1&
      GET #FileNum%, RecPos3&, FixedBuf
      PUT #FileNum2%, Idx&, FixedBuf
      Idx& = Idx& + 1000&
    LOOP
    IF Idx& < RecPos2& THEN
      StrBuf3$ = STRING$(RecPos2& - Idx& + 1&, 32)
      RecPos3& = RecPos& + Idx& - 1&
      GET #FileNum%, RecPos3&, StrBuf3$
      PUT #FileNum2%, Idx&, StrBuf3$
      Idx& = LEN(StrBuf3$) + Idx&
    END IF
  NEXT Idx&
  CLOSE #FileNum2%
  RETURN
END SUB

' -----------------------------------------------------------------------------
' SaveShipRec - Write current ship record to SHIP.HST with ghosting check
' -----------------------------------------------------------------------------
SUB SaveShipRec
  DIM RecPos&
  RecPos2& = 107&
  RecPos3& = CurBaseId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt27%(1)
  PUT #TmpVal%, RecPos&, CurShip
  IF CurShip.ShipId <> RecPos3& THEN
    TmpStr$ = "WARNING: A ship ghosting!  Ship #" + STR$(RecPos3&) + " or " + STR$(CurShip.ShipId)
    PrintHostLog TmpStr$
    WriteErrorLog TmpStr$
    CurShip.ShipId = 0
    CurShip.Owner = 0
    PUT #TmpVal%, RecPos&, CurShip
  END IF
  ShipOwn%(RecPos3&) = CurShip.Owner
END SUB

' -----------------------------------------------------------------------------
' GetStormName$ - Read ion storm name from STORM.NM
' -----------------------------------------------------------------------------
FUNCTION GetStormName$ (Arg%)
  FileNum% = FREEFILE
  OPEN "storm.nm" FOR BINARY AS #FileNum%
  TmpVal% = (Arg% - 1) * 20 + 1
  StrBuf$ = STRING$(20, 32)
  GET #FileNum%, TmpVal%, StrBuf$
  CLOSE #FileNum%
  GetStormName$ = LTRIM$(RTRIM$(StrBuf$))
END FUNCTION

' -----------------------------------------------------------------------------
' RunShipSurrender - Process ship surrender orders at friendly starbases
' -----------------------------------------------------------------------------
SUB RunShipSurrender
  PrintHostLog "Checking for surrendering ships."
  FOR Idx% = 1 TO 500
    IF BaseOwn%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      IF CurBase.BaseMission = 6 THEN
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) <> CurBase.Owner AND ShipX%(Idx2%) = PlanX%(Idx%) AND ShipY%(Idx2%) = PlanY%(Idx%) THEN
            CurPlanetId% = Idx%
            LoadPlanetRec
            CurBaseId% = Idx2%
            LoadShipRec
            TmpVal% = 0
            IF ShipOwn%(Idx2%) = 3 AND CurShip.Mission = 9 AND CurShip.Neutronium > 0 THEN
              TmpVal% = 1
            END IF
            IF (CurShip.FriendlyCode = CurPlanet.FriendlyCode OR CurShip.Neutronium < 1) AND TmpVal% = 0 THEN
              TmpStr$ = "<< SUBSPACE MESSAGE >>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "The " + GetRaceName$(CurShip.Owner, 3) + " starship" + SharedVar2
              TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "has surrendered to" + SharedVar2
              TmpStr$ = TmpStr$ + "the " + GetRaceName$(CurPlanet.Owner, 3) + " starbase at" + SharedVar2
              TmpStr$ = TmpStr$ + GetPlanetName$(Idx%) + SharedVar2
              SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
              SendPlayerMsg CurPlanet.Owner, "d" + ShipRaceSuffix$(CurShip.Owner), Idx%, TmpStr$
              ShipOwn%(Idx2%) = CurPlanet.Owner
              CurShip.Owner = CurPlanet.Owner
              CurShip.Mission = 0
              CurShip.PrimaryEnemy = 0
              CurShip.Warp = 0
              CurShip.WaypointDx = 0
              CurShip.WaypointDy = 0
              CurShip.TowTarget = 0
              SaveShipRec
            END IF
          END IF
        NEXT Idx2%
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' EnforceRegPenalty - Apply penalty message for pirated/duplicate registration
' -----------------------------------------------------------------------------
SUB EnforceRegPenalty (Arg%, Arg2%)
  IF Arg2% = 20 THEN
    TmpStr$ = "  <<< Message From TIM >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "Very bad things happen to" + SharedVar2
    TmpStr$ = TmpStr$ + "People that give away copies" + SharedVar2
    TmpStr$ = TmpStr$ + "of registered planets.exe" + SharedVar2
    TmpStr$ = TmpStr$ + "programs. . ." + SharedVar2
    TmpStr$ = TmpStr$ + "***YOU HAVE BEEN WARNED***" + SharedVar2
    SendPlayerMsg Arg%, "c0", 0, TmpStr$
  END IF
  IF Arg2% = 21 THEN
    TmpStr$ = "  <<< Message From TIM >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "Very bad things happen to" + SharedVar2
    TmpStr$ = TmpStr$ + "People that use other" + SharedVar2
    TmpStr$ = TmpStr$ + "people's planets.exe" + SharedVar2
    TmpStr$ = TmpStr$ + "programs. . ." + SharedVar2
    TmpStr$ = TmpStr$ + "***YOU HAVE BEEN WARNED***" + SharedVar2
    SendPlayerMsg Arg%, "c0", 0, TmpStr$
  END IF
  IF Arg2% > 20 OR Arg2% = 13 THEN
    TmpStr2$ = "Player #" + STR$(Arg%) + " registration error"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "The Tim Continuum is watching ^^^"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "Bad things will befall them. . ." + SharedVar2
    WriteErrorLog TmpStr2$
  END IF
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = Arg% THEN
      TmpVal% = TmpVal% + 1
    END IF
    IF PlanOwn%(Idx%) = Arg% THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  IF Arg2% > 24 OR TmpVal% > 20 THEN
    FOR Idx2% = 1 TO 30
      TmpVal2% = RND * 499 + 1
      IF ShipOwn%(TmpVal2%) = Arg% THEN
        GOSUB SubLoc9
      END IF
    NEXT Idx2%
    FOR Idx3% = 1 TO 35
      TmpVal2% = RND * 499 + 1
      IF PlanOwn%(TmpVal2%) = Arg% THEN
        GOSUB SubLoc10
      END IF
    NEXT Idx3%
  END IF
  EXIT SUB
SubLoc9:
  PrintHostLog "Ship being flung. . ."
  CurBaseId% = TmpVal2%
  LoadShipRec
  CurShip.Damage = 30
  CurShip.Neutronium = 10
  CurShip.Colonists = 0
  CurShip.Crew = 3
  CurShip.PosX = RND * 2000 + 1000
  CurShip.PosY = RND * 2000 + 1000
  CurShip.Ammo = 0
  IF CurShip.BeamCount > 0 THEN
    CurShip.BeamType = 1
  END IF
  ShipX%(TmpVal2%) = CurShip.PosX
  ShipY%(TmpVal2%) = CurShip.PosY
  SaveShipRec
  TmpStr$ = "<<< Distress Call! >>>" + SharedVar2 + SharedVar2
  TmpStr$ = "FROM: " + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + "We have been attacked" + SharedVar2
  TmpStr$ = TmpStr$ + "By the Tim Continuum!" + SharedVar2
  TmpStr$ = TmpStr$ + "We have been damaged" + SharedVar2
  TmpStr$ = TmpStr$ + "and thrown hundreds of" + SharedVar2
  TmpStr$ = TmpStr$ + "light years!" + SharedVar2
  IF CurShip.BeamCount > 0 THEN
    TmpStr$ = TmpStr$ + "Our beam weapons have" + SharedVar2
    TmpStr$ = TmpStr$ + "been turned into lasers!" + SharedVar2
  END IF
  SendPlayerMsg Arg%, "c0", 0, TmpStr$
  RETURN
SubLoc10:
  PrintHostLog "Plague hitting planet. . ."
  CurPlanetId% = TmpVal2%
  LoadPlanetRec
  CurPlanet.Credits = 0&
  CurPlanet.Supplies = 0&
  CurPlanet.ColClans = CurPlanet.ColClans \ 100&
  IF Arg2% > 40 THEN
    CurPlanet.ColClans = 0&
  END IF
  SavePlanetRec
  TmpStr$ = "<<< Distress Call! >>>" + SharedVar2 + SharedVar2
  TmpStr$ = "FROM: " + GetPlanetName$(TmpVal2%) + SharedVar2
  TmpStr$ = TmpStr$ + "We have been attacked" + SharedVar2
  TmpStr$ = TmpStr$ + "by the Tim Continuum!" + SharedVar2
  TmpStr$ = TmpStr$ + "We are all dieing!" + SharedVar2
  TmpStr$ = TmpStr$ + "A plague is sweeping the" + SharedVar2
  TmpStr$ = TmpStr$ + "planet!" + SharedVar2
  SendPlayerMsg Arg%, "c0", TmpVal2%, TmpStr$
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToShipTransfer - Execute ship-to-ship cargo, fuel, and colonist transfers
' -----------------------------------------------------------------------------
SUB RunShipToShipTransfer
  DIM TmpRec AS ShipRec
  PrintHostLog "Transporting cargo ship to ship"
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.ShipId <> Idx% THEN
        PrintHostLog "!!!!!!!!!!SHIP ID ERROR!!!!!!!"
        PrintHostLog "Ship data base contains errors"
      END IF
      TmpVal% = CurShip.TransferTarget
      IF TmpVal% > 0 AND TmpVal% < 501 AND CurShip.Neutronium > 0 THEN
        IF ShipX%(Idx%) = ShipX%(TmpVal%) AND ShipY%(Idx%) = ShipY%(TmpVal%) THEN
          TmpVal2% = CurShip.TransferNeut
          TmpVal3% = CurShip.TransferTrit
          TmpVal4% = CurShip.TransferDur
          TmpVal5% = CurShip.TransferMoly
          TmpVal6% = CurShip.TransferClans
          TmpVal7% = CurShip.TransferSupp
          GOSUB SubLoc11
          TmpRec = CurShip
          CurBaseId% = TmpVal%
          LoadShipRec
          LoadHullSpec CurShip.HullId
          IF TmpVal2% > HostRandBit% THEN
            TmpVal8% = TmpVal2% - HostRandBit%
            TmpVal2% = HostRandBit%
            TmpRec.Neutronium = TmpRec.Neutronium + TmpVal8%
          END IF
          CurShip.Neutronium = CurShip.Neutronium + TmpVal2%
          IF TmpVal3% > HostRand100% THEN
            TmpVal8% = TmpVal3% - HostRand100%
            TmpVal3% = HostRand100%
            TmpRec.Tritanium = TmpRec.Tritanium + TmpVal8%
          END IF
          CurShip.Tritanium = CurShip.Tritanium + TmpVal3%
          IF TmpVal4% > HostRand100% THEN
            TmpVal8% = TmpVal4% - HostRand100%
            TmpVal4% = HostRand100%
            TmpRec.Duranium = TmpRec.Duranium + TmpVal8%
          END IF
          CurShip.Duranium = CurShip.Duranium + TmpVal4%
          IF TmpVal5% > HostRand100% THEN
            TmpVal8% = TmpVal5% - HostRand100%
            TmpVal5% = HostRand100%
            TmpRec.Molybdenum = TmpRec.Molybdenum + TmpVal8%
          END IF
          CurShip.Molybdenum = CurShip.Molybdenum + TmpVal5%
          IF TmpVal6% > HostRand100% THEN
            TmpVal8% = TmpVal6% - HostRand100%
            TmpVal6% = HostRand100%
            TmpRec.Colonists = TmpRec.Colonists + TmpVal8%
          END IF
          CurShip.Colonists = CurShip.Colonists + TmpVal6%
          IF TmpVal7% > HostRand100% THEN
            TmpVal8% = TmpVal7% - HostRand100%
            TmpVal7% = HostRand100%
            TmpRec.Supplies = TmpRec.Supplies + TmpVal8%
          END IF
          CurShip.Supplies = CurShip.Supplies + TmpVal7%
          SaveShipRec
          CurBaseId% = Idx%
          CurShip = TmpRec
          SaveShipRec
        ELSE
          GOSUB SubLoc11
        END IF
      ELSE
        GOSUB SubLoc11
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc11:
  CurShip.TransferTarget = 0
  CurShip.TransferNeut = 0
  CurShip.TransferTrit = 0
  CurShip.TransferDur = 0
  CurShip.TransferMoly = 0
  CurShip.TransferClans = 0
  CurShip.TransferSupp = 0
  SaveShipRec
  RETURN
END SUB

' -----------------------------------------------------------------------------
' CommitTurnTimestamp - Copy NEXTTURN.HST timestamp into LASTTURN.HST
' -----------------------------------------------------------------------------
SUB CommitTurnTimestamp
  DIM FixedBuf AS STRING * 18
  FileNum% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, FixedBuf
  CLOSE #FileNum%
  PrintHostLog "Time stamp updated to " + FixedBuf
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, FixedBuf
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' RunWebDraining - Drain neutronium fuel from ships trapped in Crystal web mines
' -----------------------------------------------------------------------------
SUB RunWebDraining
  DIM RecPos&, RecPos2&, RecPos3&
  PrintHostLog "Checking for web draining"
  FOR Idx% = 1 TO 500
    IF (MineFlg%(Idx%) AND 1) = 1 AND MineOwn%(Idx%) = 7 AND MineUnits&(Idx%) > 0& THEN
      FOR Idx2% = 1 TO 500
        IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) < 13 AND ShipOwn%(Idx2%) <> 7 THEN
          RecPos& = ShipX%(Idx2%) - SharedInt22%(Idx%)
          RecPos2& = ShipY%(Idx2%) - SharedInt23%(Idx%)
          RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
          IF MineUnits&(Idx%) > RecPos3& THEN
            CurBaseId% = Idx2%
            LoadShipRec
            IF MineFC(Idx%) <> CurShip.FriendlyCode THEN
              CurShip.Neutronium = CurShip.Neutronium - 25
              IF CurShip.Neutronium < 0 THEN
                TmpStr$ = "<<< Scanner Report >>>" + SharedVar2
                TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "Ship ID# " + STR$(Idx2%) + SharedVar2
                TmpStr$ = TmpStr$ + "is out of fuel and energy." + SharedVar2
                TmpStr$ = TmpStr$ + "They can no longer attack us." + SharedVar2
                SendPlayerMsg 7, "w" + ShipRaceSuffix$(ShipOwn%(Idx2%)), Idx2%, TmpStr$
                CurShip.Neutronium = 0
                ShipClk%(Idx2%) = 0
              END IF
              SaveShipRec
            END IF
          END IF
        END IF
      NEXT Idx2%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' RunShipRepairs - Repair damaged ships using supplies and starbase docks
' -----------------------------------------------------------------------------
SUB RunShipRepairs
  PrintHostLog "Repairing starships"
  FOR Idx% = 1 TO 500
    IF BaseOwn%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      TmpVal% = CurBase.RecycleShipId
      IF TmpVal% > 0 AND TmpVal% < 501 THEN
        IF ShipX%(TmpVal%) = PlanX%(Idx%) AND ShipY%(TmpVal%) = PlanY%(Idx%) THEN
          IF CurBase.RecycleAction = 1 THEN
            CurBaseId% = TmpVal%
            LoadShipRec
            IF CurShip.HullId > 0 THEN
              LoadHullSpec CurShip.HullId
              CurShip.Crew = CurHull.MaxCrew
            END IF
            CurShip.Damage = 0
            SaveShipRec
          END IF
          IF CurBase.RecycleAction = 2 THEN
            CurBaseId% = TmpVal%
            LoadShipRec
            IF CurShip.HullId > 0 THEN
              LoadHullSpec CurShip.HullId
            END IF
            IF CurShip.TorpType > 0 THEN
              CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) + CurShip.Ammo
              CurBase.TubeStock(CurShip.TorpType) = CurBase.TubeStock(CurShip.TorpType) + CurShip.TorpCount
            END IF
            IF CurShip.Bays > 0 THEN
              CurBase.Fighters = CurBase.Fighters + CurShip.Ammo
              IF CurBase.Fighters > 60 THEN
                CurBase.Fighters = 60
              END IF
            END IF
            IF CurShip.BeamType > 0 THEN
              CurBase.BeamStock(CurShip.BeamType) = CurBase.BeamStock(CurShip.BeamType) + CurShip.BeamCount
            END IF
            CurBase.EngineStock(CurShip.EngineId) = CurBase.EngineStock(CurShip.EngineId) + CurHull.MaxEngines
            CurPlanetId% = Idx%
            LoadPlanetRec
            CurPlanet.ColClans = CurShip.Colonists + CurPlanet.ColClans
            CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
            CurPlanet.SurfNeut = CurShip.Neutronium + CurPlanet.SurfNeut
            CurPlanet.SurfMoly = CurShip.Molybdenum + CLNG(CurHull.CostMoly) + CurPlanet.SurfMoly
            CurPlanet.SurfTrit = CurShip.Tritanium + CLNG(CurHull.CostTrit) + CurPlanet.SurfTrit
            CurPlanet.SurfDur = CurShip.Duranium + CLNG(CurHull.CostDur) + CurPlanet.SurfDur
            CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
            SavePlanetRec
            CurShip.Owner = 0
            IF ShipOwn%(TmpVal%) > 0 AND ShipOwn%(TmpVal%) < 12 THEN
              SharedInt41%(ShipOwn%(TmpVal%)) = SharedInt41%(ShipOwn%(TmpVal%)) + 1
            END IF
            ShipOwn%(TmpVal%) = 0
            SaveShipRec
          END IF
        END IF
        CurBase.RecycleShipId = 0
        CurBase.RecycleAction = 0
        SaveBaseRec
      END IF
    END IF
  NEXT Idx%
END SUB
