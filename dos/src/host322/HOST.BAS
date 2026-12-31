' =============================================================================
' HOST.BAS - VGA Planets Host 3.22.047 Main Turn Engine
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
  TechLevel AS INTEGER
  FuelFactor(1 TO 9) AS LONG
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
  WebHit AS INTEGER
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
  HostOption336 AS INTEGER
  HostOption338 AS INTEGER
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
DECLARE SUB QueueBufferedMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE SUB BuildNewStarbases ()
DECLARE FUNCTION HostRand100% ()
DECLARE SUB ChecksumBaseRec (LongArg&)
DECLARE SUB ApplyMineHit (Arg%, Arg2%, Arg3%, Arg4%, DblArg#, Arg5%)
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
DECLARE SUB ReadTrnHeader (LongArg&, Arg%)
DECLARE SUB RunGatherMissions ()
DECLARE FUNCTION IsAlly% (Arg%, Arg2%)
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
DECLARE SUB MoveAllShips ()
DECLARE SUB CheckMinefieldTransit (Arg%)
DECLARE SUB TestMineCollision (Arg%, Arg2%, Arg3%, Arg4%, Arg5%)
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
DECLARE SUB UpdateAllianceBit (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB CacheShipCoords ()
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
DECLARE SUB RunAllianceCodes ()
DECLARE SUB LoadVcrDataPath ()
DECLARE SUB VcrStatusHook (Arg%, Arg2%)
DECLARE SUB ProcessTurnFile (LongArg&)
DECLARE SUB ProcessExtendedTrn (LongArg&)
DECLARE SUB GenerateResultFiles ()
DECLARE SUB RunSpecialMissions ()
DECLARE SUB UpdateGenTimestamp (TextArg$)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB RunPlanetaryProd ()
DECLARE SUB RunShipToPlanetCombat ()
DECLARE FUNCTION GetLangStr$ (Arg%)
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
DECLARE SUB CalcAllShipMasses ()
DECLARE SUB RunSuperRefit ()
DECLARE SUB UniverseMassCheck2 ()
DECLARE SUB UniverseMassCheck1 ()
DECLARE SUB RunAlchemyShips ()
DECLARE SUB RunStarbaseOps ()
DECLARE SUB BuildStarbaseShips ()
DECLARE SUB ProcessUfoFile ()
DECLARE SUB MergeAllMessages ()
DECLARE SUB ScanUfoObjects ()
DECLARE SUB ScanEnemyTargets ()
DECLARE SUB RunIonStorms ()
DECLARE SUB RunLokiAntiCloak ()
DECLARE SUB UpdateMineCodes ()
DECLARE SUB RunTerraforming ()
DECLARE SUB RunSensorSweep ()
DECLARE SUB RunShipToShipCombat ()
DECLARE SUB RunMeteorImpacts ()
DECLARE SUB INTERRUPT (N%, I AS RegType, O AS RegType)
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED SharedInt%, UnusedSlot4%, TargetList() AS TargetRec, SharedInt2%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt6%()
COMMON SHARED ShipClk%(), SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), SharedInt12%(), SharedInt13%(), SharedInt14%()
COMMON SHARED SharedInt15%(), SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), Cfg AS HostConfigRec, SharedInt21%()
COMMON SHARED SharedInt22%(), MOwn%(), SharedLong17&(), SharedVar() AS STRING * 3, MFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt25%(), SharedInt26%(), SharedInt27%, SharedInt28%(), SharedInt29%(), SharedInt30%()
COMMON SHARED SharedInt31%(), SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%()
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, SharedInt39%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt40%()
COMMON SHARED CurUfo AS UfoRec, UnusedSlot5%, SharedVar9() AS STRING * 3, SharedInt41%(), SharedInt42%(), SharedInt43%(), SharedInt44%(), SharedInt45%()
COMMON SHARED SharedLong21&, SharedInt46%()
  DIM ModVar AS RegType
  DIM TargetList(50) AS TargetRec
  DIM SharedInt2%(20, 11)
  DIM ShipX%(500)
  DIM ShipY%(500)
  DIM ShipOwn%(500)
  DIM SharedInt6%(500)
  DIM ShipClk%(500)
  DIM SharedInt8%(500)
  DIM SharedInt9%(500)
  DIM SharedInt10%(500)
  DIM SharedInt11%(500)
  DIM SharedInt12%(500)
  DIM SharedInt13%(500)
  DIM SharedInt14%(500)
  DIM SharedInt15%(11)
  DIM SharedInt16%(11)
  DIM SharedInt17%(11)
  DIM SharedInt18%(11)
  DIM SharedInt19%(11)
  DIM SharedInt20%(11)
  DIM SharedInt21%(500)
  DIM SharedInt22%(500)
  DIM SharedLong17&(500)
  DIM MOwn%(500)
  DIM SharedVar(500) AS STRING * 3
  DIM SharedLong18&(11, 11)
  DIM SharedVar3(11) AS STRING * 25
  DIM SharedVar4(11) AS STRING * 25
  DIM SharedInt25%(500)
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
  DIM SharedInt26%(30)
  DIM SharedInt28%(50)
  DIM SharedInt29%(50)
  DIM SharedInt30%(50)
  DIM SharedInt31%(50)
  DIM SharedInt32%(50)
  DIM SharedInt33%(50)
  DIM SharedInt34%(50)
  DIM SharedInt35%(50)
  DIM SharedInt36%(50)
  DIM SharedInt37%(50)
  DIM SharedInt38%(11)
  DIM SharedLong19&(11)
  DIM SharedVar5(11) AS STRING * 25
  DIM SharedVar6(11) AS STRING * 25
  DIM SharedLong20&(11)
  DIM MFlg%(500)
  DIM SharedVar7(500) AS STRING * 3
  DIM SharedVar8(500) AS STRING * 3
  DIM SharedVar9(11) AS STRING * 3
  DIM SharedInt40%(11)
  DIM SharedInt41%(11)
  DIM SharedInt42%(11)
  DIM SharedInt45%(2)
  DIM SharedInt43%(500)
  DIM SharedInt44%(500)
  DIM SharedInt46%(500)
  ModVar.ax = 20736
  INTERRUPT 33, ModVar, ModVar
  DEF SEG = ModVar.bx
  ModInt% = PEEK(92)
  ModInt2% = PEEK(93)
  DEF SEG
  IF ModInt% <> 80 OR ModInt2% <> 75 THEN
    END 1
  END IF
  DIM ModLong&, ModLong2&, UnusedSlot6%, ModVar2 AS STRING * 1
  STACK 12000&
  SharedInt26%(14) = FREEFILE
  OPEN GameDir$ + "HOST.LOG" FOR BINARY AS #SharedInt26%(14)
  COLOR 10
  IF LEN(DIR$("LANG.PLN")) = 0 THEN
    ModStr$ = "ERROR:   LANG.PLN is MISSING!"
    PrintHostLog ModStr$
    END
  END IF
  SharedInt26%(15) = FREEFILE
  OPEN "LANG.PLN" FOR BINARY AS #SharedInt26%(15)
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
    PRINT GetLangStr$(2)
    END
  END IF
  SharedVar2 = CHR$(13)
  RANDOMIZE TIMER
  ModStr2$ = ""
  PrintHostLog ModStr2$
  IF LEN(GameDir$) = 0 THEN
    PrintHostLog GetLangStr$(4)
  ELSE
    PrintHostLog GetLangStr$(5) + GameDir$
  END IF
  ModStr3$ = ""
  PrintHostLog ModStr3$
  OPEN GameDir$ + "ERROR.LOG" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  OPEN GameDir$ + "REG.LOG" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  OPEN GameDir$ + "HOSTMESS.TXT" FOR OUTPUT AS #ModInt3%
  CLOSE #ModInt3%
  CLOSE #SharedInt26%(14)
  OPEN GameDir$ + "HOST.LOG" FOR OUTPUT AS #SharedInt26%(14)
  CLOSE #SharedInt26%(14)
  GOSUB SubMain
  ModStr4$ = SharedVar2 + CHR$(10)
  ModStr5$ = ModStr4$ + ModStr4$ + " VGA Planets(tm)"
  ModStr5$ = ModStr5$ + " HOST Program [ Version 3.22.047 ]" + ModStr4$
  ModStr5$ = ModStr5$ + " Copyright (c) 2003 by Tim Wisseman" + ModStr4$
  ModStr5$ = ModStr5$ + " All rights reserved" + ModStr4$ + ModStr4$
  ModStr5$ = ModStr5$ + " HOST.EXE is a Freeware program " + ModStr4$
  ModStr5$ = ModStr5$ + ModStr4$
  PrintHostLog ModStr5$
  ModStr5$ = ""
  ModStr6$ = "Free Memory: " + STR$(FRE(-1)) + " Bytes"
  PrintHostLog ModStr6$
  COLOR 7
  ModStr7$ = "Host error log:" + SharedVar2 + CHR$(10)
  ModInt3% = FREEFILE
  OPEN GameDir$ + "ERROR.LOG" FOR BINARY AS #ModInt3%
  ModInt5% = LEN(ModStr7$)
  ModInt6% = 1
  FOR ModLong2& = 1 TO ModInt5%
    ModVar2 = MID$(ModStr7$, ModLong2&, 1)
    PUT #ModInt3%, ModInt6%, ModVar2
    ModInt6% = ModInt6% + 1
  NEXT ModLong2&
  CLOSE #ModInt3%
  ModStr7$ = GetLangStr$(6) + CHR$(13) + "  " + DATE$ + "   " + TIME$ + CHR$(13)
  ModInt7% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #ModInt7%
  GET #ModInt7%, 19&, SharedInt39%
  CLOSE #ModInt7%
  ModStr7$ = ModStr7$ + GetLangStr$(7) + STR$(SharedInt39% + 1) + "  " + CHR$(13) + "  "
  WriteErrorLog ModStr7$
  SHELL "attrib -r " + GameDir$ + "*.* /s"
  GenerateTurnTimestamp
  LoadAllHostFiles
  UniverseMassCheck1
  DeleteOldRstFiles
  ClearStatusLine
  FOR ModLong2& = 1 TO 500&
    SharedInt9%(ModLong2&) = 100
    SharedInt10%(ModLong2&) = 100
  NEXT ModLong2&
  FOR ModLong2& = 1 TO 500&
    SharedInt43%(ModLong2&) = 0
  NEXT ModLong2&
  FOR ModLong2& = 1 TO 500&
    MFlg%(ModLong2&) = MFlg%(ModLong2&) AND 1
  NEXT ModLong2&
  FOR CurShipId% = 1 TO 11
    SharedInt20%(CurShipId%) = 1
    IF SharedInt15%(CurShipId%) = 1 THEN
      ModStr8$ = ""
      PrintHostLog ModStr8$
      ModStr9$ = GetLangStr$(8) + GetRaceName$(CurShipId%, 1) + " ***"
      PrintHostLog ModStr9$
      SharedInt38%(CurShipId%) = -1
      IF CheckTurnTimestamp% THEN
        SharedInt38%(CurShipId%) = 0
        ValidateTurnFile ModInt8%
        IF ModInt8% = 1 THEN
          LogTrnSizeError ModLong&
          ModStr10$ = STR$(ModLong&) + GetLangStr$(9)
          PrintHostLog ModStr10$
          IF ModLong& > 0& THEN
            PrintHostLog GetLangStr$(10)
            FOR ModLong2& = 1 TO ModLong&
              ProcessExtendedTrn ModLong2&
            NEXT ModLong2&
            FOR ModLong2& = 1 TO ModLong&
              ProcessTurnFile ModLong2&
            NEXT ModLong2&
          ELSE
            PrintHostLog GetLangStr$(11)
          END IF
        END IF
      ELSE
        SharedInt20%(CurShipId%) = 0
      END IF
      IF Cfg.DisablePasswords = 1 THEN
        ModStr11$ = "NOPASSWORD"
        UpdateGenTimestamp ModStr11$
      END IF
    END IF
  NEXT CurShipId%
  ModStr12$ = ""
  PrintHostLog ModStr12$
  ModStr13$ = GetLangStr$(12) + STR$(FRE(-1))
  PrintHostLog ModStr13$
  ModStr14$ = ""
  PrintHostLog ModStr14$
  CheckRegContinuum
  ReportConfigDiff
  UniverseMassCheck2
  IF LEN(DIR$("AUXHOST1.EXE")) > 0 OR LEN(DIR$("AUXHOST1.BAT")) > 0 OR LEN(DIR$(GameDir$ + "AUXHOST1.INI")) THEN
    SaveHostTables
    FOR ModLong2& = 1 TO 14&
      IF SharedInt26%(ModLong2&) > 0 THEN
        CLOSE #SharedInt26%(ModLong2&)
      END IF
    NEXT ModLong2&
    IF LEN(DIR$("AUXHOST1.EXE")) > 0 THEN
      ModStr5$ = "AUXHOST1.EXE " + GameDir$
      SHELL ModStr5$
    END IF
    IF LEN(DIR$("AUXHOST1.BAT")) > 0 THEN
      ModStr5$ = "AUXHOST1.BAT " + GameDir$
      SHELL ModStr5$
    END IF
    IF LEN(DIR$(GameDir$ + "AUXHOST1.INI")) > 0 THEN
      ModInt3% = FREEFILE
      OPEN GameDir$ + "Auxhost1.ini" FOR BINARY AS #ModInt3%
      ModStr15$ = ""
      FOR ModLong2& = 1 TO LOF(ModInt3%)
        GET #ModInt3%, ModLong2&, ModVar2
        IF ASC(ModVar2) = 13 THEN
          IF ModStr15$ > "" THEN
            SHELL ModStr15$
            ModStr15$ = ""
          END IF
        ELSE
          IF ASC(ModVar2) <> 10 THEN
            ModStr15$ = ModStr15$ + ModVar2
          END IF
        END IF
      NEXT ModLong2&
      IF ModStr15$ > "" THEN
        SHELL ModStr15$
        ModStr15$ = ""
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
  IF Cfg.AllowDeluxeSuperSpy = 1 THEN
    RunImperialAssault
  END IF
  UpdateMineCodes
  RunSpecialMissions
  RunPlanetUnloads
  RunShipToShipTransfer
  RunBeamTransferCodes
  RunGatherMissions
  IF Cfg.AllowAlchemy = 1 THEN
    RunAlchemyShips
  ELSE
    PrintHostLog GetLangStr$(13)
  END IF
  RunMineLaying
  RunIonStorms
  RunMineSweeping
  DecayAndCollideMines
  UpdateMineCodes
  RunWebDraining
  CheckCheatDetect
  RunShipRepairs
  BuildStarbaseShips
  IF Cfg.AllowShipCloning = 1 THEN
    RunShipCloning
  END IF
  RunSuperRefit
  RunShipSurrender
  CalcAllShipMasses
  REDIM SharedInt45%(1 TO 500)
  RunAllianceCodes
  RunTowingAndIntercept
  RunHyperjumps
  MoveAllShips
  REDIM SharedInt45%(1 TO 2)
  IF Cfg.AllowGloryDevice = 1 THEN
    RunGloryDevices
  END IF
  IF Cfg.AllowChunneling = 1 THEN
    RunChunneling
  END IF
  IF Cfg.AllowAntiCloak = 1 THEN
    RunLokiAntiCloak
  END IF
  RunStarbaseOps
  CalcAllShipMasses
  RunNativeGrowth
  RunColonizeAndDisasm
  IF LEN(DIR$(GameDir$ + "AUXBC.INI")) > 0 THEN
    ModStr16$ = "Found AUXBC.INI"
    PrintHostLog ModStr16$
    SaveHostTables
    FOR ModLong2& = 1 TO 14&
      IF SharedInt26%(ModLong2&) > 0 THEN
        CLOSE #SharedInt26%(ModLong2&)
      END IF
    NEXT ModLong2&
    ModInt3% = FREEFILE
    OPEN GameDir$ + "CLOAKC.HST" FOR BINARY AS #ModInt3%
    FOR ModLong2& = 1 TO 500&
      PUT #ModInt3%,, ShipClk%(ModLong2&)
    NEXT ModLong2&
    FOR ModLong2& = 1 TO 500&
      PUT #ModInt3%,, SharedInt9%(ModLong2&)
    NEXT ModLong2&
    CLOSE #ModInt3%
    ModInt3% = FREEFILE
    OPEN GameDir$ + "AUXBC.INI" FOR BINARY AS #ModInt3%
    ModStr15$ = ""
    FOR ModLong2& = 1 TO LOF(ModInt3%)
      GET #ModInt3%, ModLong2&, ModVar2
      IF ASC(ModVar2) = 13 THEN
        IF ModStr15$ > "" THEN
          SHELL ModStr15$
          ModStr15$ = ""
        END IF
      ELSE
        IF ASC(ModVar2) <> 10 THEN
          ModStr15$ = ModStr15$ + ModVar2
        END IF
      END IF
    NEXT ModLong2&
    IF ModStr15$ > "" THEN
      SHELL ModStr15$
      ModStr15$ = ""
    END IF
    CLOSE #ModInt3%
    ModInt3% = FREEFILE
    OPEN GameDir$ + "CLOAKC.HST" FOR BINARY AS #ModInt3%
    FOR ModLong2& = 1 TO 500&
      GET #ModInt3%,, ShipClk%(ModLong2&)
    NEXT ModLong2&
    FOR ModLong2& = 1 TO 500&
      GET #ModInt3%,, SharedInt9%(ModLong2&)
    NEXT ModLong2&
    CLOSE #ModInt3%
    GOSUB SubMain
    LoadAllHostFiles
    CalcAllShipMasses
  END IF
  IF LEN(DIR$(GameDir$ + "nofight.*")) = 0 THEN
    RunShipToShipCombat
    CalcAllShipMasses
    RunShipToPlanetCombat
  END IF
  UpdateMineCodes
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
      IF SharedInt26%(ModLong2&) > 0 THEN
        CLOSE #SharedInt26%(ModLong2&)
      END IF
    NEXT ModLong2&
    IF LEN(DIR$("AUXHOST2.EXE")) > 0 THEN
      ModStr5$ = "AUXHOST2.EXE " + GameDir$
      SHELL ModStr5$
    END IF
    IF LEN(DIR$("AUXHOST2.BAT")) > 0 THEN
      ModStr5$ = "AUXHOST2.BAT " + GameDir$
      SHELL ModStr5$
    END IF
    IF LEN(DIR$(GameDir$ + "AUXHOST2.INI")) > 0 THEN
      ModInt3% = FREEFILE
      OPEN GameDir$ + "Auxhost2.ini" FOR BINARY AS #ModInt3%
      ModStr15$ = ""
      FOR ModLong2& = 1 TO LOF(ModInt3%)
        GET #ModInt3%, ModLong2&, ModVar2
        IF ASC(ModVar2) = 13 THEN
          IF ModStr15$ > "" THEN
            SHELL ModStr15$
            ModStr15$ = ""
          END IF
        ELSE
          IF ASC(ModVar2) <> 10 THEN
            ModStr15$ = ModStr15$ + ModVar2
          END IF
        END IF
      NEXT ModLong2&
      IF ModStr15$ > "" THEN
        SHELL ModStr15$
        ModStr15$ = ""
      END IF
      CLOSE #ModInt3%
    END IF
    GOSUB SubMain
    LoadAllHostFiles
    CalcAllShipMasses
  END IF
  MergeAllMessages
  ProcessUfoFile
  ScanUfoObjects
  FOR CurShipId% = 1 TO 11
    IF SharedInt15%(CurShipId%) = 1 THEN
      ScanEnemyTargets
      GenerateResultFiles
    END IF
  NEXT CurShipId%
  SaveHostTables
  CommitTurnTimestamp
  FOR ModLong2& = 1 TO 15&
    IF SharedInt26%(ModLong2&) > 0 THEN
      CLOSE #SharedInt26%(ModLong2&)
    END IF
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
  SharedInt26%(1) = FREEFILE
  OPEN GameDir$ + "SHIP.HST" FOR BINARY AS #SharedInt26%(1)
  SharedInt26%(3) = FREEFILE
  OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #SharedInt26%(3)
  SharedInt26%(4) = FREEFILE
  OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #SharedInt26%(4)
  SharedInt26%(6) = FREEFILE
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #SharedInt26%(6)
  SharedInt26%(7) = FREEFILE
  OPEN "ENGSPEC.DAT" FOR BINARY AS #SharedInt26%(7)
  SharedInt26%(8) = FREEFILE
  OPEN "HULLSPEC.DAT" FOR BINARY AS #SharedInt26%(8)
  SharedInt26%(9) = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #SharedInt26%(9)
  SharedInt26%(10) = FREEFILE
  OPEN GameDir$ + "BDATA.HST" FOR BINARY AS #SharedInt26%(10)
  SharedInt26%(11) = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #SharedInt26%(11)
  SharedInt26%(14) = FREEFILE
  OPEN GameDir$ + "HOST.LOG" FOR BINARY AS #SharedInt26%(14)
  VcrStatusHook SharedInt26%(6), SharedInt26%(11)
  RETURN
