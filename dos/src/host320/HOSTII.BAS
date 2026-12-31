' =============================================================================
' HOSTII.BAS - VGA Planets Host 3.20 Turn Processing & Combat Module
'
' Processes player .TRN commands, planetary production, special missions,
' ship-to-ship/ship-to-planet combat, and .RST result file generation.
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
DECLARE SUB QueueBufferedMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE SUB BuildNewStarbases ()
DECLARE FUNCTION HostRand100% ()
DECLARE SUB ChecksumBaseRec (LongArg&)
DECLARE SUB ChecksumPlanetRec (LongArg&)
DECLARE SUB ChecksumShipRec (LongArg&)
DECLARE SUB FlushMsgBuffer (Arg%)
DECLARE SUB AppendMsgBuffer (TextArg$)
DECLARE SUB WritePlayerMsg (Arg%, TextArg$)
DECLARE SUB CountPlayerMsgs (Arg%)
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE FUNCTION ShipRaceSuffix$ (Arg%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec ()
DECLARE SUB SavePlanetRec ()
DECLARE SUB SaveShipRec ()
DECLARE FUNCTION GetStormName$ (Arg%)
DECLARE SUB SimCombatBattle (Param AS VcrRec)
DECLARE SUB CheckTrnIntRange (Arg%)
DECLARE SUB CheckTrnLongRange (LongArg&)
DECLARE SUB ProcessTurnFile (LongArg&)
DECLARE SUB MergeAllMessages ()
DECLARE SUB GenerateResultFiles ()
DECLARE SUB RunSpecialMissions ()
DECLARE SUB UpdateGenTimestamp (TextArg$)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB RunPlanetaryProd ()
DECLARE SUB RunShipToShipCombat ()
DECLARE SUB RunShipToPlanetCombat ()
DECLARE SUB FormatIonStormMsg (TextArg$, Arg%)
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB RunPlanetUnloads ()
DECLARE SUB AppendNewMsg (Arg%, TextArg$)
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED UnusedSlot5%, SharedInt2%, TargetList() AS TargetRec, SharedInt3%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt7%()
COMMON SHARED ShipClk%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), PlanX%(), PlanY%(), PlanOwn%(), BaseOwn%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), SharedInt21%(), HostCfg AS HostConfigRec, SharedInt22%()
COMMON SHARED SharedInt23%(), MineOwn%(), MineUnits&(), MineFC() AS STRING * 3, MineFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt26%(), SharedInt27%(), SharedInt28%, SharedInt29%(), SharedInt30%(), SharedInt31%()
COMMON SHARED SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%(), SharedInt39%()
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, SharedInt40%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt41%()
COMMON SHARED CurUfo AS UfoRec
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

' -----------------------------------------------------------------------------
' CheckTrnIntRange - Validate integer command parameter from .TRN file
' -----------------------------------------------------------------------------
SUB CheckTrnIntRange (Arg%)
  IF Arg% <= 10000 THEN GOTO LocLbl
  TmpStr$ = "DATA OVERFLOW ERROR! in player " + STR$(CurShipId%) + " .TRN file "
  WriteErrorLog TmpStr$
  Arg% = 0
LocLbl:
  IF Arg% < 0 THEN
    TmpStr$ = "DATA UNDERFLOW ERROR! in player " + STR$(CurShipId%) + " .TRN file"
    WriteErrorLog TmpStr$
    Arg% = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' CheckTrnLongRange - Validate long integer command parameter from .TRN file
' -----------------------------------------------------------------------------
SUB CheckTrnLongRange (LongArg&)
  IF LongArg& <= 1000000000 THEN GOTO LocLbl2
  TmpStr$ = "BIG DATA OVERFLOW ERROR! in player " + STR$(CurShipId%) + " .TRN file "
  WriteErrorLog TmpStr$
  LongArg& = 0&
LocLbl2:
  IF LongArg& < 0& THEN
    TmpStr$ = "BIG DATA UNDERFLOW ERROR! in player " + STR$(CurShipId%) + " .TRN file"
    WriteErrorLog TmpStr$
    LongArg& = 0&
  END IF
END SUB

' -----------------------------------------------------------------------------
' ProcessTurnFile - Decode and apply all commands from a player's PLAYER*.TRN
' -----------------------------------------------------------------------------
SUB ProcessTurnFile (LongArg&)
  DIM RecPos&, RecPos2&, RecPos3&, FixedBuf AS STRING * 1, RecPos4&
  RecPos3& = 0&
  IF LongArg& > 5000& THEN
    EXIT SUB
  END IF
  RecPos2& = (LongArg& - 1&) * 4& + 30&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  IF LOF(FileNum%) < RecPos2& THEN
    TmpStr$ = "FILE SIZE ERROR! in Player " + STR$(CurShipId%) + " .TRN file!"
    WriteErrorLog TmpStr$
    TmpStr$ = "They may be trying to crash the host. . ."
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  GET #FileNum%, RecPos2&, RecPos&
  IF LOF(FileNum%) < RecPos& THEN
    TmpStr$ = "POINTER RANGE ERROR! in Player " + STR$(CurShipId%) + " turn file!"
    WriteErrorLog TmpStr$
    TmpStr$ = "They may be trying to crash the host. . ."
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  IF RecPos& = 0& THEN
    TmpStr2$ = "ERROR!!! command " + STR$(LongArg&) + " has already been proformed"
    WriteErrorLog TmpStr2$
    TmpStr$ = "HOST.EXE has a bug or someone is trying to cheat ( P ERROR 1 )"
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  GET #FileNum%, RecPos&, TmpVal%
  RecPos& = RecPos& + 2&
  GET #FileNum%, RecPos&, TmpVal2%
  RecPos& = RecPos& + 2&
  SELECT CASE TmpVal%
  CASE IS <= 18
    CurBaseId% = TmpVal2%
    IF ShipOwn%(CurBaseId%) <> CurShipId% THEN
      TmpStr2$ = "ERROR Ship " + STR$(CurBaseId%) + " does not belong to player number " + STR$(CurShipId%)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum%
      EXIT SUB
    END IF
  CASE IS <= 39
    CurPlanetId% = TmpVal2%
    IF PlanOwn%(CurPlanetId%) <> CurShipId% THEN
      PrintHostLog "OPP " + STR$(TmpVal%)
      TmpStr2$ = "ERROR: Planet #" + STR$(TmpVal2%) + " does not belong to player number " + STR$(CurShipId%)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum%
      EXIT SUB
    END IF
  CASE IS <= 59
    TurnNum% = TmpVal2%
    IF BaseOwn%(TurnNum%) <> CurShipId% THEN
      PrintHostLog "OPP " + STR$(TmpVal%)
      TmpStr2$ = "ERROR: BASE #" + STR$(TmpVal2%) + " does not belong to player number" + STR$(CurShipId%)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum%
      EXIT SUB
    END IF
  CASE 60
    TmpVal3% = TmpVal2%
  END SELECT
  TmpVal4% = 0
  SELECT CASE TmpVal%
  CASE 0
    TmpStr2$ = "ERROR: Unknown Error in Player " + STR$(CurShipId%) + " .TRN file."
    WriteErrorLog TmpStr2$
  CASE 1
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.FriendlyCode
    TmpStr3$ = CurShip.FriendlyCode
    FOR Idx% = 1 TO 3
      IF ASC(MID$(TmpStr3$, Idx%, 1)) > 122 OR ASC(MID$(TmpStr3$, Idx%, 1)) < 32 THEN
        MID$(TmpStr3$, Idx%, 1) = "A"
      END IF
    NEXT Idx%
    CurShip.FriendlyCode = TmpStr3$
    SharedVar7(CurBaseId%) = CurShip.FriendlyCode
    SaveShipRec
  CASE 2
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Warp
    IF CurShip.Warp > 9 THEN
      CurShip.Warp = 9
    END IF
    IF CurShip.Warp < 0 THEN
      CurShip.Warp = 0
    END IF
    SaveShipRec
  CASE 3
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.WaypointDx
    IF ABS(CurShip.WaypointDx) > 3000 THEN
      CurShip.WaypointDx = 0
    END IF
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.WaypointDy
    IF ABS(CurShip.WaypointDy) > 3000 THEN
      CurShip.WaypointDy = 0
    END IF
    SaveShipRec
  CASE 4
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Mission
    SaveShipRec
  CASE 5
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.PrimaryEnemy
    SaveShipRec
  CASE 6
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.TowTarget
    IF CurShip.TowTarget > 500 THEN
      CurShip.TowTarget = 0
    END IF
    IF CurShip.TowTarget < 1 THEN
      CurShip.TowTarget = 0
    END IF
    SaveShipRec
  CASE 7
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.ShipName
    SaveShipRec
  CASE 8
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.UnloadNeut
    CheckTrnIntRange CurShip.UnloadNeut
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadTrit
    CheckTrnIntRange CurShip.UnloadTrit
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadDur
    CheckTrnIntRange CurShip.UnloadDur
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadMoly
    CheckTrnIntRange CurShip.UnloadMoly
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadClans
    CheckTrnIntRange CurShip.UnloadClans
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadSupp
    CheckTrnIntRange CurShip.UnloadSupp
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.UnloadTarget
    IF CurShip.UnloadTarget > 500 THEN
      CurShip.UnloadTarget = 0
    END IF
    IF CurShip.UnloadTarget < 0 THEN
      CurShip.UnloadTarget = 0
    END IF
    SaveShipRec
  CASE 9
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.TransferNeut
    CheckTrnIntRange CurShip.TransferNeut
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferTrit
    CheckTrnIntRange CurShip.TransferTrit
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferDur
    CheckTrnIntRange CurShip.TransferDur
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferMoly
    CheckTrnIntRange CurShip.TransferMoly
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferClans
    CheckTrnIntRange CurShip.TransferClans
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferSupp
    CheckTrnIntRange CurShip.TransferSupp
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurShip.TransferTarget
    IF CurShip.TransferTarget < 0 THEN
      CurShip.TransferTarget = 0
    END IF
    IF CurShip.TransferTarget > 500 THEN
      CurShip.TransferTarget = 0
    END IF
    SaveShipRec
  CASE 10
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.InterceptTarget
    IF CurShip.InterceptTarget > 500 THEN
      CurShip.InterceptTarget = 0
    END IF
    IF CurShip.InterceptTarget < 0 THEN
      CurShip.InterceptTarget = 0
    END IF
    SaveShipRec
  CASE 11
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Neutronium
    CheckTrnIntRange CurShip.Neutronium
    SaveShipRec
  CASE 12
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Tritanium
    CheckTrnIntRange CurShip.Tritanium
    SaveShipRec
  CASE 13
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Duranium
    CheckTrnIntRange CurShip.Duranium
    SaveShipRec
  CASE 14
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Molybdenum
    CheckTrnIntRange CurShip.Molybdenum
    SaveShipRec
  CASE 15
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Supplies
    CheckTrnIntRange CurShip.Supplies
    SaveShipRec
  CASE 16
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Colonists
    CheckTrnIntRange CurShip.Colonists
    SaveShipRec
  CASE 17
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Ammo
    CheckTrnIntRange CurShip.Ammo
    SaveShipRec
  CASE 18
    LoadShipRec
    GET #FileNum%, RecPos&, CurShip.Credits
    IF CurShip.Credits < 0 THEN
      CurShip.Credits = 0
    END IF
    IF CurShip.Credits > 12000 THEN
      CurShip.Credits = 0
    END IF
    SaveShipRec
  CASE 21
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.FriendlyCode
    TmpStr3$ = CurPlanet.FriendlyCode
    FOR Idx% = 1 TO 3
      IF ASC(MID$(TmpStr3$, Idx%, 1)) > 122 OR ASC(MID$(TmpStr3$, Idx%, 1)) < 32 THEN
        MID$(TmpStr3$, Idx%, 1) = "A"
      END IF
    NEXT Idx%
    CurPlanet.FriendlyCode = TmpStr3$
    SharedVar8(CurPlanetId%) = CurPlanet.FriendlyCode
    SavePlanetRec
  CASE 22
    LoadPlanetRec
    RecPos4& = CurPlanet.Mines
    GET #FileNum%, RecPos&, CurPlanet.Mines
    IF CurPlanet.Mines < RecPos4& THEN
      CurPlanet.Mines = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Mines
    SavePlanetRec
  CASE 23
    LoadPlanetRec
    RecPos4& = CurPlanet.Factories
    GET #FileNum%, RecPos&, CurPlanet.Factories
    IF CurPlanet.Factories < RecPos4& THEN
      CurPlanet.Factories = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Factories
    SavePlanetRec
  CASE 24
    LoadPlanetRec
    RecPos4& = CurPlanet.Defense
    GET #FileNum%, RecPos&, CurPlanet.Defense
    IF CurPlanet.Defense < RecPos4& THEN
      CurPlanet.Defense = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Defense
    SavePlanetRec
  CASE 25
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.SurfNeut
    CheckTrnLongRange CurPlanet.SurfNeut
    SavePlanetRec
  CASE 26
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.SurfTrit
    CheckTrnLongRange CurPlanet.SurfTrit
    SavePlanetRec
  CASE 27
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.SurfDur
    CheckTrnLongRange CurPlanet.SurfDur
    SavePlanetRec
  CASE 28
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.SurfMoly
    CheckTrnLongRange CurPlanet.SurfMoly
    SavePlanetRec
  CASE 29
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.ColClans
    CheckTrnLongRange CurPlanet.ColClans
    SavePlanetRec
  CASE 30
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.Supplies
    CheckTrnLongRange CurPlanet.Supplies
    SavePlanetRec
  CASE 31
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.Credits
    CheckTrnLongRange CurPlanet.Credits
    SavePlanetRec
  CASE 32
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.ColTax
    CheckTrnIntRange CurPlanet.ColTax
    SavePlanetRec
  CASE 33
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.NativeTax
    CheckTrnIntRange CurPlanet.NativeTax
    SavePlanetRec
  CASE 34
    BuildNewStarbases
  CASE 40
    LoadBaseRec
    RecPos4& = CurBase.Defense
    GET #FileNum%, RecPos&, CurBase.Defense
    IF CurBase.Defense < RecPos4& THEN
      CurBase.Defense = RecPos4&
    END IF
    CheckTrnIntRange CurBase.Defense
    SaveBaseRec
  CASE 41
    LoadBaseRec
    RecPos4& = CurBase.EngineTech
    GET #FileNum%, RecPos&, CurBase.EngineTech
    IF CurBase.EngineTech < RecPos4& THEN
      CurBase.EngineTech = RecPos4&
    END IF
    IF IsRegisteredHost% = 1 AND CurBase.EngineTech > 6 THEN
      CurBase.EngineTech = 5
    END IF
    IF CurBase.EngineTech > 10 THEN
      CurBase.EngineTech = 1
    END IF
    IF CurBase.EngineTech < 1 THEN
      CurBase.EngineTech = 1
    END IF
    SaveBaseRec
  CASE 42
    LoadBaseRec
    RecPos4& = CurBase.HullTech
    GET #FileNum%, RecPos&, CurBase.HullTech
    IF CurBase.HullTech < RecPos4& THEN
      CurBase.HullTech = RecPos4&
    END IF
    IF IsRegisteredHost% = 1 AND CurBase.HullTech > 6 THEN
      CurBase.HullTech = 5
    END IF
    IF CurBase.HullTech > 10 THEN
      CurBase.HullTech = 1
    END IF
    IF CurBase.HullTech < 1 THEN
      CurBase.HullTech = 1
    END IF
    SaveBaseRec
  CASE 43
    LoadBaseRec
    RecPos4& = CurBase.BeamTech
    GET #FileNum%, RecPos&, CurBase.BeamTech
    IF CurBase.BeamTech < RecPos4& THEN
      CurBase.BeamTech = RecPos4&
    END IF
    IF IsRegisteredHost% = 1 AND CurBase.BeamTech > 6 THEN
      CurBase.BeamTech = 5
    END IF
    IF CurBase.BeamTech > 10 THEN
      CurBase.BeamTech = 1
    END IF
    IF CurBase.BeamTech < 1 THEN
      CurBase.BeamTech = 1
    END IF
    SaveBaseRec
  CASE 44
    LoadBaseRec
    FOR Idx2% = 1 TO 9
      RecPos4& = CurBase.EngineStock(Idx2%)
      GET #FileNum%, RecPos&, CurBase.EngineStock(Idx2%)
      IF CurBase.EngineStock(Idx2%) < RecPos4& THEN
        CurBase.EngineStock(Idx2%) = RecPos4&
      END IF
      CheckTrnIntRange CurBase.EngineStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 45
    LoadBaseRec
    FOR Idx2% = 1 TO 20
      RecPos4& = CurBase.HullStock(Idx2%)
      GET #FileNum%, RecPos&, CurBase.HullStock(Idx2%)
      IF CurBase.HullStock(Idx2%) < RecPos4& THEN
        CurBase.HullStock(Idx2%) = RecPos4&
      END IF
      CheckTrnIntRange CurBase.HullStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 46
    LoadBaseRec
    FOR Idx2% = 1 TO 10
      RecPos4& = CurBase.BeamStock(Idx2%)
      GET #FileNum%, RecPos&, CurBase.BeamStock(Idx2%)
      IF CurBase.BeamStock(Idx2%) < RecPos4& THEN
        CurBase.BeamStock(Idx2%) = RecPos4&
      END IF
      CheckTrnIntRange CurBase.BeamStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 47
    LoadBaseRec
    FOR Idx2% = 1 TO 10
      RecPos4& = CurBase.TubeStock(Idx2%)
      GET #FileNum%, RecPos&, CurBase.TubeStock(Idx2%)
      IF CurBase.TubeStock(Idx2%) < RecPos4& THEN
        CurBase.TubeStock(Idx2%) = RecPos4&
      END IF
      CheckTrnIntRange CurBase.TubeStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 48
    LoadBaseRec
    FOR Idx2% = 1 TO 10
      GET #FileNum%, RecPos&, CurBase.TorpStock(Idx2%)
      CheckTrnIntRange CurBase.TorpStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 49
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.Fighters
    CheckTrnIntRange CurBase.Fighters
    SaveBaseRec
  CASE 50
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.RecycleShipId
    IF CurBase.RecycleShipId > 500 THEN
      CurBase.RecycleShipId = 0
    END IF
    IF CurBase.RecycleShipId < 0 THEN
      CurBase.RecycleShipId = 0
    END IF
    SaveBaseRec
  CASE 51
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.RecycleAction
    CheckTrnIntRange CurBase.RecycleAction
    SaveBaseRec
  CASE 52
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.BaseMission
    IF CurBase.BaseMission < 1 THEN
      CurBase.BaseMission = 1
    END IF
    IF CurBase.BaseMission > 10 THEN
      CurBase.BaseMission = 1
    END IF
    SaveBaseRec
  CASE 53
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.BuildHull
    IF CurBase.BuildHull > 20 THEN
      CurBase.BuildHull = 0
    END IF
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildEngine
    CheckTrnIntRange CurBase.BuildEngine
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildBeamType
    CheckTrnIntRange CurBase.BuildBeamType
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildBeamCount
    CheckTrnIntRange CurBase.BuildBeamCount
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildTorpType
    CheckTrnIntRange CurBase.BuildTorpType
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildTorpCount
    CheckTrnIntRange CurBase.BuildTorpCount
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, CurBase.BuildUnused
    CheckTrnIntRange CurBase.BuildUnused
    RecPos& = RecPos& + 2&
    SaveBaseRec
  CASE 54
    LoadBaseRec
    GET #FileNum%, RecPos&, CurBase.TorpTech
    IF IsRegisteredHost% = 1 AND CurBase.TorpTech > 6 THEN
      CurBase.TorpTech = 5
    END IF
    IF CurBase.TorpTech > 10 THEN
      CurBase.TorpTech = 1
    END IF
    IF CurBase.TorpTech < 1 THEN
      CurBase.TorpTech = 1
    END IF
    SaveBaseRec
  CASE 60
    IF TmpVal3% > 700 THEN
      TmpVal3% = 700
    END IF
    GET #FileNum%, RecPos&, TmpVal5%
    IF TmpVal5% > 12 THEN
      TmpVal5% = 1
    END IF
    IF TmpVal5% < 1 THEN
      TmpVal5% = 1
    END IF
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, TmpVal6%
    IF TmpVal6% > 12 THEN
      TmpVal6% = 1
    END IF
    IF TmpVal6% < 1 THEN
      TmpVal6% = 1
    END IF
    RecPos& = RecPos& + 2&
    TmpStr4$ = "<< Sub Space Message >>" + SharedVar2
    TmpStr4$ = TmpStr4$ + "FROM: " + GetRaceName$(TmpVal5%, 1) + SharedVar2
    TmpStr4$ = TmpStr4$ + "TO: " + GetRaceName$(TmpVal6%, 1) + SharedVar2
    TmpStr$ = ""
    TmpVal7% = 0
    IF TmpVal6% <> 12 THEN
      FOR Idx2% = 1 TO TmpVal3%
        GET #FileNum%, RecPos&, FixedBuf
        IF ASC(FixedBuf) < 13 THEN
          FixedBuf = " "
        END IF
        TmpStr$ = TmpStr$ + CHR$(ASC(FixedBuf) - 13)
        RecPos& = RecPos& + 1&
      NEXT Idx2%
      IF INSTR(TmpStr$, "*w*") > 0 THEN
        TmpVal7% = 1
        TmpStr4$ = "From: "
        FOR Idx2% = 1 TO 20
          TmpStr4$ = TmpStr4$ + CHR$(RND * 60 + 32)
        NEXT Idx2%
      END IF
      TmpStr$ = TmpStr4$ + SharedVar2 + TmpStr$
      TmpVal8% = 0
      TmpVal9% = 0
      TmpStr5$ = ""
      FOR Idx2% = 1 TO LEN(TmpStr$)
        TmpStr3$ = MID$(TmpStr$, Idx2%, 1)
        IF TmpVal9% < 20 THEN
          IF CHR$(13) <> TmpStr3$ THEN
            TmpVal8% = TmpVal8% + 1
          ELSE
            TmpVal8% = 0
            TmpVal9% = TmpVal9% + 1
          END IF
          IF TmpVal8% = 41 THEN
            TmpStr5$ = TmpStr5$ + CHR$(13)
            TmpVal8% = 0
            TmpVal9% = TmpVal9% + 1
          END IF
          TmpStr5$ = TmpStr5$ + TmpStr3$
        END IF
      NEXT Idx2%
      IF TmpVal5% = CurShipId% THEN
        IF TmpVal7% = 1 THEN
          TmpVal5% = 0
          QueueBufferedMsg TmpVal6%, "r" + ShipRaceSuffix$(TmpVal5%), 0, TmpStr5$
        ELSE
          SendPlayerMsg TmpVal6%, "r" + ShipRaceSuffix$(TmpVal5%), 0, TmpStr5$
        END IF
      END IF
    ELSE
      IF TmpVal6% = 12 THEN
        FOR Idx2% = 1 TO TmpVal3%
          GET #FileNum%, RecPos&, FixedBuf
          IF ASC(FixedBuf) < 13 THEN
            FixedBuf = " "
          END IF
          TmpStr$ = TmpStr$ + CHR$(ASC(FixedBuf) - 13)
          RecPos& = RecPos& + 1&
        NEXT Idx2%
      END IF
      IF INSTR(TmpStr$, "*w*") > 0 THEN
        TmpStr4$ = "From: "
        FOR Idx2% = 1 TO 20
          TmpStr4$ = TmpStr4$ + SharedVar2 + CHR$(RND * 60 + 32)
        NEXT Idx2%
      END IF
      TmpStr$ = TmpStr4$ + TmpStr$
      FileNum2% = FREEFILE
      OPEN GameDir$ + "hostmess.txt" FOR BINARY AS #FileNum2%
      FileLen% = LOF(FileNum2%) + 1&
      TmpStr3$ = ""
      TmpStr6$ = ""
      FOR Idx2% = 1 TO LEN(TmpStr$)
        TmpStr3$ = MID$(TmpStr$, Idx2%, 1)
        TmpStr6$ = TmpStr6$ + TmpStr3$
        IF CHR$(13) = TmpStr3$ THEN
          TmpStr6$ = TmpStr6$ + CHR$(10)
        END IF
      NEXT Idx2%
      TmpStr6$ = TmpStr6$ + SharedVar2
      PUT #FileNum2%, FileLen%, TmpStr6$
      CLOSE #FileNum2%
      PrintHostLog TmpStr6$
    END IF
  CASE 61
    StrBuf$ = STRING$(10, 32)
    GET #FileNum%, RecPos&, StrBuf$
    RecPos& = RecPos& + 10&
    TmpVal10% = 0
    FOR Idx2% = 1 TO 10
      TmpVal11% = ASC(MID$(StrBuf$, Idx2%, 1))
      IF TmpVal11% > 49 THEN
        MID$(StrBuf$, Idx2%, 1) = CHR$(TmpVal11% - 50)
      ELSE
        TmpStr2$ = "ERROR: PASSWORD ERROR! Player :" + STR$(CurShipId%)
        WriteErrorLog TmpStr2$
        TmpVal10% = 1
      END IF
    NEXT Idx2%
    IF TmpVal10% = 0 THEN
      UpdateGenTimestamp StrBuf$
    END IF
  CASE ELSE
    TmpStr2$ = "ERROR: UNKNOWN OPP! #" + STR$(TmpVal%) + " Maybe Cheating. . ."
    WriteErrorLog TmpStr2$
  END SELECT
  PUT #FileNum%, RecPos2&, RecPos3&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' MergeAllMessages - Merge MESS.TMP and MESS.EXT into MESSPNT.NEW and MESS.NEW
' -----------------------------------------------------------------------------
SUB MergeAllMessages
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%
  DIM ArrA%(11)
  IF LEN(DIR$(GameDir$ + "MESSPNT.NEW")) > 0 THEN
    KILL GameDir$ + "MESSPNT.NEW"
  END IF
  IF LEN(DIR$(GameDir$ + "MESS.NEW")) > 0 THEN
    KILL GameDir$ + "MESS.NEW"
  END IF
  TmpVal% = 0
  PrintHostLog "Saving old subspace message traffic..."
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
  IF HostCfg.DeleteOldMsgs = 0 THEN
    PrintHostLog " Up to 100 old messages will be saved."
  ELSE
    PrintHostLog " All old messages will be DELETED"
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "MESS.OLD" FOR BINARY AS #FileNum2%
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    PrintHostLog "Storing OLD messages:"
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = (TmpVal3% - 1) * 8 + 3
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        IF SharedInt21%(TmpVal4%) = 0 AND HostCfg.DeleteOldMsgs = 0 AND ArrA%(TmpVal4%) < 100 THEN
          ArrA%(TmpVal4%) = ArrA%(TmpVal4%) + 1
          RecPos2& = RecPos& + 2&
          RecPos3& = RecPos2& + 4&
          GET #FileNum%, RecPos2&, RecPos4&
          GET #FileNum%, RecPos3&, TmpVal5%
          TmpStr$ = "(o"
          FOR Idx% = 1 TO LEN(TmpStr$)
            MID$(TmpStr$, Idx%, 1) = CHR$(ASC(MID$(TmpStr$, Idx%, 1)) + 13)
          NEXT Idx%
          StrBuf$ = STRING$(TmpVal5%, 32)
          GET #FileNum2%, RecPos4&, StrBuf$
          RecPos4& = TmpVal5% + RecPos4&
          IF LEFT$(StrBuf$, 2) <> TmpStr$ THEN
            MID$(StrBuf$, 1, 2) = TmpStr$
          END IF
          PRINT ".";
          AppendNewMsg TmpVal4%, StrBuf$
        END IF
      ELSE
        TmpStr2$ = "Race Message ERROR" + STR$(TmpVal4%) + "message # " + STR$(TmpVal3%)
      END IF
      TmpVal3% = TmpVal3% + 1
    LOOP
    PRINT
  END IF
  CLOSE #FileNum%
  CLOSE #FileNum2%
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.EXT" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "MESS.EXT" FOR BINARY AS #FileNum2%
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    PrintHostLog "Storing external messages:"
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = (TmpVal3% - 1) * 8 + 3
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #FileNum%, RecPos2&, RecPos4&
        GET #FileNum%, RecPos3&, TmpVal5%
        StrBuf$ = STRING$(TmpVal5%, 32)
        GET #FileNum2%, RecPos4&, StrBuf$
        RecPos4& = TmpVal5% + RecPos4&
        PRINT ".";
        TmpStr$ = "(-h000)"
        FOR Idx% = 1 TO LEN(TmpStr$)
          MID$(TmpStr$, Idx%, 1) = CHR$(ASC(MID$(TmpStr$, Idx%, 1)) + 13)
        NEXT Idx%
        StrBuf$ = TmpStr$ + StrBuf$
        AppendNewMsg TmpVal4%, StrBuf$
      ELSE
        TmpStr2$ = "External Race Message ERROR" + STR$(TmpVal4%) + "message # " + STR$(TmpVal3%)
        WriteErrorLog TmpStr2$
      END IF
      TmpVal3% = TmpVal3% + 1
    LOOP
    PRINT
  END IF
  CLOSE #FileNum2%
  CLOSE #FileNum%
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.EXT" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  OPEN GameDir$ + "MESS.EXT" FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
  FileNum% = SharedInt27%(3)
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    PrintHostLog "Storing NEW messages:"
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = (TmpVal3% - 1) * 8 + 3
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #FileNum%, RecPos2&, RecPos4&
        GET #FileNum%, RecPos3&, TmpVal5%
        StrBuf$ = STRING$(TmpVal5%, 32)
        FileNum2% = SharedInt27%(4)
        GET #FileNum2%, RecPos4&, StrBuf$
        RecPos4& = TmpVal5% + RecPos4&
        AppendNewMsg TmpVal4%, StrBuf$
        PRINT ".";
      ELSE
        TmpStr2$ = "Race Message ERROR " + STR$(TmpVal4%) + " NEW Message" + STR$(TmpVal3%)
      END IF
      TmpVal3% = TmpVal3% + 1
    LOOP
    PRINT
  END IF
  CLOSE #SharedInt27%(3)
  CLOSE #SharedInt27%(4)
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
  SharedInt27%(3) = FREEFILE
  OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #SharedInt27%(3)
  SharedInt27%(4) = FREEFILE
  OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #SharedInt27%(4)
END SUB