MainLbl:
  ModStr17$ = "Fatal Program Error"
  WriteErrorLog ModStr17$
  ModStr17$ = "      Host program stopped before completion."
  WriteErrorLog ModStr17$
  ModStr17$ = "      BASIC Error number : " + STR$(ERR)
  WriteErrorLog ModStr17$
  IF ERR = 67 THEN
    ModStr17$ = "Not enough file handles!"
    WriteErrorLog ModStr17$
    ModStr17$ = "Increase FILES=?? to FILES=40 or higher in CONFIG.SYS"
    WriteErrorLog ModStr17$
    ModStr17$ = "And Reboot Computer"
    WriteErrorLog ModStr17$
  END IF
  END 1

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
  RecPos3& = TmpVal%
  RecPos3& = (RecPos3& - 1&) * 8& + 3&
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal2% = LEN(TmpStr$)
  IF TmpVal% > 1 THEN
    RecPos6& = TmpVal%
    RecPos6& = (RecPos6& - 2&) * 8& + 3&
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
' BuildNewStarbases - Complete construction of newly ordered planetary starbases
' -----------------------------------------------------------------------------
SUB BuildNewStarbases
  IF SharedInt14%(CurPlanetId%) <> CurShipId% THEN
    TmpStr$ = GetLangStr$(30)
    TmpStr$ = TmpStr$ + GetPlanetName$(CurPlanetId%) + SharedVar2
    SendPlayerMsg CurShipId%, "d0", CurPlanetId%, TmpStr$
    SharedInt14%(CurPlanetId%) = CurShipId%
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
    CurBase.BaseMission = 0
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
' ChecksumBaseRec - Compute byte checksum of current starbase record via TEMP.DAT
' -----------------------------------------------------------------------------
SUB ChecksumBaseRec (LongArg&)
  RecPos& = 156&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurBase
  StrBuf$ = STRING$(RecPos&, 32)
  GET #FileNum&, 1&, StrBuf$
  RecPos2& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos3& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos2& = RecPos2& + RecPos3&
  NEXT Idx&
  LongArg& = LongArg& + RecPos2&
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' ApplyMineHit - Apply damage and distress message when a ship strikes a mine
' -----------------------------------------------------------------------------
SUB ApplyMineHit (Arg%, Arg2%, Arg3%, Arg4%, DblArg#, Arg5%)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, Spare%, Spare2%, Spare3%, Spare4%, Idx%
  SharedLong21& = 200&
  Arg4% = 0
  RecPos5& = Arg%
  RecPos6& = Arg2%
  FOR Idx% = 1 TO Arg5%
    TmpVal% = SharedInt45%(Idx%)
    IF MOwn%(TmpVal%) <> CurShipId% AND IsAlly%(MOwn%(TmpVal%), CurShipId%) = 0 THEN
      SharedLong21& = 201&
      RecPos4& = SharedLong17&(TmpVal%)
      RecPos& = RecPos5& - SharedInt21%(TmpVal%)
      RecPos2& = RecPos6& - SharedInt22%(TmpVal%)
      RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
      TmpVal2% = CurShip.Damage
      TmpVal3% = 100
      IF CurShip.Owner = 2 THEN
        TmpVal3% = 150
      END IF
      IF RecPos3& <= RecPos4& THEN
        Arg3% = Arg3% + 1
        TmpVal4% = 0
        IF CurShip.Owner > 0 AND CurShip.Owner < 12 AND MOwn%(TmpVal%) > 0 AND MOwn%(TmpVal%) < 12 AND CurShip.FriendlyCode = SharedVar9(MOwn%(TmpVal%)) THEN
          IF SharedVar9(MOwn%(TmpVal%)) <> "AAA" THEN
            TmpVal4% = 1
          END IF
        END IF
        IF SharedVar(TmpVal%) <> CurShip.FriendlyCode AND TmpVal4% = 0 THEN
          IF (MFlg%(TmpVal%) AND 1) = 0 THEN
            IF ShipClk%(CurBaseId%) = 0 AND RND * 100 < Cfg.MineHitOdds * DblArg# OR ShipClk%(CurBaseId%) = 1 AND RND * 1000 < Cfg.CloakedMineHitOdds * DblArg# THEN
              LoadHullSpec CurShip.HullId
              IF CurHull.Mass > 0 THEN
                TmpVal5% = 10000! / (CurHull.Mass + 1)
                CurShip.Damage = CurShip.Damage + TmpVal5%
                TmpStr$ = GetLangStr$(33)
                TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "ID # " + STR$(CurBaseId%) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(34) + STR$(Arg%) + " ," + STR$(Arg2%) + ")" + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(36) + STR$(CurShip.Damage) + "%" + SharedVar2
                TmpVal6% = 0
                IF CurShip.Damage < TmpVal3% THEN
                  TmpVal6% = CurBaseId%
                END IF
                SendPlayerMsg CurShip.Owner, "e0", TmpVal6%, TmpStr$
                TmpStr$ = GetLangStr$(37) + SharedVar2 + TmpStr$
                SendPlayerMsg MOwn%(TmpVal%), "e0", TmpVal6%, TmpStr$
              END IF
              SharedLong21& = 202&
              SaveShipRec
            END IF
          ELSEIF INT(RND * 100) <= Cfg.WebHitOdds * DblArg# AND CurShip.Owner <> 7 THEN
            LoadHullSpec CurShip.HullId
            CurShip.Warp = 0
            CurShip.WaypointDx = 0
            CurShip.WaypointDy = 0
            SharedInt43%(CurShip.ShipId) = SharedInt43%(CurShip.ShipId) OR 4
            TmpVal7% = CurShip.Neutronium \ 6
            IF TmpVal7% < 50 THEN
              TmpVal7% = 50
            END IF
            CurShip.Neutronium = CurShip.Neutronium - TmpVal7%
            IF CurShip.Neutronium < 0 THEN
              CurShip.Neutronium = 0
            END IF
            Arg4% = 1
            IF CurHull.Mass > 0 THEN
              TmpVal5% = 1000! / (CurHull.Mass + 1)
              CurShip.Damage = CurShip.Damage + TmpVal5%
              TmpStr$ = GetLangStr$(38)
              TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "ID # " + STR$(CurBaseId%) + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(39) + STR$(CurShip.Damage) + "%" + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(41) + SharedVar2
              TmpStr$ = TmpStr$ + "(" + STR$(Arg%) + "," + STR$(Arg2%) + " )" + SharedVar2
              TmpVal6% = 0
              IF CurShip.Damage < TmpVal3% THEN
                TmpVal6% = CurBaseId%
              END IF
              SendPlayerMsg CurShip.Owner, "e0", TmpVal6%, TmpStr$
              TmpStr$ = GetLangStr$(44) + SharedVar2 + TmpStr$
              SendPlayerMsg MOwn%(TmpVal%), "w0", TmpVal6%, TmpStr$
            END IF
            SharedLong21& = 203&
            SaveShipRec
          END IF
          IF CurShip.Damage > TmpVal3% AND TmpVal2% < TmpVal3% THEN
            SharedInt27% = SharedInt27% + 1
            IF SharedInt27% <= 50 THEN
              SharedInt28%(SharedInt27%) = ShipX%(CurBaseId%)
              SharedInt29%(SharedInt27%) = ShipY%(CurBaseId%)
            END IF
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  SharedLong21& = 0&
END SUB

' -----------------------------------------------------------------------------
' ChecksumPlanetRec - Compute byte checksum of current planet record via TEMP.DAT
' -----------------------------------------------------------------------------
SUB ChecksumPlanetRec (LongArg&)
  RecPos& = 85&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurPlanet
  StrBuf$ = STRING$(RecPos&, 32)
  GET #FileNum&, 1&, StrBuf$
  RecPos2& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos3& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos2& = RecPos2& + RecPos3&
  NEXT Idx&
  LongArg& = LongArg& + RecPos2&
  CLOSE #FileNum&
END SUB

' -----------------------------------------------------------------------------
' ChecksumShipRec - Compute byte checksum of current ship record via TEMP.DAT
' -----------------------------------------------------------------------------
SUB ChecksumShipRec (LongArg&)
  RecPos& = 107&
  FileNum& = FREEFILE
  OPEN GameDir$ + "TEMP.DAT" FOR BINARY AS #FileNum&
  PUT #FileNum&, 1&, CurShip
  StrBuf$ = STRING$(RecPos&, 32)
  GET #FileNum&, 1&, StrBuf$
  RecPos2& = 0&
  FOR Idx& = 1 TO RecPos&
    RecPos3& = ASC(MID$(StrBuf$, Idx&, 1))
    RecPos2& = RecPos2& + RecPos3&
  NEXT Idx&
  LongArg& = LongArg& + RecPos2&
  CLOSE #FileNum&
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
    PrintHostLog TmpStr$ + GetLangStr$(45) + STR$(CurShipId%) + GetLangStr$(47)
    EXIT FUNCTION
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  IF TmpVal% <> CurShipId% THEN
    TmpStr2$ = GetLangStr$(48) + TmpStr$ + GetLangStr$(49)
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
  PrintHostLog GetLangStr$(50)
  PrintHostLog LEFT$(FixedBuf, 10)
  PrintHostLog RIGHT$(FixedBuf, 8)
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, FixedBuf2
  CLOSE #FileNum%
  IF FixedBuf <> FixedBuf2 THEN
    TmpStr2$ = GetLangStr$(51) + STR$(CurShipId%) + GetLangStr$(52)
    WriteErrorLog TmpStr2$
  ELSE
    CheckTurnTimestamp% = 1
  END IF
  IF TmpVal3% <> TmpVal2% THEN
    TmpStr2$ = GetLangStr$(56) + STR$(CurShipId%) + GetLangStr$(57)
    WriteErrorLog TmpStr2$
    CheckTurnTimestamp% = 0
  END IF
END FUNCTION

' -----------------------------------------------------------------------------
' ClearStatusLine - Clear console status output line
' -----------------------------------------------------------------------------
SUB ClearStatusLine
  RecPos& = 0&
  TmpVal% = SharedInt26%(3)
  PUT #TmpVal%, 1&, RecPos&
END SUB

' -----------------------------------------------------------------------------
' DeleteOldRstFiles - Remove stale PLAYER*.RST files before generating new results
' -----------------------------------------------------------------------------
SUB DeleteOldRstFiles
  TmpStr$ = "PLAYER*.RST"
  FoundFile$ = DIR$(GameDir$ + TmpStr$)
  DO
    IF FoundFile$ = "" THEN EXIT DO
    KILL GameDir$ + FoundFile$
    PrintHostLog GetLangStr$(62) + GameDir$ + FoundFile$
    FoundFile$ = DIR$
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DeleteOldTrnFiles - Remove processed PLAYER*.TRN files after turn ingestion
' -----------------------------------------------------------------------------
SUB DeleteOldTrnFiles
  TmpStr$ = "PLAYER*.TRN"
  FoundFile$ = DIR$(GameDir$ + TmpStr$)
  DO
    IF FoundFile$ = "" THEN EXIT DO
    KILL GameDir$ + FoundFile$
    PrintHostLog GetLangStr$(62) + GameDir$ + FoundFile$
    FoundFile$ = DIR$
  LOOP
END SUB

' -----------------------------------------------------------------------------
' RunSpyExploration - Process Exploration and Super Spy missions on enemy planets
' -----------------------------------------------------------------------------
SUB RunSpyExploration
  DIM ArrA%(500)
  DIM RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&, RecPos5&, RecPos6&
  PrintHostLog GetLangStr$(63)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      TmpVal2% = 0
      FOR Idx2% = 1 TO 500
        IF SharedInt11%(Idx2%) = ShipX%(Idx&) THEN
          IF SharedInt12%(Idx2%) = ShipY%(Idx&) THEN
            TmpVal2% = Idx2%
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal2% > 0 AND (ArrA%(TmpVal2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        GET #TmpVal%, RecPos&, CurShip
        IF CurShip.Owner <> 3 OR CurShip.Mission = 9 THEN
          ArrA%(TmpVal2%) = ArrA%(TmpVal2%) OR CLNG(2! ^ ShipOwn%(Idx&))
        END IF
        TmpVal3% = 0
        IF CurShip.Owner = 3 AND CurShip.Mission = 9 THEN
          TmpVal3% = 1
        END IF
        CurPlanetId% = TmpVal2%
        LoadPlanetRec
        IF SharedInt13%(TmpVal2%) <> ShipOwn%(Idx&) THEN
          IF SharedInt13%(TmpVal2%) > 0 THEN
            TmpStr$ = GetLangStr$(64)
            TmpStr$ = TmpStr$ + GetLangStr$(65) + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(66) + GetPlanetName$(TmpVal2%) + SharedVar2
            GOSUB SubLoc
            TmpStr$ = TmpStr$ + GetLangStr$(67)
            TmpStr$ = TmpStr$ + GetRaceName$(SharedInt13%(TmpVal2%), 3) + GetLangStr$(70)
            TmpStr$ = TmpStr$ + GetLangStr$(71) + SharedVar2
            TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans) + GetLangStr$(72) + SharedVar2
            IF SharedInt14%(TmpVal2%) > 0 THEN
              TmpStr$ = TmpStr$ + GetLangStr$(73) + SharedVar2
            END IF
            SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
            IF TmpVal3% = 1 THEN
              TmpStr$ = GetLangStr$(74)
              TmpStr$ = TmpStr$ + GetLangStr$(75) + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(76) + GetPlanetName$(TmpVal2%) + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(77) + STR$(CurPlanet.Credits) + GetLangStr$(78) + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Mines) + GetLangStr$(79) + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Factories) + GetLangStr$(80) + SharedVar2
              TmpStr$ = TmpStr$ + STR$(CurPlanet.Defense) + GetLangStr$(81) + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(82) + CurPlanet.FriendlyCode + SharedVar2
              RecPos4& = CurPlanet.SurfNeut + CurPlanet.CoreNeut
              RecPos3& = CurPlanet.SurfMoly + CurPlanet.CoreMoly
              RecPos6& = CurPlanet.SurfTrit + CurPlanet.CoreTrit
              RecPos5& = CurPlanet.SurfDur + CurPlanet.CoreDur
              TmpStr$ = TmpStr$ + GetLangStr$(83)
              TmpStr$ = TmpStr$ + "N:" + STR$(RecPos4&) + " M:" + STR$(RecPos3&) + " T:" + STR$(RecPos6&) + " D:" + STR$(RecPos5&) + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(84) + STR$(CurPlanet.Supplies) + SharedVar2
              IF SharedInt14%(TmpVal4%) > 0 THEN
                TmpStr$ = TmpStr$ + GetLangStr$(85)
              END IF
              SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
              IF RND < .2 THEN
                TmpStr$ = GetLangStr$(86) + SharedVar2 + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(87) + GetPlanetName$(TmpVal2%) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(88) + GetRaceName$(ShipOwn%(Idx&), 3) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(89)
                SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
              END IF
            END IF
          ELSE
            TmpStr$ = GetLangStr$(92)
            TmpStr$ = TmpStr$ + GetLangStr$(93) + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(94) + GetPlanetName$(TmpVal2%) + SharedVar2
            GOSUB SubLoc
            TmpStr$ = TmpStr$ + GetLangStr$(95)
            SendPlayerMsg ShipOwn%(Idx&), "z0", TmpVal2%, TmpStr$
          END IF
        END IF
      END IF
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc:
  TmpStr$ = TmpStr$ + GetLangStr$(98) + STR$(100 - CurPlanet.Temp) + " "
  SELECT CASE CurPlanet.Temp
  CASE IS < 16
    TmpStr$ = TmpStr$ + GetLangStr$(99)
  CASE IS < 36
    TmpStr$ = TmpStr$ + GetLangStr$(100)
  CASE IS < 61
    TmpStr$ = TmpStr$ + GetLangStr$(101)
  CASE IS < 86
    TmpStr$ = TmpStr$ + GetLangStr$(102)
  CASE ELSE
    TmpStr$ = TmpStr$ + GetLangStr$(103)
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
  DIM Idx&
  Arg% = 0
  FileNum% = FREEFILE
  OPEN "BUFFPNT.TMP" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  IF TmpVal% > 0 THEN
    FOR Idx& = 1 TO TmpVal%
      TmpVal2% = (Idx& - 1&) * 8& + 3&
      GET #FileNum%, TmpVal2%, TmpVal3%
      IF TmpVal3% = CurShipId% THEN
        Arg% = Arg% + 1
      END IF
    NEXT Idx&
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
    TmpStr$ = GetLangStr$(104)
    WriteErrorLog TmpStr$
  END IF