' -----------------------------------------------------------------------------
' GenerateResultFiles - Pack per-player .DAT/.TMP sections into PLAYER*.RST
' -----------------------------------------------------------------------------
SUB GenerateResultFiles
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, Spare%, RecPos10&, RecPos11&
  TmpVal% = 1
  TmpVal2% = 5
  TmpVal3% = 9
  TmpVal4% = 13
  TmpVal5% = 17
  TmpVal6% = 21
  TmpVal7% = 25
  TmpVal8% = 29
  TmpVal9% = 33
  TmpVal10% = 41
  TmpVal11% = 45
  DIM ArrA%(500)
  DIM RecPos12&, FixedBuf AS STRING * 10, FixedBuf2 AS STRING * 10, RecPos13&, RecPos14&, RecPos15&, RecPos16&, RecPos17&, RecPos18&, RecPos19&
  DIM RecPos20&, TmpRec AS UfoRec, FileLen&, RecPos21&
  TmpStr$ = GameDir$ + "player" + LTRIM$(STR$(CurShipId%)) + ".tmp"
  FileNum% = FREEFILE
  OPEN TmpStr$ FOR BINARY AS #FileNum%
  RecPos& = 97&
  RecPos9& = RecPos& + 2&
  PUT #FileNum%, TmpVal%, RecPos&
  RecPos14& = 0&
  TmpVal12% = 0
  RecPos12& = 107&
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = CurShipId% THEN
      TmpVal12% = TmpVal12% + 1
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.ShipId <> Idx% THEN
        COLOR 12
        PrintHostLog "HOST SHIP ID ERROR!"
        COLOR 7
        BEEP
        BEEP
      END IF
      ShipX%(Idx%) = CurShip.PosX
      ShipY%(Idx%) = CurShip.PosY
      IF CurShip.FriendlyCode = "NcL" THEN
        CurShip.FriendlyCode = "AAA"
        SaveShipRec
      END IF
      IF CurShip.Mission = 0 AND CurShip.Crew = 10 THEN
        CurShip.Mission = 1
        SaveShipRec
      END IF
      PUT #FileNum%, RecPos9&, CurShip
      RecPos9& = RecPos9& + RecPos12&
      ChecksumShipRec RecPos14&
    END IF
  NEXT Idx%
  PUT #FileNum%, RecPos&, TmpVal12%
  RecPos2& = RecPos9&
  PUT #FileNum%, TmpVal2%, RecPos2&
  PUT #FileNum%, RecPos2&, SharedInt2%
  RecPos9& = RecPos9& + 2&
  RecPos12& = 34&
  IF SharedInt2% > 0 THEN
    FOR Idx% = 1 TO SharedInt2%
      PUT #FileNum%, RecPos9&, TargetList(Idx%)
      RecPos9& = RecPos9& + RecPos12&
    NEXT Idx%
  END IF
  RecPos3& = RecPos9&
  RecPos9& = RecPos3& + 2&
  PUT #FileNum%, TmpVal3%, RecPos3&
  TmpVal12% = 0
  RecPos12& = 85&
  FOR Idx% = 1 TO 500
    ArrA%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = CurShipId% THEN
      FOR Idx2% = 1 TO 500
        IF ShipX%(Idx%) = PlanX%(Idx2%) THEN
          IF ShipY%(Idx%) = PlanY%(Idx2%) AND PlanOwn%(Idx2%) = 0 THEN
            ArrA%(Idx2%) = 1
          END IF
        END IF
      NEXT Idx2%
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF PlanOwn%(Idx%) = CurShipId% OR ArrA%(Idx%) = 1 THEN
      TmpVal12% = TmpVal12% + 1
      CurPlanetId% = Idx%
      LoadPlanetRec
      IF CurPlanet.PlanetId <> Idx% THEN
        TmpStr2$ = "Disk Read/Write Error game data is being garbled"
        WriteErrorLog TmpStr2$
        TmpStr2$ = "by a TSR program or there is a hardware problem"
        WriteErrorLog TmpStr2$
      END IF
      IF CurPlanet.PlanetId <> Idx% THEN
        COLOR 12
        PrintHostLog "HOST PLANET ID ERROR!"
        COLOR 7
        BEEP
        BEEP
      END IF
      PUT #FileNum%, RecPos9&, CurPlanet
      RecPos9& = RecPos9& + RecPos12&
      ChecksumPlanetRec RecPos16&
    END IF
  NEXT Idx%
  PUT #FileNum%, RecPos3&, TmpVal12%
  RecPos4& = RecPos9&
  RecPos9& = RecPos4& + 2&
  PUT #FileNum%, TmpVal4%, RecPos4&
  TmpVal12% = 0
  RecPos12& = 156&
  FOR Idx% = 1 TO 500
    IF BaseOwn%(Idx%) > 0 AND PlanOwn%(Idx%) = CurShipId% THEN
      TmpVal12% = TmpVal12% + 1
      TurnNum% = Idx%
      LoadBaseRec
      PUT #FileNum%, RecPos9&, CurBase
      RecPos9& = RecPos9& + RecPos12&
      IF CurBase.BaseId <> Idx% THEN
        COLOR 12
        PrintHostLog "HOST BASE ID ERROR!"
        COLOR 7
        BEEP
        BEEP
      END IF
      ChecksumBaseRec RecPos15&
    END IF
  NEXT Idx%
  PUT #FileNum%, RecPos4&, TmpVal12%
  CountPlayerMsgs TmpVal13%
  FlushMsgBuffer TmpVal14%
  TmpVal13% = TmpVal13% + TmpVal14%
  RecPos7& = RecPos9&
  PUT #FileNum%, TmpVal5%, RecPos7&
  PUT #FileNum%, RecPos7&, TmpVal13%
  RecPos9& = 6 * TmpVal13% + RecPos9& + 3&
  TmpVal13% = TmpVal13% - TmpVal14%
  IF TmpVal13% > 0 THEN
    FOR Idx3% = 1 TO TmpVal13%
      TmpStr3$ = ""
      WritePlayerMsg Idx3%, TmpStr3$
      TmpVal15% = LEN(TmpStr3$)
      RecPos10& = (Idx3% - 1) * 6 + RecPos7& + 2&
      RecPos11& = RecPos10& + 4&
      PUT #FileNum%, RecPos10&, RecPos9&
      PUT #FileNum%, RecPos11&, TmpVal15%
      IF TmpVal15% = 0 THEN
        TmpStr2$ = "WARNING: NULL MESSAGES (this should never happen)"
        WriteErrorLog TmpStr2$
      END IF
      IF TmpVal15% > 0 THEN
        PUT #FileNum%, RecPos9&, TmpStr3$
        RecPos9& = TmpVal15% + RecPos9&
      END IF
    NEXT Idx3%
  END IF
  IF TmpVal14% > 0 THEN
    FOR Idx3% = TmpVal13% + 1 TO TmpVal13% + TmpVal14%
      TmpStr3$ = ""
      AppendMsgBuffer TmpStr3$
      TmpVal15% = LEN(TmpStr3$)
      RecPos10& = (Idx3% - 1) * 6 + RecPos7& + 2&
      RecPos11& = RecPos10& + 4&
      PUT #FileNum%, RecPos10&, RecPos9&
      PUT #FileNum%, RecPos11&, TmpVal15%
      IF TmpVal15% = 0 THEN
        TmpStr2$ = "WARNING: NULL MESSAGES (this should never happen)"
        WriteErrorLog TmpStr2$
      END IF
      IF TmpVal15% > 0 THEN
        PUT #FileNum%, RecPos9&, TmpStr3$
        RecPos9& = TmpVal15% + RecPos9&
      END IF
    NEXT Idx3%
  END IF
  RecPos5& = RecPos9&
  PUT #FileNum%, TmpVal6%, RecPos5&
  PrintHostLog "Filtering (X,Y) data"
  RecPos20& = HostCfg.ScanRange
  RecPos20& = RecPos20& * RecPos20&
  TmpVal16% = 0
  FOR Idx% = 1 TO 500
    ArrA%(Idx%) = 1
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) <> CurShipId% AND ShipClk%(Idx%) = 0 THEN
      FOR Idx4% = 1 TO 500
        IF ArrA%(Idx%) = 1 AND ShipOwn%(Idx4%) = CurShipId% THEN
          RecPos17& = ShipX%(Idx4%) - ShipX%(Idx%)
          RecPos18& = ShipY%(Idx4%) - ShipY%(Idx%)
          RecPos19& = RecPos17& ^ 2# + RecPos18& ^ 2#
          IF RecPos19& < RecPos20& THEN
            ArrA%(Idx%) = 0
            EXIT FOR
          END IF
        END IF
      NEXT Idx4%
      IF ArrA%(Idx%) = 1 THEN
        FOR Idx4% = 1 TO 500
          IF ArrA%(Idx%) = 1 AND PlanOwn%(Idx4%) = CurShipId% THEN
            RecPos17& = PlanX%(Idx4%) - ShipX%(Idx%)
            RecPos18& = PlanY%(Idx4%) - ShipY%(Idx%)
            RecPos19& = RecPos17& ^ 2# + RecPos18& ^ 2#
            IF RecPos19& < RecPos20& THEN
              ArrA%(Idx%) = 0
              EXIT FOR
            END IF
          END IF
        NEXT Idx4%
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) <> CurShipId% AND ShipClk%(Idx%) = 0 AND ArrA%(Idx%) = 0 THEN
      FOR Idx4% = 1 TO 500
        IF PlanX%(Idx4%) = ShipX%(Idx%) AND PlanY%(Idx4%) = ShipY%(Idx%) THEN
          IF PlanOwn%(Idx4%) <> CurShipId% THEN
            ArrA%(Idx%) = 1
            EXIT FOR
          END IF
        END IF
      NEXT Idx4%
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ArrA%(Idx%) = 1 THEN
      FOR Idx4% = 1 TO 500
        IF ShipOwn%(Idx4%) = CurShipId% AND ShipX%(Idx4%) = ShipX%(Idx%) THEN
          IF ShipY%(Idx4%) = ShipY%(Idx%) THEN
            ArrA%(Idx%) = 0
            EXIT FOR
          END IF
        END IF
      NEXT Idx4%
    END IF
  NEXT Idx%
  PrintHostLog "Clearing Old (X,Y) data"
  DIM StrBuf AS STRING * 1000
  StrBuf = STRING$(1000, 0)
  PUT #FileNum%, RecPos9&, StrBuf
  PUT #FileNum%, RecPos9& + 1000&, StrBuf
  PUT #FileNum%, RecPos9& + 2000&, StrBuf
  PUT #FileNum%, RecPos9& + 3000&, StrBuf
  PrintHostLog "Packing (X,Y) data"
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) < 13 THEN
      IF ArrA%(Idx%) = 0 AND ShipClk%(Idx%) = 0 OR ShipOwn%(Idx%) = CurShipId% THEN
        PUT #FileNum%, RecPos9&, ShipX%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, ShipY%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, ShipOwn%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, SharedInt7%(Idx%)
        RecPos9& = RecPos9& + 2&
      ELSE
        RecPos9& = RecPos9& + 8&
      END IF
    ELSE
      RecPos9& = RecPos9& + 8&
    END IF
  NEXT Idx%
  DIM FixedBuf3 AS STRING * 18
  RecPos6& = RecPos9&
  PUT #FileNum%, TmpVal7%, RecPos6&
  FileNum2% = FREEFILE
  OPEN GameDir$ + "NEXTTURN.HST" FOR BINARY AS #FileNum2%
  GET #FileNum2%, 1&, FixedBuf3
  GET #FileNum2%, 19&, SharedInt40%
  CLOSE #FileNum2%
  TmpVal17% = 0
  FOR Idx% = 1 TO 18
    TmpVal17% = TmpVal17% + ASC(MID$(FixedBuf3, Idx%, 1))
  NEXT Idx%
  PUT #FileNum%, RecPos9&, FixedBuf3
  RecPos9& = RecPos9& + 18&
  PrintHostLog "Packing: Scores"
  FOR Idx% = 1 TO 11
    PUT #FileNum%, RecPos9&, SharedInt17%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt18%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt19%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt20%(Idx%)
    RecPos9& = RecPos9& + 2&
  NEXT Idx%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum2%
  RecPos13& = (CurShipId% - 1) * 10 + 69
  GET #FileNum2%, RecPos13&, FixedBuf
  RecPos13& = (CurShipId% - 1) * 10 + 179
  GET #FileNum2%, RecPos13&, FixedBuf2
  CLOSE #FileNum2%
  PUT #FileNum%, RecPos9&, CurShipId%
  RecPos9& = RecPos9& + 2&
  PUT #FileNum%, RecPos9&, FixedBuf
  RecPos9& = RecPos9& + 10&
  PUT #FileNum%, RecPos9&, FixedBuf2
  RecPos9& = RecPos9& + 10&
  PUT #FileNum%, RecPos9&, RecPos14&
  RecPos9& = RecPos9& + 4&
  PUT #FileNum%, RecPos9&, RecPos16&
  RecPos9& = RecPos9& + 4&
  PUT #FileNum%, RecPos9&, RecPos15&
  RecPos9& = RecPos9& + 4&
  PUT #FileNum%, RecPos9&, SharedInt40%
  RecPos9& = RecPos9& + 2&
  PUT #FileNum%, RecPos9&, TmpVal17%
  RecPos9& = RecPos9& + 2&
  TmpVal12% = 0
  RecPos12& = 100&
  RecPos8& = RecPos9&
  PUT #FileNum%, TmpVal8%, RecPos8&
  RecPos9& = RecPos9& + 2&
  FileNum3% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum3%
  GET #FileNum3%, 1&, TmpVal18%
  FOR Idx% = 1 TO TmpVal18%
    RecPos10& = (Idx% - 1) * RecPos12& + 3&
    GET #FileNum3%, RecPos10&, CurVcr
    IF CurVcr.LeftRace = CurShipId% OR CurVcr.RightRace = CurShipId% THEN
      PUT #FileNum%, RecPos9&, CurVcr
      RecPos9& = RecPos9& + RecPos12&
      TmpVal12% = TmpVal12% + 1
    END IF
  NEXT Idx%
  CLOSE #FileNum3%
  PUT #FileNum%, RecPos8&, TmpVal12%
  IF SharedInt39%(CurShipId%) <> 0 OR LEFT$(SharedVar3(CurShipId%), 17) = "VGAP68k for Atari" THEN
    PrintHostLog "Version 3.5 RST file format"
    TmpStr4$ = "VER3.500"
    PUT #FileNum%, TmpVal9%, TmpStr4$
    PUT #FileNum%, TmpVal10%, RecPos9&
    TmpVal19% = 0
    TmpVal20% = 12
    FOR Idx% = 1 TO 500
      IF (MineFlg%(Idx%) AND CLNG(2! ^ CurShipId%)) > 0& AND (MineFlg%(Idx%) AND CLNG(2! ^ 12!)) = 0& OR MineOwn%(Idx%) = CurShipId% THEN
        PUT #FileNum%, RecPos9&, SharedInt22%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, SharedInt23%(Idx%)
        RecPos9& = RecPos9& + 2&
        RecPos11& = MineUnits&(Idx%)
        IF RecPos11& > 0& THEN
          TmpVal21% = SQR(RecPos11&)
        END IF
        IF RecPos11& <= 0& THEN
          TmpVal21% = 0
        END IF
        PUT #FileNum%, RecPos9&, TmpVal21%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, MineOwn%(Idx%)
        IF (MineFlg%(Idx%) AND 1) = 1 AND MineOwn%(Idx%) = 7 THEN
          PUT #FileNum%, RecPos9&, TmpVal20%
        END IF
        RecPos9& = RecPos9& + 2&
      ELSE
        PUT #FileNum%, RecPos9&, TmpVal19%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal19%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal19%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal19%
        RecPos9& = RecPos9& + 2&
      END IF
    NEXT Idx%
    FOR Idx% = 1 TO 50
      PUT #FileNum%, RecPos9&, SharedInt31%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt32%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt33%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt34%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt35%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt36%(Idx%)
      RecPos9& = RecPos9& + 2&
    NEXT Idx%
    FOR Idx% = 1 TO 50
      PUT #FileNum%, RecPos9&, SharedInt29%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt30%(Idx%)
      RecPos9& = RecPos9& + 2&
    NEXT Idx%
    FileNum3% = FREEFILE
    StrBuf2$ = STRING$(682, 32)
    IF LEN(DIR$(GameDir$ + "RACE.NM")) > 0 THEN
      OPEN GameDir$ + "RACE.NM" FOR BINARY AS #FileNum3%
      IF LOF(FileNum3%) > 600& THEN
        GET #FileNum3%, 1&, StrBuf2$
      END IF
      CLOSE #FileNum3%
    END IF
    PUT #FileNum%, RecPos9&, StrBuf2$
    RecPos9& = RecPos9& + 682&
    StrBuf2$ = ""
    TmpStr5$ = "UFO.HST"
    IF LEN(DIR$(GameDir$ + TmpStr5$)) > 0 THEN
      PrintHostLog "Packing UFO Data"
      OPEN GameDir$ + TmpStr5$ FOR BINARY AS #FileNum3%
      RecPos12& = 78&
      FOR Idx5% = 1 TO 100
        RecPos13& = (Idx5% - 1) * RecPos12& + 1&
        GET #FileNum3%, RecPos13&, CurUfo
        IF CurUfo.ColorCode > 0 THEN
          GOSUB SubLoc
          IF TmpVal22% = 1 THEN
            PUT #FileNum%, RecPos9&, CurUfo
          ELSE
            PUT #FileNum%, RecPos9&, TmpRec
          END IF
        ELSE
          PUT #FileNum%, RecPos9&, TmpRec
        END IF
        RecPos9& = RecPos9& + RecPos12&
      NEXT Idx5%
      CLOSE #FileNum3%
    ELSE
      RecPos12& = 78&
      FOR Idx5% = 1 TO 100
        PUT #FileNum%, RecPos9&, CurUfo
        RecPos9& = RecPos9& + RecPos12&
      NEXT Idx5%
    END IF
    StrBuf2$ = "1211"
    TmpStr6$ = GameDir$ + "ETEMP" + LTRIM$(STR$(CurShipId%)) + ".TMP"
    IF LEN(DIR$(TmpStr6$)) > 0 THEN
      FileNum3% = FREEFILE
      OPEN TmpStr6$ FOR BINARY AS #FileNum3%
      GET #FileNum3%, 1&, RecPos11&
      IF RecPos11& > 0& THEN
        StrBuf2$ = "1120"
      END IF
      PUT #FileNum%, RecPos9&, StrBuf2$
      RecPos9& = RecPos9& + 4&
      PUT #FileNum%, RecPos9&, RecPos11&
      RecPos9& = RecPos9& + 4&
      IF StrBuf2$ = "1120" THEN
        FOR Idx% = 1 TO RecPos11&
          RecPos21& = (Idx% - 1) * 34 + 5
          GET #FileNum3%, RecPos21&, TargetList(1)
          PUT #FileNum%, RecPos9&, TargetList(1)
          RecPos9& = RecPos9& + 34&
        NEXT Idx%
      END IF
      CLOSE #FileNum3%
      KILL TmpStr6$
    ELSE
      PUT #FileNum%, RecPos9&, StrBuf2$
      RecPos9& = RecPos9& + 4&
    END IF
    TmpStr7$ = "LEECH" + LTRIM$(STR$(CurShipId%)) + ".DAT"
    RecPos11& = 0&
    PUT #FileNum%, TmpVal11%, RecPos11&
    IF LEN(DIR$(GameDir$ + TmpStr7$)) > 0 THEN
      FileNum3% = FREEFILE
      OPEN GameDir$ + TmpStr7$ FOR BINARY AS #FileNum3%
      PUT #FileNum%, TmpVal11%, RecPos9&
      FileLen& = LOF(FileNum3%)
      PUT #FileNum%, RecPos9&, FileLen&
      RecPos9& = RecPos9& + 4&
      IF FileLen& > 0& THEN
        RecPos21& = 1&
        StrBuf2$ = STRING$(1000, 32)
        DO
          IF FileLen& - RecPos21& <= 1000& THEN EXIT DO
          GET #FileNum3%, RecPos21&, StrBuf2$
          PUT #FileNum%, RecPos9&, StrBuf2$
          RecPos9& = RecPos9& + 1000&
          RecPos21& = RecPos21& + 1000&
        LOOP
        IF RecPos21& < FileLen& THEN
          StrBuf2$ = STRING$(FileLen& - RecPos21& + 1&, 32)
          GET #FileNum3%, RecPos21&, StrBuf2$
          PUT #FileNum%, RecPos9&, StrBuf2$
          RecPos9& = LEN(StrBuf2$) + RecPos9&
        END IF
      END IF
      CLOSE #FileNum3%
    END IF
  END IF
  CLOSE #FileNum%
  TmpStr8$ = GameDir$ + "player" + LTRIM$(STR$(CurShipId%)) + ".rst"
  IF LEN(DIR$(TmpStr8$)) > 0 THEN
    KILL TmpStr8$
  END IF
  NAME TmpStr$ AS TmpStr8$
  EXIT SUB
SubLoc:
  TmpVal22% = 0
  IF CurUfo.PosX < 0 THEN
    CurUfo.PosX = 0
  END IF
  IF CurUfo.PosX > 4000 THEN
    CurUfo.PosX = 4000
  END IF
  IF CurUfo.PosY < 0 THEN
    CurUfo.PosY = 0
  END IF
  IF CurUfo.PosY > 4000 THEN
    CurUfo.PosY = 4000
  END IF
  RecPos20& = CurUfo.PlanetRange
  IF RecPos20& > 5000& THEN
    RecPos20& = 5000&
  END IF
  IF RecPos20& < 1& THEN
    RecPos20& = 5000&
  END IF
  RecPos20& = RecPos20& * RecPos20&
  FOR Idx% = 1 TO 500
    IF PlanOwn%(Idx%) = CurShipId% THEN
      RecPos17& = CurUfo.PosX - PlanX%(Idx%)
      RecPos18& = CurUfo.PosY - PlanY%(Idx%)
      RecPos19& = RecPos17& * RecPos17& + RecPos18& * RecPos18&
      IF RecPos19& <= RecPos20& THEN
        TmpVal22% = 1
        EXIT FOR
      END IF
    END IF
  NEXT Idx%
  IF TmpVal22% = 0 THEN
    RecPos20& = CurUfo.ShipRange
    IF RecPos20& > 5000& THEN
      RecPos20& = 5000&
    END IF
    IF RecPos20& < 1& THEN
      RecPos20& = 5000&
    END IF
    RecPos20& = RecPos20& * RecPos20&
    FOR Idx% = 1 TO 500
      IF ShipOwn%(Idx%) = CurShipId% THEN
        RecPos17& = CurUfo.PosX - ShipX%(Idx%)
        RecPos18& = CurUfo.PosY - ShipY%(Idx%)
        RecPos19& = RecPos17& * RecPos17& + RecPos18& * RecPos18&
        IF RecPos19& <= RecPos20& THEN
          TmpVal22% = 1
          EXIT FOR
        END IF
      END IF
    NEXT Idx%
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunSpecialMissions - Process Rob, Hiss, Dark Sense, Pillage, Firecloud, and Chunnel
' -----------------------------------------------------------------------------
SUB RunSpecialMissions
  DIM TmpRec AS ShipRec, RecPos&, RecPos2&, RecPos3&, Idx&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, RecPos10&, RecPos11&
  DIM ArrA%(500)
  PrintHostLog "Checking for ships on a special mission..."
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 12 THEN
      ShipOwn%(Idx&) = 0
    END IF
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos4& = 107&
      RecPos5& = (Idx& - 1&) * RecPos4& + 3&
      GET #TmpVal%, RecPos5&, CurShip
      IF CurShip.Mission = 9 AND CurShip.Neutronium > 0 THEN
        SELECT CASE ShipOwn%(Idx&)
        CASE 2
          IF HostCfg.AllowHiss = 1 THEN
            GOSUB SubLoc2
          END IF
        CASE 5
          GOSUB SubLoc3
        CASE 6
          GOSUB SubLoc4
        CASE 8
          GOSUB SubLoc5
        CASE 9, 11
          GOSUB SubLoc6
        CASE 10
          IF HostCfg.AllowRebelGround = 1 THEN
            GOSUB SubLoc7
          END IF
        END SELECT
      END IF
      IF CurShip.Owner = 10 THEN
        GOSUB SubLoc6
      END IF
      IF (CurShip.Owner = 9 OR CurShip.Owner = 11) AND LCASE$(CurShip.FriendlyCode) = "lfm" AND CurShip.Neutronium > 0 AND CurShip.Mission <> 9 THEN
        GOSUB SubLoc6
      END IF
      IF CurShip.HullId = 42 THEN
        GOSUB SubLoc8
      END IF
      PUT #TmpVal%, RecPos5&, CurShip
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc2:
  IF CurShip.BeamCount > 0 THEN
    TmpVal2% = 0
    FOR Idx2% = 1 TO 500
      IF PlanX%(Idx2%) = ShipX%(Idx&) THEN
        IF PlanY%(Idx2%) = ShipY%(Idx&) THEN
          TmpVal2% = Idx2%
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal2% = 0 THEN
      RETURN
    END IF
    CurPlanetId% = TmpVal2%
    LoadPlanetRec
    CurPlanet.NativeHappy = CurPlanet.NativeHappy + HostCfg.HissEffectRate
    CurPlanet.ColHappy = CurPlanet.ColHappy + HostCfg.HissEffectRate
    IF CurPlanet.NativeHappy > 100 THEN
      CurPlanet.NativeHappy = 100
    END IF
    IF CurPlanet.ColHappy > 100 THEN
      CurPlanet.ColHappy = 100
    END IF
    SavePlanetRec
    TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
    TmpStr$ = TmpStr$ + "We are sending messages" + SharedVar2
    TmpStr$ = TmpStr$ + "to the planets surface" + SharedVar2
    TmpStr$ = TmpStr$ + "to scare them into being" + SharedVar2
    TmpStr$ = TmpStr$ + "good. Crew members are beaming" + SharedVar2
    TmpStr$ = TmpStr$ + "down and hissssing at any" + SharedVar2
    TmpStr$ = TmpStr$ + "would-be trouble makers." + SharedVar2
    TmpStr$ = TmpStr$ + "HissSIsissisisssSSsssss!" + SharedVar2
    SendPlayerMsg 2, "90", TmpVal2%, TmpStr$
    IF CurPlanet.NativeTax > 75 AND CurPlanet.NativeClans > 0& THEN
      TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
      TmpStr$ = TmpStr$ + "Natives are hiding, running" + SharedVar2
      TmpStr$ = TmpStr$ + "away and dieing from being" + SharedVar2
      TmpStr$ = TmpStr$ + "overworked." + SharedVar2
      TmpStr$ = TmpStr$ + "The native tax rate may be" + SharedVar2
      TmpStr$ = TmpStr$ + "excessive." + SharedVar2
      RecPos11& = CurPlanet.NativeClans * ((170 - CurPlanet.NativeTax) / 100!)
      TmpStr$ = TmpStr$ + STR$(CurPlanet.NativeClans - RecPos11&) + "00  natives died." + SharedVar2
      TmpStr$ = TmpStr$ + "Max safe tax rate: 75%" + SharedVar2
      SendPlayerMsg 2, "90", TmpVal2%, TmpStr$
      CurPlanet.NativeClans = RecPos11&
    END IF
    IF CurPlanet.ColTax > 75 THEN
      TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
      TmpStr$ = TmpStr$ + "Colonists are dieing being" + SharedVar2
      TmpStr$ = TmpStr$ + "from being overworked." + SharedVar2
      TmpStr$ = TmpStr$ + "The colonist tax rate may be" + SharedVar2
      TmpStr$ = TmpStr$ + "excessive." + SharedVar2
      RecPos11& = CurPlanet.ColClans * ((170 - CurPlanet.ColTax) / 100!)
      TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans - RecPos11&) + "00 colonists have died." + SharedVar2
      TmpStr$ = TmpStr$ + "Max safe tax rate: 75%" + SharedVar2
      SendPlayerMsg 2, "90", TmpVal2%, TmpStr$
      CurPlanet.ColClans = RecPos11&
    END IF
  END IF
  RETURN
SubLoc3:
  TmpVal2% = 0
  LoadHullSpec CurShip.HullId
  IF CurShip.BeamCount > 0 THEN
    FOR Idx2% = 1 TO 500
      IF ShipX%(Idx2%) = ShipX%(Idx&) AND ShipY%(Idx2%) = ShipY%(Idx&) AND ShipOwn%(Idx2%) <> 5 AND ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) < 13 AND (HostCfg.RobCloakedShips <> 0 OR ShipClk%(Idx2%) <> 1) AND RND * 100 > HostCfg.RobFailOdds THEN
        CurBaseId% = Idx2%
        SWAP CurShip, TmpRec
        LoadShipRec
        SWAP CurShip, TmpRec
        TmpVal3% = 0
        TmpVal4% = 0
        DO WHILE TmpRec.Neutronium > 0 AND CurShip.Neutronium < CurHull.MaxFuel
          CurShip.Neutronium = CurShip.Neutronium + 1
          TmpRec.Neutronium = TmpRec.Neutronium - 1
          TmpVal4% = TmpVal4% + 1
        LOOP
        DO WHILE TmpRec.Molybdenum > 0 AND HostRand100% > 0
          CurShip.Molybdenum = CurShip.Molybdenum + 1
          TmpRec.Molybdenum = TmpRec.Molybdenum - 1
          TmpVal3% = TmpVal3% + 1
        LOOP
        DO WHILE TmpRec.Tritanium > 0 AND HostRand100% > 0
          CurShip.Tritanium = CurShip.Tritanium + 1
          TmpRec.Tritanium = TmpRec.Tritanium - 1
          TmpVal3% = TmpVal3% + 1
        LOOP
        DO WHILE TmpRec.Duranium > 0 AND HostRand100% > 0
          CurShip.Duranium = CurShip.Duranium + 1
          TmpRec.Duranium = TmpRec.Duranium - 1
          TmpVal3% = TmpVal3% + 1
        LOOP
        DO WHILE TmpRec.Supplies > 0 AND HostRand100% > 0
          CurShip.Supplies = CurShip.Supplies + 1
          TmpRec.Supplies = TmpRec.Supplies - 1
          TmpVal3% = TmpVal3% + 1
        LOOP
        DO WHILE TmpRec.Colonists > 0 AND HostRand100% > 0
          CurShip.Colonists = CurShip.Colonists + 1
          TmpRec.Colonists = TmpRec.Colonists - 1
          TmpVal3% = TmpVal3% + 1
        LOOP
        DO WHILE TmpRec.Credits > 0 AND CurShip.Credits < 10000
          CurShip.Credits = CurShip.Credits + 1
          TmpRec.Credits = TmpRec.Credits - 1
        LOOP
        SWAP CurShip, TmpRec
        SaveShipRec
        SWAP CurShip, TmpRec
        TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + "We have robbed the" + SharedVar2
        TmpStr$ = TmpStr$ + GetRaceName$(TmpRec.Owner, 3) + " ship" + SharedVar2
        TmpStr$ = TmpStr$ + TmpRec.ShipName + SharedVar2
        IF TmpVal3% > 0 THEN
          TmpStr$ = TmpStr$ + "We have taken" + STR$(TmpVal3%) + " KT of their" + SharedVar2
          TmpStr$ = TmpStr$ + "cargo and " + STR$(TmpVal4%) + " KT of " + SharedVar2
          TmpStr$ = TmpStr$ + "their fuel " + SharedVar2
        END IF
        SendPlayerMsg 5, "90", Idx2%, TmpStr$
        TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From: " + TmpRec.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + "We have been robbed by the" + SharedVar2
        TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + " ship" + SharedVar2
        TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
        IF TmpVal3% > 0 THEN
          TmpStr$ = TmpStr$ + "They have taken" + STR$(TmpVal3% + TmpVal4%) + SharedVar2
          TmpStr$ = TmpStr$ + " of our fuel and cargo! " + SharedVar2
        END IF
        SendPlayerMsg TmpRec.Owner, "s0", Idx2%, TmpStr$
      END IF
    NEXT Idx2%
  END IF
  RETURN
SubLoc4:
  CurShip.Damage = CurShip.Damage - 10
  IF CurShip.Damage < 0 THEN
    CurShip.Damage = 0
  END IF
  CurShip.Warp = 0
  RETURN
SubLoc5:
  RANDOMIZE TIMER
  TmpVal2% = 0
  Idx2% = 0
  RecPos10& = HostCfg.DarkSenseRange
  RecPos10& = RecPos10& * RecPos10&
  FOR Idx3% = 1 TO 500
    IF PlanOwn%(Idx3%) > 0 AND PlanOwn%(Idx3%) <> 8 AND PlanOwn%(Idx3%) <> 10 THEN
      RecPos2& = ShipX%(Idx&) - PlanX%(Idx3%)
      RecPos3& = ShipY%(Idx&) - PlanY%(Idx3%)
      RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
      IF RecPos& < RecPos10& AND ArrA%(Idx3%) = 0 THEN
        TmpStr$ = "<<< Captain's Log >>>" + SharedVar2
        TmpStr$ = TmpStr$ + "(using the dark sense)" + SharedVar2
        TmpStr$ = TmpStr$ + "I have a feeling that" + SharedVar2
        TmpStr$ = TmpStr$ + "there are " + GetRaceName$(PlanOwn%(Idx3%), 3) + SharedVar2
        TmpStr$ = TmpStr$ + "colonists living on" + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(Idx3%) + SharedVar2
        TmpStr$ = TmpStr$ + "Planet ID# " + STR$(Idx3%) + SharedVar2
        CurPlanetId% = Idx3%
        LoadPlanetRec
        RecPos6& = CurPlanet.SurfNeut + CurPlanet.CoreNeut
        RecPos9& = CurPlanet.SurfMoly + CurPlanet.CoreMoly
        RecPos7& = CurPlanet.SurfTrit + CurPlanet.CoreTrit
        RecPos8& = CurPlanet.SurfDur + CurPlanet.CoreDur
        TmpStr$ = TmpStr$ + " Minerals on/in planet " + SharedVar2
        TmpStr$ = TmpStr$ + "N:" + STR$(RecPos6&) + " M:" + STR$(RecPos9&) + " T:" + STR$(RecPos7&) + " D:" + STR$(RecPos8&) + SharedVar2
        TmpStr$ = TmpStr$ + "  Megacredits : " + STR$(CurPlanet.Credits) + SharedVar2
        IF BaseOwn%(Idx3%) > 0 THEN
          TmpStr$ = TmpStr$ + "They have a starbase." + SharedVar2
        END IF
        SendPlayerMsg 8, "90", Idx3%, TmpStr$
        ArrA%(Idx3%) = 1
      END IF
    END IF
  NEXT Idx3%
  RETURN
SubLoc6:
  IF CurShip.Bays > 0 THEN
    IF CurShip.Owner <> 10 OR HostCfg.RebelsBuildFighters <> 1 THEN
      IF CurShip.Owner <> 10 THEN GOTO LocLbl3
      GOTO LocLbl4
LocLbl3:
      IF CurShip.Owner <> 11 OR HostCfg.ColoniesBuildFighters <> 1 THEN
        IF CurShip.Owner <> 11 THEN GOTO LocLbl5
        GOTO LocLbl4
LocLbl5:
        IF CurShip.Owner = 9 AND HostCfg.RobotsBuildFighters = 1 OR CurShip.Owner <> 9 THEN GOTO LocLbl6
        GOTO LocLbl4
      END IF
    END IF
LocLbl6:
    IF CurShip.FriendlyCode = "lfm" THEN
      TmpVal2% = 0
      FOR Idx2% = 1 TO 500
        IF PlanX%(Idx2%) = ShipX%(Idx&) THEN
          IF PlanY%(Idx2%) = ShipY%(Idx&) THEN
            TmpVal2% = Idx2%
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal2% > 0 AND PlanOwn%(TmpVal2%) = CurShip.Owner THEN
        CurPlanetId% = TmpVal2%
        LoadPlanetRec
        LoadHullSpec CurShip.HullId
        DO WHILE HostRand100% >= 10 AND CurPlanet.SurfTrit >= 3& AND CurPlanet.SurfMoly >= 2& AND CurPlanet.Supplies >= 5&
          CurShip.Tritanium = CurShip.Tritanium + 3
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - 3&
          CurShip.Molybdenum = CurShip.Molybdenum + 2
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - 2&
          CurShip.Supplies = CurShip.Supplies + 5
          CurPlanet.Supplies = CurPlanet.Supplies - 5&
        LOOP
        SavePlanetRec
      END IF
    END IF
    TmpVal3% = 0
    DO WHILE CurShip.Tritanium >= 3 AND CurShip.Molybdenum >= 2 AND CurShip.Supplies >= 5
      CurShip.Tritanium = CurShip.Tritanium - 3
      CurShip.Molybdenum = CurShip.Molybdenum - 2
      CurShip.Supplies = CurShip.Supplies - 5
      CurShip.Ammo = CurShip.Ammo + 1
      TmpVal3% = TmpVal3% + 1
    LOOP
    TmpStr$ = "<<< Ship Report >>>" + SharedVar2
    TmpStr$ = TmpStr$ + "FROM: " + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + "We have built" + STR$(TmpVal3%) + SharedVar2
    TmpStr$ = TmpStr$ + "new fighters using ship's" + SharedVar2
    TmpStr$ = TmpStr$ + "cargo." + SharedVar2
    IF TmpVal3% > 0 THEN
      SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
    END IF
  END IF
  RETURN
LocLbl4:
  TmpStr$ = "<<< Ship Report >>>" + SharedVar2
  TmpStr$ = TmpStr$ + "FROM: " + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + "We can not build fighters in" + SharedVar2
  TmpStr$ = TmpStr$ + "space using the ship's" + SharedVar2
  TmpStr$ = TmpStr$ + "cargo. Host has turned" + SharedVar2
  TmpStr$ = TmpStr$ + "this feature off." + SharedVar2
  IF CurShip.Owner <> 10 THEN
    SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
  END IF
  RETURN
SubLoc7:
  RETURN
SubLoc8:
  IF HostCfg.AllowGamblingShips = 1 THEN
    CurShip.Credits = CurShip.Credits + CurShip.Colonists
    IF CurShip.Credits > 10000 THEN
      CurShip.Credits = 10000
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' UpdateGenTimestamp - Write current turn timestamp into GEN.HST
' -----------------------------------------------------------------------------
SUB UpdateGenTimestamp (TextArg$)
  DIM StrBuf AS STRING * 10, StrBuf2 AS STRING * 10
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  StrBuf = STRING$(10, 0)
  FOR Idx% = 1 TO 10
    TmpVal% = INT(RND * 41 + 32)
    MID$(StrBuf, Idx%, 1) = CHR$(TmpVal%)
  NEXT Idx%
  TmpVal2% = (CurShipId% - 1) * 10 + 179
  PUT #FileNum%, TmpVal2%, StrBuf
  StrBuf2 = STRING$(10, 0)
  FOR Idx% = 1 TO LEN(TextArg$)
    TmpVal% = ASC(MID$(TextArg$, Idx%, 1)) + ASC(MID$(StrBuf, 11 - Idx%, 10)) - 32
    MID$(StrBuf2, Idx%, 1) = CHR$(TmpVal%)
  NEXT Idx%
  TmpVal3% = (CurShipId% - 1) * 10 + 69
  PUT #FileNum%, TmpVal3%, StrBuf2
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' PrintHostLog - Print and log a timestamped host progress message
' -----------------------------------------------------------------------------
SUB PrintHostLog (TextArg$)
  FOR Idx& = 1 TO LEN(TextArg$)
    TmpStr$ = MID$(TextArg$, Idx&, 1)
    IF ASC(TmpStr$) > 31 THEN
      TmpStr2$ = TmpStr2$ + TmpStr$
    ELSE
      IF CHR$(13) = TmpStr$ THEN
        PRINT TmpStr2$
      END IF
      TmpStr2$ = ""
    END IF
  NEXT Idx&
  PRINT TmpStr2$
  TextArg$ = TextArg$ + SharedVar2 + CHR$(10)
  RecPos& = SharedInt27%(14)
  FileLen& = LOF(RecPos&)
  PUT #RecPos&, FileLen& + 1&, TextArg$
END SUB