END SUB

' -----------------------------------------------------------------------------
' WritePlayerMsg - Write a direct message record for a target player
' -----------------------------------------------------------------------------
SUB WritePlayerMsg (Arg%, TextArg$)
  STATIC ModLong4&, ModInt9%, ModInt10%
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, RecPos5&
  TmpVal% = 0
  TmpVal2% = SharedInt26%(3)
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
    TmpVal2% = SharedInt26%(4)
    TextArg$ = STRING$(TmpVal6%, 32)
    GET #TmpVal2%, RecPos4&, TextArg$
    RecPos4& = TmpVal6% + RecPos4&
  ELSE
    TmpStr$ = GetLangStr$(104)
    WriteErrorLog TmpStr$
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
  PrintHostLog GetLangStr$(105) + STR$(CurShipId%)
  Arg% = 0
  TmpVal% = SharedInt26%(3)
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
  PrintHostLog STR$(Arg%) + GetLangStr$(106)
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
    WriteErrorLog GetLangStr$(107) + TmpStr$ + GetLangStr$(108)
  END IF
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 3&, LongArg&
  CLOSE #FileNum%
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
  PrintHostLog GetLangStr$(113)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.Mission >= 11 AND CurShip.Mission < 20 THEN
        FOR Idx2% = 1 TO 500
          IF SharedInt11%(Idx2%) = CurShip.PosX AND SharedInt12%(Idx2%) = CurShip.PosY THEN
            TmpStr$ = GetLangStr$(114)
            TmpStr$ = TmpStr$ + GetLangStr$(115) + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(116)
            TmpVal2% = 0
            CurPlanetId% = Idx2%
            LoadPlanetRec
            IF SharedInt13%(Idx2%) = ShipOwn%(Idx&) THEN
              TmpVal2% = 1
              TmpStr$ = TmpStr$ + GetLangStr$(117)
            ELSE
              IF CurPlanet.FriendlyCode = CurShip.FriendlyCode THEN
                TmpVal2% = 1
              END IF
              IF SharedInt13%(Idx2%) = 0 THEN
                TmpVal2% = 1
                TmpStr$ = TmpStr$ + GetLangStr$(118)
              ELSE
                TmpStr$ = TmpStr$ + GetLangStr$(119)
              END IF
            END IF
            IF TmpVal2% = 1 THEN
              TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + SharedVar2
              LoadHullSpec CurShip.HullId
              PrintHostLog GetLangStr$(120)
              SELECT CASE CurShip.Mission
              CASE 11
                TmpVal3% = CurHull.MaxFuel - CurShip.Neutronium
                IF TmpVal3% > CurPlanet.SurfNeut THEN
                  TmpVal3% = CurPlanet.SurfNeut
                END IF
                CurShip.Neutronium = CurShip.Neutronium + TmpVal3%
                CurPlanet.SurfNeut = CurPlanet.SurfNeut - TmpVal3%
                TmpStr2$ = GetLangStr$(121)
              CASE 12
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfDur THEN
                  TmpVal3% = CurPlanet.SurfDur
                END IF
                CurShip.Duranium = CurShip.Duranium + TmpVal3%
                CurPlanet.SurfDur = CurPlanet.SurfDur - TmpVal3%
                TmpStr2$ = GetLangStr$(122)
              CASE 13
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfTrit THEN
                  TmpVal3% = CurPlanet.SurfTrit
                END IF
                CurShip.Tritanium = CurShip.Tritanium + TmpVal3%
                CurPlanet.SurfTrit = CurPlanet.SurfTrit - TmpVal3%
                TmpStr2$ = GetLangStr$(123)
              CASE 14
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.SurfMoly THEN
                  TmpVal3% = CurPlanet.SurfMoly
                END IF
                CurShip.Molybdenum = CurShip.Molybdenum + TmpVal3%
                CurPlanet.SurfMoly = CurPlanet.SurfMoly - TmpVal3%
                TmpStr2$ = GetLangStr$(124)
              CASE 15
                TmpVal3% = HostRand100%
                IF TmpVal3% > CurPlanet.Supplies THEN
                  TmpVal3% = CurPlanet.Supplies
                END IF
                CurShip.Supplies = CurShip.Supplies + TmpVal3%
                CurPlanet.Supplies = CurPlanet.Supplies - TmpVal3%
                TmpStr2$ = GetLangStr$(125)
              END SELECT
              SavePlanetRec
              TmpStr$ = TmpStr$ + STR$(TmpVal3%) + GetLangStr$(126) + TmpStr2$ + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(127)
              SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
              IF SharedInt13%(Idx2%) <> ShipOwn%(Idx&) AND SharedInt13%(Idx2%) > 0 THEN
                TmpStr$ = GetLangStr$(128)
                TmpStr$ = TmpStr$ + GetLangStr$(129) + GetPlanetName$(Idx2%) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(130) + GetRaceName$(ShipOwn%(Idx&), 3) + GetLangStr$(131)
                TmpStr$ = TmpStr$ + STR$(TmpVal3%) + GetLangStr$(132) + TmpStr2$ + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(133)
                SendPlayerMsg SharedInt13%(Idx2%), "p0", Idx2%, TmpStr$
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
' IsAlly% - Return non-zero if two races share an active alliance
' -----------------------------------------------------------------------------
FUNCTION IsAlly% (Arg%, Arg2%)
  IF Arg% > 0 AND Arg% < 12 AND Arg2% > 0 AND Arg2% < 12 THEN
    TmpVal% = 2! ^ (Arg2% - 1)
    IF (SharedInt41%(Arg%) AND TmpVal%) > 0 THEN
      IsAlly% = 1
    ELSE
      IsAlly% = 0
    END IF
  END IF