' -----------------------------------------------------------------------------
' RunPlanetaryProd - Execute planetary mining, factories, taxation, growth, and natives
' -----------------------------------------------------------------------------
SUB RunPlanetaryProd
  DIM Spare%, Spare2%, RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, Idx&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, RecPos10&, RecPos11&
  PrintHostLog "Planetary Production"
  TmpVal% = SharedInt27%(9)
  FOR Idx& = 1 TO 500&
    IF PlanOwn%(Idx&) > 0 THEN
      RecPos5& = 85&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurPlanet
      IF PlanOwn%(Idx&) <> CurPlanet.Owner THEN
        PrintHostLog "Planet Ownership Error! ID#" + STR$(Idx&)
        WriteErrorLog "Planet Ownership Error! ID#" + STR$(Idx&)
        CurPlanet.Owner = PlanOwn%(Idx&)
      END IF
      IF BaseOwn%(Idx&) > 0 AND BaseOwn%(Idx&) <> PlanOwn%(Idx&) THEN
        PrintHostLog "Base Ownership Error! ID#" + STR$(Idx&)
        WriteErrorLog "Base Ownership Error! ID#" + STR$(Idx&)
        BaseOwn%(Idx&) = PlanOwn%(Idx&)
        TurnNum% = Idx&
        LoadBaseRec
        CurBase.Owner = PlanOwn%(Idx&)
        SaveBaseRec
      END IF
      IF CurPlanet.NativeTax > 100 THEN
        CurPlanet.NativeTax = 99
      END IF
      IF CurPlanet.ColTax > 100 THEN
        CurPlanet.ColTax = 99
      END IF
      IF CurPlanet.NativeTax < 0 THEN
        CurPlanet.NativeTax = 0
      END IF
      IF CurPlanet.ColTax < 0 THEN
        CurPlanet.ColTax = 0
      END IF
      IF CurPlanet.ColClans < 101& THEN
        TmpVal2% = CurPlanet.ColClans
      ELSE
        TmpVal2% = SQR(CurPlanet.ColClans - 100&) + 100#
      END IF
      IF CurPlanet.Factories > TmpVal2% THEN
        CurPlanet.Factories = CurPlanet.Factories - HostCfg.StructDecayRate
        IF CurPlanet.Factories < TmpVal2% THEN
          CurPlanet.Factories = TmpVal2%
        END IF
      END IF
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.ColHappy = 100
        CurPlanet.Owner = 0
        CurPlanet.ColClans = 0&
        PlanOwn%(Idx&) = 0
      END IF
      IF CurPlanet.NativeClans < 1& THEN
        CurPlanet.NativeHappy = 100
        CurPlanet.NativeRace = 0
        CurPlanet.NativeClans = 0&
      END IF
      IF CurPlanet.ColClans < 201& THEN
        TmpVal3% = CurPlanet.ColClans
      ELSE
        TmpVal3% = SQR(CurPlanet.ColClans - 200&) + 200#
      END IF
      IF CurPlanet.Mines > TmpVal3% THEN
        CurPlanet.Mines = CurPlanet.Mines - HostCfg.StructDecayRate
        IF CurPlanet.Mines < TmpVal3% THEN
          CurPlanet.Mines = TmpVal3%
        END IF
      END IF
      IF CurPlanet.ColClans <= 50& THEN
        TmpVal4% = CurPlanet.ColClans
      ELSE
        TmpVal4% = SQR(CurPlanet.ColClans - 50&) + 50#
      END IF
      IF CurPlanet.Defense > TmpVal4% THEN
        CurPlanet.Defense = CurPlanet.Defense - HostCfg.StructDecayRate
        IF CurPlanet.Defense < TmpVal4% THEN
          CurPlanet.Defense = TmpVal4%
        END IF
      END IF
      GOSUB SubLoc9
      GOSUB SubLoc10
      IF CurPlanet.ColHappy < 30 THEN
        IF CurPlanet.ColTax > 0 THEN
          TmpStr$ = "NEWS FLASH:" + SharedVar2
          TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
          TmpVal5% = Idx&
          TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(Idx&) + SharedVar2
          TmpStr$ = TmpStr$ + "Refuse to pay taxes!" + SharedVar2
          SendPlayerMsg PlanOwn%(Idx&), "pc", TmpVal5%, TmpStr$
        END IF
        CurPlanet.ColTax = 0
      END IF
      TmpVal6% = CLNG(1000# - SQR(CurPlanet.ColClans) - 80 * CurPlanet.ColTax - ABS(50 - CurPlanet.Temp) * 3 - (CurPlanet.Factories + CurPlanet.Mines) \ 3) \ 100&
      IF CurPlanet.Owner = 7 THEN
        TmpVal6% = CLNG(1000# - SQR(CurPlanet.ColClans) - 80 * CurPlanet.ColTax - ABS(CurPlanet.Temp) * 3 - (CurPlanet.Factories + CurPlanet.Mines) \ 3) \ 100&
      END IF
      CurPlanet.ColHappy = CurPlanet.ColHappy + TmpVal6%
      IF CurPlanet.ColHappy > 100 THEN
        CurPlanet.ColHappy = 100
      END IF
      IF CurPlanet.ColHappy < -300 THEN
        CurPlanet.ColHappy = -300
      END IF
      IF CurPlanet.NativeHappy < 30 THEN
        IF CurPlanet.NativeTax > 0 THEN
          TmpStr$ = "NEWS FLASH:" + SharedVar2
          TmpStr$ = TmpStr$ + "The natives on" + SharedVar2
          TmpVal5% = Idx&
          TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + "Refuse to pay taxes!" + SharedVar2
          SendPlayerMsg PlanOwn%(Idx&), "p" + LTRIM$(STR$(CurPlanet.NativeRace)), TmpVal5%, TmpStr$
        END IF
        CurPlanet.NativeTax = 0
      END IF
      TmpVal7% = CLNG(1000# - SQR(CurPlanet.NativeClans) - 85 * CurPlanet.NativeTax - (CurPlanet.Factories + CurPlanet.Mines) \ 2 - (10 - CurPlanet.NativeGov) * 50) \ 100&
      CurPlanet.NativeHappy = CurPlanet.NativeHappy + TmpVal7%
      IF CurPlanet.NativeRace = 4 THEN
        CurPlanet.NativeHappy = CurPlanet.NativeHappy + 10
      END IF
      IF CurPlanet.NativeHappy > 100 THEN
        CurPlanet.NativeHappy = 100
      END IF
      IF CurPlanet.NativeHappy < -300 THEN
        CurPlanet.NativeHappy = -300
      END IF
      CurPlanet.Supplies = CurPlanet.Factories + CurPlanet.Supplies
      IF CurPlanet.NativeRace = 2 AND CurPlanet.ColClans > 0& THEN
        TmpVal8% = CurPlanet.NativeClans / 100#
        IF TmpVal8% > CurPlanet.ColClans THEN
          TmpVal8% = CurPlanet.ColClans
        END IF
        CurPlanet.Supplies = TmpVal8% + CurPlanet.Supplies
      END IF
      IF CurPlanet.Owner = 6 AND CurPlanet.NativeTax > 20 THEN
        CurPlanet.NativeTax = 20
      END IF
      GOSUB SubLoc11
      IF CurPlanet.Owner = 6 AND CurPlanet.NativeRace <> 5 AND CurPlanet.NativeRace > 0 AND CurPlanet.NativeClans > 0& THEN
        RecPos8& = CurPlanet.ColClans
        RecPos9& = HostCfg.BorgAssimRate
        RecPos9& = RecPos8& * RecPos9& / 100#
        IF CurPlanet.NativeClans < RecPos9& THEN
          CurPlanet.ColClans = CurPlanet.ColClans + CurPlanet.NativeClans
          CurPlanet.NativeClans = 0&
          CurPlanet.NativeRace = 0
        ELSE
          CurPlanet.NativeClans = CurPlanet.NativeClans - RecPos9&
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos9&
        END IF
      END IF
      RecPos3& = SIN(CurPlanet.Temp * (3.14 / 100)) * CurPlanet.NativeClans * (5! / (CurPlanet.NativeTax + 5)) / 25#
      IF CurPlanet.NativeRace = 9 THEN
        RecPos3& = (100 - CurPlanet.Temp) / 100! * CurPlanet.NativeClans * (5! / (CurPlanet.NativeTax + 5)) / 25#
      END IF
      IF CurPlanet.NativeHappy < 70 THEN
        RecPos3& = 0&
      END IF
      RecPos& = SIN(CurPlanet.Temp * (3.14 / 100)) * 150000#
      IF CurPlanet.NativeRace = 9 THEN
        RecPos8& = CurPlanet.Temp
        RecPos& = (100& - RecPos8&) * 1000&
      END IF
      IF CurPlanet.NativeClans > 10000& THEN
        RecPos3& = RecPos3& * .5#
      END IF
      IF CurPlanet.NativeClans < RecPos& THEN
        CurPlanet.NativeClans = CurPlanet.NativeClans + RecPos3&
      END IF
      RecPos3& = SIN(CurPlanet.Temp * (3.14 / 100)) * CurPlanet.ColClans * (5! / (CurPlanet.ColTax + 5)) / 20#
      IF CurPlanet.Owner = 7 AND HostCfg.CrystalsPreferDesert = 1 THEN
        RecPos3& = (100 - CurPlanet.Temp) / 100! * CurPlanet.ColClans * (5! / (CurPlanet.ColTax + 5)) / 20#
      END IF
      IF CurPlanet.ColHappy < 70 THEN
        RecPos3& = 0&
      END IF
      RecPos& = SIN(CurPlanet.Temp * (3.14 / 100)) * 100000#
      RecPos2& = RecPos&
      IF CurPlanet.Temp < 16 OR CurPlanet.Temp >= 86 THEN
        RecPos2& = 1&
        IF CurPlanet.Owner <> 7 OR CurPlanet.Owner = 7 AND HostCfg.CrystalsPreferDesert = 0 THEN
          RecPos3& = 0&
          RecPos8& = HostCfg.ClimateDeathRate
          RecPos9& = CurPlanet.ColClans
          RecPos& = RecPos9& - RecPos8& * RecPos9& \ 100&
          IF RecPos& < 1& THEN
            RecPos& = 1&
          END IF
        END IF
        IF CurPlanet.Temp < 50 THEN
          RecPos& = CurPlanet.Temp * 2 + RecPos&
          RecPos2& = CurPlanet.Temp * 2 + RecPos2&
        END IF
        IF CurPlanet.Temp > 50 THEN
          RecPos& = (101 - CurPlanet.Temp) * 2 + RecPos&
          RecPos2& = (101 - CurPlanet.Temp) * 2 + RecPos2&
        END IF
      END IF
      IF CurPlanet.Owner = 7 AND HostCfg.CrystalsPreferDesert = 1 THEN
        RecPos8& = CurPlanet.Temp
        RecPos& = (100& - RecPos8&) * 1000&
        RecPos2& = RecPos&
      END IF
      IF CurPlanet.Owner >= 9 OR CurPlanet.Owner = 4 THEN
        IF CurPlanet.Temp < 20 AND RecPos& < 60& THEN
          RecPos& = 60&
          RecPos2& = 60&
        END IF
      END IF
      IF CurPlanet.Owner = 10 THEN
        IF CurPlanet.Temp > 80 AND RecPos& < 200& THEN
          RecPos& = 90000
          RecPos2& = 90000
        END IF
      END IF
      IF HostCfg.ClimateLimitsPop2 = 0 THEN
        RecPos& = 100000
        RecPos2& = 100000
      END IF
      IF HostCfg.ClimateLimitsPop = 1 AND CurPlanet.ColClans > RecPos& THEN
        IF CurPlanet.Supplies > 0& THEN
          CurPlanet.Supplies = CurPlanet.Supplies - 1& - (CurPlanet.ColClans - RecPos&) / 40#
          IF CurPlanet.Supplies < 0& THEN
            CurPlanet.Supplies = 0&
          END IF
          RecPos& = RecPos& + CurPlanet.Supplies / 40#
        END IF
        TmpVal9% = Idx&
        TmpStr$ = "<<< Distress Call >>>" + SharedVar2
        TmpStr$ = TmpStr$ + "FROM: " + GetPlanetName$(TmpVal9%) + SharedVar2
        TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(TmpVal9%) + SharedVar2
        TmpStr$ = TmpStr$ + "We are over populated!" + SharedVar2
        TmpStr$ = TmpStr$ + "We are eating supplies to" + SharedVar2
        TmpStr$ = TmpStr$ + "survive!" + SharedVar2
        IF CurPlanet.Supplies > 0& THEN
          SendPlayerMsg CurPlanet.Owner, "pc", TmpVal9%, TmpStr$
        END IF
      END IF
      IF CurPlanet.ColClans > 50000 THEN
        RecPos3& = RecPos3& * .5#
      END IF
      IF CurPlanet.Temp < 16 OR CurPlanet.Temp >= 86 THEN
        IF RecPos& < CurPlanet.ColClans AND HostCfg.ClimateDeathRate > 0 AND HostCfg.ClimateLimitsPop2 = 1 THEN
          TmpVal9% = Idx&
          TmpStr$ = "<<< Distress Call >>>" + SharedVar2
          TmpStr$ = TmpStr$ + "FROM: " + GetPlanetName$(TmpVal9%) + SharedVar2
          TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(TmpVal9%) + SharedVar2
          TmpStr$ = TmpStr$ + "The climate is killing us!" + SharedVar2
          TmpStr$ = TmpStr$ + "The temp is " + STR$(100 - CurPlanet.Temp) + " C!!" + SharedVar2
          TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans - RecPos&) + " clans have died!" + SharedVar2
          TmpStr$ = TmpStr$ + "This month!" + SharedVar2
          TmpStr$ = TmpStr$ + "This planet can only support" + SharedVar2
          TmpStr$ = TmpStr$ + STR$(RecPos2&) + "00 colonists!"
          SendPlayerMsg CurPlanet.Owner, "pc", TmpVal9%, TmpStr$
        END IF
        IF CurPlanet.Owner = 7 AND CurPlanet.Temp < 50 THEN
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos3&
        END IF
      ELSE
        IF CurPlanet.ColClans < RecPos& THEN
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos3&
        END IF
      END IF
      IF CurPlanet.ColClans > RecPos& THEN
        CurPlanet.ColClans = RecPos&
      END IF
      IF CurPlanet.ColClans > 250000 THEN
        CurPlanet.ColClans = 250000
      END IF
      IF CurPlanet.NativeClans > 250000 THEN
        CurPlanet.NativeClans = 250000
      END IF
      IF CurPlanet.NativeRace = 5 THEN
        TmpVal10% = 95 - CurPlanet.NativeHappy
        IF TmpVal10% < 5 THEN
          TmpVal10% = 5
        END IF
        CurPlanet.ColClans = CurPlanet.ColClans - TmpVal10%
      END IF
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.ColHappy = 100
        CurPlanet.Owner = 0
        CurPlanet.ColClans = 0&
        PlanOwn%(Idx&) = 0
      END IF
      IF CurPlanet.NativeClans < 1& THEN
        CurPlanet.NativeHappy = 100
        CurPlanet.NativeRace = 0
        CurPlanet.NativeClans = 0&
      END IF
      IF CurPlanet.NativeHappy < 40 AND CurPlanet.SurfNeut > 0& THEN
        TmpStr$ = "NEWS FLASH:" + SharedVar2
        TmpStr$ = TmpStr$ + "The natives are rioting on" + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + " Planet ID# : " + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + "They have become very upset." + SharedVar2
        TmpStr$ = TmpStr$ + "They are burning down the factories" + SharedVar2
        TmpStr$ = TmpStr$ + "and demolishing mines in protest!" + SharedVar2
        SendPlayerMsg PlanOwn%(Idx&), "p" + LTRIM$(STR$(CurPlanet.NativeRace)), TmpVal5%, TmpStr$
        CurPlanet.Factories = CurPlanet.Factories - 3
        CurPlanet.Mines = CurPlanet.Mines - 5
        IF CurPlanet.Factories < 0 THEN
          CurPlanet.Factories = 0
        END IF
        IF CurPlanet.Mines < 0 THEN
          CurPlanet.Mines = 0
        END IF
      END IF
      IF CurPlanet.ColHappy < 40 AND CurPlanet.ColClans > 0& THEN
        TmpStr$ = "NEWS FLASH:" + SharedVar2
        TmpStr$ = TmpStr$ + "The colonists are rioting on" + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + " Planet ID# : " + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + "They are very upset." + SharedVar2
        TmpStr$ = TmpStr$ + "They are burning down the factories" + SharedVar2
        TmpStr$ = TmpStr$ + "and demolishing mines in protest!" + SharedVar2
        SendPlayerMsg PlanOwn%(Idx&), "pc", TmpVal5%, TmpStr$
        CurPlanet.Factories = CurPlanet.Factories - 8
        CurPlanet.Mines = CurPlanet.Mines - 10
        IF CurPlanet.Factories < 0 THEN
          CurPlanet.Factories = 0
        END IF
        IF CurPlanet.Mines < 0 THEN
          CurPlanet.Mines = 0
        END IF
      END IF
      IF (CurPlanet.ColHappy < 0 OR CurPlanet.NativeHappy < 0) AND CurPlanet.ColClans > 0& THEN
        TmpStr$ = "NEWS FLASH:" + SharedVar2
        TmpStr$ = TmpStr$ + "Civil War! on" + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + " Planet ID# : " + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + "The population is upset about the riots." + SharedVar2
        TmpStr$ = TmpStr$ + "They are burning down the factories" + SharedVar2
        TmpStr$ = TmpStr$ + "and demolishing mines and killing" + SharedVar2
        TmpStr$ = TmpStr$ + "each other." + SharedVar2
        SendPlayerMsg PlanOwn%(Idx&), "pc", TmpVal5%, TmpStr$
        CurPlanet.Factories = CurPlanet.Factories - 8
        CurPlanet.Mines = CurPlanet.Mines - 10
        IF CurPlanet.Factories < 0 THEN
          CurPlanet.Factories = 0
        END IF
        IF CurPlanet.Mines < 0 THEN
          CurPlanet.Mines = 0
        END IF
        CurPlanet.ColClans = CurPlanet.ColClans - CurPlanet.ColClans * .30000001192092896# - 100
        IF CurPlanet.ColClans < 0& THEN
          CurPlanet.ColClans = 0&
        END IF
        IF CurPlanet.NativeRace <> 5 THEN
          CurPlanet.NativeClans = CurPlanet.NativeClans - CurPlanet.NativeClans * .30000001192092896# - 100
        END IF
        IF CurPlanet.NativeClans < 0& THEN
          CurPlanet.NativeClans = 0&
        END IF
      END IF
      GOSUB SubLoc12
      IF CurPlanet.NativeClans > 0& AND CurPlanet.NativeRace = 3 THEN
        GOSUB SubLoc12
      END IF
      RecPos8& = CurPlanet.DensityNeut
      RecPos9& = HostCfg.TransuraniumRate
      RecPos8& = RecPos8& * RecPos9& / 100#
      CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos8&
      RecPos8& = CurPlanet.DensityDur
      RecPos8& = RecPos9& * RecPos8& / 100#
      CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos8&
      RecPos8& = CurPlanet.DensityTrit
      RecPos8& = RecPos9& * RecPos8& / 100#
      CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos8&
      RecPos8& = CurPlanet.DensityMoly
      RecPos8& = RecPos9& * RecPos8& / 100#
      CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos8&
      RecPos5& = 85&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      PUT #TmpVal%, RecPos4&, CurPlanet
      PlanOwn%(Idx&) = CurPlanet.Owner
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc12:
  IF CurPlanet.Mines > 0 AND CurPlanet.Owner < 12 THEN
    RecPos6& = CurPlanet.DensityNeut * (CurPlanet.Mines / 100!)
    RecPos7& = HostCfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos6& * RecPos7& / 100#
    IF TmpVal11% > CurPlanet.CoreNeut THEN
      TmpVal11% = CurPlanet.CoreNeut
    END IF
    CurPlanet.CoreNeut = CurPlanet.CoreNeut - TmpVal11%
    CurPlanet.SurfNeut = TmpVal11% + CurPlanet.SurfNeut
    RecPos6& = CurPlanet.DensityDur * (CurPlanet.Mines / 100!)
    RecPos7& = HostCfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos6& * RecPos7& / 100#
    IF TmpVal11% > CurPlanet.CoreDur THEN
      TmpVal11% = CurPlanet.CoreDur
    END IF
    CurPlanet.CoreDur = CurPlanet.CoreDur - TmpVal11%
    CurPlanet.SurfDur = TmpVal11% + CurPlanet.SurfDur
    RecPos6& = CurPlanet.DensityTrit * (CurPlanet.Mines / 100!)
    RecPos7& = HostCfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos6& * RecPos7& / 100#
    IF TmpVal11% > CurPlanet.CoreTrit THEN
      TmpVal11% = CurPlanet.CoreTrit
    END IF
    CurPlanet.CoreTrit = CurPlanet.CoreTrit - TmpVal11%
    CurPlanet.SurfTrit = TmpVal11% + CurPlanet.SurfTrit
    RecPos6& = CurPlanet.DensityMoly * (CurPlanet.Mines / 100!)
    RecPos7& = HostCfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos6& * RecPos7& / 100#
    IF TmpVal11% > CurPlanet.CoreMoly THEN
      TmpVal11% = CurPlanet.CoreMoly
    END IF
    CurPlanet.CoreMoly = CurPlanet.CoreMoly - TmpVal11%
    CurPlanet.SurfMoly = TmpVal11% + CurPlanet.SurfMoly
  END IF
  RETURN
SubLoc11:
  RecPos10& = 0&
  RecPos11& = 0&
  IF CurPlanet.NativeHappy > 30 AND CurPlanet.NativeClans > 0& AND CurPlanet.Owner < 12 THEN
    RecPos10& = CurPlanet.NativeClans * (CurPlanet.NativeTax / 10!) * (CurPlanet.NativeGov / 5!) / 100#
    RecPos8& = RecPos10&
    RecPos9& = HostCfg.RaceTaxRate(CurPlanet.Owner)
    RecPos8& = RecPos8& * RecPos9& / 100#
    RecPos10& = RecPos8&
    RecPos9& = RecPos9& * CurPlanet.ColClans \ 100&
    IF RecPos10& > RecPos9& THEN
      RecPos10& = RecPos9&
    END IF
    IF CurPlanet.NativeRace = 5 THEN
      RecPos10& = 0&
      CurPlanet.NativeTax = 0
    END IF
    IF CurPlanet.NativeRace = 6 THEN
      RecPos10& = RecPos10& * 2&
    END IF
  END IF
  IF CurPlanet.Owner < 12 THEN
    IF CurPlanet.ColHappy > 30 THEN
      RecPos9& = HostCfg.RaceTaxRate(CurPlanet.Owner)
      RecPos8& = CurPlanet.ColClans * (CurPlanet.ColTax / 10!) / 100#
      RecPos11& = RecPos8& * RecPos9& / 100#
    END IF
  END IF
  RecPos8& = RecPos10& + RecPos11&
  RecPos9& = HostCfg.MaxPlanetIncome
  IF RecPos9& < 300& THEN
    RecPos9& = 300&
  END IF
  IF RecPos8& > RecPos9& THEN
    RecPos8& = RecPos9&
  END IF
  CurPlanet.Credits = CurPlanet.Credits + RecPos8&
  RETURN
SubLoc9:
  TmpVal12% = 0
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) = 4 AND ShipX%(Idx2%) = PlanX%(Idx&) AND ShipY%(Idx2%) = PlanY%(Idx&) THEN
      CurBaseId% = Idx2%
      LoadShipRec
      IF CurShip.Mission = 9 AND CurShip.BeamCount > 0 THEN
        TmpVal12% = 1
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal12% = 1 THEN
    CurPlanet.Credits = CurPlanet.Credits + (CurPlanet.NativeClans + CurPlanet.ColClans) / 100#
    CurPlanet.Supplies = CurPlanet.Supplies + (CurPlanet.NativeClans + CurPlanet.ColClans) / 100#
    CurPlanet.NativeClans = INT(CurPlanet.NativeClans * .800000011920929#) - 120
    CurPlanet.ColClans = INT(CurPlanet.ColClans * .800000011920929#) - 20
    IF CurPlanet.NativeClans < 0& THEN
      CurPlanet.NativeClans = 0&
      CurPlanet.NativeRace = 0
    END IF
    IF CurPlanet.ColClans < 0& THEN
      CurPlanet.ColClans = 0&
    END IF
    CurPlanet.ColHappy = CurPlanet.ColHappy - 10
    CurPlanet.NativeHappy = CurPlanet.NativeHappy - 10
    TmpStr$ = "<< PLANETARY MESSAGE >>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(4, 1) + SharedVar2
    TmpStr$ = TmpStr$ + "is plundering" + SharedVar2
    TmpVal5% = Idx&
    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
    TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(TmpVal5%) + SharedVar2
    TmpStr$ = TmpStr$ + "20% of the population has been" + SharedVar2
    TmpStr$ = TmpStr$ + "killed. Our money" + SharedVar2
    TmpStr$ = TmpStr$ + "has been beamed aboard.        " + SharedVar2
    TmpStr$ = TmpStr$ + "Our supplies have been taken." + SharedVar2
    TmpStr$ = TmpStr$ + " Natives  : " + STR$(CurPlanet.NativeClans) + "00" + SharedVar2
    TmpStr$ = TmpStr$ + " Colonists: " + STR$(CurPlanet.ColClans) + "00" + SharedVar2
    SendPlayerMsg PlanOwn%(Idx&), "pc", TmpVal5%, TmpStr$
    TmpStr$ = "<<< INTERCEPTED MESSAGE >>>" + SharedVar2 + TmpStr$
    IF PlanOwn%(Idx&) <> 4 THEN
      SendPlayerMsg 4, "n0", TmpVal5%, TmpStr$
    END IF
    FOR Idx2% = 1 TO 500
      IF ShipOwn%(Idx2%) = 4 AND ShipX%(Idx2%) = PlanX%(Idx&) AND ShipY%(Idx2%) = PlanY%(Idx&) THEN
        CurBaseId% = Idx2%
        LoadShipRec
        LoadHullSpec CurShip.HullId
        TmpVal13% = HostRand100%
        IF TmpVal13% > CurPlanet.Supplies THEN
          TmpVal13% = CurPlanet.Supplies
        END IF
        CurPlanet.Supplies = CurPlanet.Supplies - TmpVal13%
        CurShip.Supplies = CurShip.Supplies + TmpVal13%
        DO WHILE CurShip.Credits <= 9990 AND CurPlanet.Credits >= 10&
          CurShip.Credits = CurShip.Credits + 10
          CurPlanet.Credits = CurPlanet.Credits - 10&
          IF CurPlanet.Supplies >= 11& THEN
            CurPlanet.Supplies = CurPlanet.Supplies - 11&
            CurPlanet.Credits = CurPlanet.Credits + 11&
          END IF
        LOOP
        DO WHILE CurShip.Credits < 10000 AND CurPlanet.Credits > 0&
          CurShip.Credits = CurShip.Credits + 1
          CurPlanet.Credits = CurPlanet.Credits - 1&
          IF CurPlanet.Supplies > 0& THEN
            CurPlanet.Supplies = CurPlanet.Supplies - 1&
            CurPlanet.Credits = CurPlanet.Credits + 1&
          END IF
        LOOP
        SaveShipRec
      END IF
    NEXT Idx2%
  END IF
  RETURN
SubLoc10:
  IF HostCfg.AllowRebelGround = 1 THEN
    TmpVal14% = 0
    FOR Idx2% = 1 TO 500
      IF ShipOwn%(Idx2%) = 10 AND ShipX%(Idx2%) = PlanX%(Idx&) AND ShipY%(Idx2%) = PlanY%(Idx&) THEN
        CurBaseId% = Idx2%
        LoadShipRec
        IF CurShip.Mission = 9 THEN
          TmpVal14% = 1
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal14% = 1 THEN
      CurPlanet.Credits = INT(CurPlanet.Credits * .699999988079071#)
      CurPlanet.Supplies = INT(CurPlanet.Supplies * .6000000238418579#)
      CurPlanet.ColClans = INT(CurPlanet.ColClans * .800000011920929#)
      IF CurPlanet.ColClans > 0& THEN
        CurPlanet.ColHappy = CurPlanet.ColHappy - 60
      END IF
      IF CurPlanet.NativeClans > 0& THEN
        CurPlanet.NativeHappy = CurPlanet.NativeHappy + 30
      END IF
      CurPlanet.Defense = INT(CurPlanet.Defense * .8)
      CurPlanet.Mines = INT(CurPlanet.Mines * .4)
      CurPlanet.Factories = INT(CurPlanet.Factories * .7)
      TmpStr$ = "<< PLANETARY MESSAGE >>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + GetRaceName$(10, 1) + SharedVar2
      TmpStr$ = TmpStr$ + "has landed saboteurs on" + SharedVar2
      TmpVal5% = Idx&
      TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
      TmpStr$ = TmpStr$ + "Planet ID# : " + STR$(TmpVal5%) + SharedVar2
      TmpStr$ = TmpStr$ + "30% of the money has been destroyed" + SharedVar2
      TmpStr$ = TmpStr$ + "40% of the supplies destroyed" + SharedVar2
      TmpStr$ = TmpStr$ + "20% colonists killed" + SharedVar2
      TmpStr$ = TmpStr$ + "20% of the defense outposts gone" + SharedVar2
      TmpStr$ = TmpStr$ + "60% of the mineral mines gone" + SharedVar2
      TmpStr$ = TmpStr$ + "30% of the factories destroyed" + SharedVar2
      IF CurPlanet.ColClans > 0& THEN
        TmpStr$ = TmpStr$ + "The colonists are upset" + SharedVar2
      END IF
      IF CurPlanet.NativeClans > 0& THEN
        TmpStr$ = TmpStr$ + "The natives are pleased" + SharedVar2
      END IF
      SendPlayerMsg PlanOwn%(Idx&), "pc", TmpVal5%, TmpStr$
      TmpStr$ = "<< INTERCEPTED MESSAGE >>" + SharedVar2 + TmpStr$
      IF PlanOwn%(Idx&) <> 10 THEN
        SendPlayerMsg 10, "n0", TmpVal5%, TmpStr$
      END IF
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.Owner = 0
        PlanOwn%(Idx&) = 0
      END IF
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToShipCombat - Match hostile ships at same coordinates and run VCR battles
' -----------------------------------------------------------------------------
SUB RunShipToShipCombat
  DIM RecPos&, RecPos2&
  DIM ArrA%(500)
  DIM BufB&(11, 2)
  IF LEN(DIR$(GameDir$ + "TONS.HST")) > 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "TONS.HST" FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 11
      RecPos& = (Idx% - 1) * 4 + 1
      GET #FileNum%, RecPos&, BufB&(Idx%, 1)
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  PrintHostLog "Searching For Ship To Ship Combat"
  FileNum2% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR OUTPUT AS #FileNum2%
  CLOSE #FileNum2%
  TmpVal% = 0
  TmpVal2% = 1
  FOR Idx2% = 1 TO 500
    TmpVal3% = 1001
    TmpVal4% = 0
    FOR Idx3% = 1 TO 500
      IF SharedInt26%(Idx3%) < TmpVal3% AND ShipOwn%(Idx3%) > 0 THEN
        TmpVal3% = SharedInt26%(Idx3%)
        TmpVal4% = Idx3%
      END IF
    NEXT Idx3%
    IF TmpVal4% > 0 THEN
      ArrA%(TmpVal2%) = TmpVal4%
      TmpVal2% = TmpVal2% + 1
      SharedInt26%(TmpVal4%) = 1001
    ELSE
      EXIT FOR
    END IF
  NEXT Idx2%
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum2%
  FOR Idx4% = 500 TO 1 STEP -1
    FOR Idx5% = 1 TO 500
      IF Idx4% <> Idx5% AND ShipOwn%(Idx4%) > 0 AND ShipOwn%(Idx5%) > 0 AND ShipOwn%(Idx4%) <> ShipOwn%(Idx5%) AND ShipX%(Idx4%) = ShipX%(Idx5%) AND ShipY%(Idx4%) = ShipY%(Idx5%) THEN
        CurBaseId% = Idx4%
        LoadShipRec
        IF CurShip.Mission = 8 AND CurShip.InterceptTarget = Idx5% THEN
          SELECT CASE CurShip.HullId
          CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
            GOSUB SubLoc13
          CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
            GOSUB SubLoc13
          END SELECT
        END IF
      END IF
    NEXT Idx5%
  NEXT Idx4%
  FOR Idx6% = 1 TO 500
    IF ArrA%(Idx6%) > 0 THEN
      Idx4% = ArrA%(Idx6%)
      FOR Idx7% = 1 TO 500
        IF ArrA%(Idx7%) > 0 THEN
          Idx5% = ArrA%(Idx7%)
          IF Idx4% <> Idx5% AND ShipOwn%(Idx4%) > 0 AND ShipOwn%(Idx5%) > 0 AND ShipOwn%(Idx4%) <> ShipOwn%(Idx5%) AND ShipX%(Idx4%) = ShipX%(Idx5%) AND ShipY%(Idx4%) = ShipY%(Idx5%) THEN
            GOSUB SubLoc13
          END IF
        END IF
      NEXT Idx7%
    END IF
  NEXT Idx6%
  CLOSE #FileNum2%
  FileNum% = FREEFILE
  OPEN GameDir$ + "TONS.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    RecPos& = (Idx% - 1) * 4 + 1
    BufB&(Idx%, 1) = BufB&(Idx%, 1) + BufB&(Idx%, 2)
    PUT #FileNum%, RecPos&, BufB&(Idx%, 1)
    PUT #FileNum%, RecPos& + 44&, BufB&(Idx%, 2)
  NEXT Idx%
  CLOSE #FileNum%
  EXIT SUB
SubLoc13:
  CurBaseId% = Idx4%
  LoadShipRec
  SWAP CurShip, OtherShip
  CurBaseId% = Idx5%
  LoadShipRec
  TmpVal4% = 0
  IF CurShip.PrimaryEnemy = OtherShip.Owner THEN
    TmpVal4% = 1
  END IF
  IF OtherShip.PrimaryEnemy = CurShip.Owner THEN
    TmpVal4% = 1
  END IF
  IF CurShip.Mission = 4 OR OtherShip.Mission = 4 THEN
    TmpVal4% = 1
  END IF
  IF HostCfg.AllowCloakedAttack = 0 THEN
    IF ShipClk%(Idx4%) = 1 OR ShipClk%(Idx5%) = 1 THEN
      TmpVal4% = 0
    END IF
  ELSE
    IF ShipClk%(Idx4%) = 1 AND ShipClk%(Idx5%) = 1 THEN
      TmpVal4% = 0
    END IF
    IF ShipClk%(Idx5%) = 1 AND CurShip.PrimaryEnemy <> OtherShip.Owner THEN
      TmpVal4% = 0
    END IF
    IF ShipClk%(Idx4%) = 1 AND OtherShip.PrimaryEnemy <> CurShip.Owner THEN
      TmpVal4% = 0
    END IF
  END IF
  IF CurShip.Owner = 0 OR OtherShip.Owner = 0 THEN
    TmpVal4% = 0
  END IF
  IF CurShip.Neutronium = 0 OR OtherShip.Neutronium = 0 THEN
    TmpVal4% = 0
  END IF
  IF CurShip.BeamCount = 0 AND OtherShip.BeamCount = 0 THEN
    TmpVal4% = 0
  END IF
  IF CurShip.FriendlyCode = OtherShip.FriendlyCode AND CurShip.FriendlyCode <> "NTP" AND CurShip.FriendlyCode <> "mkt" AND CurShip.FriendlyCode <> "lfm" THEN
    TmpVal4% = 0
  END IF
  IF ShipX%(Idx4%) <> ShipX%(Idx5%) OR ShipY%(Idx4%) <> ShipY%(Idx5%) THEN
    TmpVal4% = 0
  END IF
  IF CurShip.Crew = 10 AND CurShip.Mission = 0 THEN
    TmpVal4% = 0
  END IF
  IF TmpVal5% = 10 AND TmpVal6% = 0 THEN
    TmpVal4% = 0
  END IF
  IF TmpVal4% = 1 THEN
    TmpVal7% = 1
    PrintHostLog "Found a ship to ship battle!"
    PrintHostLog "Making VCR file"
    RANDOMIZE TIMER
    CurVcr.Seed = INT(RND * 110) + 1
    CurVcr.Signature = 0
    CurVcr.RightTemp = 0
    LoadHullSpec CurShip.HullId
    CurVcr.BattleType = CurHull.Mass
    TmpVal8% = (CurHull.Mass + 100) \ 100
    TmpVal9% = CurHull.Mass
    LoadEngineSpec CurShip.EngineId
    IF HostCfg.AllowEngineShield = 1 THEN
      CurVcr.BattleType = CurVcr.BattleType + CurEngine.CostCredits * (HostCfg.EngineShieldPct / 100!)
    END IF
    CurVcr.LeftPic = CurHull.PicId
    IF CurVcr.LeftPic = 16 AND CurShip.EngineId = 9 THEN
      CurVcr.LeftPic = 30
    END IF
    TmpVal10% = CurHull.CostMoly
    TmpVal11% = CurHull.CostDur
    TmpVal12% = CurHull.CostTrit
    TmpVal13% = CurShip.Neutronium
    LoadHullSpec OtherShip.HullId
    CurVcr.LeftMass = CurHull.Mass
    TmpVal14% = (CurHull.Mass + 100) \ 100
    LoadEngineSpec OtherShip.EngineId
    IF HostCfg.AllowEngineShield = 1 THEN
      CurVcr.LeftMass = CurVcr.LeftMass + CurEngine.CostCredits * (HostCfg.EngineShieldPct / 100!)
    END IF
    CurVcr.RightPic = CurHull.PicId
    IF CurVcr.RightPic = 16 AND OtherShip.EngineId = 9 THEN
      CurVcr.RightPic = 30
    END IF
    TmpVal15% = CurHull.CostMoly
    TmpVal16% = CurHull.Mass
    TmpVal17% = CurHull.CostDur
    TmpVal18% = CurHull.CostTrit
    TmpVal19% = OtherShip.Neutronium
    CurVcr.LeftName = CurShip.ShipName
    CurVcr.RightName = OtherShip.ShipName
    CurVcr.LeftDamage = CurShip.Damage
    CurVcr.RightDamage = OtherShip.Damage
    CurVcr.LeftCrew = CurShip.Crew
    CurVcr.RightCrew = OtherShip.Crew
    CurVcr.LeftId = CurShip.ShipId
    CurVcr.RightId = OtherShip.ShipId
    CurVcr.LeftRace = CurShip.Owner
    CurVcr.RightRace = OtherShip.Owner
    CurVcr.LeftHull = CurShip.BeamType
    CurVcr.LeftBeamType = CurShip.BeamCount
    CurVcr.LeftBeamCount = CurShip.Bays
    IF CurShip.FriendlyCode = "NTP" THEN
      CurVcr.LeftBeamCount = 0
    END IF
    CurVcr.LeftBays = CurShip.TorpType
    CurVcr.LeftTorpType = CurShip.Ammo
    CurVcr.LeftAmmo = CurShip.TorpCount
    IF CurShip.FriendlyCode = "NTP" THEN
      CurVcr.LeftAmmo = 0
    END IF
    CurVcr.RightName = OtherShip.ShipName
    CurVcr.RightDamage = OtherShip.Damage
    CurVcr.RightCrew = OtherShip.Crew
    CurVcr.RightId = OtherShip.ShipId
    CurVcr.RightRace = OtherShip.Owner
    CurVcr.RightHull = OtherShip.BeamType
    CurVcr.RightBeamType = OtherShip.BeamCount
    CurVcr.RightBeamCount = OtherShip.Bays
    IF OtherShip.FriendlyCode = "NTP" THEN
      CurVcr.RightBeamCount = 0
    END IF
    CurVcr.RightBays = OtherShip.TorpType
    CurVcr.RightTorpType = OtherShip.Ammo
    CurVcr.RightAmmo = OtherShip.TorpCount
    IF OtherShip.FriendlyCode = "NTP" THEN
      CurVcr.RightAmmo = 0
    END IF
    CurVcr.LeftShields = SharedInt10%(Idx5%)
    CurVcr.RightShields = SharedInt10%(Idx4%)
    TmpVal20% = 100 - CurVcr.LeftDamage
    TmpVal21% = 100 - CurVcr.RightDamage
    IF CurVcr.LeftShields > TmpVal20% THEN
      CurVcr.LeftShields = TmpVal20%
    END IF
    IF CurVcr.RightShields > TmpVal21% THEN
      CurVcr.RightShields = TmpVal21%
    END IF
    IF RND > .4 THEN
      IF CurVcr.LeftMass > 140 AND CurVcr.LeftBeamCount > 0 THEN
        CurVcr.LeftMass = CurVcr.LeftMass + 360
      END IF
    END IF
    IF CurVcr.LeftRace <> 1 OR HostCfg.AllowFedCrewBonus <> 1 THEN
      TmpVal22% = 10 - CurVcr.LeftDamage \ 10
      IF CurVcr.LeftRace = 2 THEN
        TmpVal22% = 15 - CurVcr.LeftDamage \ 10
      END IF
      IF TmpVal22% < 0 THEN
        TmpVal22% = 0
      END IF
      IF CurVcr.LeftBeamCount > TmpVal22% THEN
        CurVcr.LeftBeamCount = TmpVal22%
      END IF
      IF CurVcr.LeftAmmo > TmpVal22% THEN
        CurVcr.LeftAmmo = TmpVal22%
      END IF
      IF CurVcr.LeftBeamType > TmpVal22% THEN
        CurVcr.LeftBeamType = TmpVal22%
      END IF
    END IF
    IF CurVcr.RightRace <> 1 OR HostCfg.AllowFedCrewBonus <> 1 THEN
      TmpVal23% = 10 - CurVcr.RightDamage \ 10
      IF CurVcr.RightRace = 2 THEN
        TmpVal23% = 15 - CurVcr.RightDamage \ 10
      END IF
      IF TmpVal23% < 0 THEN
        TmpVal23% = 0
      END IF
      IF CurVcr.RightBeamCount > TmpVal23% THEN
        CurVcr.RightBeamCount = TmpVal23%
      END IF
      IF CurVcr.RightAmmo > TmpVal23% THEN
        CurVcr.RightAmmo = TmpVal23%
      END IF
      IF CurVcr.RightBeamType > TmpVal23% THEN
        CurVcr.RightBeamType = TmpVal23%
      END IF
    END IF
    IF HostCfg.AllowFedCrewBonus = 1 THEN
      IF CurVcr.LeftRace = 1 THEN
        IF CurVcr.LeftBeamCount > 0 THEN
          CurVcr.LeftBeamCount = CurVcr.LeftBeamCount + 3
        END IF
        CurVcr.BattleType = CurVcr.BattleType + 50
        CurVcr.LeftShields = CurVcr.LeftShields + 25
        IF CurVcr.LeftShields > 100 THEN
          CurVcr.LeftShields = 100
        END IF
      END IF
      IF CurVcr.RightRace = 1 THEN
        IF CurVcr.RightBeamCount > 0 THEN
          CurVcr.RightBeamCount = CurVcr.RightBeamCount + 3
        END IF
        CurVcr.LeftMass = CurVcr.LeftMass + 50
        CurVcr.RightShields = CurVcr.RightShields + 25
        IF CurVcr.RightShields > 100 THEN
          CurVcr.RightShields = 100
        END IF
      END IF
    END IF
    RecPos2& = 100&
    TmpVal% = TmpVal% + 1
    RecPos3& = TmpVal%
    RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
    PUT #FileNum2%, RecPos&, CurVcr
    PUT #FileNum2%, 1&, TmpVal%
    PRINT "Checking Battle Outcome ";
    SimCombatBattle CurVcr
    PrintHostLog ""
    SharedInt10%(Idx5%) = CurVcr.LeftShields
    SharedInt10%(Idx4%) = CurVcr.RightShields
    TmpVal24% = 0
    TmpVal25% = 0
    TmpVal26% = 0
    TmpVal27% = 0
    CurBaseId% = CurVcr.LeftId
    LoadShipRec
    CurShip.Damage = CurVcr.LeftDamage
    CurShip.Ammo = CurVcr.LeftTorpType
    CurShip.Crew = CurVcr.LeftCrew
    IF CurShip.Mission = 8 THEN
      CurShip.Mission = 0
      CurShip.InterceptTarget = 0
    END IF
    IF CurVcr.LeftDamage > 99 AND CurVcr.LeftRace <> 2 OR CurVcr.LeftDamage > 149 AND CurVcr.LeftRace = 2 THEN
      TmpVal26% = 1
      ShipOwn%(Idx5%) = 0
      CurShip.Owner = 0
      SharedInt9%(Idx5%) = 0
    ELSE
      IF CurVcr.LeftCrew < 1 THEN
        TmpVal24% = 1
        ShipOwn%(Idx5%) = CurVcr.RightRace
        CurShip.Owner = CurVcr.RightRace
        CurShip.Crew = 10
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      END IF
    END IF
    IF CurShip.Owner = 6 AND TmpVal26% = 0 AND TmpVal24% = 0 AND (CurVcr.RightDamage > 99 AND CurVcr.RightRace <> 2 OR CurVcr.RightDamage > 149 AND CurVcr.RightRace = 2) THEN
      LoadHullSpec CurShip.HullId
      CurShip.Neutronium = CurShip.Neutronium + TmpVal19%
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        CurShip.Neutronium = CurHull.MaxFuel
      END IF
      DO WHILE HostRand100% > 0 AND TmpVal15% > 0
        TmpVal15% = TmpVal15% - 1
        CurShip.Molybdenum = CurShip.Molybdenum + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal18% > 0
        TmpVal18% = TmpVal18% - 1
        CurShip.Tritanium = CurShip.Tritanium + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal17% > 0
        TmpVal17% = TmpVal17% - 1
        CurShip.Duranium = CurShip.Duranium + 1
      LOOP
      TmpStr$ = "<<< Ship Message >>>" + SharedVar2
      TmpStr$ = TmpStr$ + "FROM: " + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + "Beaming enemy ship debris" + SharedVar2
      TmpStr$ = TmpStr$ + "into cargo hold." + SharedVar2
      TmpStr$ = TmpStr$ + "Gathering Neutronium." + SharedVar2
      SendPlayerMsg 6, "s0", CurShip.ShipId, TmpStr$
    END IF
    CurBaseId% = CurVcr.LeftId
    SaveShipRec
    CurBaseId% = CurVcr.RightId
    LoadShipRec
    CurShip.Damage = CurVcr.RightDamage
    CurShip.Ammo = CurVcr.RightTorpType
    CurShip.Crew = CurVcr.RightCrew
    IF CurShip.Mission = 8 THEN
      CurShip.Mission = 0
      CurShip.InterceptTarget = 0
    END IF
    IF CurVcr.RightDamage > 99 AND CurVcr.RightRace <> 2 OR CurVcr.RightDamage > 149 AND CurVcr.RightRace = 2 THEN
      TmpVal27% = 1
      ShipOwn%(Idx4%) = 0
      CurShip.Owner = 0
      SharedInt9%(Idx4%) = 0
    ELSE
      IF CurVcr.RightCrew < 1 THEN
        TmpVal25% = 1
        ShipOwn%(Idx4%) = CurVcr.LeftRace
        CurShip.Owner = CurVcr.LeftRace
        CurShip.Crew = 10
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      END IF
    END IF
    IF CurShip.Owner = 6 AND TmpVal27% = 0 AND TmpVal25% = 0 AND (CurVcr.LeftDamage > 99 AND CurVcr.LeftRace <> 2 OR CurVcr.LeftDamage > 149 AND CurVcr.LeftRace = 2) THEN
      LoadHullSpec CurShip.HullId
      CurShip.Neutronium = CurShip.Neutronium + TmpVal13%
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        CurShip.Neutronium = CurHull.MaxFuel
      END IF
      DO WHILE HostRand100% > 0 AND TmpVal10% > 0
        TmpVal10% = TmpVal10% - 1
        CurShip.Molybdenum = CurShip.Molybdenum + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal12% > 0
        TmpVal12% = TmpVal12% - 1
        CurShip.Tritanium = CurShip.Tritanium + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal11% > 0
        TmpVal11% = TmpVal11% - 1
        CurShip.Duranium = CurShip.Duranium + 1
      LOOP
      TmpStr$ = "<<< Ship Message >>>" + SharedVar2
      TmpStr$ = TmpStr$ + "FROM: " + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + "Beaming enemy ship debris" + SharedVar2
      TmpStr$ = TmpStr$ + "into cargo hold." + SharedVar2
      TmpStr$ = TmpStr$ + "Gathering Neutronium." + SharedVar2
      SendPlayerMsg 6, "s0", CurShip.ShipId, TmpStr$
    END IF
    CurBaseId% = CurVcr.RightId
    SaveShipRec
    GOSUB SubLoc14
  END IF
  RETURN
SubLoc14:
  IF TmpVal25% = 0 AND TmpVal24% = 0 AND TmpVal27% = 0 AND TmpVal26% = 0 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has engaged an enemy" + SharedVar2
    TmpStr$ = TmpStr$ + "vessel in battle." + SharedVar2
    TmpStr$ = TmpStr$ + "The enemy starship was the " + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.RightName + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + " ship." + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has engaged an enemy" + SharedVar2
    TmpStr$ = TmpStr$ + "vessel in battle." + SharedVar2
    TmpStr$ = TmpStr$ + "The starship was the" + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.LeftName + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.LeftRace, 3) + " ship." + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
  END IF
  IF TmpVal26% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been destroyed by the" + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.RightName + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + "starship." + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The " + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "has destroyed the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + "Victory is worth: " + STR$(TmpVal8%) + " K.P." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx4%, TmpStr$
    IF CurVcr.RightRace > 0 AND CurVcr.RightRace < 12 THEN
      SharedInt41%(CurVcr.RightRace) = SharedInt41%(CurVcr.RightRace) + TmpVal8%
      BufB&(CurVcr.RightRace, 2) = BufB&(CurVcr.RightRace, 2) + TmpVal9%
    END IF
    SharedInt9%(Idx4%) = SharedInt9%(Idx4%) + 20
    IF SharedInt9%(Idx4%) > 25000 THEN
      SharedInt9%(Idx4%) = 25000
    END IF
    TmpStr$ = "<< Long Range Sensors >>" + SharedVar2
    TmpStr$ = TmpStr$ + "Distress call and explosion" + SharedVar2
    TmpStr$ = TmpStr$ + "detected from a starship at:" + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx4%)) + " ," + STR$(ShipY%(Idx4%)) + " )" + SharedVar2
    TmpStr$ = TmpStr$ + "The name of the ship was the: " + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.LeftName + SharedVar2
    SharedInt28% = SharedInt28% + 1
    IF SharedInt28% <= 50 THEN
      SharedInt29%(SharedInt28%) = ShipX%(Idx4%)
      SharedInt30%(SharedInt28%) = ShipY%(Idx4%)
      FOR Idx8% = 1 TO 11
        IF CurVcr.LeftRace <> Idx8% AND CurVcr.RightRace <> Idx8% AND SharedInt16%(Idx8%) = 1 THEN
          SendPlayerMsg Idx8%, "x0", SharedInt28%, TmpStr$
        END IF
      NEXT Idx8%
    END IF
  END IF
  IF TmpVal27% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been destroyed by the" + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.LeftName + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.LeftRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + "starship." + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The " + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "has destroyed the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + "Victory is worth: " + STR$(TmpVal14%) + " K.P." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx5%, TmpStr$
    IF CurVcr.LeftRace > 0 AND CurVcr.RightRace < 12 THEN
      SharedInt41%(CurVcr.LeftRace) = SharedInt41%(CurVcr.LeftRace) + TmpVal14%
      BufB&(CurVcr.LeftRace, 2) = BufB&(CurVcr.LeftRace, 2) + TmpVal16%
    END IF
    SharedInt9%(Idx5%) = SharedInt9%(Idx5%) + 20
    IF SharedInt9%(Idx5%) > 25000 THEN
      SharedInt9%(Idx5%) = 25000
    END IF
    TmpStr$ = "<< Long Range Sensors >>" + SharedVar2
    TmpStr$ = TmpStr$ + "Distress call and explosion" + SharedVar2
    TmpStr$ = TmpStr$ + "detected from a starship at:" + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + "The name of the ship was the: " + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.RightName + SharedVar2
    SharedInt28% = SharedInt28% + 1
    IF SharedInt28% <= 50 THEN
      SharedInt29%(SharedInt28%) = ShipX%(Idx4%)
      SharedInt30%(SharedInt28%) = ShipY%(Idx4%)
      FOR Idx8% = 1 TO 11
        IF CurVcr.LeftRace <> Idx8% AND CurVcr.RightRace <> Idx8% AND SharedInt16%(Idx8%) = 1 THEN
          SendPlayerMsg Idx8%, "x0", SharedInt28%, TmpStr$
        END IF
      NEXT Idx8%
    END IF
  END IF
  IF TmpVal24% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The " + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "has captured the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx4%, TmpStr$
    IF CurVcr.RightRace > 0 AND CurVcr.RightRace < 12 THEN
      SharedInt41%(CurVcr.RightRace) = SharedInt41%(CurVcr.RightRace) + 1
    END IF
    SharedInt9%(Idx4%) = SharedInt9%(Idx4%) + 40
    IF SharedInt9%(Idx4%) > 25000 THEN
      SharedInt9%(Idx4%) = 25000
    END IF
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been captured by the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
  END IF
  IF TmpVal25% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The " + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "has captured the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx5%, TmpStr$
    IF CurVcr.LeftRace > 0 AND CurVcr.LeftRace < 12 THEN
      SharedInt41%(CurVcr.LeftRace) = SharedInt41%(CurVcr.LeftRace) + 1
    END IF
    SharedInt9%(Idx5%) = SharedInt9%(Idx5%) + 40
    IF SharedInt9%(Idx5%) > 25000 THEN
      SharedInt9%(Idx5%) = 25000
    END IF
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been captured by the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToPlanetCombat - Resolve ship attacks against enemy planets and starbases
' -----------------------------------------------------------------------------
SUB RunShipToPlanetCombat
  DIM RecPos&, RecPos2&
  DIM ArrA%(500)
  PrintHostLog "Seaching For Ship To Planet Combat"
  TmpVal% = 1
  FOR Idx% = 1 TO 500
    TmpVal2% = 1001
    TmpVal3% = 0
    FOR Idx2% = 1 TO 500
      IF SharedInt26%(Idx2%) < TmpVal2% AND ShipOwn%(Idx2%) > 0 THEN
        TmpVal2% = SharedInt26%(Idx2%)
        TmpVal3% = Idx2%
      END IF
    NEXT Idx2%
    IF TmpVal3% > 0 THEN
      ArrA%(TmpVal%) = TmpVal3%
      TmpVal% = TmpVal% + 1
      SharedInt26%(TmpVal3%) = 1001
    ELSE
      EXIT FOR
    END IF
  NEXT Idx%
  FileNum% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal4%
  FOR Idx3% = 1 TO 500
    IF ArrA%(Idx3%) > 0 THEN
      TmpVal5% = ArrA%(Idx3%)
      IF ShipOwn%(TmpVal5%) > 0 THEN
        FOR Idx4% = 1 TO 500
          IF PlanX%(Idx4%) = ShipX%(TmpVal5%) AND PlanY%(Idx4%) = ShipY%(TmpVal5%) AND ShipOwn%(TmpVal5%) <> PlanOwn%(Idx4%) AND PlanOwn%(Idx4%) > 0 THEN
            GOSUB SubLoc15
          END IF
        NEXT Idx4%
      END IF
    END IF
  NEXT Idx3%
  CLOSE #FileNum%
  EXIT SUB
SubLoc15:
  CurBaseId% = TmpVal5%
  LoadShipRec
  CurPlanetId% = Idx4%
  LoadPlanetRec
  TmpVal6% = 0
  IF BaseOwn%(Idx4%) > 0 THEN
    TmpVal6% = 1
  END IF
  IF TmpVal6% = 1 THEN
    TurnNum% = Idx4%
    LoadBaseRec
  END IF
  TmpVal3% = 0
  IF CurShip.PrimaryEnemy = CurPlanet.Owner THEN
    TmpVal3% = 1
  END IF
  IF CurShip.Mission = 4 THEN
    TmpVal3% = 1
  END IF
  IF CurShip.FriendlyCode = CurPlanet.FriendlyCode THEN
    TmpVal3% = 0
  END IF
  IF CurShip.Neutronium = 0 THEN
    TmpVal3% = 0
  END IF
  TmpVal7% = 0
  IF CurShip.Owner = 10 AND HostCfg.PlanetsAttackRebels = 0 THEN
    TmpVal7% = 1
  END IF
  IF CurShip.Owner = 4 AND HostCfg.PlanetsAttackKlingons = 0 THEN
    TmpVal7% = 1
  END IF
  IF CurShip.Owner = 3 AND CurShip.Neutronium < 1 AND CurShip.BeamCount > 0 THEN
    TmpVal7% = 1
  END IF
  IF CurShip.HullId = 69 AND HostCfg.AllowImperialAssault = 1 THEN
    TmpVal7% = 1
  END IF
  IF ShipClk%(TmpVal5%) = 1 THEN
    TmpVal7% = 1
  END IF
  IF TmpVal7% = 0 AND CurPlanet.FriendlyCode = "ATT" AND CurShip.Neutronium > 0 AND HostCfg.AllowPlanetsAttack = 1 THEN
    TmpVal3% = 1
  END IF
  IF TmpVal7% = 0 AND CurPlanet.FriendlyCode = "NUK" AND HostCfg.AllowPlanetsAttack = 1 THEN
    TmpVal3% = 1
  END IF
  IF PlanX%(Idx4%) <> ShipX%(TmpVal5%) OR PlanY%(Idx4%) <> ShipY%(TmpVal5%) THEN
    TmpVal3% = 0
  END IF
  IF ShipClk%(TmpVal5%) = 1 THEN
    TmpVal3% = 0
  END IF
  IF TmpVal3% = 1 THEN
    PrintHostLog "Found a ship to planet battle!"
    PrintHostLog "Making VCR file."
    RANDOMIZE TIMER
    CurVcr.Seed = RND * 110 + 1
    CurVcr.Signature = CurPlanet.Temp
    CurVcr.RightTemp = 1
    LoadHullSpec CurShip.HullId
    CurVcr.BattleType = CurHull.Mass
    CurVcr.LeftPic = CurHull.PicId
    CurVcr.LeftName = CurShip.ShipName
    CurVcr.LeftDamage = CurShip.Damage
    CurVcr.LeftCrew = CurShip.Crew
    CurVcr.LeftId = CurShip.ShipId
    CurVcr.LeftRace = CurShip.Owner
    CurVcr.LeftHull = CurShip.BeamType
    CurVcr.LeftBeamType = CurShip.BeamCount
    CurVcr.LeftBeamCount = CurShip.Bays
    IF CurShip.FriendlyCode = "NTP" THEN
      CurVcr.LeftBeamCount = 0
    END IF
    CurVcr.LeftBays = CurShip.TorpType
    CurVcr.LeftTorpType = CurShip.Ammo
    CurVcr.LeftAmmo = CurShip.TorpCount
    IF CurShip.FriendlyCode = "NTP" THEN
      CurVcr.LeftAmmo = 0
    END IF
    CurVcr.RightDamage = 0
    TmpVal8% = CurPlanet.Defense
    TmpVal9% = SQR(CurPlanet.Defense / 2!)
    TmpVal10% = 0
    TmpVal11% = 0
    TmpVal12% = 0
    IF TmpVal6% = 1 THEN
      TmpVal10% = CurBase.Fighters
      TmpVal11% = CurBase.Defense
      IF TmpVal9% < CurBase.BeamTech THEN
        TmpVal9% = CurBase.BeamTech
      END IF
      TmpVal12% = CurBase.Damage
    END IF
    IF TmpVal9% < 1 THEN
      TmpVal9% = 1
    END IF
    CurVcr.RightBeamCount = SQR(TmpVal8%)
    IF TmpVal10% > 0 THEN
      CurVcr.RightBeamCount = CurVcr.RightBeamCount + 5
    END IF
    CurVcr.RightTorpType = SQR(TmpVal8%) + TmpVal10%
    CurVcr.RightBays = 0
    CurVcr.RightAmmo = 0
    CurVcr.RightCrew = CurVcr.RightTorpType
    TmpVal13% = TmpVal11% + TmpVal8%
    CurVcr.RightBeamType = SQR(TmpVal13% / 3!)
    IF CurVcr.RightBeamType > 10 THEN
      CurVcr.RightBeamType = 10
    END IF
    IF TmpVal9% > 10 THEN
      TmpVal9% = 10
    END IF
    CurVcr.RightHull = TmpVal9%
    CurVcr.RightName = GetPlanetName$(Idx4%)
    CurVcr.LeftMass = TmpVal13% + 100
    CurVcr.RightId = Idx4%
    CurVcr.RightRace = PlanOwn%(Idx4%)
    CurVcr.RightPic = 1
    CurVcr.LeftShields = SharedInt10%(TmpVal5%)
    CurVcr.RightShields = SharedInt11%(Idx4%)
    TmpVal14% = 100 - CurVcr.LeftDamage
    IF CurVcr.LeftShields > TmpVal14% THEN
      CurVcr.LeftShields = TmpVal14%
    END IF
    IF CurVcr.LeftRace <> 1 OR HostCfg.AllowFedCrewBonus <> 1 THEN
      TmpVal15% = 10 - CurVcr.LeftDamage \ 10
      IF CurVcr.LeftRace = 2 THEN
        TmpVal15% = 15 - CurVcr.LeftDamage \ 10
      END IF
      IF TmpVal15% < 0 THEN
        TmpVal15% = 0
      END IF
      IF CurVcr.LeftBeamCount > TmpVal15% THEN
        CurVcr.LeftBeamCount = TmpVal15%
      END IF
      IF CurVcr.LeftAmmo > TmpVal15% THEN
        CurVcr.LeftAmmo = TmpVal15%
      END IF
      IF CurVcr.LeftBeamType > TmpVal15% THEN
        CurVcr.LeftBeamType = TmpVal15%
      END IF
    END IF
    IF HostCfg.AllowFedCrewBonus = 1 AND CurVcr.LeftRace = 1 THEN
      IF CurVcr.LeftBeamCount > 0 THEN
        CurVcr.LeftBeamCount = CurVcr.LeftBeamCount + 3
      END IF
      CurVcr.BattleType = CurVcr.BattleType + 50
      CurVcr.LeftShields = CurVcr.LeftShields + 25
      IF CurVcr.LeftShields > 100 THEN
        CurVcr.LeftShields = 100
      END IF
    END IF
    RecPos2& = 100&
    TmpVal4% = TmpVal4% + 1
    RecPos3& = TmpVal4%
    RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
    PUT #FileNum%, RecPos&, CurVcr
    PUT #FileNum%, 1&, TmpVal4%
    PRINT "Checking Battle Outcome ";
    SimCombatBattle CurVcr
    PrintHostLog ""
    SharedInt10%(TmpVal5%) = CurVcr.LeftShields
    SharedInt11%(Idx4%) = CurVcr.RightShields
    TmpVal12% = TmpVal12% + CurVcr.RightDamage
    IF TmpVal6% = 1 THEN
      CurBase.Damage = TmpVal12%
      IF TmpVal12% > 100 THEN
        BaseOwn%(Idx4%) = 0
        CurBase.Owner = 0
      END IF
    END IF
    TmpVal16% = 0
    TmpVal17% = 0
    TmpVal18% = 0
    CurShip.Damage = CurVcr.LeftDamage
    CurShip.Ammo = CurVcr.LeftTorpType
    CurShip.Crew = CurVcr.LeftCrew
    SaveShipRec
    TmpSng! = CurVcr.RightDamage
    TmpSng2! = (100 - TmpSng!) / 100
    CurPlanet.Defense = CurPlanet.Defense * TmpSng2!
    TmpVal19% = CurVcr.RightCrew - CurVcr.RightTorpType
    IF TmpVal6% = 1 THEN
      TmpVal20% = CurBase.Fighters
      TmpVal20% = TmpVal20% - TmpVal19%
      IF TmpVal20% < 0 THEN
        TmpVal19% = ABS(TmpVal20%)
        CurBase.Fighters = 0
      ELSE
        CurBase.Fighters = CurBase.Fighters - TmpVal19%
        TmpVal19% = 0
      END IF
      CurBase.Defense = CurBase.Defense * TmpSng2!
      CurBase.HullTech = CurBase.HullTech * TmpSng2!
      CurBase.BeamTech = CurBase.BeamTech * TmpSng2!
      CurBase.TorpTech = CurBase.TorpTech * TmpSng2!
      CurBase.EngineTech = CurBase.EngineTech * TmpSng2!
      IF CurBase.HullTech < 1 THEN
        CurBase.HullTech = 1
      END IF
      IF CurBase.BeamTech < 1 THEN
        CurBase.BeamTech = 1
      END IF
      IF CurBase.TorpTech < 1 THEN
        CurBase.TorpTech = 1
      END IF
      IF CurBase.EngineTech < 1 THEN
        CurBase.EngineTech = 1
      END IF
    END IF
    CurPlanet.Defense = CurPlanet.Defense - TmpVal19%
    IF CurPlanet.Defense < 1 THEN
      CurPlanet.Defense = 0
    END IF
    IF CurVcr.LeftDamage > 99 THEN
      TmpVal18% = 1
      ShipOwn%(TmpVal5%) = 0
      CurShip.Owner = 0
      CurShip.Mission = 0
      CurShip.PrimaryEnemy = 0
      CurPlanet.ColHappy = CurPlanet.ColHappy - 10
    ELSE
      IF CurVcr.LeftCrew < 1 THEN
        TmpVal18% = 1
        ShipOwn%(TmpVal5%) = 0
        CurShip.Owner = 0
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      ELSE
        IF CurVcr.RightDamage > 99 THEN
          TmpVal17% = 1
          PlanOwn%(Idx4%) = CurVcr.LeftRace
          CurPlanet.Owner = CurVcr.LeftRace
          BaseOwn%(Idx4%) = 0
          CurBase.Owner = 0
          CurPlanet.ColClans = 1&
        END IF
      END IF
    END IF
    IF CurVcr.RightDamage > 99 THEN
      TmpVal17% = 1
      PlanOwn%(Idx4%) = CurVcr.LeftRace
      CurPlanet.Owner = CurVcr.LeftRace
      BaseOwn%(Idx4%) = 0
      CurBase.Owner = 0
      CurPlanet.ColClans = 1&
      IF CurPlanet.NativeClans > 0& THEN
        CurPlanet.NativeHappy = CurPlanet.NativeHappy - 20
        CurPlanet.NativeClans = CurPlanet.NativeClans * .75#
      END IF
    END IF
    SaveShipRec
    SavePlanetRec
    IF TmpVal6% = 1 THEN
      TurnNum% = Idx4%
      SaveBaseRec
    END IF
    GOSUB SubLoc16
  END IF
  RETURN
SubLoc16:
  IF TmpVal17% = 0 AND TmpVal16% = 0 AND TmpVal18% = 0 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + "Has attacked" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + " planet." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", CurVcr.LeftId, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been attacked" + SharedVar2
    TmpStr$ = TmpStr$ + "by the " + GetRaceName$(CurVcr.LeftRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + "starship " + CurVcr.LeftName + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
  END IF
  IF TmpVal18% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + "has been destroyed by" + SharedVar2
    TmpStr$ = TmpStr$ + "the defense systems on" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + " planet." + SharedVar2
    IF CurVcr.LeftRace = 2 AND CurVcr.LeftDamage <= 150 THEN
      TmpStr$ = TmpStr$ + "The planet's tidal forces" + SharedVar2
      TmpStr$ = TmpStr$ + "ripped our ship apart, before" + SharedVar2
      TmpStr$ = TmpStr$ + "we could get away." + SharedVar2
      TmpStr$ = TmpStr$ + "We exploded with : " + STR$(CurVcr.LeftDamage) + "%" + SharedVar2
      TmpStr$ = TmpStr$ + "hull damage." + SharedVar2
    END IF
    SendPlayerMsg CurVcr.LeftRace, "f0", CurVcr.LeftId, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The defense systems on" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "have destroyed the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
    TmpStr$ = "<< Long Range Sensors >>" + SharedVar2
    TmpStr$ = TmpStr$ + "Distress call and explosion" + SharedVar2
    TmpStr$ = TmpStr$ + "detected from a starship at:" + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(PlanX%(Idx4%)) + " ," + STR$(PlanY%(Idx4%)) + " )" + SharedVar2
    TmpStr$ = TmpStr$ + "The name of the ship was the: " + SharedVar2
    TmpStr$ = TmpStr$ + CurVcr.LeftName + SharedVar2
    SharedInt28% = SharedInt28% + 1
    IF SharedInt28% <= 50 THEN
      FOR Idx5% = 1 TO 11
        IF CurVcr.LeftRace <> Idx5% AND CurVcr.RightRace <> Idx5% AND SharedInt16%(Idx5%) = 1 THEN
          SendPlayerMsg Idx5%, "x0", SharedInt28%, TmpStr$
        END IF
      NEXT Idx5%
    END IF
  END IF
  IF TmpVal16% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The defense systems on " + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "have captured the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been captured by the" + SharedVar2
    TmpStr$ = TmpStr$ + "defense systems on the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + " planet" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + "." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "e0", CurVcr.LeftId, TmpStr$
  END IF
  IF TmpVal17% = 1 THEN
    TmpStr$ = "<<< Fleet Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + "The " + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + "has taken over the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + " planet" + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + "." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
    TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "Has been taken over by the" + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + " ship" + SharedVar2
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' FormatIonStormMsg - Format ion storm warning message with nearest planet distance
' -----------------------------------------------------------------------------
SUB FormatIonStormMsg (TextArg$, Arg%)
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  TextArg$ = ""
  IF SharedInt34%(Arg%) >= 150 THEN
    TextArg$ = "ION Storm" + SharedVar2
    TextArg$ = TextArg$ + GetStormName$(Arg%) + SharedVar2
  ELSE
    TextArg$ = "Ion Disturbance" + SharedVar2
    TextArg$ = TextArg$ + "ID Number: " + STR$(Arg%) + SharedVar2
  END IF
  TextArg$ = TextArg$ + "Centered At: (" + STR$(SharedInt31%(Arg%)) + "," + STR$(SharedInt32%(Arg%)) + ")" + SharedVar2
  RecPos& = 32000000
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    RecPos2& = PlanX%(Idx%) - SharedInt31%(Arg%)
    RecPos3& = PlanY%(Idx%) - SharedInt32%(Arg%)
    RecPos4& = RecPos3& ^ 2# + RecPos2& ^ 2#
    IF RecPos4& < RecPos& THEN
      TmpVal% = Idx%
      RecPos& = RecPos4&
    END IF
  NEXT Idx%
  TmpSng! = SharedInt31%(Arg%) - PlanX%(TmpVal%)
  TmpSng2! = SharedInt32%(Arg%) - PlanY%(TmpVal%)
  IF ABS(TmpSng!) >= 1! THEN
    TmpSng3! = ATN(ABS(TmpSng2!) / ABS(TmpSng!)) * 57.296
  ELSE
    TmpSng3! = 90
  END IF
  IF TmpSng! >= 0! THEN
    IF TmpSng2! >= 0! THEN
      TmpVal2% = 90 - TmpSng3!
    ELSE
      TmpVal2% = TmpSng3! + 90
    END IF
  ELSE
    IF TmpSng2! >= 0! THEN
      TmpVal2% = TmpSng3! + 270
    ELSE
      TmpVal2% = 270 - TmpSng3!
    END IF
  END IF
  IF TmpVal2% > 337.5 THEN
    TmpStr$ = "North"
  END IF
  IF TmpVal2% <= 22.5 THEN
    TmpStr$ = "North"
  END IF
  IF TmpVal2% > 22.5 AND TmpVal2% <= 67.5 THEN
    TmpStr$ = "Northeast"
  END IF
  IF TmpVal2% > 67.5 AND TmpVal2% <= 112.5 THEN
    TmpStr$ = "East"
  END IF
  IF TmpVal2% > 112.5 AND TmpVal2% <= 157.5 THEN
    TmpStr$ = "Southeast"
  END IF
  IF TmpVal2% > 157.5 AND TmpVal2% <= 202.5 THEN
    TmpStr$ = "South"
  END IF
  IF TmpVal2% > 202.5 AND TmpVal2% <= 247.5 THEN
    TmpStr$ = "Southwest"
  END IF
  IF TmpVal2% > 247.5 AND TmpVal2% <= 292.5 THEN
    TmpStr$ = "West"
  END IF
  IF TmpVal2% > 292.5 AND TmpVal2% <= 337.5 THEN
    TmpStr$ = "Northwest"
  END IF
  RecPos& = SQR(ABS(RecPos&)) * SGN(RecPos&)
  TextArg$ = TextArg$ + TmpStr$ + " of " + GetPlanetName$(TmpVal%) + SharedVar2
  TextArg$ = TextArg$ + "Planet ID Number " + STR$(TmpVal%) + SharedVar2
  TextArg$ = TextArg$ + STR$(RecPos&) + " LY from planet" + SharedVar2
  TextArg$ = TextArg$ + "Voltage :" + STR$(SharedInt34%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + "Heading :" + STR$(SharedInt36%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + "Speed   :  Warp" + STR$(SharedInt35%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + "Radius  :" + STR$(SharedInt33%(Arg%)) + SharedVar2
  SELECT CASE SharedInt34%(Arg%)
  CASE IS < 50
    TmpStr2$ = "  Level 1"
    TmpStr3$ = "  Harmless"
  CASE IS < 100
    TmpStr2$ = "  Level 2"
    TmpStr3$ = "  Moderate"
  CASE IS < 150
    TmpStr2$ = "  Level 3"
    TmpStr3$ = "  Strong"
  CASE IS < 200
    TmpStr2$ = "  Level 4"
    TmpStr3$ = "  Dangerous"
  CASE IS < 500
    TmpStr2$ = "  Level 5"
    TmpStr3$ = "  Very DANGEROUS!"
  END SELECT
  TextArg$ = TextArg$ + "Class :" + TmpStr2$ + SharedVar2
  TextArg$ = TextArg$ + TmpStr3$ + SharedVar2
  IF SharedInt34%(Arg%) MOD 2 = 1 THEN
    TextArg$ = TextArg$ + "System is growing" + SharedVar2
  ELSE
    TextArg$ = TextArg$ + "System is weakening" + SharedVar2
  END IF
END SUB

' -----------------------------------------------------------------------------
' IsRegisteredHost% - Check host registration status
' -----------------------------------------------------------------------------
FUNCTION IsRegisteredHost%
  IsRegisteredHost% = 0
  IF CurShipId% > 11 OR CurShipId% < 1 THEN
    EXIT FUNCTION
  END IF
  IF LEFT$(SharedVar3(CurShipId%), 21) = LEFT$("VGA Planets shareware", 21) THEN
    IsRegisteredHost% = 1
  END IF
  StrBuf$ = STRING$(25, 0)
  IF SharedVar3(CurShipId%) = StrBuf$ THEN
    IsRegisteredHost% = 0
  END IF
END FUNCTION

' -----------------------------------------------------------------------------
' RunPlanetUnloads - Execute ship cargo unloads and ground combat invasions on planets
' -----------------------------------------------------------------------------
SUB RunPlanetUnloads
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&, RecPos3&, RecPos4&
  PrintHostLog "Unloading elements to planet"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      TmpVal2% = CurShip.UnloadTarget
      IF CurShip.Neutronium > 0 OR CurShip.UnloadNeut > 0 THEN
        IF TmpVal2% > 0 AND TmpVal2% < 501 THEN
          CurPlanetId% = TmpVal2%
          IF PlanX%(CurPlanetId%) = ShipX%(Idx&) AND PlanY%(CurPlanetId%) = ShipY%(Idx&) THEN
            LoadPlanetRec
            IF CurPlanet.ColClans > 250000 THEN
              CurPlanet.ColClans = 250000
            END IF
            IF CurPlanet.Owner = 0 THEN
              CurPlanet.ColClans = 0&
            END IF
            IF CurPlanet.Owner <> CurShip.Owner AND CurShip.UnloadClans > 0 THEN
              IF CurShip.HullId = 69 AND CurShip.UnloadClans >= 10 AND HostCfg.AllowImperialAssault = 1 THEN
                IF CurShip.Damage = 0 THEN
                  CurPlanet.ColClans = CurShip.UnloadClans
                  CurShip.UnloadClans = 0
                  CurPlanet.Defense = 0
                  TmpStr$ = "<<< Planetside Message >>>" + SharedVar2 + SharedVar2
                  TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + " assault troops" + SharedVar2
                  TmpStr$ = TmpStr$ + "have secured" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  TmpStr$ = TmpStr$ + "Planet ID #" + STR$(TmpVal2%) + SharedVar2
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = TmpStr$ + "We have defeated" + SharedVar2
                    TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + " forces!" + SharedVar2
                  ELSE
                    TmpStr$ = TmpStr$ + "We have set up camp." + SharedVar2
                  END IF
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = "<<< Distress Call >>>" + SharedVar2 + SharedVar2
                    TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + "have been massacred by" + SharedVar2
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + SharedVar2
                    TmpStr$ = TmpStr$ + "Assault troops!" + SharedVar2
                    TmpStr$ = TmpStr$ + "The colonists did not" + SharedVar2
                    TmpStr$ = TmpStr$ + "have a chance" + SharedVar2
                    TmpStr$ = TmpStr$ + "against the might of" + SharedVar2
                    TmpStr$ = TmpStr$ + "the Star Destroyer" + SharedVar2
                    TmpStr$ = TmpStr$ + "parked in orbit." + SharedVar2
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                  CurPlanet.Owner = CurShip.Owner
                  PlanOwn%(TmpVal2%) = CurShip.Owner
                  IF BaseOwn%(TmpVal2%) > 0 THEN
                    TurnNum% = TmpVal2%
                    LoadBaseRec
                    CurBase.Owner = CurShip.Owner
                    BaseOwn%(TmpVal2%) = CurShip.Owner
                    FOR Idx2% = 1 TO 20
                      CurBase.HullStock(Idx2%) = 0
                    NEXT Idx2%
                    CurBase.BuildHull = 0
                    CurBase.BuildEngine = 0
                    CurBase.BuildBeamCount = 0
                    CurBase.BuildTorpType = 0
                    CurBase.BuildTorpCount = 0
                    CurBase.BuildUnused = 0
                    SaveBaseRec
                  END IF
                ELSE
                  TmpStr$ = "<<< ASSAULT FAILURE >>>" + SharedVar2
                  TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
                  TmpStr$ = TmpStr$ + "ID: " + STR$(Idx&) + SharedVar2
                  TmpStr$ = TmpStr$ + "Our assault transporter" + SharedVar2
                  TmpStr$ = TmpStr$ + "has been damaged." + SharedVar2
                  TmpStr$ = TmpStr$ + "We have: " + STR$(CurShip.Damage) + "% damage" + SharedVar2
                  TmpStr$ = TmpStr$ + "It must be repaired before" + SharedVar2
                  TmpStr$ = TmpStr$ + "We make our final assault on" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner <> CurShip.Owner THEN
                    TmpStr$ = "<<< Intercepted Message >>>" + SharedVar2 + TmpStr$
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                END IF
              ELSE
                IF CurPlanet.Owner > 0 THEN
                  RecPos3& = CurShip.UnloadClans
                  RecPos3& = HostCfg.GroundKillRatio(CurShip.Owner) * RecPos3&
                  RecPos4& = CurPlanet.ColClans
                  RecPos4& = HostCfg.GroundDefRatio(CurPlanet.Owner) * RecPos4&
                  RecPos4& = RecPos4& * (CurPlanet.Defense / 20! + 1)
                  IF RecPos3& > RecPos4& THEN
                    RecPos3& = RecPos3& - RecPos4&
                    CurShip.UnloadClans = RecPos3& / HostCfg.GroundKillRatio(CurShip.Owner)
                    CurPlanet.ColClans = 0&
                  ELSE
                    RecPos4& = RecPos4& - RecPos3&
                    RecPos4& = RecPos4& / (CurPlanet.Defense / 20! + 1)
                    CurPlanet.ColClans = RecPos4& / HostCfg.GroundDefRatio(CurPlanet.Owner)
                    CurShip.UnloadClans = 0
                  END IF
                END IF
                IF CurShip.UnloadClans > CurPlanet.ColClans THEN
                  TmpStr$ = "<<< Planetside Message >>>" + SharedVar2 + SharedVar2
                  TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = TmpStr$ + "have defeated" + SharedVar2
                    TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + " forces!" + SharedVar2
                  ELSE
                    TmpStr$ = TmpStr$ + "set up house keeping." + SharedVar2
                  END IF
                  TmpStr$ = TmpStr$ + "We are now in control of" + SharedVar2
                  TmpStr$ = TmpStr$ + "the planet." + SharedVar2
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = "<<< Distress Call >>>" + SharedVar2 + SharedVar2
                    TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + "have been massacred by" + SharedVar2
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + " forces" + SharedVar2
                    TmpStr$ = TmpStr$ + "living on the planet." + SharedVar2
                    TmpStr$ = TmpStr$ + "The colonists fought hard..." + SharedVar2
                    TmpStr$ = TmpStr$ + "...but to no avail." + SharedVar2
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                  CurShip.UnloadClans = CurShip.UnloadClans - CurPlanet.ColClans
                  CurPlanet.Owner = CurShip.Owner
                  PlanOwn%(TmpVal2%) = CurShip.Owner
                  IF BaseOwn%(TmpVal2%) > 0 THEN
                    TurnNum% = TmpVal2%
                    LoadBaseRec
                    CurBase.Owner = CurShip.Owner
                    BaseOwn%(TmpVal2%) = CurShip.Owner
                    FOR Idx2% = 1 TO 20
                      CurBase.HullStock(Idx2%) = 0
                    NEXT Idx2%
                    CurBase.BuildHull = 0
                    CurBase.BuildEngine = 0
                    CurBase.BuildBeamCount = 0
                    CurBase.BuildTorpType = 0
                    CurBase.BuildTorpCount = 0
                    CurBase.BuildUnused = 0
                    SaveBaseRec
                  ELSE
                    BaseOwn%(TmpVal2%) = 0
                  END IF
                ELSE
                  CurPlanet.ColClans = CurPlanet.ColClans - CurShip.UnloadClans
                  CurShip.UnloadClans = 0
                  TmpStr$ = "<<< Distress Call >>>" + SharedVar2 + SharedVar2
                  TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  TmpStr$ = TmpStr$ + "have been massacred by" + SharedVar2
                  TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + " forces" + SharedVar2
                  TmpStr$ = TmpStr$ + "living on the planet." + SharedVar2
                  TmpStr$ = TmpStr$ + "The colonists fought hard..." + SharedVar2
                  TmpStr$ = TmpStr$ + "...but to no avail." + SharedVar2
                  SendPlayerMsg CurShip.Owner, "p0", TmpVal2%, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = "<<< Distress Call >>>" + SharedVar2 + SharedVar2
                    TmpStr$ = TmpStr$ + "The colonists on" + SharedVar2
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + "have been attacked by" + SharedVar2
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + " ground forces." + SharedVar2
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                END IF
              END IF
            END IF
            IF CurPlanet.Owner <> CurShip.Owner AND CurPlanet.Owner > 0 THEN
              TmpStr$ = "<<< Planetary Message >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(TmpVal2%) + SharedVar2
              TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2 + " is using transporters" + SharedVar2
              TmpStr$ = TmpStr$ + "to beam down cargo" + SharedVar2
              IF CurShip.UnloadNeut > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadNeut) + " KT neutronium" + SharedVar2
              END IF
              IF CurShip.UnloadTrit > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadTrit) + " KT tritanium" + SharedVar2
              END IF
              IF CurShip.UnloadDur > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadDur) + " KT duranium" + SharedVar2
              END IF
              IF CurShip.UnloadMoly > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadMoly) + " KT molybdenum" + SharedVar2
              END IF
              IF CurShip.UnloadSupp > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadSupp) + " KT supplies" + SharedVar2
              END IF
              SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
            END IF
            CurPlanet.SurfNeut = CurShip.UnloadNeut + CurPlanet.SurfNeut
            CurPlanet.SurfTrit = CurShip.UnloadTrit + CurPlanet.SurfTrit
            CurPlanet.SurfDur = CurShip.UnloadDur + CurPlanet.SurfDur
            CurPlanet.SurfMoly = CurShip.UnloadMoly + CurPlanet.SurfMoly
            CurPlanet.ColClans = CurShip.UnloadClans + CurPlanet.ColClans
            CurPlanet.Supplies = CurShip.UnloadSupp + CurPlanet.Supplies
            SavePlanetRec
          END IF
        END IF
      ELSE
        CurShip.Molybdenum = CurShip.Molybdenum + CurShip.UnloadMoly
        CurShip.Tritanium = CurShip.Tritanium + CurShip.UnloadTrit
        CurShip.Duranium = CurShip.Duranium + CurShip.UnloadDur
        CurShip.Colonists = CurShip.Colonists + CurShip.UnloadClans
        CurShip.Supplies = CurShip.Supplies + CurShip.UnloadSupp
      END IF
      CurShip.UnloadNeut = 0
      CurShip.UnloadTarget = 0
      CurShip.UnloadTrit = 0
      CurShip.UnloadDur = 0
      CurShip.UnloadMoly = 0
      CurShip.UnloadClans = 0
      CurShip.UnloadSupp = 0
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      PUT #TmpVal%, RecPos&, CurShip
    END IF
  NEXT Idx&
END SUB