END FUNCTION

' -----------------------------------------------------------------------------
' RunMineLaying - Process Lay Mines and Lay Web Mines ship missions
' -----------------------------------------------------------------------------
SUB RunMineLaying
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Idx&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&
  RecPos10& = 4097&
  FOR Idx2% = 1 TO 500
    MFlg%(Idx2%) = MFlg%(Idx2%) AND RecPos10&
  NEXT Idx2%
  PrintHostLog GetLangStr$(134)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      TmpVal2% = 0
      IF Cfg.AllowWebMines = 1 AND CurShip.Mission = 9 AND CurShip.Owner = 7 THEN
        TmpVal2% = 1
      END IF
      IF (CurShip.Mission = 3 AND Cfg.AllowMines = 1 OR TmpVal2% = 1) AND CurShip.TorpCount > 0 AND CurShip.Neutronium > 0 AND CurShip.Ammo > 0 THEN
        CurShipId% = CurShip.Owner
        TmpVal3% = 0
        IF IsRegisteredHost% = 0 AND LEFT$(CurShip.FriendlyCode, 2) = "mi" THEN
          TmpStr$ = RIGHT$(CurShip.FriendlyCode, 1)
          IF TmpStr$ <> "-" THEN
            TmpVal3% = VAL(TmpStr$)
          END IF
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
          IF (MFlg%(TmpVal4%) AND 1) = 0 THEN
            TmpVal4% = 0
          END IF
        END IF
        IF TmpVal2% = 0 AND TmpVal4% > 0 THEN
          IF (MFlg%(TmpVal4%) AND 1) = 1 THEN
            TmpVal4% = 0
          END IF
        END IF
        TmpVal7% = 0
        IF TmpVal4% = 0 OR TmpVal5% > 0 THEN
          FOR Idx2% = 500 TO 1 STEP -1
            IF MOwn%(Idx2%) = 0 THEN
              TmpVal7% = Idx2%
            END IF
          NEXT Idx2%
          TmpVal4% = TmpVal7%
          IF TmpVal4% = 0 THEN GOTO LocLbl
          SharedInt21%(TmpVal7%) = CurShip.PosX
          SharedInt22%(TmpVal7%) = CurShip.PosY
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
          IF LEFT$(CurShip.FriendlyCode, 2) = "md" AND RIGHT$(CurShip.FriendlyCode, 1) <> "-" THEN
            RecPos10& = VAL(RIGHT$(CurShip.FriendlyCode, 1))
            IF RIGHT$(CurShip.FriendlyCode, 1) = "0" THEN
              RecPos10& = 10&
            END IF
            RecPos10& = RecPos10& * 10&
            IF RecPos10& > 0& THEN
              IF RecPos2& >= RecPos10& THEN
                RecPos2& = RecPos10&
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
        TmpVal8% = 0
        RecPos6& = Cfg.MaxMineRadius
        RecPos6& = RecPos6& * RecPos6&
        IF SharedLong17&(TmpVal4%) > RecPos6& THEN
          SharedLong17&(TmpVal4%) = RecPos6&
          TmpVal8% = 1
        END IF
        RecPos7& = RecPos6& - SharedLong17&(TmpVal4%)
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
          IF CurShip.Ammo < RecPos2& THEN
            RecPos2& = CurShip.Ammo
          END IF
          TmpVal8% = 1
        END IF
        IF SharedLong17&(TmpVal4%) < 10000000 THEN
          SharedLong17&(TmpVal4%) = SharedLong17&(TmpVal4%) + RecPos&
        END IF
        CurShip.Ammo = CurShip.Ammo - RecPos2&
        MOwn%(TmpVal4%) = CurShip.Owner
        IF TmpVal3% > 0 THEN
          MOwn%(TmpVal4%) = TmpVal3%
        END IF
        IF TmpVal2% = 1 THEN
          MFlg%(TmpVal4%) = MFlg%(TmpVal4%) OR 1
        ELSE
          IF (MFlg%(TmpVal4%) AND 1) = 1 THEN
            MFlg%(TmpVal4%) = MFlg%(TmpVal4%) - 1
          END IF
        END IF
        PUT #TmpVal%, RecPos4&, CurShip
        TmpStr2$ = GetLangStr$(135)
        TmpStr2$ = TmpStr2$ + GetLangStr$(136) + CurShip.ShipName + SharedVar2
        TmpStr2$ = TmpStr2$ + GetLangStr$(137)
        IF TmpVal2% = 0 THEN
          TmpStr2$ = TmpStr2$ + GetLangStr$(138)
        ELSE
          TmpStr2$ = TmpStr2$ + GetLangStr$(139)
        END IF
        TmpStr2$ = TmpStr2$ + GetLangStr$(140)
        TmpStr2$ = TmpStr2$ + GetLangStr$(141) + STR$(SharedInt21%(TmpVal4%)) + " , " + STR$(SharedInt22%(TmpVal4%)) + " )" + SharedVar2
        TmpStr2$ = TmpStr2$ + STR$(RecPos&) + GetLangStr$(142)
        TmpStr2$ = TmpStr2$ + GetLangStr$(143) + STR$(TmpVal4%) + GetLangStr$(144)
        TmpStr2$ = TmpStr2$ + STR$(SharedLong17&(TmpVal4%)) + GetLangStr$(145)
        TmpStr2$ = TmpStr2$ + STR$(INT(SQR(SharedLong17&(TmpVal4%)))) + GetLangStr$(146)
        IF TmpVal3% > 0 THEN
          TmpStr2$ = TmpStr2$ + GetLangStr$(147) + GetRaceName$(TmpVal3%, 3) + GetLangStr$(148)
        END IF
        IF TmpVal8% = 1 THEN
          TmpStr2$ = TmpStr2$ + GetLangStr$(149)
        END IF
        SendPlayerMsg ShipOwn%(Idx&), "l0", TmpVal4%, TmpStr2$
      END IF
    END IF
LocLbl:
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
  TmpVal% = SharedInt26%(10)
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
  GET #SharedInt26%(6), TmpVal2%, CurBeam
END SUB

' -----------------------------------------------------------------------------
' LoadEngineSpec - Read engine specification from ENGSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadEngineSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN
    WriteErrorLog GetLangStr$(150) + STR$(Arg%)
    Arg% = 1
  END IF
  TmpVal% = 66
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  GET #SharedInt26%(7), TmpVal2%, CurEngine
END SUB

' -----------------------------------------------------------------------------
' LoadHullSpec - Read hull specification from HULLSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadHullSpec (Arg%)
  IF Arg% >= 1 THEN GOTO LocLbl2
  WriteErrorLog GetLangStr$(151) + STR$(CurShipId%)
  Arg% = 1
LocLbl2:
  TmpVal% = SharedInt26%(8)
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
  TmpVal% = SharedInt26%(9)
  GET #TmpVal%, RecPos&, CurPlanet
  IF CurPlanet.ColClans > 250000 THEN
    CurPlanet.ColClans = 250000
  END IF
  IF CurPlanet.NativeClans > 250000 THEN
    CurPlanet.NativeClans = 250000
  END IF
END SUB

' -----------------------------------------------------------------------------
' LoadShipRec - Read current ship record from SHIP.HST with ghosting check
' -----------------------------------------------------------------------------
SUB LoadShipRec
  DIM RecPos&
  RecPos2& = 107&
  RecPos3& = CurBaseId%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt26%(1)
  GET #TmpVal%, RecPos&, CurShip
  ShipOwn%(RecPos3&) = CurShip.Owner
  IF CurShip.ShipId <> RecPos3& THEN
    PrintHostLog "Error: Load Ship Error!!!"
    PrintHostLog "Load Ghosting " + STR$(RecPos3&) + " or " + STR$(CurShip.ShipId)
    PrintHostLog "MARKER = " + STR$(SharedLong21&)
  END IF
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
  TmpVal3% = SharedInt26%(11)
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
  PrintHostLog GetLangStr$(152)
  FOR Idx% = 1 TO 500
    RecPos& = SharedLong17&(Idx%)
    IF RecPos& > 0& THEN
      IF (MFlg%(Idx%) AND 1) = 0 THEN
        RecPos2& = Cfg.MineDecayRate
      ELSE
        RecPos2& = Cfg.WebDecayRate
      END IF
      RecPos& = RecPos& - RecPos& * RecPos2& / 100#
      SharedLong17&(Idx%) = RecPos&
    END IF
    IF SharedLong17&(Idx%) > 0& THEN
      SharedLong17&(Idx%) = SharedLong17&(Idx%) - 1&
    END IF
    IF SharedLong17&(Idx%) <= 0& THEN
      MOwn%(Idx%) = 0
    END IF
    IF MOwn%(Idx%) < 1 OR MOwn%(Idx%) > 12 THEN
      SharedLong17&(Idx%) = 0&
    END IF
  NEXT Idx%
  IF Cfg.MinesDestroyMines = 1 THEN
    FOR Idx% = 1 TO 499
      IF MOwn%(Idx%) > 0 THEN
        FOR Idx2% = Idx% + 1 TO 500
          IF MOwn%(Idx2%) > 0 AND MOwn%(Idx%) <> MOwn%(Idx2%) THEN
  IF (IsAlly%(MOwn%(Idx%), MOwn%(Idx2%)) = 0 OR IsAlly%(MOwn%(Idx2%), MOwn%(Idx%)) = 0) AND (Cfg.WebHit <> 0 AND (MFlg%(Idx%) AND 1) = 1 OR Cfg.WebHit <> 0 AND (MFlg%(Idx2%) AND 1) = 1 OR (MFlg%(Idx2%) AND 1) = 0 AND (MFlg%(Idx%) AND 1) = 0) THEN
              RecPos2& = SharedInt21%(Idx%) - SharedInt21%(Idx2%)
              RecPos3& = SharedInt22%(Idx%) - SharedInt22%(Idx2%)
              RecPos& = SQR(RecPos2& ^ 2# + RecPos3& ^ 2#)
              RecPos& = RecPos& - SQR(SharedLong17&(Idx%)) - SQR(SharedLong17&(Idx2%))
              IF RecPos& < 0& THEN
                IF SharedLong17&(Idx%) > SharedLong17&(Idx2%) THEN
                  SharedLong17&(Idx%) = SharedLong17&(Idx%) - SharedLong17&(Idx2%)
                  RecPos4& = SharedLong17&(Idx2%)
                  SharedLong17&(Idx2%) = 0&
                  MOwn%(Idx2%) = 0
                ELSE
                  SharedLong17&(Idx2%) = SharedLong17&(Idx2%) - SharedLong17&(Idx%)
                  RecPos4& = SharedLong17&(Idx%)
                  SharedLong17&(Idx%) = 0&
                  MOwn%(Idx%) = 0
                END IF
                RecPos4& = RecPos4& * 2&
                TmpStr$ = GetLangStr$(153) + STR$(SharedInt21%(Idx%)) + "," + STR$(SharedInt22%(Idx%)) + ")" + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(156) + STR$(SharedInt21%(Idx2%)) + "," + STR$(SharedInt22%(Idx2%)) + ")" + SharedVar2
                TmpStr$ = TmpStr$ + STR$(RecPos4&) + GetLangStr$(157)
                FOR Idx3% = 1 TO 11
                  IF SharedInt15%(Idx3%) = 1 THEN
                    SendPlayerMsg Idx3%, "m0", Idx%, TmpStr$
                  END IF
                NEXT Idx3%
              END IF
            END IF
          END IF
        NEXT Idx2%
      END IF
    NEXT Idx%
  END IF
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF SharedLong17&(Idx%) > 0& THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  PrintHostLog GetLangStr$(158) + STR$(TmpVal%) + GetLangStr$(159)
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
  SharedLong21& = 400&
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      DIM RecPos3&, Idx2&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, TmpVal%, TmpDbl#, TmpVal2%, Idx3&, TmpVal3%
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.Mission = 8 AND CurShip.InterceptTarget > 0 AND (ShipOwn%(CurShip.InterceptTarget) < 1 OR CurShip.InterceptTarget = Idx%) THEN
        CurShip.InterceptTarget = 0
        SaveShipRec
      END IF
      IF CurShip.InterceptTarget > 0 AND CurShip.Mission = 8 AND ShipClk%(CurShip.InterceptTarget) = 1 AND ShipOwn%(CurShip.InterceptTarget) <> CurShip.Owner THEN
        CurShip.InterceptTarget = 0
        SaveShipRec
      END IF
      IF Cfg.HostOption338 = 0 AND CurShip.InterceptTarget > 0 THEN
        TmpVal2% = 2! ^ (CurShip.Owner - 1)
        IF (SharedInt44%(CurShip.InterceptTarget) AND TmpVal2%) = 0 THEN
          CurShip.InterceptTarget = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          SaveShipRec
        END IF
      END IF
      IF CurShip.InterceptTarget > 0 AND CurShip.Mission = 8 AND CurShip.Warp < 1 THEN
        CurShip.WaypointDx = 0
        CurShip.WaypointDy = 0
        SaveShipRec
      END IF
      IF CurShip.InterceptTarget > 0 AND CurShip.Mission = 8 AND CurShip.Warp > 0 THEN
        TmpVal4% = CurShip.PosX
        TmpVal5% = CurShip.PosY
        CurBaseId% = CurShip.InterceptTarget
        LoadShipRec
        TmpVal6% = CurShip.InterceptTarget
        RecPos5& = CurShip.PosX - TmpVal4%
        RecPos6& = CurShip.PosY - TmpVal5%
        CurBaseId% = Idx%
        LoadShipRec
        CurShip.WaypointDx = RecPos5&
        CurShip.WaypointDy = RecPos6&
        IF Cfg.HostOption338 = 0 AND (ABS(CurShip.WaypointDx) > 200 OR ABS(CurShip.WaypointDy) > 200) THEN
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          CurShip.Warp = 1
          CurShip.InterceptTarget = 0
          SaveShipRec
        END IF
        IF CurShip.InterceptTarget > 0 AND (CurShip.WaypointDx <> 0 OR CurShip.WaypointDy <> 0) THEN
          IF CurShip.EngineId > 9 THEN
            TmpStr$ = GetLangStr$(160)
            WriteErrorLog TmpStr$
            CurShip.EngineId = 9
          END IF
          IF CurShip.EngineId < 1 THEN
            TmpStr$ = GetLangStr$(160)
            WriteErrorLog TmpStr$
            CurShip.EngineId = 1
          END IF
          LoadEngineSpec CurShip.EngineId
          IF CurShip.Warp < 10 THEN
            RecPos2& = CurEngine.FuelFactor(CurShip.Warp)
          ELSE
            RecPos2& = 0&
            CurShip.Warp = 0
            TmpStr$ = GetLangStr$(161) + CurShip.ShipName + GetLangStr$(162) + GetRaceName$(CurShip.Owner, 3)
            WriteErrorLog TmpStr$
          END IF
          RecPos& = SharedInt6%(Idx%) \ 10
          IF RecPos& < 1& THEN
            RecPos& = 1&
          END IF
          TmpVal7% = CurShip.Warp ^ 2!
          IF CurShip.HullId = 44 OR CurShip.HullId = 45 OR CurShip.HullId = 46 THEN
            TmpVal7% = TmpVal7% * 2
          END IF
          RecPos8& = CurShip.WaypointDx
          RecPos9& = CurShip.WaypointDy
          SharedInt% = INT(SQR(RecPos8& ^ 2# + RecPos9& ^ 2#))
          IF TmpVal7% > 0 THEN
            TmpSng! = SharedInt% / (TmpVal7% * 10000!)
          END IF
          IF SharedInt% <= TmpVal7% THEN
            RecPos2& = INT(RecPos2& * TmpSng! * RecPos&)
          ELSE
            RecPos2& = INT(RecPos2& * (RecPos& / 10000#))
          END IF
          IF CurShip.Neutronium < RecPos2& THEN
            IF CurShip.Neutronium > 0 THEN
              IF RecPos2& > 0& THEN
                TmpVal7% = TmpVal7% * (CurShip.Neutronium / RecPos2&)
                CurShip.Neutronium = 0
              END IF
            ELSE
              TmpVal7% = 0
            END IF
            RecPos2& = 0&
          END IF
          IF TmpVal6% = 0 THEN
            CurShip.Neutronium = CurShip.Neutronium - RecPos2&
            CurBaseId% = Idx%
            SaveShipRec
            CheckMinefieldTransit TmpVal7%
          ELSE
            ArrA%(Idx%) = TmpVal7%
            BufB%(Idx%) = CurShip.InterceptTarget
            IF BufB%(Idx%) = 0 THEN
              ArrA%(Idx%) = 0
            END IF
          END IF
        END IF
        SaveShipRec
      END IF
    END IF
  NEXT Idx%
  PrintHostLog GetLangStr$(163)
  RecPos3& = 107&
  TmpVal8% = SharedInt26%(1)
  FOR Idx2& = 1 TO 500&
    IF BufB%(Idx2&) > 0 THEN
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #TmpVal8%, RecPos4&, CurShip
      ShipX%(Idx2&) = CurShip.PosX
      ShipY%(Idx2&) = CurShip.PosY
      BufB2%(Idx2&) = ShipX%(Idx2&)
      BufB3%(Idx2&) = ShipY%(Idx2&)
    END IF
  NEXT Idx2&
  TmpVal9% = 0
  TmpVal10% = 0
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF MOwn%(Idx%) > 0 THEN
      IF SharedLong17&(Idx%) > 0& THEN
        TmpVal% = TmpVal% + 1
        SharedInt45%(TmpVal%) = Idx%
      END IF
    END IF
  NEXT Idx%
  DO WHILE TmpVal9% = 0
    TmpVal9% = 1
    FOR Idx2& = 1 TO 500&
      IF ArrA%(Idx2&) > 0 THEN
        TmpDbl# = 0#
        IF ArrA%(Idx2&) > 0 AND ShipX%(Idx2&) > ShipX%(BufB%(Idx2&)) THEN
          ShipX%(Idx2&) = ShipX%(Idx2&) - 1
          TmpVal9% = 0
          TmpDbl# = 1#
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipX%(Idx2&) < ShipX%(BufB%(Idx2&)) THEN
          ShipX%(Idx2&) = ShipX%(Idx2&) + 1
          TmpVal9% = 0
          TmpDbl# = 1#
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipY%(Idx2&) > ShipY%(BufB%(Idx2&)) THEN
          ShipY%(Idx2&) = ShipY%(Idx2&) - 1
          TmpVal9% = 0
          TmpDbl# = TmpDbl# + 1
          IF TmpDbl# > 1# THEN
            TmpDbl# = 1.4140000343322754#
          END IF
        END IF
        IF ArrA%(Idx2&) > 0 AND ShipY%(Idx2&) < ShipY%(BufB%(Idx2&)) THEN
          ShipY%(Idx2&) = ShipY%(Idx2&) + 1
          TmpVal9% = 0
          TmpDbl# = TmpDbl# + 1
          IF TmpDbl# > 1# THEN
            TmpDbl# = 1.4140000343322754#
          END IF
        END IF
        CurBaseId% = Idx2&
        CurShipId% = ShipOwn%(CurBaseId%)
        RecPos3& = 107&
        TmpVal8% = SharedInt26%(1)
        RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
        GET #TmpVal8%, RecPos4&, CurShip
        ApplyMineHit ShipX%(Idx2&), ShipY%(Idx2&), 0, TmpVal11%, TmpDbl#, TmpVal%
        PUT #TmpVal8%, RecPos4&, CurShip
        IF TmpVal11% > 0 THEN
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
    TmpVal10% = TmpVal10% + 1
    IF TmpVal10% > 300 THEN
      TmpVal9% = 1
    END IF
    IF TmpVal10% MOD 10 = 0 THEN
      PRINT ".";
    END IF
  LOOP
  RecPos3& = 107&
  TmpVal8% = SharedInt26%(1)
  FOR Idx2& = 1 TO 500&
    IF BufB%(Idx2&) > 0 THEN
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #TmpVal8%, RecPos4&, CurShip
      CurShip.PosX = ShipX%(Idx2&)
      CurShip.PosY = ShipY%(Idx2&)
      IF CurShip.Warp > 0 THEN
        CurShip.WaypointDx = ShipX%(BufB%(Idx2&)) - ShipX%(Idx2&)
        CurShip.WaypointDy = ShipY%(BufB%(Idx2&)) - ShipY%(Idx2&)
      ELSE
        IF CurShip.InterceptTarget > 0 THEN
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
        END IF
      END IF
      TmpVal7% = CurShip.Warp ^ 2!
      IF CurShip.HullId = 44 OR CurShip.HullId = 45 OR CurShip.HullId = 46 THEN
        TmpVal7% = TmpVal7% * 2
      END IF
      IF CurShip.Warp < 10 THEN
        LoadEngineSpec CurShip.EngineId
        RecPos2& = CurEngine.FuelFactor(CurShip.Warp)
      ELSE
        RecPos2& = 0&
        CurShip.Warp = 0
        TmpStr$ = GetLangStr$(161) + CurShip.ShipName + GetLangStr$(162) + GetRaceName$(CurShip.Owner, 3)
        WriteErrorLog TmpStr$
      END IF
      RecPos5& = ShipX%(Idx2&) - BufB2%(Idx2&)
      RecPos6& = ShipY%(Idx2&) - BufB3%(Idx2&)
      RecPos7& = SQR(RecPos5& ^ 2# + RecPos6& ^ 2#)
      TmpSng! = 0
      IF TmpVal7% > 0 THEN
        TmpSng! = RecPos7& / (TmpVal7% * 10000#)
      END IF
      RecPos& = SharedInt6%(Idx2&) \ 10
      IF RecPos& < 1& THEN
        RecPos& = 1&
      END IF
      RecPos2& = INT(RecPos2& * TmpSng! * RecPos&)
      IF CurShip.Neutronium < RecPos2& THEN
        ShipX%(Idx2&) = BufB2%(Idx2&)
        ShipY%(Idx2&) = BufB3%(Idx2&)
        CurShip.PosX = ShipX%(Idx2&)
        CurShip.PosY = ShipY%(Idx2&)
      END IF
      CurShip.Neutronium = CurShip.Neutronium - RecPos2&
      PUT #TmpVal8%, RecPos4&, CurShip
    END IF
  NEXT Idx2&
  SharedLong21& = 0&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) > 0 THEN
      CurBaseId% = Idx3&
      LoadShipRec
      TmpVal3% = 0
      IF Cfg.AllowGravityWells = 1 AND CurShip.Warp > 1 THEN
        FOR Idx% = 1 TO 500
          IF SharedInt11%(Idx%) > 10 AND ABS(TmpVal12% - SharedInt11%(Idx%)) <= 3 AND ABS(TmpVal13% - SharedInt12%(Idx%)) <= 3 THEN
            TmpVal14% = SQR((TmpVal12% - SharedInt11%(Idx%)) ^ 2! + (TmpVal13% - SharedInt12%(Idx%)) ^ 2!)
            IF TmpVal14% <= 3 THEN
              TmpVal12% = SharedInt11%(Idx%)
              TmpVal13% = SharedInt12%(Idx%)
              TmpVal3% = 2
            END IF
          END IF
        NEXT Idx%
      END IF
      IF TmpVal3% = 2 THEN
        CurShip.PosX = TmpVal12%
        CurShip.PosY = TmpVal13%
        ShipX%(CurShip.ShipId) = TmpVal12%
        ShipY%(CurShip.ShipId) = TmpVal13%
      END IF
      SaveShipRec
    END IF
  NEXT Idx3&
END SUB

' -----------------------------------------------------------------------------
' CheckMinefieldTransit - Test moving ship path against enemy minefields and webs
' -----------------------------------------------------------------------------
SUB CheckMinefieldTransit (Arg%)
  DIM TmpSng!, TmpVal%, TmpVal2%, TmpVal3%, TmpVal4%, TmpVal5%, TmpVal6%, TmpVal7%, TmpVal8%, TmpVal9%, TmpVal10%, TmpVal11%, TmpVal12%, TmpVal13%, TmpVal14%
  DIM TmpVal15%, TmpVal16%, TmpVal17%, TmpVal18%, TmpVal19%, TmpVal20%, TmpDbl#, TmpDbl2#
  SharedLong21& = 1&
  TmpVal21% = CurShip.Damage
  TmpVal% = CurShip.PosX
  TmpVal4% = CurShip.PosY
  CurShipId% = CurShip.Owner
  TmpVal2% = CurShip.WaypointDx + TmpVal%
  TmpVal5% = CurShip.WaypointDy + TmpVal4%
  TmpVal10% = TmpVal2% - TmpVal%
  TmpVal11% = TmpVal5% - TmpVal4%
  TmpVal12% = ABS(TmpVal10%)
  TmpVal13% = ABS(TmpVal11%)
  IF TmpVal12% = 0 AND TmpVal13% = 0 THEN
    EXIT SUB
  END IF
  IF Arg% <= 0 THEN
    EXIT SUB
  END IF
  IF TmpVal12% > 0 THEN
    TmpVal14% = TmpVal12% / TmpVal10%
  ELSE
    TmpVal14% = 0
  END IF
  IF TmpVal13% > 0 THEN
    TmpVal15% = TmpVal13% / TmpVal11%
  ELSE
    TmpVal15% = 0
  END IF
  TmpVal7% = TmpVal%
  TmpVal8% = TmpVal4%
  SharedLong21& = 2&
  IF TmpVal12% > TmpVal13% THEN
    TmpDbl# = SQR(TmpVal11% ^ 2! / TmpVal10% ^ 2! + 1)
    TmpVal16% = INT(Arg% / TmpDbl# + .5#)
    TmpDbl2# = TmpVal16% / TmpVal12%
    IF TmpVal16% >= TmpVal12% THEN
      TmpVal16% = TmpVal12%
    END IF
    TmpVal18% = TmpVal13% * 2 - TmpVal12%
    TmpVal19% = TmpVal13% * 2
    TmpVal20% = (TmpVal13% - TmpVal12%) * 2
  ELSE
    TmpDbl# = SQR(TmpVal10% ^ 2! / TmpVal11% ^ 2! + 1)
    TmpVal16% = INT(Arg% / TmpDbl# + .5#)
    TmpDbl2# = TmpVal16% / TmpVal13%
    IF TmpVal16% >= TmpVal13% THEN
      TmpVal16% = TmpVal13%
    END IF
    TmpVal18% = TmpVal12% * 2 - TmpVal13%
    TmpVal19% = TmpVal12% * 2
    TmpVal20% = (TmpVal12% - TmpVal13%) * 2
  END IF
  SharedLong21& = 3&
  TmpVal3% = CurShip.PosX + INT(CurShip.WaypointDx * TmpDbl2# + .5#)
  TmpVal6% = CurShip.PosY + INT(CurShip.WaypointDy * TmpDbl2# + .5#)
  TestMineCollision TmpVal%, TmpVal4%, TmpVal3%, TmpVal6%, TmpVal9%
  TmpVal17% = 1
  TmpVal22% = 0
  DO WHILE TmpVal17% <= TmpVal16% AND TmpVal22% = 0
    TmpVal17% = TmpVal17% + 1
    IF TmpVal12% > TmpVal13% THEN
      TmpVal7% = TmpVal7% + TmpVal14%
      IF TmpVal18% < 0 THEN
        TmpVal18% = TmpVal18% + TmpVal19%
      ELSE
        TmpVal18% = TmpVal18% + TmpVal20%
        TmpVal8% = TmpVal8% + TmpVal15%
      END IF
    ELSE
      TmpVal8% = TmpVal8% + TmpVal15%
      IF TmpVal18% < 0 THEN
        TmpVal18% = TmpVal18% + TmpVal19%
      ELSE
        TmpVal18% = TmpVal18% + TmpVal20%
        TmpVal7% = TmpVal7% + TmpVal14%
      END IF
    END IF
    SharedLong21& = 4&
    IF TmpVal9% > 0 THEN
      CurBaseId% = CurShip.ShipId
      SharedLong21& = 5&
      ApplyMineHit TmpVal7%, TmpVal8%, TmpVal23%, TmpVal24%, TmpDbl#, TmpVal9%
      SharedLong21& = 6&
      IF CurShip.Damage > TmpVal21% THEN
        TmpVal21% = CurShip.Damage
        LoadHullSpec CurShip.HullId
        IF CurHull.TechLevel < Cfg.HullTechNotSlowed THEN
          TmpVal25% = INT(10 / TmpDbl# + .5#)
          IF TmpVal16% > TmpVal25% THEN
            TmpVal16% = TmpVal16% - TmpVal25%
          END IF
        END IF
        IF ShipClk%(CurBaseId%) > 0 THEN
          IF CurShip.Damage >= Cfg.DamageForCloakFail THEN
            ShipClk%(CurBaseId%) = 0
          END IF
        END IF
      END IF
      IF CurShip.Damage > 150 OR CurShip.Owner <> 2 AND CurShip.Damage > 100 THEN
        TmpVal22% = 1
      END IF
      IF TmpVal24% = 1 THEN
        TmpVal22% = 1
      END IF
    END IF
    SharedLong21& = 10&
  LOOP
  SharedLong21& = 11&
  IF CurShip.HullId = 96 THEN
    TmpSng! = SQR((TmpVal% - TmpVal7%) ^ 2! + (TmpVal4% - TmpVal8%) ^ 2!)
    CurShip.Neutronium = CurShip.Neutronium + Cfg.RamScoopFuelPerLY * TmpSng!
    LoadHullSpec CurShip.HullId
    IF CurShip.Neutronium > CurHull.MaxFuel THEN
      CurShip.Neutronium = CurHull.MaxFuel
    END IF
    IF CurShip.Neutronium < 0 THEN
      CurShip.Neutronium = 0
    END IF
  END IF
  TmpVal22% = 0
  FOR Idx% = 1 TO 500
    IF ABS(TmpVal7% - SharedInt11%(Idx%)) = 0 THEN
      IF ABS(TmpVal8% - SharedInt12%(Idx%)) = 0 THEN
        TmpVal22% = 1
        EXIT FOR
      END IF
    END IF
  NEXT Idx%
  IF TmpVal22% = 0 AND Cfg.AllowGravityWells = 1 AND CurShip.Warp > 1 THEN
    FOR Idx% = 1 TO 500
      IF SharedInt11%(Idx%) > 10 AND ABS(TmpVal7% - SharedInt11%(Idx%)) <= 3 AND ABS(TmpVal8% - SharedInt12%(Idx%)) <= 3 THEN
        TmpSng! = SQR((TmpVal7% - SharedInt11%(Idx%)) ^ 2! + (TmpVal8% - SharedInt12%(Idx%)) ^ 2!)
        IF TmpSng! <= 3! THEN
          TmpVal7% = SharedInt11%(Idx%)
          TmpVal8% = SharedInt12%(Idx%)
        END IF
      END IF
    NEXT Idx%
  END IF
  SharedLong21& = 12&
  CurShip.PosX = TmpVal7%
  CurShip.PosY = TmpVal8%
  ShipX%(CurShip.ShipId) = TmpVal7%
  ShipY%(CurShip.ShipId) = TmpVal8%
  IF Arg% > 25 THEN
    SharedInt8%(CurShip.ShipId) = SharedInt8%(CurShip.ShipId) + 1
  END IF
  IF TmpVal24% = 0 THEN
    CurShip.WaypointDx = TmpVal2% - TmpVal7%
    CurShip.WaypointDy = TmpVal5% - TmpVal8%
  END IF
  IF TmpVal23% > 0 AND TmpVal24% = 0 THEN
    TmpVal23% = INT(TmpVal23% * TmpDbl# + .5#)
    TmpStr$ = GetLangStr$(164)
    TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(165)
    TmpStr$ = TmpStr$ + GetLangStr$(167) + STR$(TmpVal23%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(168)
    SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
  END IF
  SharedLong21& = 0&
END SUB

' -----------------------------------------------------------------------------
' TestMineCollision - Test ship segment against a specific minefield radius
' -----------------------------------------------------------------------------
SUB TestMineCollision (Arg%, Arg2%, Arg3%, Arg4%, Arg5%)
  DIM TmpVal%, TmpVal2%, TmpVal3%, TmpVal4%, TmpDbl#, RecPos&, TmpVal5%, TmpVal6%, TmpVal7%, TmpVal8%
  SharedLong21& = 100&
  Arg5% = 0
  FOR Idx% = 1 TO 500
    IF MOwn%(Idx%) > 0 AND MOwn%(Idx%) <> CurShipId% THEN
      IF SharedLong17&(Idx%) > 0& AND IsAlly%(MOwn%(Idx%), CurShipId%) = 0 THEN
        TmpVal3% = Arg3% - Arg%
        TmpVal4% = Arg4% - Arg2%
        TmpVal% = SharedInt21%(Idx%) - Arg%
        TmpVal2% = SharedInt22%(Idx%) - Arg2%
        TmpDbl# = (TmpVal% * TmpVal3% + TmpVal2% * TmpVal4%) / (TmpVal3% ^ 2! + TmpVal4% ^ 2!)
        TmpVal5% = INT(TmpVal3% * TmpDbl# + .5#)
        TmpVal6% = INT(TmpVal4% * TmpDbl# + .5#)
        TmpVal7% = TmpVal% - TmpVal5%
        TmpVal8% = TmpVal2% - TmpVal6%
        RecPos& = TmpVal7% ^ 2! + TmpVal8% ^ 2!
        IF SharedLong17&(Idx%) >= RecPos& THEN
          IF TmpDbl# >= 0# AND TmpDbl# <= 1# THEN
            Arg5% = Arg5% + 1
            SharedInt45%(Arg5%) = Idx%
          ELSE
            RecPos& = (SharedInt21%(Idx%) - Arg3%) ^ 2! + (SharedInt22%(Idx%) - Arg4%) ^ 2!
            IF TmpDbl# > 1# AND SharedLong17&(Idx%) >= RecPos& THEN
              Arg5% = Arg5% + 1
              SharedInt45%(Arg5%) = Idx%
            ELSE
              RecPos& = (SharedInt21%(Idx%) - Arg%) ^ 2! + (SharedInt22%(Idx%) - Arg2%) ^ 2!
              IF TmpDbl# < 0# AND SharedLong17&(Idx%) >= RecPos& THEN
                Arg5% = Arg5% + 1
                SharedInt45%(Arg5%) = Idx%
              END IF
            END IF
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  SharedLong21& = 0&
END SUB

' -----------------------------------------------------------------------------
' RunHyperjumps - Process Firecloud/B200/Falcons HYP hyperjump ship movement
' -----------------------------------------------------------------------------
SUB RunHyperjumps
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, Spare2%, TmpVal%, RecPos5&
  SharedLong21& = 300&
  PRINT GetLangStr$(169)
  FOR Idx% = 1 TO 500
    PRINT "x";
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
          TmpStr$ = GetLangStr$(170)
          WriteErrorLog TmpStr$
          CurShip.EngineId = 9
        END IF
        IF CurShip.EngineId < 1 THEN
          TmpStr$ = GetLangStr$(170)
          WriteErrorLog TmpStr$
          CurShip.EngineId = 1
        END IF
        IF CurShip.Warp < 10 THEN
          RecPos2& = CurEngine.FuelFactor(CurShip.Warp)
        ELSE
          RecPos2& = 0&
          CurShip.Warp = 0
          TmpStr$ = GetLangStr$(161) + CurShip.ShipName + GetLangStr$(162)
          WriteErrorLog TmpStr$
        END IF
        IF CurShip.HullId = 87 OR CurShip.HullId = 51 OR CurShip.HullId = 77 THEN
          TmpVal2% = 0
          IF CurShip.FriendlyCode = "HYP" AND Cfg.AllowHyperjump = 1 THEN
            GOSUB SubLoc2
            IF TmpVal2% = 1 THEN
              RecPos2& = 0&
            END IF
          END IF
        END IF
        RecPos& = SharedInt6%(Idx%) \ 10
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
  PRINT
  SharedLong21& = 0&
  EXIT SUB
SubLoc2:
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
      RecPos3& = ABS(RecPos3& - SharedInt11%(Idx2%))
      IF RecPos3& <= 2& THEN
        RecPos4& = CurShip.PosY
        RecPos4& = ABS(RecPos4& - SharedInt12%(Idx2%))
        IF RecPos4& <= 2& THEN
          TmpVal4% = Idx2%
          EXIT FOR
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal4% > 0 THEN
      CurShip.PosX = SharedInt11%(TmpVal4%)
      CurShip.PosY = SharedInt12%(TmpVal4%)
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
  SharedLong21& = 600&
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.Mission = 8 AND CurShip.InterceptTarget > 0 AND CurShip.InterceptTarget <= 500 THEN
        CurShip.WaypointDx = ShipX%(CurShip.InterceptTarget) - CurShip.PosX
        CurShip.WaypointDy = ShipY%(CurShip.InterceptTarget) - CurShip.PosY
        SaveShipRec
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.Warp < 0 THEN
        CurShip.Warp = 0
      END IF
      IF CurShip.Warp > 14 THEN
        CurShip.Warp = 14
      END IF
      IF CurShip.Mission = 7 AND CurShip.TowTarget > 0 AND CurShip.TowTarget < 501 AND CurShip.TowTarget <> Idx% THEN
        PRINT ".";
        IF ShipOwn%(CurShip.TowTarget) > 0 AND CurShip.Neutronium > 0 THEN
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
            IF CurHull.MaxEngines < 2 AND Cfg.AllowOneEngineTow = 0 THEN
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
              TmpStr$ = GetLangStr$(171)
              TmpStr$ = TmpStr$ + GetLangStr$(172) + TmpRec.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + " " + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(173) + TmpRec2.ShipName + SharedVar2
              SendPlayerMsg TmpRec.Owner, "e0", TmpRec.ShipId, TmpStr$
            ELSE
              LoadEngineSpec TmpRec.EngineId
              IF TmpRec.Warp > 0 THEN
                RecPos2& = CurEngine.FuelFactor(TmpRec.Warp)
              ELSE
                RecPos2& = 0&
              END IF
              RecPos& = SharedInt6%(Idx%) \ 10 + SharedInt6%(TmpRec.TowTarget) \ 10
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
                TmpStr$ = GetLangStr$(175)
                TmpStr$ = TmpStr$ + GetLangStr$(176) + TmpRec.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + " " + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(177)
                TmpStr$ = TmpStr$ + GetLangStr$(178) + TmpRec2.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(179)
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
              IF Cfg.AllowBoardingParties = 1 AND TmpRec2.Neutronium < 1 AND (TmpRec.Owner = 5 OR TmpRec.Owner = 7) AND LCASE$(TmpRec.FriendlyCode) <> "nbr" AND TmpRec2.Owner <> TmpRec.Owner THEN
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
                TmpStr$ = GetLangStr$(180)
                TmpStr$ = TmpStr$ + GetLangStr$(181) + TmpRec.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec.ShipId) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(182)
                TmpStr$ = TmpStr$ + TmpRec2.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec2.ShipId) + SharedVar2
                TmpStr$ = TmpStr$ + STR$(TmpVal7%) + GetLangStr$(184)
                TmpStr$ = TmpStr$ + GetLangStr$(185)
                SendPlayerMsg TmpRec.Owner, "s0", TmpRec.ShipId, TmpStr$
                TmpStr$ = GetLangStr$(186)
                TmpStr$ = TmpStr$ + GetLangStr$(187) + TmpRec2.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec2.ShipId) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(188)
                TmpStr$ = TmpStr$ + TmpRec.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + "ID #" + STR$(TmpRec.ShipId) + SharedVar2
                TmpStr$ = TmpStr$ + STR$(TmpVal7%) + GetLangStr$(191)
                TmpStr$ = TmpStr$ + GetLangStr$(192)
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
              SharedInt43%(CurBaseId%) = SharedInt43%(CurBaseId%) OR 2
              SharedInt43%(Idx%) = SharedInt43%(Idx%) OR 2
              SaveShipRec
            END IF
          ELSE
            TmpStr2$ = GetLangStr$(194)
            WriteErrorLog TmpStr2$
            TmpRec.TowTarget = 0
            CurShip = TmpRec
            CurBaseId% = Idx%
            SaveShipRec
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  SharedLong21& = 0&
  PRINT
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
    IF MOwn%(Idx%) > 0 AND (MOwn%(Idx%) <> CurShipId% AND Arg4% = 0 OR MOwn%(Idx%) = CurShipId% AND Arg4% = 1) AND SharedLong17&(Idx%) > 0& AND (MFlg%(Idx%) AND 1) = 0 THEN
      RecPos7& = SharedInt21%(Idx%)
      RecPos8& = SharedInt22%(Idx%)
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
    RecPos4& = SQR(SharedLong17&(TmpVal%))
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
    IF MOwn%(Idx%) = CurShipId% AND (MFlg%(Idx%) AND 1) > 0 AND SharedLong17&(Idx%) > 0& THEN
      RecPos7& = SharedInt21%(Idx%)
      RecPos8& = SharedInt22%(Idx%)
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
    RecPos4& = SQR(SharedLong17&(TmpVal%))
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
  IF Cfg.AllowNewNatives THEN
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
      TmpStr$ = GetLangStr$(195)
      TmpStr$ = TmpStr$ + GetLangStr$(196) + GetPlanetName$(TmpVal%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(197) + STR$(TmpVal%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(198)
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
  PrintHostLog GetLangStr$(201) + FixedBuf
  TmpVal% = 0
  IF LEN(DIR$(GameDir$ + "NEXTTURN.HST")) = 0 THEN
    TmpVal% = 1
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, FixedBuf
  IF TmpVal% = 0 THEN
    GET #FileNum%, 19&, SharedInt39%
  ELSE
    SharedInt39% = 0
  END IF
  SharedInt39% = SharedInt39% + 1
  PUT #FileNum%, 19&, SharedInt39%
  CLOSE #FileNum%
  FileNum2% = SharedInt26%(10)
  IF LOF(FileNum2%) > 78002 THEN
    GET #FileNum2%, 78003, TmpVal2%
    TmpVal2% = TmpVal2% + 1
    IF SharedInt39% = 1 THEN
      TmpVal2% = 1
    END IF
    PUT #FileNum2%, 78003, TmpVal2%
  ELSE
    TmpVal2% = SharedInt39%
    PUT #FileNum2%, 78003, TmpVal2%
  END IF
  IF SharedInt39% < TmpVal2% AND SharedInt39% > 1 THEN
    TmpStr$ = GetLangStr$(202)
    WriteErrorLog TmpStr$
    TmpStr$ = GetLangStr$(203)
    WriteErrorLog TmpStr$
    PrintHostLog STR$(TmpVal2%) + " : " + STR$(SharedInt39%)
    SharedInt39% = TmpVal2%
    FileNum2% = FREEFILE
    OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum2%
    PUT #FileNum2%, 19&, SharedInt39%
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
  TmpVal% = SharedInt26%(3)
  GET #TmpVal%, 1&, TmpVal2%
  TmpVal2% = TmpVal2% + 1
  PUT #TmpVal%, 1&, TmpVal2%
  RecPos3& = TmpVal2%
  RecPos3& = (RecPos3& - 1&) * 8& + 3&
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal3% = LEN(TmpStr$)
  IF TmpVal2% > 1 THEN
    RecPos6& = TmpVal2%
    RecPos6& = (RecPos6& - 2&) * 8& + 3&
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
  TmpVal% = SharedInt26%(4)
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
  IF SharedInt39% > 1 THEN
    FOR Idx2% = 1 TO 11
      IF LEFT$(SharedVar3(Idx2%), 21) <> TmpStr2$ THEN
        IF LEFT$(SharedVar4(Idx2%), 6) = TmpStr$ THEN
          PrintHostLog GetLangStr$(204)
        ELSE
          FOR Idx3% = 1 TO 11
            IF Idx2% <> Idx3% AND SharedVar3(Idx2%) = SharedVar3(Idx3%) AND SharedVar4(Idx2%) = SharedVar4(Idx3%) THEN
              TmpVal% = 0
              IF SharedLong18&(Idx2%, Idx3%) = 0& OR SharedLong18&(Idx3%, Idx3%) = 0& THEN
                TmpVal% = 1
              END IF
              IF TmpVal% = 1 AND SharedLong18&(Idx2%, Idx3%) <> SharedLong18&(Idx3%, Idx3%) THEN
                PrintHostLog GetLangStr$(205)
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
    IF SharedInt38%(Idx2%) = 1 THEN
      IF SharedLong20&(Idx2%) <> SharedLong19&(Idx2%) THEN
        ArrA%(Idx2%) = 1
        PrintHostLog "Reg Verify Error: " + STR$(Idx2%)
        PrintHostLog STR$(SharedLong20&(Idx2%)) + " : " + STR$(SharedLong19&(Idx2%))
      END IF
      IF SharedVar3(Idx2%) <> SharedVar5(Idx2%) THEN
        ArrA%(Idx2%) = 1
        PrintHostLog "Reg Name SER Error: " + STR$(Idx2%)
        PrintHostLog SharedVar3(Idx2%) + " : " + SharedVar5(Idx2%)
      END IF
      IF SharedVar4(Idx2%) <> SharedVar6(Idx2%) THEN
        ArrA%(Idx2%) = 1
        PrintHostLog "Reg Ad SER Error: " + STR$(Idx2%)
        PrintHostLog SharedVar4(Idx2%) + " : " + SharedVar6(Idx2%)
      END IF
    END IF
  NEXT Idx2%
  TmpStr3$ = GetLangStr$(206)
  TmpVal2% = 0
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      EnforceRegPenalty Idx%, SharedInt39%
      TmpStr3$ = TmpStr3$ + GetRaceName$(Idx%, 1) + SharedVar2
      TmpVal2% = 1
    END IF
  NEXT Idx%
  IF (SharedInt39% = 13 OR SharedInt39% > 24) AND TmpVal2% = 1 THEN
    FOR Idx% = 1 TO 11
      IF ArrA%(Idx%) = 0 AND SharedInt15%(Idx%) = 1 THEN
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
    PUT #FileNum%,, SharedInt6%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt21%(Idx%)
    PUT #FileNum%,, SharedInt22%(Idx%)
    PUT #FileNum%,, MOwn%(Idx%)
    PUT #FileNum%,, SharedLong17&(Idx%)
    PUT #FileNum%,, MFlg%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    PUT #FileNum%,, SharedInt11%(Idx%)
    PUT #FileNum%,, SharedInt12%(Idx%)
    PUT #FileNum%,, SharedInt13%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  OPEN GameDir$ + "GREY.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 500
    TmpVal% = (Idx% - 1) * 2 + 1
    PUT #FileNum%, TmpVal%, SharedInt8%(Idx%)
  NEXT Idx%
  TmpVal2% = 16
  FOR Idx% = 1 TO 50
    TmpVal% = (Idx% - 1) * TmpVal2% + 1001
    PUT #FileNum%, TmpVal%, SharedInt30%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt31%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt32%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt33%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt35%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt36%(Idx%)
    TmpVal% = TmpVal% + 2
    PUT #FileNum%, TmpVal%, SharedInt37%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal% = (Idx% - 1) * 2 + 1801
    PUT #FileNum%, TmpVal%, SharedInt40%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal% = (Idx% - 1) * 2 + 1823
    PUT #FileNum%, TmpVal%, SharedInt41%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 500
    TmpVal% = (Idx% - 1) * 2 + 1848
    PUT #FileNum%, TmpVal%, SharedInt43%(Idx%)
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal% = (Idx% - 1) * 2 + 2848
    PUT #FileNum%, TmpVal%, SharedInt42%(Idx%)
  NEXT Idx%
  CLOSE #FileNum%
  REDIM ShipX%(2)
  REDIM ShipY%(2)
  REDIM ShipOwn%(2)
  REDIM SharedInt6%(2)
  REDIM SharedInt21%(2)
  REDIM SharedInt22%(2)
  REDIM MOwn%(2)
  REDIM SharedLong17&(2)
  REDIM MFlg%(2)
  REDIM SharedInt11%(2)
  REDIM SharedInt12%(2)
  REDIM SharedInt13%(2)
  REDIM SharedInt8%(2)
  REDIM SharedInt30%(2)
  REDIM SharedInt31%(2)
  REDIM SharedInt32%(2)
  REDIM SharedInt33%(2)
  REDIM SharedInt35%(2)
  REDIM SharedInt36%(2)
  REDIM SharedInt37%(2)
  REDIM SharedVar8(2) AS STRING * 3
  REDIM SharedVar7(2) AS STRING * 3
  REDIM SharedVar(2) AS STRING * 3
  REDIM SharedInt43%(2)
END SUB

' -----------------------------------------------------------------------------
' SaveBaseRec - Write current starbase record back to BDATA.HST
' -----------------------------------------------------------------------------
SUB SaveBaseRec
  DIM RecPos&
  RecPos2& = 156&
  RecPos3& = TurnNum%
  RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
  TmpVal% = SharedInt26%(10)
  PUT #TmpVal%, RecPos&, CurBase
END SUB

' -----------------------------------------------------------------------------
' UpdateAllianceBit - Update bilateral race alliance matrix entry
' -----------------------------------------------------------------------------
SUB UpdateAllianceBit (Arg%, Arg2%, Arg3%, Arg4%)
  IF Arg% > 0 AND Arg% < 12 THEN
    TmpVal% = 2! ^ (Arg2% - 1)
    IF Arg3% = 1 THEN
      SharedInt41%(Arg%) = SharedInt41%(Arg%) OR TmpVal%
    ELSE
      TmpVal% = NOT TmpVal%
      SharedInt41%(Arg%) = TmpVal% AND SharedInt41%(Arg%)
    END IF
    TmpVal% = 2! ^ (Arg2% - 1)
    IF Arg4% = 1 THEN
      SharedInt42%(Arg%) = SharedInt42%(Arg%) OR TmpVal%
    ELSE
      TmpVal% = NOT TmpVal%
      SharedInt42%(Arg%) = TmpVal% AND SharedInt42%(Arg%)
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' CacheShipCoords - Cache (X,Y) coordinates of all 500 ships from SHIP.HST
' -----------------------------------------------------------------------------
SUB CacheShipCoords
  DIM RecPos&, RecPos2&, Idx&
  PrintHostLog GetLangStr$(209)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF (ABS(CurShip.WaypointDx) > 170 OR ABS(CurShip.WaypointDy) > 170) AND ShipOwn%(Idx&) <= 11 AND SharedInt38%(ShipOwn%(Idx&)) <> 1 THEN
        IF ABS(CurShip.WaypointDx) > ABS(CurShip.WaypointDy) THEN
          TmpSng! = ABS(CurShip.WaypointDx) / 170!
        ELSE
          TmpSng! = ABS(CurShip.WaypointDy) / 170!
        END IF
        TmpSng2! = CurShip.WaypointDx
        TmpSng3! = CurShip.WaypointDy
        TmpSng2! = TmpSng2! / TmpSng!
        TmpSng3! = TmpSng3! / TmpSng!
        CurShip.WaypointDx = INT(TmpSng2!)
        CurShip.WaypointDy = INT(TmpSng3!)
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      ShipX%(Idx&) = CurShip.PosX
      ShipY%(Idx&) = CurShip.PosY
      ShipOwn%(Idx&) = CurShip.Owner
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' RunImperialAssault - Process Star Destroyer Imperial Assault and Rebel ground attack
' -----------------------------------------------------------------------------
SUB RunImperialAssault
  PrintHostLog GetLangStr$(210)
  FOR Idx% = 1 TO 500
    TmpVal% = 0
    TmpVal2% = 0
    IF SharedInt13%(Idx%) > 0 AND SharedInt13%(Idx%) <> 3 THEN
      FOR Idx2% = 1 TO 500
        IF ShipOwn%(Idx2%) = 3 AND ShipX%(Idx2%) = SharedInt11%(Idx%) AND ShipY%(Idx2%) = SharedInt12%(Idx%) THEN
          CurBaseId% = Idx2%
          LoadShipRec
          IF CurShip.Mission = 9 AND LCASE$(LEFT$(CurShip.FriendlyCode + "yyy", 1)) <> "x" THEN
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
          TmpStr2$ = GetLangStr$(211)
          TmpStr2$ = TmpStr2$ + GetLangStr$(213) + GetPlanetName$(Idx%) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(214) + GetRaceName$(ShipOwn%(TmpVal2%), 3) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(215)
          TmpStr2$ = TmpStr2$ + GetLangStr$(218) + TmpStr$ + SharedVar2
          TmpStr3$ = ""
          IF CurPlanet.Defense > 30 AND (RND < .2 OR LCASE$(LEFT$(TmpStr$ + "  ", 2)) = "mf") THEN
            TmpStr2$ = TmpStr2$ + GetLangStr$(219)
            TmpStr3$ = GetLangStr$(223)
            FOR Idx2% = 1 TO 500
              IF SharedInt11%(Idx%) = ShipX%(Idx2%) AND SharedInt12%(Idx%) = ShipY%(Idx2%) THEN
                IF ShipClk%(Idx2%) > 0 THEN
                  ShipClk%(Idx2%) = 0
                END IF
              END IF
            NEXT Idx2%
            CurPlanet.Defense = CurPlanet.Defense - 10
          END IF
          SendPlayerMsg CurPlanet.Owner, "p0", Idx%, TmpStr2$
          TmpStr2$ = GetLangStr$(228)
          TmpStr2$ = TmpStr2$ + GetLangStr$(229) + CurShip.ShipName + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(230)
          TmpStr2$ = TmpStr2$ + GetPlanetName$(Idx%) + " ID #" + STR$(Idx%) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(233) + TmpStr$ + SharedVar2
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
  TmpVal% = SharedInt26%(9)
  PUT #TmpVal%, RecPos2&, CurPlanet
  SharedInt13%(CurPlanetId%) = CurPlanet.Owner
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
  GOSUB SubLoc3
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
      GOSUB SubLoc4
    END IF
  NEXT Idx2%
  CLOSE #FileNum%
  KILL GameDir$ + TmpStr3$
  NAME GameDir$ + TmpStr2$ AS GameDir$ + TmpStr3$
  EXIT SUB
SubLoc4:
  TmpVal2% = 0
  IF LEN(StrBuf2$) > 3 THEN
    TmpStr4$ = UCASE$(RIGHT$(StrBuf2$, 3))
    SELECT CASE TmpStr4$
    CASE "HST", "DAT", "INI", "EXE", "COM", "BIN"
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
  PrintHostLog GetLangStr$(234)
  PrintHostLog GameDir$ + StrBuf2$
SubLoc3:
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
  TmpVal% = SharedInt26%(1)
  PUT #TmpVal%, RecPos&, CurShip
  IF CurShip.ShipId <> RecPos3& THEN
    TmpStr$ = GetLangStr$(235) + STR$(RecPos3&) + GetLangStr$(236) + STR$(CurShip.ShipId)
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
  PrintHostLog GetLangStr$(237)
  FOR Idx% = 1 TO 500
    IF SharedInt14%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      IF CurBase.BaseMission = 6 THEN
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) <> CurBase.Owner AND ShipX%(Idx2%) = SharedInt11%(Idx%) AND ShipY%(Idx2%) = SharedInt12%(Idx%) THEN
            CurPlanetId% = Idx%
            LoadPlanetRec
            CurBaseId% = Idx2%
            LoadShipRec
            TmpVal% = 0
            IF ShipOwn%(Idx2%) = 3 AND CurShip.Mission = 9 AND CurShip.Neutronium > 0 THEN
              TmpVal% = 1
            END IF
            IF (CurShip.FriendlyCode = CurPlanet.FriendlyCode OR CurShip.Neutronium < 1) AND TmpVal% = 0 THEN
              TmpStr$ = GetLangStr$(238)
              TmpStr$ = TmpStr$ + GetLangStr$(239) + GetRaceName$(CurShip.Owner, 3) + GetLangStr$(240)
              TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(241)
              TmpStr$ = TmpStr$ + GetLangStr$(242) + GetRaceName$(CurPlanet.Owner, 3) + GetLangStr$(243)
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
    TmpStr$ = GetLangStr$(244)
    SendPlayerMsg Arg%, "c0", 0, TmpStr$
  END IF
  IF Arg2% = 21 THEN
    TmpStr$ = GetLangStr$(245)
    SendPlayerMsg Arg%, "c0", 0, TmpStr$
  END IF
  IF Arg2% > 20 OR Arg2% = 13 THEN
    WriteErrorLog GetLangStr$(252) + STR$(Arg%) + GetLangStr$(253)
  END IF
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = Arg% THEN
      TmpVal% = TmpVal% + 1
    END IF
    IF SharedInt13%(Idx%) = Arg% THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  IF Arg2% > 24 OR TmpVal% > 20 THEN
    FOR Idx2% = 1 TO 30
      TmpVal2% = RND * 499 + 1
      IF ShipOwn%(TmpVal2%) = Arg% THEN
        GOSUB SubLoc5
      END IF
    NEXT Idx2%
    FOR Idx3% = 1 TO 35
      TmpVal2% = RND * 499 + 1
      IF SharedInt13%(TmpVal2%) = Arg% THEN
        GOSUB SubLoc6
      END IF
    NEXT Idx3%
  END IF
  EXIT SUB
SubLoc5:
  PrintHostLog GetLangStr$(256)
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
  TmpStr$ = GetLangStr$(257)
  TmpStr$ = GetLangStr$(258) + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(259)
  IF CurShip.BeamCount > 0 THEN
    TmpStr$ = TmpStr$ + GetLangStr$(264)
  END IF
  SendPlayerMsg Arg%, "c0", 0, TmpStr$
  RETURN
SubLoc6:
  PrintHostLog GetLangStr$(266)
  CurPlanetId% = TmpVal2%
  LoadPlanetRec
  CurPlanet.Credits = 0&
  CurPlanet.Supplies = 0&
  CurPlanet.ColClans = CurPlanet.ColClans \ 100&
  IF Arg2% > 40 THEN
    CurPlanet.ColClans = 0&
  END IF
  SavePlanetRec
  TmpStr$ = GetLangStr$(267)
  TmpStr$ = GetLangStr$(268) + GetPlanetName$(TmpVal2%) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(269)
  SendPlayerMsg Arg%, "c0", TmpVal2%, TmpStr$
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToShipTransfer - Execute ship-to-ship cargo, fuel, and colonist transfers
' -----------------------------------------------------------------------------
SUB RunShipToShipTransfer
  DIM TmpRec AS ShipRec, RecPos&
  PrintHostLog GetLangStr$(274)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.ShipId <> Idx% THEN
        PrintHostLog GetLangStr$(275)
      END IF
      TmpVal% = CurShip.TransferTarget
      IF TmpVal% > 0 AND TmpVal% < 501 AND CurShip.Neutronium + CurShip.TransferNeut > 0 THEN
        IF ShipX%(Idx%) = ShipX%(TmpVal%) AND ShipY%(Idx%) = ShipY%(TmpVal%) THEN
          TmpVal2% = CurShip.TransferNeut
          TmpVal3% = CurShip.TransferTrit
          TmpVal4% = CurShip.TransferDur
          TmpVal5% = CurShip.TransferMoly
          TmpVal6% = CurShip.TransferClans
          TmpVal7% = CurShip.TransferSupp
          IF ShipOwn%(Idx%) = ShipOwn%(TmpVal%) OR ShipClk%(TmpVal%) = 0 OR IsAlly%(ShipOwn%(Idx%), ShipOwn%(TmpVal%)) = 1 THEN
            LoadHullSpec CurShip.HullId
            IF Cfg.HostOption338 = 0 THEN
              IF TmpVal2% + CurShip.Neutronium > CurHull.MaxFuel + 5 THEN
                TmpVal2% = 0
              END IF
            END IF
            RecPos& = TmpVal3% + TmpVal4% + TmpVal5% + TmpVal6% + TmpVal7%
            RecPos& = CurShip.Tritanium + CLNG(CurShip.Duranium) + CurShip.Molybdenum + CurShip.Colonists + CurShip.Supplies + RecPos&
            IF CurHull.MaxCargo + 10 < RecPos& AND Cfg.HostOption338 = 0 THEN
              PrintHostLog "*** Alarm OTCB: Player: " + STR$(CurShip.Owner)
              TmpVal3% = 0
              TmpVal4% = 0
              TmpVal5% = 0
              TmpVal6% = 0
              TmpVal7% = 0
            END IF
            GOSUB SubLoc7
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
            CurShip.Neutronium = CurShip.Neutronium + TmpVal3%
            CurShip.Tritanium = CurShip.Tritanium + TmpVal3%
            CurShip.Duranium = CurShip.Duranium + TmpVal4%
            CurShip.Molybdenum = CurShip.Molybdenum + TmpVal5%
            CurShip.Colonists = CurShip.Colonists + TmpVal6%
            CurShip.Supplies = CurShip.Supplies + TmpVal7%
            GOSUB SubLoc7
          END IF
        ELSE
          GOSUB SubLoc7
        END IF
      ELSE
        GOSUB SubLoc7
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc7:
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
  PrintHostLog GetLangStr$(277) + FixedBuf
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, FixedBuf
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' RunWebDraining - Drain neutronium fuel from ships trapped in Crystal web mines
' -----------------------------------------------------------------------------
SUB RunWebDraining
  DIM RecPos&, RecPos2&, RecPos3&
  PrintHostLog GetLangStr$(278)
  FOR Idx% = 1 TO 500
    IF (MFlg%(Idx%) AND 1) = 1 AND MOwn%(Idx%) = 7 AND SharedLong17&(Idx%) > 0& THEN
      FOR Idx2% = 1 TO 500
        IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) < 13 THEN
          IF ShipOwn%(Idx2%) <> 7 AND IsAlly%(7, ShipOwn%(Idx2%)) = 0 THEN
            RecPos& = ShipX%(Idx2%) - SharedInt21%(Idx%)
            RecPos2& = ShipY%(Idx2%) - SharedInt22%(Idx%)
            RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
            IF SharedLong17&(Idx%) > RecPos3& THEN
              CurBaseId% = Idx2%
              LoadShipRec
              TmpVal% = 0
              IF CurShip.Owner > 0 AND CurShip.Owner < 12 AND MOwn%(Idx%) > 0 AND MOwn%(Idx%) < 12 AND CurShip.FriendlyCode = SharedVar9(MOwn%(Idx%)) THEN
                IF SharedVar9(MOwn%(Idx%)) <> "AAA" THEN
                  TmpVal% = 1
                END IF
              END IF
              IF SharedVar(Idx%) <> CurShip.FriendlyCode AND TmpVal% = 0 THEN
                CurShip.Neutronium = CurShip.Neutronium - 25
                IF CurShip.Neutronium < 0 THEN
                  TmpStr$ = GetLangStr$(279)
                  TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(280) + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(281)
                  SendPlayerMsg 7, "w" + ShipRaceSuffix$(ShipOwn%(Idx2%)), Idx2%, TmpStr$
                  CurShip.Neutronium = 0
                  ShipClk%(Idx2%) = 0
                END IF
                SaveShipRec
              END IF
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
  PrintHostLog GetLangStr$(283)
  FOR Idx% = 1 TO 500
    IF SharedInt14%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      TmpVal% = CurBase.RecycleShipId
      IF TmpVal% > 0 AND TmpVal% < 501 THEN
        IF ShipOwn%(TmpVal%) = SharedInt14%(Idx%) AND ShipX%(TmpVal%) = SharedInt11%(Idx%) AND ShipY%(TmpVal%) = SharedInt12%(Idx%) THEN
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
              SharedInt40%(ShipOwn%(TmpVal%)) = SharedInt40%(ShipOwn%(TmpVal%)) + 1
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

' -----------------------------------------------------------------------------
' RunAllianceCodes - Parse ff/ee/FF alliance friendly codes on ships and planets
' -----------------------------------------------------------------------------
SUB RunAllianceCodes
  DIM Idx&, Spare%, Spare2%
  DIM ArrA%(500)
  RecPos& = Cfg.ScanRange
  RecPos& = RecPos& * RecPos&
  FOR Idx& = 1 TO 500&
    SharedInt44%(Idx&) = 0
  NEXT Idx&
  FOR CurShipId% = 1 TO 11
    FOR Idx& = 1 TO 500&
      ArrA%(Idx&) = 1
    NEXT Idx&
    FOR Idx& = 1 TO 500&
      IF ShipOwn%(Idx&) > 0 AND ShipOwn%(Idx&) <> CurShipId% AND ShipClk%(Idx&) = 0 THEN
        FOR Idx2% = 1 TO 500
          IF ArrA%(Idx&) = 1 THEN
            DIM RecPos2&, TmpVal%
            IF ShipOwn%(Idx2%) = CurShipId% THEN
              TmpVal2% = ShipX%(Idx2%) - ShipX%(Idx&)
              TmpVal3% = ShipY%(Idx2%) - ShipY%(Idx&)
              RecPos2& = TmpVal2% ^ 2! + TmpVal3% ^ 2!
              IF RecPos2& < RecPos& THEN
                ArrA%(Idx&) = 0
                EXIT FOR
              END IF
            END IF
          END IF
        NEXT Idx2%
        IF ArrA%(Idx&) = 1 THEN
          FOR Idx2% = 1 TO 500
            IF ArrA%(Idx&) = 1 AND SharedInt13%(Idx2%) = CurShipId% THEN
              TmpVal2% = SharedInt11%(Idx2%) - ShipX%(Idx&)
              TmpVal3% = SharedInt12%(Idx2%) - ShipY%(Idx&)
              RecPos2& = TmpVal2% ^ 2! + TmpVal3% ^ 2!
              IF RecPos2& < RecPos& THEN
                ArrA%(Idx&) = 0
                EXIT FOR
              END IF
            END IF
          NEXT Idx2%
        END IF
      END IF
    NEXT Idx&
    FOR Idx& = 1 TO 500&
      IF ShipOwn%(Idx&) > 0 AND ShipOwn%(Idx&) <> CurShipId% AND ShipClk%(Idx&) = 0 AND ArrA%(Idx&) = 0 THEN
        FOR Idx2% = 1 TO 500
          IF SharedInt11%(Idx2%) = ShipX%(Idx&) AND SharedInt12%(Idx2%) = ShipY%(Idx&) THEN
            IF SharedInt13%(Idx2%) <> CurShipId% THEN
              ArrA%(Idx&) = 1
              EXIT FOR
            END IF
          END IF
        NEXT Idx2%
      END IF
    NEXT Idx&
    FOR Idx& = 1 TO 500&
      IF ArrA%(Idx&) = 1 THEN
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) = CurShipId% AND ShipX%(Idx2%) = ShipX%(Idx&) THEN
            IF ShipY%(Idx2%) = ShipY%(Idx&) THEN
              ArrA%(Idx&) = 0
              EXIT FOR
            END IF
          END IF
        NEXT Idx2%
      END IF
    NEXT Idx&
    TmpVal% = 2! ^ (CurShipId% - 1)
    FOR Idx& = 1 TO 500&
      IF ArrA%(Idx&) = 0 AND ShipClk%(Idx&) = 0 OR ShipOwn%(Idx&) = CurShipId% THEN
        SharedInt44%(Idx&) = SharedInt44%(Idx&) OR TmpVal%
      END IF
    NEXT Idx&
  NEXT CurShipId%
END SUB
