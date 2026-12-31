' =============================================================================
' HOSTII.BAS - VGA Planets Host 3.22.047 Turn Processing & Combat Module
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
DECLARE SUB ChecksumPlanetRec (LongArg&)
DECLARE SUB ChecksumShipRec (LongArg&)
DECLARE SUB FlushMsgBuffer (Arg%)
DECLARE SUB AppendMsgBuffer (TextArg$)
DECLARE SUB WritePlayerMsg (Arg%, TextArg$)
DECLARE SUB CountPlayerMsgs (Arg%)
DECLARE FUNCTION IsAlly% (Arg%, Arg2%)
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE FUNCTION ShipRaceSuffix$ (Arg%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec ()
DECLARE SUB UpdateAllianceBit (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB SavePlanetRec ()
DECLARE SUB SaveShipRec ()
DECLARE FUNCTION GetStormName$ (Arg%)
DECLARE SUB SimCombatBattle (Param AS VcrRec)
DECLARE SUB CheckTrnIntRange (Arg%)
DECLARE SUB CheckTrnLongRange (LongArg&)
DECLARE SUB ProcessTurnFile (LongArg&)
DECLARE SUB ProcessExtendedTrn (LongArg&)
DECLARE SUB GenerateResultFiles ()
DECLARE SUB RunSpecialMissions ()
DECLARE SUB UpdateGenTimestamp (TextArg$)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB RunPlanetaryProd ()
DECLARE SUB RunShipToPlanetCombat ()
DECLARE SUB FormatIonStormMsg (TextArg$, Arg%)
DECLARE FUNCTION GetLangStr$ (Arg%)
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB RunPlanetUnloads ()
DECLARE FUNCTION CalcShipMassLong& (Arg%, Arg2%)
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED UnusedSlot8%, SharedInt47%, TargetList() AS TargetRec, SharedInt2%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt6%()
COMMON SHARED ShipClk%(), SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), SharedInt12%(), SharedInt13%(), SharedInt14%()
COMMON SHARED SharedInt15%(), SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), Cfg AS HostConfigRec, SharedInt21%()
COMMON SHARED SharedInt22%(), MOwn%(), SharedLong17&(), SharedVar() AS STRING * 3, MFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt25%(), SharedInt26%(), SharedInt27%, SharedInt28%(), SharedInt29%(), SharedInt30%()
COMMON SHARED SharedInt31%(), SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%()
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, SharedInt39%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt40%()
COMMON SHARED CurUfo AS UfoRec, SharedInt48%, SharedVar9() AS STRING * 3, SharedInt41%(), SharedInt42%(), SharedInt43%(), SharedInt44%(), SharedInt45%()
COMMON SHARED UnusedSlot9%, UnusedSlot10%, SharedInt46%()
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

' -----------------------------------------------------------------------------
' CheckTrnIntRange - Validate integer command parameter from .TRN file
' -----------------------------------------------------------------------------
SUB CheckTrnIntRange (Arg%)
  IF Arg% <= 10000 THEN GOTO LocLbl
  TmpStr$ = GetLangStr$(284) + STR$(CurShipId%) + GetLangStr$(285)
  WriteErrorLog TmpStr$
  Arg% = 0
LocLbl:
  IF Arg% < 0 THEN
    TmpStr$ = GetLangStr$(286) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    Arg% = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' CheckTrnLongRange - Validate long integer command parameter from .TRN file
' -----------------------------------------------------------------------------
SUB CheckTrnLongRange (LongArg&)
  IF LongArg& <= 1000000000 THEN GOTO LocLbl2
  TmpStr$ = GetLangStr$(287) + STR$(CurShipId%) + GetLangStr$(285)
  WriteErrorLog TmpStr$
  LongArg& = 0&
LocLbl2:
  IF LongArg& < 0& THEN
    TmpStr$ = GetLangStr$(288) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    LongArg& = 0&
  END IF
END SUB

' -----------------------------------------------------------------------------
' ProcessTurnFile - Decode and apply all commands from a player's PLAYER*.TRN
' -----------------------------------------------------------------------------
SUB ProcessTurnFile (LongArg&)
  DIM RecPos&, RecPos2&, RecPos3&, FixedBuf AS STRING * 1, RecPos4&, Spare%, Spare2%, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  RecPos3& = 0&
  IF LongArg& > 5000& THEN
    EXIT SUB
  END IF
  RecPos2& = (LongArg& - 1&) * 4& + 30&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  IF LOF(FileNum%) < RecPos2& THEN
    TmpStr$ = GetLangStr$(289) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    TmpStr$ = GetLangStr$(290)
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  GET #FileNum%, RecPos2&, RecPos&
  IF LOF(FileNum%) < RecPos& THEN
    TmpStr$ = GetLangStr$(291) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    TmpStr$ = GetLangStr$(290)
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  IF RecPos& = 0& THEN
    TmpStr2$ = GetLangStr$(292) + STR$(LongArg&) + GetLangStr$(293)
    WriteErrorLog TmpStr2$
    TmpStr$ = GetLangStr$(294)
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
      TmpStr2$ = GetLangStr$(295) + STR$(CurBaseId%) + GetLangStr$(296) + STR$(CurShipId%)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum%
      EXIT SUB
    END IF
  CASE IS <= 39
    CurPlanetId% = TmpVal2%
    IF SharedInt13%(CurPlanetId%) <> CurShipId% THEN
      PrintHostLog "OPP " + STR$(TmpVal%)
      TmpStr2$ = GetLangStr$(297) + STR$(TmpVal2%) + GetLangStr$(296) + STR$(CurShipId%)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum%
      EXIT SUB
    END IF
  CASE IS <= 59
    TurnNum% = TmpVal2%
    IF SharedInt14%(TurnNum%) <> CurShipId% THEN
      PrintHostLog "OPP " + STR$(TmpVal%)
      TmpStr2$ = GetLangStr$(298) + STR$(TmpVal2%) + GetLangStr$(296) + STR$(CurShipId%)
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
    TmpStr2$ = GetLangStr$(299) + STR$(CurShipId%) + GetLangStr$(285)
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
    IF LCASE$(MID$(TmpStr3$, 1, 2)) = "ff" THEN
      TmpVal5% = INSTR("123456789ab", LCASE$(MID$(TmpStr3$, 3, 1)))
      IF MID$(TmpStr3$, 1, 2) = "FF" THEN
        IF TmpVal5% > 0 THEN
          UpdateAllianceBit CurShipId%, TmpVal5%, 1, 1
        END IF
      ELSEIF TmpVal5% > 0 THEN
        UpdateAllianceBit CurShipId%, TmpVal5%, 1, 0
      END IF
    END IF
    IF LCASE$(MID$(TmpStr3$, 1, 2)) = "ee" THEN
      TmpVal5% = INSTR("123456789ab", LCASE$(MID$(TmpStr3$, 3, 1)))
      IF TmpVal5% > 0 THEN
        UpdateAllianceBit CurShipId%, TmpVal5%, 0, 0
      END IF
    END IF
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
    IF CurShip.Mission = 10 THEN
      SELECT CASE CurShip.HullId
      CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
      CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
      CASE ELSE
        CurShip.Mission = 0
      END SELECT
    END IF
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
    RecPos5& = CalcShipMassLong&(CurPlanet.Owner, CurPlanet.PlanetId)
    RecPos4& = CurPlanet.Mines
    GET #FileNum%, RecPos&, CurPlanet.Mines
    IF CurPlanet.Mines < RecPos4& THEN
      CurPlanet.Mines = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Mines
    IF CurPlanet.ColClans + RecPos5& < 201& THEN
      RecPos6& = CurPlanet.ColClans + RecPos5&
    ELSE
      RecPos6& = SQR(CurPlanet.ColClans + RecPos5& - 200&) + 200#
    END IF
    IF CurPlanet.Mines > RecPos6& THEN
      CurPlanet.Mines = RecPos6&
    END IF
    SavePlanetRec
  CASE 23
    LoadPlanetRec
    RecPos5& = CalcShipMassLong&(CurPlanet.Owner, CurPlanet.PlanetId)
    RecPos4& = CurPlanet.Factories
    GET #FileNum%, RecPos&, CurPlanet.Factories
    IF CurPlanet.Factories < RecPos4& THEN
      CurPlanet.Factories = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Factories
    IF CurPlanet.ColClans + RecPos5& < 101& THEN
      RecPos8& = CurPlanet.ColClans + RecPos5&
    ELSE
      RecPos8& = SQR(CurPlanet.ColClans + RecPos5& - 100&) + 100#
    END IF
    IF CurPlanet.Factories > RecPos8& THEN
      CurPlanet.Factories = RecPos8&
    END IF
    SavePlanetRec
  CASE 24
    LoadPlanetRec
    RecPos5& = CalcShipMassLong&(CurPlanet.Owner, CurPlanet.PlanetId)
    RecPos4& = CurPlanet.Defense
    GET #FileNum%, RecPos&, CurPlanet.Defense
    IF CurPlanet.Defense < RecPos4& THEN
      CurPlanet.Defense = RecPos4&
    END IF
    CheckTrnIntRange CurPlanet.Defense
    IF CurPlanet.ColClans + RecPos5& <= 50& THEN
      RecPos7& = CurPlanet.ColClans + RecPos5&
    ELSE
      RecPos7& = SQR(CurPlanet.ColClans + RecPos5& - 50&) + 50#
    END IF
    IF CurPlanet.Defense > RecPos7& THEN
      CurPlanet.Defense = RecPos7&
    END IF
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
  CASE 42
  CASE 43
  CASE 44
    LoadBaseRec
    FOR Idx2% = 1 TO 9
      RecPos4& = CurBase.EngineStock(Idx2%)
      GET #FileNum%, RecPos&, CurBase.EngineStock(Idx2%)
      IF CurBase.EngineStock(Idx2%) < RecPos4& THEN
        CurBase.EngineStock(Idx2%) = RecPos4&
      END IF
      IF CurBase.EngineStock(Idx2%) > RecPos4& THEN
        LoadEngineSpec Idx2%
        IF CurEngine.TechLevel > CurBase.EngineTech THEN
          CurBase.EngineStock(Idx2%) = 0
        END IF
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
      IF CurBase.HullStock(Idx2%) > RecPos4& THEN
        LoadHullSpec SharedInt2%(Idx2%, CurBase.Owner)
        IF CurHull.TechLevel > CurBase.HullTech THEN
          CurBase.HullStock(Idx2%) = 0
        END IF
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
      IF CurBase.BeamStock(Idx2%) > RecPos4& THEN
        LoadBeamSpec Idx2%
        IF CurBeam.TechLevel > CurBase.BeamTech THEN
          CurBase.BeamStock(Idx2%) = 0
        END IF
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
      IF CurBase.TubeStock(Idx2%) > RecPos4& THEN
        LoadTorpSpec Idx2%
        IF CurTorp.TechLevel > CurBase.TorpTech THEN
          CurBase.TubeStock(Idx2%) = 0
        END IF
      END IF
      CheckTrnIntRange CurBase.TubeStock(Idx2%)
      RecPos& = RecPos& + 2&
    NEXT Idx2%
    SaveBaseRec
  CASE 48
    LoadBaseRec
    FOR Idx2% = 1 TO 10
      RecPos4& = CurBase.TorpStock(Idx2%)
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
    IF CurBase.BaseMission < 0 THEN
      CurBase.BaseMission = 0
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
  CASE 60
    IF TmpVal3% > 700 THEN
      TmpVal3% = 700
    END IF
    GET #FileNum%, RecPos&, TmpVal6%
    IF TmpVal6% > 12 THEN
      TmpVal6% = 1
    END IF
    IF TmpVal6% < 1 THEN
      TmpVal6% = 1
    END IF
    RecPos& = RecPos& + 2&
    GET #FileNum%, RecPos&, TmpVal7%
    IF TmpVal7% > 12 THEN
      TmpVal7% = 1
    END IF
    IF TmpVal7% < 1 THEN
      TmpVal7% = 1
    END IF
    RecPos& = RecPos& + 2&
    TmpStr4$ = GetLangStr$(300) + SharedVar2
    TmpStr4$ = TmpStr4$ + GetLangStr$(268) + GetRaceName$(TmpVal6%, 1) + SharedVar2
    IF TmpVal7% <= 11 THEN
      TmpStr4$ = TmpStr4$ + GetLangStr$(301) + GetRaceName$(TmpVal7%, 1) + SharedVar2
    ELSE
      TmpStr4$ = TmpStr4$ + GetLangStr$(302) + SharedVar2
    END IF
    TmpStr$ = ""
    TmpVal8% = 0
    IF TmpVal7% <> 12 THEN
      FOR Idx2% = 1 TO TmpVal3%
        GET #FileNum%, RecPos&, FixedBuf
        IF ASC(FixedBuf) < 13 THEN
          FixedBuf = " "
        END IF
        TmpStr$ = TmpStr$ + CHR$(ASC(FixedBuf) - 13)
        RecPos& = RecPos& + 1&
      NEXT Idx2%
      IF INSTR(TmpStr$, "*w*") > 0 THEN
        TmpVal8% = 1
        TmpStr4$ = GetLangStr$(268)
        FOR Idx2% = 1 TO 20
          TmpStr4$ = TmpStr4$ + CHR$(RND * 60 + 32)
        NEXT Idx2%
      END IF
      TmpStr$ = TmpStr4$ + SharedVar2 + TmpStr$
      TmpVal9% = 0
      TmpVal10% = 0
      TmpStr5$ = ""
      FOR Idx2% = 1 TO LEN(TmpStr$)
        TmpStr3$ = MID$(TmpStr$, Idx2%, 1)
        IF TmpVal10% < 20 THEN
          IF CHR$(13) <> TmpStr3$ THEN
            TmpVal9% = TmpVal9% + 1
          ELSE
            TmpVal9% = 0
            TmpVal10% = TmpVal10% + 1
          END IF
          IF TmpVal9% = 41 THEN
            TmpStr5$ = TmpStr5$ + CHR$(13)
            TmpVal9% = 0
            TmpVal10% = TmpVal10% + 1
          END IF
          TmpStr5$ = TmpStr5$ + TmpStr3$
        END IF
      NEXT Idx2%
      IF TmpVal6% = CurShipId% THEN
        IF TmpVal8% = 1 THEN
          TmpVal6% = 0
          QueueBufferedMsg TmpVal7%, "r" + ShipRaceSuffix$(TmpVal6%), 0, TmpStr5$
        ELSE
          SendPlayerMsg TmpVal7%, "r" + ShipRaceSuffix$(TmpVal6%), 0, TmpStr5$
        END IF
      END IF
    ELSE
      IF TmpVal7% = 12 THEN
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
        TmpStr4$ = GetLangStr$(268)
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
    TmpVal11% = 0
    FOR Idx2% = 1 TO 10
      TmpVal12% = ASC(MID$(StrBuf$, Idx2%, 1))
      IF TmpVal12% > 49 THEN
        MID$(StrBuf$, Idx2%, 1) = CHR$(TmpVal12% - 50)
      ELSE
        TmpStr2$ = GetLangStr$(303) + STR$(CurShipId%)
        WriteErrorLog TmpStr2$
        TmpVal11% = 1
      END IF
    NEXT Idx2%
    IF TmpVal11% = 0 THEN
      UpdateGenTimestamp StrBuf$
    END IF
  CASE ELSE
    TmpStr2$ = GetLangStr$(304) + STR$(TmpVal%) + GetLangStr$(305)
    WriteErrorLog TmpStr2$
  END SELECT
  PUT #FileNum%, RecPos2&, RecPos3&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' ProcessExtendedTrn - Process extended turn commands and starbase/planet updates
' -----------------------------------------------------------------------------
SUB ProcessExtendedTrn (LongArg&)
  DIM RecPos&, RecPos2&, TmpVal%
  TmpVal2% = 0
  TmpVal% = 0
  IF LongArg& > 5000& THEN
    EXIT SUB
  END IF
  RecPos2& = (LongArg& - 1&) * 4& + 30&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  IF LOF(FileNum%) < RecPos2& THEN
    TmpStr$ = GetLangStr$(289) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    TmpStr$ = GetLangStr$(290)
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  GET #FileNum%, RecPos2&, RecPos&
  IF LOF(FileNum%) < RecPos& THEN
    TmpStr$ = GetLangStr$(291) + STR$(CurShipId%) + GetLangStr$(285)
    WriteErrorLog TmpStr$
    TmpStr$ = GetLangStr$(290)
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  IF RecPos& = 0& THEN
    WriteErrorLog GetLangStr$(292) + STR$(LongArg&) + GetLangStr$(293)
    TmpStr$ = GetLangStr$(294)
    WriteErrorLog TmpStr$
    CLOSE #FileNum%
    EXIT SUB
  END IF
  GET #FileNum%, RecPos&, TmpVal3%
  RecPos& = RecPos& + 2&
  GET #FileNum%, RecPos&, TmpVal4%
  RecPos& = RecPos& + 2&
  IF TmpVal3% = 29 THEN
    CurPlanetId% = TmpVal4%
    LoadPlanetRec
    GET #FileNum%, RecPos&, CurPlanet.ColClans
    CheckTrnLongRange CurPlanet.ColClans
    SavePlanetRec
  END IF
  IF TmpVal3% = 41 THEN
    TurnNum% = TmpVal4%
    LoadBaseRec
    TmpVal5% = CurBase.EngineTech
    GET #FileNum%, RecPos&, CurBase.EngineTech
    IF CurBase.EngineTech < TmpVal5% THEN
      CurBase.EngineTech = TmpVal5%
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
  END IF
  IF TmpVal3% = 42 THEN
    TurnNum% = TmpVal4%
    LoadBaseRec
    TmpVal5% = CurBase.HullTech
    GET #FileNum%, RecPos&, CurBase.HullTech
    IF CurBase.HullTech < TmpVal5% THEN
      CurBase.HullTech = TmpVal5%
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
  END IF
  IF TmpVal3% = 43 THEN
    TurnNum% = TmpVal4%
    LoadBaseRec
    TmpVal5% = CurBase.BeamTech
    GET #FileNum%, RecPos&, CurBase.BeamTech
    IF CurBase.BeamTech < TmpVal5% THEN
      CurBase.BeamTech = TmpVal5%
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
  END IF
  IF TmpVal3% = 54 THEN
    TurnNum% = TmpVal4%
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
  END IF
  CLOSE #FileNum%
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
  TmpVal12% = 49
  DIM ArrA%(500)
  DIM RecPos12&, FixedBuf AS STRING * 10, FixedBuf2 AS STRING * 10, RecPos13&, RecPos14&, RecPos15&, RecPos16&, RecPos17&, RecPos18&, RecPos19&
  DIM RecPos20&, TmpRec AS UfoRec, FileLen&, RecPos21&, RecPos22&
  TmpStr$ = GameDir$ + "player" + LTRIM$(STR$(CurShipId%)) + ".tmp"
  FileNum% = FREEFILE
  OPEN TmpStr$ FOR BINARY AS #FileNum%
  RecPos& = 97&
  RecPos9& = RecPos& + 2&
  PUT #FileNum%, TmpVal%, RecPos&
  RecPos14& = 0&
  TmpVal13% = 0
  RecPos12& = 107&
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = CurShipId% THEN
      TmpVal13% = TmpVal13% + 1
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.ShipId <> Idx% THEN
        COLOR 12
        PrintHostLog GetLangStr$(306)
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
  PUT #FileNum%, RecPos&, TmpVal13%
  RecPos2& = RecPos9&
  PUT #FileNum%, TmpVal2%, RecPos2&
  PUT #FileNum%, RecPos2&, SharedInt47%
  RecPos9& = RecPos9& + 2&
  RecPos12& = 34&
  IF SharedInt47% > 0 THEN
    FOR Idx% = 1 TO SharedInt47%
      PUT #FileNum%, RecPos9&, TargetList(Idx%)
      RecPos9& = RecPos9& + RecPos12&
    NEXT Idx%
  END IF
  RecPos3& = RecPos9&
  RecPos9& = RecPos3& + 2&
  PUT #FileNum%, TmpVal3%, RecPos3&
  TmpVal13% = 0
  RecPos12& = 85&
  FOR Idx% = 1 TO 500
    ArrA%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = CurShipId% THEN
      FOR Idx2% = 1 TO 500
        IF ShipX%(Idx%) = SharedInt11%(Idx2%) THEN
          IF ShipY%(Idx%) = SharedInt12%(Idx2%) AND SharedInt13%(Idx2%) = 0 THEN
            ArrA%(Idx2%) = 1
          END IF
        END IF
      NEXT Idx2%
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF SharedInt13%(Idx%) = CurShipId% OR ArrA%(Idx%) = 1 THEN
      TmpVal13% = TmpVal13% + 1
      CurPlanetId% = Idx%
      LoadPlanetRec
      IF CurPlanet.PlanetId <> Idx% THEN
        TmpStr2$ = GetLangStr$(307)
        WriteErrorLog TmpStr2$
        TmpStr2$ = GetLangStr$(308)
        WriteErrorLog TmpStr2$
      END IF
      IF CurPlanet.PlanetId <> Idx% THEN
        COLOR 12
        PrintHostLog GetLangStr$(309)
        COLOR 7
        BEEP
        BEEP
      END IF
      PUT #FileNum%, RecPos9&, CurPlanet
      RecPos9& = RecPos9& + RecPos12&
      ChecksumPlanetRec RecPos16&
    END IF
  NEXT Idx%
  PUT #FileNum%, RecPos3&, TmpVal13%
  RecPos4& = RecPos9&
  RecPos9& = RecPos4& + 2&
  PUT #FileNum%, TmpVal4%, RecPos4&
  TmpVal13% = 0
  RecPos12& = 156&
  FOR Idx% = 1 TO 500
    IF SharedInt14%(Idx%) > 0 AND SharedInt13%(Idx%) = CurShipId% THEN
      TmpVal13% = TmpVal13% + 1
      TurnNum% = Idx%
      LoadBaseRec
      PUT #FileNum%, RecPos9&, CurBase
      RecPos9& = RecPos9& + RecPos12&
      IF CurBase.BaseId <> Idx% THEN
        COLOR 12
        PrintHostLog GetLangStr$(310)
        COLOR 7
        BEEP
        BEEP
      END IF
      ChecksumBaseRec RecPos15&
    END IF
  NEXT Idx%
  PUT #FileNum%, RecPos4&, TmpVal13%
  CountPlayerMsgs TmpVal14%
  FlushMsgBuffer TmpVal15%
  TmpVal14% = TmpVal14% + TmpVal15%
  RecPos7& = RecPos9&
  PUT #FileNum%, TmpVal5%, RecPos7&
  PUT #FileNum%, RecPos7&, TmpVal14%
  RecPos22& = TmpVal14%
  RecPos9& = RecPos22& * 6& + RecPos9& + 3&
  TmpVal14% = TmpVal14% - TmpVal15%
  IF TmpVal14% > 0 THEN
    FOR Idx3% = 1 TO TmpVal14%
      TmpStr3$ = ""
      WritePlayerMsg Idx3%, TmpStr3$
      TmpVal16% = LEN(TmpStr3$)
      RecPos22& = Idx3%
      RecPos10& = (RecPos22& - 1&) * 6& + RecPos7& + 2&
      RecPos11& = RecPos10& + 4&
      PUT #FileNum%, RecPos10&, RecPos9&
      PUT #FileNum%, RecPos11&, TmpVal16%
      IF TmpVal16% = 0 THEN
        TmpStr2$ = GetLangStr$(311)
        WriteErrorLog TmpStr2$
      END IF
      IF TmpVal16% > 0 THEN
        PUT #FileNum%, RecPos9&, TmpStr3$
        RecPos9& = TmpVal16% + RecPos9&
      END IF
    NEXT Idx3%
  END IF
  IF TmpVal15% > 0 THEN
    PrintHostLog "Buffer Messages"
    FOR Idx3% = TmpVal14% + 1 TO TmpVal14% + TmpVal15%
      TmpStr3$ = ""
      AppendMsgBuffer TmpStr3$
      TmpVal16% = LEN(TmpStr3$)
      RecPos10& = (Idx3% - 1) * 6 + RecPos7& + 2&
      RecPos11& = RecPos10& + 4&
      PUT #FileNum%, RecPos10&, RecPos9&
      PUT #FileNum%, RecPos11&, TmpVal16%
      IF TmpVal16% = 0 THEN
        TmpStr2$ = GetLangStr$(311)
        WriteErrorLog TmpStr2$
      END IF
      IF TmpVal16% > 0 THEN
        PUT #FileNum%, RecPos9&, TmpStr3$
        RecPos9& = TmpVal16% + RecPos9&
      END IF
    NEXT Idx3%
  END IF
  RecPos5& = RecPos9&
  PUT #FileNum%, TmpVal6%, RecPos5&
  PrintHostLog GetLangStr$(312)
  RecPos20& = Cfg.ScanRange
  RecPos20& = RecPos20& * RecPos20&
  TmpVal17% = 0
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
          IF ArrA%(Idx%) = 1 AND SharedInt13%(Idx4%) = CurShipId% THEN
            RecPos17& = SharedInt11%(Idx4%) - ShipX%(Idx%)
            RecPos18& = SharedInt12%(Idx4%) - ShipY%(Idx%)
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
        IF SharedInt11%(Idx4%) = ShipX%(Idx%) AND SharedInt12%(Idx4%) = ShipY%(Idx%) THEN
          IF SharedInt13%(Idx4%) <> CurShipId% THEN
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
  PrintHostLog GetLangStr$(312)
  DIM StrBuf AS STRING * 1000
  StrBuf = STRING$(1000, 0)
  PUT #FileNum%, RecPos9&, StrBuf
  PUT #FileNum%, RecPos9& + 1000&, StrBuf
  PUT #FileNum%, RecPos9& + 2000&, StrBuf
  PUT #FileNum%, RecPos9& + 3000&, StrBuf
  PrintHostLog GetLangStr$(313)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) < 13 THEN
      IF ArrA%(Idx%) = 0 AND ShipClk%(Idx%) = 0 OR ShipOwn%(Idx%) = CurShipId% THEN
        PUT #FileNum%, RecPos9&, ShipX%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, ShipY%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, ShipOwn%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, SharedInt6%(Idx%)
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
  GET #FileNum2%, 19&, SharedInt39%
  CLOSE #FileNum2%
  TmpVal18% = 0
  FOR Idx% = 1 TO 18
    TmpVal18% = TmpVal18% + ASC(MID$(FixedBuf3, Idx%, 1))
  NEXT Idx%
  PUT #FileNum%, RecPos9&, FixedBuf3
  RecPos9& = RecPos9& + 18&
  PrintHostLog GetLangStr$(314)
  FOR Idx% = 1 TO 11
    PUT #FileNum%, RecPos9&, SharedInt16%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt17%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt18%(Idx%)
    RecPos9& = RecPos9& + 2&
    PUT #FileNum%, RecPos9&, SharedInt19%(Idx%)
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
  PUT #FileNum%, RecPos9&, SharedInt39%
  RecPos9& = RecPos9& + 2&
  PUT #FileNum%, RecPos9&, TmpVal18%
  RecPos9& = RecPos9& + 2&
  TmpVal13% = 0
  RecPos12& = 100&
  RecPos8& = RecPos9&
  PUT #FileNum%, TmpVal8%, RecPos8&
  RecPos9& = RecPos9& + 2&
  FileNum3% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum3%
  GET #FileNum3%, 1&, TmpVal19%
  FOR Idx% = 1 TO TmpVal19%
    RecPos10& = (Idx% - 1) * RecPos12& + 3&
    GET #FileNum3%, RecPos10&, CurVcr
    IF CurVcr.LeftRace = CurShipId% OR CurVcr.RightRace = CurShipId% THEN
      PUT #FileNum%, RecPos9&, CurVcr
      RecPos9& = RecPos9& + RecPos12&
      TmpVal13% = TmpVal13% + 1
    END IF
  NEXT Idx%
  CLOSE #FileNum3%
  PUT #FileNum%, RecPos8&, TmpVal13%
  IF SharedInt38%(CurShipId%) <> 0 OR LEFT$(SharedVar3(CurShipId%), 17) = "VGAP68k for Atari" THEN
    PrintHostLog GetLangStr$(315)
    TmpStr4$ = "VER3.501"
    PUT #FileNum%, TmpVal9%, TmpStr4$
    PUT #FileNum%, TmpVal10%, RecPos9&
    TmpVal20% = 0
    TmpVal21% = 12
    FOR Idx% = 1 TO 500
      IF (MFlg%(Idx%) AND CLNG(2! ^ CurShipId%)) > 0& AND (MFlg%(Idx%) AND CLNG(2! ^ 12!)) = 0& OR MOwn%(Idx%) = CurShipId% OR IsAlly%(MOwn%(Idx%), CurShipId%) = 1 THEN
        PUT #FileNum%, RecPos9&, SharedInt21%(Idx%)
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, SharedInt22%(Idx%)
        RecPos9& = RecPos9& + 2&
        RecPos11& = SharedLong17&(Idx%)
        IF RecPos11& > 0& THEN
          TmpVal22% = SQR(RecPos11&)
        END IF
        IF RecPos11& <= 0& THEN
          TmpVal22% = 0
        END IF
        PUT #FileNum%, RecPos9&, TmpVal22%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, MOwn%(Idx%)
        IF (MFlg%(Idx%) AND 1) = 1 AND MOwn%(Idx%) = 7 THEN
          PUT #FileNum%, RecPos9&, TmpVal21%
        END IF
        RecPos9& = RecPos9& + 2&
      ELSE
        PUT #FileNum%, RecPos9&, TmpVal20%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal20%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal20%
        RecPos9& = RecPos9& + 2&
        PUT #FileNum%, RecPos9&, TmpVal20%
        RecPos9& = RecPos9& + 2&
      END IF
    NEXT Idx%
    FOR Idx% = 1 TO 50
      PUT #FileNum%, RecPos9&, SharedInt30%(Idx%)
      RecPos9& = RecPos9& + 2&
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
    NEXT Idx%
    FOR Idx% = 1 TO 50
      PUT #FileNum%, RecPos9&, SharedInt28%(Idx%)
      RecPos9& = RecPos9& + 2&
      PUT #FileNum%, RecPos9&, SharedInt29%(Idx%)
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
      PrintHostLog GetLangStr$(316)
      OPEN GameDir$ + TmpStr5$ FOR BINARY AS #FileNum3%
      RecPos12& = 78&
      FOR Idx5% = 1 TO 100
        RecPos13& = (Idx5% - 1) * RecPos12& + 1&
        GET #FileNum3%, RecPos13&, CurUfo
        IF CurUfo.ColorCode > 0 THEN
          GOSUB SubLoc
          IF TmpVal23% = 1 THEN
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
        PUT #FileNum%, RecPos9&, TmpRec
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
    StrBuf2$ = ""
    TmpStr5$ = "UFO.HST"
    PUT #FileNum%, TmpVal12%, RecPos9&
    PUT #FileNum%, RecPos9&, SharedInt48%
    RecPos9& = RecPos9& + 2&
    IF SharedInt48% > 100 THEN
      PrintHostLog "Packing " + STR$(SharedInt48% - 100) + " UFO Data"
      OPEN GameDir$ + TmpStr5$ FOR BINARY AS #FileNum3%
      RecPos12& = 78&
      FOR Idx5% = 101 TO SharedInt48%
        RecPos13& = (Idx5% - 1) * RecPos12& + 1&
        GET #FileNum3%, RecPos13&, CurUfo
        IF CurUfo.ColorCode > 0 THEN
          GOSUB SubLoc
          IF TmpVal23% = 1 THEN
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
  TmpVal23% = 0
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
    IF SharedInt13%(Idx%) = CurShipId% THEN
      RecPos17& = CurUfo.PosX - SharedInt11%(Idx%)
      RecPos18& = CurUfo.PosY - SharedInt12%(Idx%)
      RecPos19& = RecPos17& * RecPos17& + RecPos18& * RecPos18&
      IF RecPos19& <= RecPos20& THEN
        TmpVal23% = 1
        EXIT FOR
      END IF
    END IF
  NEXT Idx%
  IF TmpVal23% = 0 THEN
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
          TmpVal23% = 1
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
  PrintHostLog GetLangStr$(317)
  TmpVal% = SharedInt26%(1)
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
          IF Cfg.AllowHiss = 1 THEN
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
          IF Cfg.AllowRebelGround = 1 THEN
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
      IF SharedInt11%(Idx2%) = ShipX%(Idx&) THEN
        IF SharedInt12%(Idx2%) = ShipY%(Idx&) THEN
          TmpVal2% = Idx2%
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal2% = 0 THEN
      RETURN
    END IF
    CurPlanetId% = TmpVal2%
    LoadPlanetRec
    CurPlanet.NativeHappy = CurPlanet.NativeHappy + Cfg.HissEffectRate
    CurPlanet.ColHappy = CurPlanet.ColHappy + Cfg.HissEffectRate
    IF CurPlanet.NativeHappy > 100 THEN
      CurPlanet.NativeHappy = 100
    END IF
    IF CurPlanet.ColHappy > 100 THEN
      CurPlanet.ColHappy = 100
    END IF
    SavePlanetRec
    TmpStr$ = GetLangStr$(318) + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(94) + GetPlanetName$(TmpVal2%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(319)
    SendPlayerMsg 2, "90", TmpVal2%, TmpStr$
    IF CurPlanet.NativeTax > 75 AND CurPlanet.NativeClans > 0& THEN
      TmpStr$ = GetLangStr$(326) + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(94) + GetPlanetName$(TmpVal2%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(327)
      RecPos11& = CurPlanet.NativeClans * ((170 - CurPlanet.NativeTax) / 100!)
      TmpStr$ = TmpStr$ + STR$(CurPlanet.NativeClans - RecPos11&) + GetLangStr$(332) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(333) + SharedVar2
      SendPlayerMsg 2, "90", TmpVal2%, TmpStr$
      CurPlanet.NativeClans = RecPos11&
    END IF
    IF CurPlanet.ColTax > 75 THEN
      TmpStr$ = GetLangStr$(334) + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(94) + GetPlanetName$(TmpVal2%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(335)
      RecPos11& = CurPlanet.ColClans * ((170 - CurPlanet.ColTax) / 100!)
      TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans - RecPos11&) + GetLangStr$(339) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(340) + SharedVar2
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
      IF ShipX%(Idx2%) = ShipX%(Idx&) AND ShipY%(Idx2%) = ShipY%(Idx&) AND ShipOwn%(Idx2%) <> 5 AND ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) < 13 THEN
        IF IsAlly%(5, ShipOwn%(Idx2%)) = 0 AND (Cfg.RobCloakedShips <> 0 OR ShipClk%(Idx2%) <> 1) AND RND * 100 > Cfg.RobFailOdds THEN
          CurBaseId% = Idx2%
          SWAP CurShip, TmpRec
          LoadShipRec
          SWAP CurShip, TmpRec
          TmpVal3% = 0
          TmpVal4% = 0
          TmpRec.Neutronium = TmpRec.Neutronium + TmpRec.TransferNeut
          TmpRec.TransferNeut = 0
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
          TmpStr$ = GetLangStr$(341) + SharedVar2 + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(342) + SharedVar2
          TmpStr$ = TmpStr$ + GetRaceName$(TmpRec.Owner, 3) + GetLangStr$(343) + SharedVar2
          TmpStr$ = TmpStr$ + TmpRec.ShipName + SharedVar2
          IF TmpVal3% > 0 THEN
            TmpStr$ = TmpStr$ + GetLangStr$(344) + STR$(TmpVal3%) + GetLangStr$(345) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(346) + STR$(TmpVal4%) + GetLangStr$(347) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(348) + SharedVar2
          END IF
          SendPlayerMsg 5, "90", Idx2%, TmpStr$
          TmpStr$ = GetLangStr$(349) + SharedVar2 + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(268) + TmpRec.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(350) + SharedVar2
          TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + GetLangStr$(343) + SharedVar2
          TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
          IF TmpVal3% > 0 THEN
            TmpStr$ = TmpStr$ + GetLangStr$(351) + STR$(TmpVal3% + TmpVal4%) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(352) + SharedVar2
          END IF
          SendPlayerMsg TmpRec.Owner, "s0", Idx2%, TmpStr$
        END IF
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
  RecPos10& = Cfg.DarkSenseRange
  RecPos10& = RecPos10& * RecPos10&
  FOR Idx3% = 1 TO 500
    IF SharedInt13%(Idx3%) > 0 AND SharedInt13%(Idx3%) <> 8 AND SharedInt13%(Idx3%) <> 10 THEN
      RecPos2& = ShipX%(Idx&) - SharedInt11%(Idx3%)
      RecPos3& = ShipY%(Idx&) - SharedInt12%(Idx3%)
      RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
      IF RecPos& < RecPos10& AND ArrA%(Idx3%) = 0 THEN
        TmpStr$ = GetLangStr$(353) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(354)
        TmpStr$ = TmpStr$ + GetLangStr$(356) + GetRaceName$(SharedInt13%(Idx3%), 3) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(357) + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(Idx3%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(358) + STR$(Idx3%) + SharedVar2
        CurPlanetId% = Idx3%
        LoadPlanetRec
        RecPos6& = CurPlanet.SurfNeut + CurPlanet.CoreNeut
        RecPos9& = CurPlanet.SurfMoly + CurPlanet.CoreMoly
        RecPos7& = CurPlanet.SurfTrit + CurPlanet.CoreTrit
        RecPos8& = CurPlanet.SurfDur + CurPlanet.CoreDur
        TmpStr$ = TmpStr$ + GetLangStr$(359) + SharedVar2
        TmpStr$ = TmpStr$ + "N:" + STR$(RecPos6&) + " M:" + STR$(RecPos9&) + " T:" + STR$(RecPos7&) + " D:" + STR$(RecPos8&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(360) + STR$(CurPlanet.Credits) + SharedVar2
        IF SharedInt14%(Idx3%) > 0 THEN
          TmpStr$ = TmpStr$ + GetLangStr$(361) + SharedVar2
        END IF
        SendPlayerMsg 8, "90", Idx3%, TmpStr$
        ArrA%(Idx3%) = 1
      END IF
    END IF
  NEXT Idx3%
  RETURN
SubLoc6:
  IF CurShip.Bays > 0 AND CurShip.Neutronium > 0 THEN
    IF CurShip.Owner <> 10 OR Cfg.RebelsBuildFighters <> 1 THEN
      IF CurShip.Owner <> 10 THEN GOTO LocLbl3
      GOTO LocLbl4
LocLbl3:
      IF CurShip.Owner <> 11 OR Cfg.ColoniesBuildFighters <> 1 THEN
        IF CurShip.Owner <> 11 THEN GOTO LocLbl5
        GOTO LocLbl4
LocLbl5:
        IF CurShip.Owner = 9 AND Cfg.RobotsBuildFighters = 1 OR CurShip.Owner <> 9 THEN GOTO LocLbl6
        GOTO LocLbl4
      END IF
    END IF
LocLbl6:
    IF CurShip.FriendlyCode = "lfm" THEN
      TmpVal2% = 0
      FOR Idx2% = 1 TO 500
        IF SharedInt11%(Idx2%) = ShipX%(Idx&) THEN
          IF SharedInt12%(Idx2%) = ShipY%(Idx&) THEN
            TmpVal2% = Idx2%
          END IF
        END IF
      NEXT Idx2%
      IF TmpVal2% > 0 THEN
        IF SharedInt13%(TmpVal2%) = CurShip.Owner OR IsAlly%(SharedInt13%(TmpVal2%), CurShip.Owner) = 1 THEN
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
    END IF
    TmpVal3% = 0
    DO WHILE CurShip.Tritanium >= 3 AND CurShip.Molybdenum >= 2 AND CurShip.Supplies >= 5
      CurShip.Tritanium = CurShip.Tritanium - 3
      CurShip.Molybdenum = CurShip.Molybdenum - 2
      CurShip.Supplies = CurShip.Supplies - 5
      CurShip.Ammo = CurShip.Ammo + 1
      TmpVal3% = TmpVal3% + 1
    LOOP
    TmpStr$ = GetLangStr$(362) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(363) + STR$(TmpVal3%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(364)
    IF TmpVal3% > 0 THEN
      SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
    END IF
  END IF
  RETURN
LocLbl4:
  TmpStr$ = GetLangStr$(366) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(367)
  IF CurShip.Owner <> 10 THEN
    SendPlayerMsg CurShip.Owner, "s0", INT(Idx&), TmpStr$
  END IF
  RETURN
SubLoc7:
  RETURN
SubLoc8:
  IF Cfg.AllowGamblingShips = 1 THEN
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
  RecPos& = SharedInt26%(14)
  FileLen& = LOF(RecPos&)
  PUT #RecPos&, FileLen& + 1&, TextArg$
END SUB

' -----------------------------------------------------------------------------
' RunPlanetaryProd - Execute planetary mining, factories, taxation, growth, and natives
' -----------------------------------------------------------------------------
SUB RunPlanetaryProd
  DIM Spare%, Spare2%, RecPos&, RecPos2&, RecPos3&, RecPos4&, Idx&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, RecPos10&
  PrintHostLog GetLangStr$(371)
  TmpVal% = SharedInt26%(9)
  FOR Idx& = 1 TO 500&
    IF SharedInt13%(Idx&) > 0 THEN
      RecPos4& = 85&
      RecPos3& = (Idx& - 1&) * RecPos4& + 3&
      GET #TmpVal%, RecPos3&, CurPlanet
      IF SharedInt39% < 2 THEN
        RANDOMIZE TIMER
        IF CurPlanet.SurfNeut > 200& THEN
          CurPlanet.SurfNeut = CurPlanet.SurfNeut + RND * 200
          CurPlanet.SurfDur = CurPlanet.SurfDur + RND * 200
          CurPlanet.SurfTrit = CurPlanet.SurfTrit + RND * 200
          CurPlanet.SurfMoly = CurPlanet.SurfMoly + RND * 200
          CurPlanet.CoreNeut = CurPlanet.CoreNeut + RND * 300
          CurPlanet.CoreMoly = CurPlanet.CoreMoly + RND * 300
          CurPlanet.CoreDur = CurPlanet.CoreDur + RND * 300
          CurPlanet.CoreTrit = CurPlanet.CoreTrit + RND * 300
        END IF
        IF CurPlanet.ColClans > 200& THEN
          CurPlanet.ColClans = CurPlanet.ColClans + RND * 200
        END IF
        IF CurPlanet.Supplies > 200& THEN
          CurPlanet.Supplies = CurPlanet.Supplies + RND * 200
        END IF
      END IF
      IF SharedInt13%(Idx&) <> CurPlanet.Owner THEN
        PrintHostLog GetLangStr$(372) + STR$(Idx&)
        WriteErrorLog GetLangStr$(372) + STR$(Idx&)
        CurPlanet.Owner = SharedInt13%(Idx&)
      END IF
      IF SharedInt14%(Idx&) > 0 AND SharedInt14%(Idx&) <> SharedInt13%(Idx&) THEN
        SharedInt14%(Idx&) = SharedInt13%(Idx&)
        TurnNum% = Idx&
        LoadBaseRec
        CurBase.Owner = SharedInt13%(Idx&)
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
        CurPlanet.Factories = CurPlanet.Factories - Cfg.StructDecayRate
        IF CurPlanet.Factories < TmpVal2% THEN
          CurPlanet.Factories = TmpVal2%
        END IF
      END IF
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.ColHappy = 100
        CurPlanet.Owner = 0
        CurPlanet.ColClans = 0&
        SharedInt13%(Idx&) = 0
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
        CurPlanet.Mines = CurPlanet.Mines - Cfg.StructDecayRate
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
        CurPlanet.Defense = CurPlanet.Defense - Cfg.StructDecayRate
        IF CurPlanet.Defense < TmpVal4% THEN
          CurPlanet.Defense = TmpVal4%
        END IF
      END IF
      GOSUB SubLoc9
      GOSUB SubLoc10
      IF CurPlanet.ColHappy < 30 THEN
        IF CurPlanet.ColTax > 0 THEN
          TmpStr$ = GetLangStr$(374) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(375) + SharedVar2
          TmpVal5% = Idx&
          TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(376) + STR$(Idx&) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(377) + SharedVar2
          SendPlayerMsg SharedInt13%(Idx&), "pc", TmpVal5%, TmpStr$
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
          TmpStr$ = GetLangStr$(374) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(378) + SharedVar2
          TmpVal5% = Idx&
          TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(379) + STR$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(380) + SharedVar2
          SendPlayerMsg SharedInt13%(Idx&), "p" + LTRIM$(STR$(CurPlanet.NativeRace)), TmpVal5%, TmpStr$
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
        RecPos7& = CurPlanet.ColClans
        RecPos8& = Cfg.BorgAssimRate
        RecPos8& = RecPos7& * RecPos8& / 100#
        IF CurPlanet.NativeClans < RecPos8& THEN
          CurPlanet.ColClans = CurPlanet.ColClans + CurPlanet.NativeClans
          CurPlanet.NativeClans = 0&
          CurPlanet.NativeRace = 0
        ELSE
          CurPlanet.NativeClans = CurPlanet.NativeClans - RecPos8&
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos8&
        END IF
      END IF
      RecPos2& = SIN(CurPlanet.Temp * (3.14 / 100)) * CurPlanet.NativeClans * (5! / (CurPlanet.NativeTax + 5)) / 25#
      IF CurPlanet.NativeRace = 9 THEN
        RecPos2& = (100 - CurPlanet.Temp) / 100! * CurPlanet.NativeClans * (5! / (CurPlanet.NativeTax + 5)) / 25#
      END IF
      IF CurPlanet.NativeHappy < 70 THEN
        RecPos2& = 0&
      END IF
      RecPos& = SIN(CurPlanet.Temp * (3.14 / 100)) * 150000#
      IF CurPlanet.NativeRace = 9 THEN
        RecPos7& = CurPlanet.Temp
        RecPos& = (100& - RecPos7&) * 1000&
      END IF
      IF CurPlanet.NativeClans > 66000 THEN
        RecPos2& = RecPos2& * .5#
      END IF
      IF CurPlanet.NativeClans < RecPos& THEN
        CurPlanet.NativeClans = CurPlanet.NativeClans + RecPos2&
      END IF
      RecPos2& = SIN(CurPlanet.Temp * (3.14 / 100)) * CurPlanet.ColClans * (5! / (CurPlanet.ColTax + 5)) / 20#
      IF CurPlanet.Owner = 7 AND Cfg.CrystalsPreferDesert = 1 THEN
        RecPos2& = (100 - CurPlanet.Temp) / 100! * CurPlanet.ColClans * (5! / (CurPlanet.ColTax + 5)) / 20#
      END IF
      IF CurPlanet.ColHappy < 70 THEN
        RecPos2& = 0&
      END IF
      RecPos& = SIN(CurPlanet.Temp * (3.14 / 100)) * 100000#
      IF CurPlanet.Temp < 16 OR CurPlanet.Temp >= 86 THEN
        IF CurPlanet.Owner <> 7 OR CurPlanet.Owner = 7 AND Cfg.CrystalsPreferDesert = 0 THEN
          RecPos2& = 0&
          RecPos7& = Cfg.ClimateDeathRate
          RecPos8& = CurPlanet.ColClans
          RecPos& = RecPos8& - RecPos7& * RecPos8& \ 100&
          IF RecPos& < 1& THEN
            RecPos& = 1&
          END IF
        END IF
        IF CurPlanet.Temp < 50 THEN
          RecPos& = CurPlanet.Temp * 2 + RecPos&
        END IF
        IF CurPlanet.Temp > 50 THEN
          RecPos& = (101 - CurPlanet.Temp) * 2 + RecPos&
        END IF
      END IF
      IF CurPlanet.Owner = 7 AND Cfg.CrystalsPreferDesert = 1 THEN
        RecPos7& = CurPlanet.Temp
        RecPos& = (100& - RecPos7&) * 1000&
      END IF
      IF CurPlanet.Owner >= 9 OR CurPlanet.Owner = 4 THEN
        IF CurPlanet.Temp < 20 AND RecPos& < 60& THEN
          RecPos& = 60&
        END IF
      END IF
      IF CurPlanet.Owner = 10 THEN
        IF CurPlanet.Temp > 80 THEN
          RecPos& = 90000
        END IF
      END IF
      IF Cfg.ClimateLimitsPop2 = 0 THEN
        RecPos& = 100000
      END IF
      IF Cfg.ClimateLimitsPop = 1 AND CurPlanet.ColClans > RecPos& THEN
        IF CurPlanet.Supplies > 0& THEN
          CurPlanet.Supplies = CurPlanet.Supplies - 1& - (CurPlanet.ColClans - RecPos&) / 40#
          IF CurPlanet.Supplies < 0& THEN
            CurPlanet.Supplies = 0&
          END IF
          RecPos& = RecPos& + CurPlanet.Supplies / 40#
        END IF
        TmpVal9% = Idx&
        TmpStr$ = GetLangStr$(381) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(268) + GetPlanetName$(TmpVal9%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(382) + STR$(TmpVal9%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(383) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(384) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(385) + SharedVar2
        IF CurPlanet.Supplies > 0& THEN
          SendPlayerMsg CurPlanet.Owner, "pc", TmpVal9%, TmpStr$
        END IF
      END IF
      IF CurPlanet.ColClans > 66000 THEN
        RecPos2& = RecPos2& * .5#
      END IF
      IF CurPlanet.Temp < 16 OR CurPlanet.Temp >= 86 THEN
        IF RecPos& < CurPlanet.ColClans AND Cfg.ClimateDeathRate > 0 AND Cfg.ClimateLimitsPop2 = 1 AND (CurPlanet.Owner <> 7 OR CurPlanet.Temp >= 50) THEN
          TmpVal9% = Idx&
          TmpStr$ = GetLangStr$(386) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(268) + GetPlanetName$(TmpVal9%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(387) + STR$(TmpVal9%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(388) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(389) + STR$(100 - CurPlanet.Temp) + " C" + SharedVar2
          TmpStr$ = TmpStr$ + STR$(CurPlanet.ColClans - RecPos&) + GetLangStr$(390) + SharedVar2
          TmpStr$ = TmpStr$ + STR$(RecPos&) + GetLangStr$(391)
          SendPlayerMsg CurPlanet.Owner, "pc", TmpVal9%, TmpStr$
        END IF
        IF CurPlanet.Owner = 7 AND CurPlanet.Temp < 50 THEN
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos2&
        END IF
      ELSE
        IF CurPlanet.ColClans < RecPos& THEN
          CurPlanet.ColClans = CurPlanet.ColClans + RecPos2&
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
        SharedInt13%(Idx&) = 0
      END IF
      IF CurPlanet.NativeClans < 1& THEN
        CurPlanet.NativeHappy = 100
        CurPlanet.NativeRace = 0
        CurPlanet.NativeClans = 0&
      END IF
      IF CurPlanet.NativeHappy < 40 AND CurPlanet.NativeClans > 0& THEN
        TmpStr$ = GetLangStr$(392) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(393) + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + GetLangStr$(394) + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(395)
        SendPlayerMsg SharedInt13%(Idx&), "p" + LTRIM$(STR$(CurPlanet.NativeRace)), TmpVal5%, TmpStr$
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
        TmpStr$ = GetLangStr$(398) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(399) + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + GetLangStr$(394) + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(395)
        SendPlayerMsg SharedInt13%(Idx&), "pc", TmpVal5%, TmpStr$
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
        TmpStr$ = GetLangStr$(400) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(401) + SharedVar2
        TmpVal5% = Idx&
        TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%)
        TmpStr$ = TmpStr$ + GetLangStr$(387) + STR$(TmpVal5%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(402)
        SendPlayerMsg SharedInt13%(Idx&), "pc", TmpVal5%, TmpStr$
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
      RecPos7& = CurPlanet.DensityNeut
      RecPos8& = Cfg.TransuraniumRate
      RecPos7& = RecPos7& * RecPos8& / 100#
      CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos7&
      RecPos7& = CurPlanet.DensityDur
      RecPos7& = RecPos8& * RecPos7& / 100#
      CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos7&
      RecPos7& = CurPlanet.DensityTrit
      RecPos7& = RecPos8& * RecPos7& / 100#
      CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos7&
      RecPos7& = CurPlanet.DensityMoly
      RecPos7& = RecPos8& * RecPos7& / 100#
      CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos7&
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.ColHappy = 100
        CurPlanet.Owner = 0
        CurPlanet.ColClans = 0&
        SharedInt13%(Idx&) = 0
      END IF
      IF CurPlanet.NativeClans < 1& THEN
        CurPlanet.NativeHappy = 100
        CurPlanet.NativeRace = 0
        CurPlanet.NativeClans = 0&
      END IF
      RecPos4& = 85&
      RecPos3& = (Idx& - 1&) * RecPos4& + 3&
      PUT #TmpVal%, RecPos3&, CurPlanet
      SharedInt13%(Idx&) = CurPlanet.Owner
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc12:
  IF CurPlanet.Mines > 0 AND CurPlanet.Owner < 12 THEN
    RecPos5& = CurPlanet.DensityNeut * (CurPlanet.Mines / 100!)
    RecPos6& = Cfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos5& * RecPos6& / 100#
    IF TmpVal11% > CurPlanet.CoreNeut THEN
      TmpVal11% = CurPlanet.CoreNeut
    END IF
    CurPlanet.CoreNeut = CurPlanet.CoreNeut - TmpVal11%
    CurPlanet.SurfNeut = TmpVal11% + CurPlanet.SurfNeut
    RecPos5& = CurPlanet.DensityDur * (CurPlanet.Mines / 100!)
    RecPos6& = Cfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos5& * RecPos6& / 100#
    IF TmpVal11% > CurPlanet.CoreDur THEN
      TmpVal11% = CurPlanet.CoreDur
    END IF
    CurPlanet.CoreDur = CurPlanet.CoreDur - TmpVal11%
    CurPlanet.SurfDur = TmpVal11% + CurPlanet.SurfDur
    RecPos5& = CurPlanet.DensityTrit * (CurPlanet.Mines / 100!)
    RecPos6& = Cfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos5& * RecPos6& / 100#
    IF TmpVal11% > CurPlanet.CoreTrit THEN
      TmpVal11% = CurPlanet.CoreTrit
    END IF
    CurPlanet.CoreTrit = CurPlanet.CoreTrit - TmpVal11%
    CurPlanet.SurfTrit = TmpVal11% + CurPlanet.SurfTrit
    RecPos5& = CurPlanet.DensityMoly * (CurPlanet.Mines / 100!)
    RecPos6& = Cfg.RaceMiningRate(CurPlanet.Owner)
    TmpVal11% = RecPos5& * RecPos6& / 100#
    IF TmpVal11% > CurPlanet.CoreMoly THEN
      TmpVal11% = CurPlanet.CoreMoly
    END IF
    CurPlanet.CoreMoly = CurPlanet.CoreMoly - TmpVal11%
    CurPlanet.SurfMoly = TmpVal11% + CurPlanet.SurfMoly
  END IF
  RETURN
SubLoc11:
  RecPos9& = 0&
  RecPos10& = 0&
  IF CurPlanet.NativeHappy > 30 AND CurPlanet.NativeClans > 0& AND CurPlanet.Owner < 12 THEN
    RecPos9& = CurPlanet.NativeClans * (CurPlanet.NativeTax / 10!) * (CurPlanet.NativeGov / 5!) / 100#
    RecPos7& = RecPos9&
    RecPos8& = Cfg.RaceTaxRate(CurPlanet.Owner)
    RecPos7& = RecPos7& * RecPos8& / 100#
    RecPos9& = RecPos7&
    RecPos8& = RecPos8& * CurPlanet.ColClans \ 100&
    IF RecPos9& > RecPos8& THEN
      RecPos9& = RecPos8&
    END IF
    IF CurPlanet.NativeRace = 5 THEN
      RecPos9& = 0&
      CurPlanet.NativeTax = 0
    END IF
    IF CurPlanet.NativeRace = 6 THEN
      RecPos9& = RecPos9& * 2&
    END IF
  END IF
  IF CurPlanet.Owner < 12 THEN
    IF CurPlanet.ColHappy > 30 THEN
      RecPos8& = Cfg.RaceTaxRate(CurPlanet.Owner)
      RecPos7& = CurPlanet.ColClans * (CurPlanet.ColTax / 10!) / 100#
      RecPos10& = RecPos7& * RecPos8& / 100#
    END IF
  END IF
  RecPos7& = RecPos9& + RecPos10&
  RecPos8& = Cfg.MaxPlanetIncome
  IF RecPos8& < 300& THEN
    RecPos8& = 300&
  END IF
  IF RecPos7& > RecPos8& THEN
    RecPos7& = RecPos8&
  END IF
  CurPlanet.Credits = CurPlanet.Credits + RecPos7&
  RETURN
SubLoc9:
  TmpVal12% = 0
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) = 4 AND ShipX%(Idx2%) = SharedInt11%(Idx&) AND ShipY%(Idx2%) = SharedInt12%(Idx&) THEN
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
    TmpStr$ = GetLangStr$(406) + SharedVar2 + SharedVar2
    TmpStr$ = TmpStr$ + GetRaceName$(4, 1) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(407) + SharedVar2
    TmpVal5% = Idx&
    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(387) + STR$(TmpVal5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(408) + SharedVar2
    IF CurPlanet.NativeClans > 0& THEN
      TmpStr$ = TmpStr$ + GetLangStr$(409) + STR$(CurPlanet.NativeClans) + "00" + SharedVar2
    END IF
    TmpStr$ = TmpStr$ + GetLangStr$(410) + STR$(CurPlanet.ColClans) + "00" + SharedVar2
    SendPlayerMsg SharedInt13%(Idx&), "pc", TmpVal5%, TmpStr$
    TmpStr$ = GetLangStr$(411) + SharedVar2 + TmpStr$
    IF SharedInt13%(Idx&) <> 4 THEN
      SendPlayerMsg 4, "n0", TmpVal5%, TmpStr$
    END IF
    FOR Idx2% = 1 TO 500
      IF ShipOwn%(Idx2%) = 4 AND ShipX%(Idx2%) = SharedInt11%(Idx&) AND ShipY%(Idx2%) = SharedInt12%(Idx&) THEN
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
  IF Cfg.AllowRebelGround = 1 THEN
    TmpVal14% = 0
    FOR Idx2% = 1 TO 500
      IF ShipOwn%(Idx2%) = 10 AND ShipX%(Idx2%) = SharedInt11%(Idx&) AND ShipY%(Idx2%) = SharedInt12%(Idx&) THEN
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
      TmpStr$ = GetLangStr$(412) + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + GetRaceName$(10, 1) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(413) + SharedVar2
      TmpVal5% = Idx&
      TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal5%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(414) + STR$(TmpVal5%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(415)
      IF CurPlanet.ColClans > 0& THEN
        TmpStr$ = TmpStr$ + GetLangStr$(416) + SharedVar2
      END IF
      IF CurPlanet.NativeClans > 0& THEN
        TmpStr$ = TmpStr$ + GetLangStr$(417) + SharedVar2
      END IF
      SendPlayerMsg SharedInt13%(Idx&), "pc", TmpVal5%, TmpStr$
      TmpStr$ = "<< INTERCEPTED MESSAGE >>" + SharedVar2 + TmpStr$
      IF SharedInt13%(Idx&) <> 10 THEN
        SendPlayerMsg 10, "n0", TmpVal5%, TmpStr$
      END IF
      IF CurPlanet.ColClans < 1& THEN
        CurPlanet.Owner = 0
        SharedInt13%(Idx&) = 0
      END IF
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToPlanetCombat - Resolve ship attacks against enemy planets and starbases
' -----------------------------------------------------------------------------
SUB RunShipToPlanetCombat
  DIM RecPos&, RecPos2&
  DIM ArrA%(500)
  DIM TmpVal%, TmpVal2%
  PrintHostLog GetLangStr$(462)
  TmpVal3% = 1
  FOR Idx% = 1 TO 500
    TmpVal4% = 1050
    TmpVal5% = 0
    FOR Idx2% = 1 TO 500
      IF SharedInt25%(Idx2%) < TmpVal4% AND ShipOwn%(Idx2%) > 0 THEN
        TmpVal4% = SharedInt25%(Idx2%)
        TmpVal5% = Idx2%
      END IF
    NEXT Idx2%
    IF TmpVal5% > 0 THEN
      ArrA%(TmpVal3%) = TmpVal5%
      TmpVal3% = TmpVal3% + 1
      SharedInt25%(TmpVal5%) = 1050
    ELSE
      EXIT FOR
    END IF
  NEXT Idx%
  FileNum% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal6%
  FOR Idx3% = 1 TO 500
    IF ArrA%(Idx3%) > 0 THEN
      TmpVal7% = ArrA%(Idx3%)
      IF ShipOwn%(TmpVal7%) > 0 THEN
        FOR Idx4% = 1 TO 500
          IF SharedInt11%(Idx4%) = ShipX%(TmpVal7%) AND SharedInt12%(Idx4%) = ShipY%(TmpVal7%) AND ShipOwn%(TmpVal7%) <> SharedInt13%(Idx4%) AND SharedInt13%(Idx4%) > 0 THEN
            IF IsAlly%(ShipOwn%(TmpVal7%), SharedInt13%(Idx4%)) = 0 THEN
              TmpVal% = 0
            ELSE
              TmpVal% = 1
            END IF
            IF IsAlly%(SharedInt13%(Idx4%), ShipOwn%(TmpVal7%)) = 0 THEN
              TmpVal2% = 0
            ELSE
              TmpVal2% = 1
            END IF
            GOSUB SubLoc13
          END IF
        NEXT Idx4%
      END IF
    END IF
  NEXT Idx3%
  CLOSE #FileNum%
  EXIT SUB
SubLoc13:
  CurBaseId% = TmpVal7%
  LoadShipRec
  CurPlanetId% = Idx4%
  LoadPlanetRec
  TmpVal8% = 0
  IF SharedInt14%(Idx4%) > 0 THEN
    TmpVal8% = 1
  END IF
  IF TmpVal8% = 1 THEN
    TurnNum% = Idx4%
    LoadBaseRec
  END IF
  TmpVal5% = 0
  IF CurShip.PrimaryEnemy = CurPlanet.Owner AND TmpVal% = 0 THEN
    TmpVal5% = 1
  END IF
  IF CurShip.Mission = 4 AND TmpVal% = 0 THEN
    TmpVal5% = 1
  END IF
  IF CurShip.FriendlyCode = CurPlanet.FriendlyCode AND CurShip.FriendlyCode <> "NUK" AND CurShip.FriendlyCode <> "ATT" THEN
    TmpVal5% = 0
  END IF
  IF CurShip.Neutronium = 0 THEN
    TmpVal5% = 0
  END IF
  TmpVal9% = 0
  IF CurShip.Owner = 10 AND Cfg.PlanetsAttackRebels = 0 THEN
    TmpVal9% = 1
  END IF
  IF CurShip.Owner = 4 AND Cfg.PlanetsAttackKlingons = 0 THEN
    TmpVal9% = 1
  END IF
  IF CurShip.Owner = 3 AND CurShip.Neutronium < 1 AND CurShip.BeamCount > 0 THEN
    TmpVal9% = 1
  END IF
  IF CurShip.HullId = 69 AND Cfg.AllowImperialAssault = 1 THEN
    TmpVal9% = 1
  END IF
  IF ShipClk%(TmpVal7%) = 1 THEN
    TmpVal9% = 1
  END IF
  IF TmpVal9% = 0 AND TmpVal2% = 0 AND CurPlanet.FriendlyCode = "ATT" AND CurShip.Neutronium > 0 AND Cfg.AllowPlanetsAttack = 1 THEN
    TmpVal5% = 1
  END IF
  IF TmpVal9% = 0 AND TmpVal2% = 0 AND CurPlanet.FriendlyCode = "NUK" AND Cfg.AllowPlanetsAttack = 1 AND CurPlanet.Defense > 0 THEN
    TmpVal5% = 1
  END IF
  IF SharedInt11%(Idx4%) <> ShipX%(TmpVal7%) OR SharedInt12%(Idx4%) <> ShipY%(TmpVal7%) THEN
    TmpVal5% = 0
  END IF
  IF ShipClk%(TmpVal7%) = 1 THEN
    TmpVal5% = 0
  END IF
  IF TmpVal5% = 1 THEN
    PrintHostLog GetLangStr$(463)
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
    TmpVal10% = CurPlanet.Defense
    TmpVal11% = SQR(CurPlanet.Defense / 2!)
    TmpVal12% = 0
    TmpVal13% = 0
    TmpVal14% = 0
    IF TmpVal8% = 1 THEN
      TmpVal12% = CurBase.Fighters
      TmpVal13% = CurBase.Defense
      IF TmpVal11% < CurBase.BeamTech THEN
        TmpVal11% = CurBase.BeamTech
      END IF
      TmpVal14% = CurBase.Damage
    END IF
    IF TmpVal11% < 1 THEN
      TmpVal11% = 1
    END IF
    CurVcr.RightBeamCount = SQR(TmpVal10%)
    IF TmpVal12% > 0 THEN
      CurVcr.RightBeamCount = CurVcr.RightBeamCount + 5
    END IF
    CurVcr.RightTorpType = SQR(TmpVal10%) + TmpVal12%
    CurVcr.RightBays = 0
    CurVcr.RightAmmo = 0
    CurVcr.RightCrew = CurVcr.RightTorpType
    TmpVal15% = TmpVal13% + TmpVal10%
    CurVcr.RightBeamType = SQR(TmpVal15% / 3!)
    IF CurVcr.RightBeamType > 10 THEN
      CurVcr.RightBeamType = 10
    END IF
    IF TmpVal11% > 10 THEN
      TmpVal11% = 10
    END IF
    CurVcr.RightHull = TmpVal11%
    CurVcr.RightName = GetPlanetName$(Idx4%)
    CurVcr.LeftMass = TmpVal15% + 100
    CurVcr.RightId = Idx4%
    CurVcr.RightRace = SharedInt13%(Idx4%)
    CurVcr.RightPic = 1
    CurVcr.LeftShields = SharedInt9%(TmpVal7%)
    CurVcr.RightShields = SharedInt10%(Idx4%)
    TmpVal16% = 100 - CurVcr.LeftDamage
    IF CurVcr.LeftShields > TmpVal16% THEN
      CurVcr.LeftShields = TmpVal16%
    END IF
    IF CurVcr.LeftRace <> 1 OR Cfg.AllowFedCrewBonus <> 1 THEN
      TmpVal17% = 10 - CurVcr.LeftDamage \ 10
      IF CurVcr.LeftRace = 2 THEN
        TmpVal17% = 15 - CurVcr.LeftDamage \ 10
      END IF
      IF TmpVal17% < 0 THEN
        TmpVal17% = 0
      END IF
      IF CurVcr.LeftBeamCount > TmpVal17% THEN
        CurVcr.LeftBeamCount = TmpVal17%
      END IF
      IF CurVcr.LeftAmmo > TmpVal17% THEN
        CurVcr.LeftAmmo = TmpVal17%
      END IF
      IF CurVcr.LeftBeamType > TmpVal17% THEN
        CurVcr.LeftBeamType = TmpVal17%
      END IF
    END IF
    IF Cfg.AllowFedCrewBonus = 1 AND CurVcr.LeftRace = 1 THEN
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
    TmpVal6% = TmpVal6% + 1
    RecPos3& = TmpVal6%
    RecPos& = (RecPos3& - 1&) * RecPos2& + 3&
    PUT #FileNum%, RecPos&, CurVcr
    PUT #FileNum%, 1&, TmpVal6%
    PRINT GetLangStr$(464);
    SimCombatBattle CurVcr
    PrintHostLog ""
    SharedInt9%(TmpVal7%) = CurVcr.LeftShields
    SharedInt10%(Idx4%) = CurVcr.RightShields
    TmpVal14% = TmpVal14% + CurVcr.RightDamage
    IF TmpVal8% = 1 THEN
      CurBase.Damage = TmpVal14%
      IF TmpVal14% > 100 THEN
        SharedInt14%(Idx4%) = 0
        CurBase.Owner = 0
      END IF
    END IF
    TmpVal18% = 0
    TmpVal19% = 0
    TmpVal20% = 0
    CurShip.Damage = CurVcr.LeftDamage
    CurShip.Ammo = CurVcr.LeftTorpType
    CurShip.Crew = CurVcr.LeftCrew
    SaveShipRec
    TmpSng! = CurVcr.RightDamage
    TmpSng2! = (100 - TmpSng!) / 100
    CurPlanet.Defense = CurPlanet.Defense * TmpSng2!
    TmpVal21% = CurVcr.RightCrew - CurVcr.RightTorpType
    IF TmpVal8% = 1 THEN
      TmpVal22% = CurBase.Fighters
      TmpVal22% = TmpVal22% - TmpVal21%
      IF TmpVal22% < 0 THEN
        TmpVal21% = ABS(TmpVal22%)
        CurBase.Fighters = 0
      ELSE
        CurBase.Fighters = CurBase.Fighters - TmpVal21%
        TmpVal21% = 0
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
    CurPlanet.Defense = CurPlanet.Defense - TmpVal21%
    IF CurPlanet.Defense < 1 THEN
      CurPlanet.Defense = 0
    END IF
    IF CurVcr.LeftDamage > 99 THEN
      TmpVal20% = 1
      ShipOwn%(TmpVal7%) = 0
      CurShip.Owner = 0
      CurShip.Mission = 0
      CurShip.PrimaryEnemy = 0
      CurPlanet.ColHappy = CurPlanet.ColHappy - 10
    ELSE
      IF CurVcr.LeftCrew < 1 THEN
        TmpVal20% = 1
        ShipOwn%(TmpVal7%) = 0
        CurShip.Owner = 0
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      ELSE
        IF CurVcr.RightDamage > 99 THEN
          TmpVal19% = 1
          SharedInt13%(Idx4%) = CurVcr.LeftRace
          CurPlanet.Owner = CurVcr.LeftRace
          SharedVar8(TmpVal23%) = CurPlanet.FriendlyCode
          SharedInt14%(Idx4%) = 0
          CurBase.Owner = 0
          CurPlanet.ColClans = 1&
        END IF
      END IF
    END IF
    IF CurVcr.RightDamage > 99 THEN
      TmpVal19% = 1
      SharedInt13%(Idx4%) = CurVcr.LeftRace
      CurPlanet.Owner = CurVcr.LeftRace
      SharedInt14%(Idx4%) = 0
      CurBase.Owner = 0
      CurPlanet.ColClans = 1&
      IF CurPlanet.NativeClans > 0& THEN
        CurPlanet.NativeHappy = CurPlanet.NativeHappy - 20
        CurPlanet.NativeClans = CurPlanet.NativeClans * .75#
      END IF
    END IF
    SaveShipRec
    SavePlanetRec
    IF TmpVal8% = 1 THEN
      TurnNum% = Idx4%
      SaveBaseRec
    END IF
    GOSUB SubLoc14
  END IF
  RETURN
SubLoc14:
  IF TmpVal19% = 0 AND TmpVal18% = 0 AND TmpVal20% = 0 THEN
    TmpStr$ = GetLangStr$(465)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(466)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(490)
    SendPlayerMsg CurVcr.LeftRace, "f0", CurVcr.LeftId, TmpStr$
    TmpStr$ = GetLangStr$(467)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(468)
    TmpStr$ = TmpStr$ + GetLangStr$(469) + GetRaceName$(CurVcr.LeftRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(470) + CurVcr.LeftName + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
  END IF
  IF TmpVal20% = 1 THEN
    TmpStr$ = GetLangStr$(471)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(472)
    TmpStr$ = TmpStr$ + GetLangStr$(473)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(490)
    IF CurVcr.LeftRace = 2 AND CurVcr.LeftDamage <= 150 THEN
      TmpStr$ = TmpStr$ + GetLangStr$(474)
      TmpStr$ = TmpStr$ + STR$(CurVcr.LeftDamage) + "%" + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(475)
    END IF
    SendPlayerMsg CurVcr.LeftRace, "f0", CurVcr.LeftId, TmpStr$
    TmpStr$ = GetLangStr$(476)
    TmpStr$ = TmpStr$ + GetLangStr$(477)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(478)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(491)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
    TmpStr$ = GetLangStr$(479)
    TmpStr$ = TmpStr$ + "(" + STR$(SharedInt11%(Idx4%)) + " ," + STR$(SharedInt12%(Idx4%)) + " )" + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(480)
    TmpStr$ = TmpStr$ + CurVcr.LeftName + SharedVar2
    SharedInt27% = SharedInt27% + 1
    IF SharedInt27% <= 50 THEN
      FOR Idx5% = 1 TO 11
        IF CurVcr.LeftRace <> Idx5% AND CurVcr.RightRace <> Idx5% AND SharedInt15%(Idx5%) = 1 THEN
          SendPlayerMsg Idx5%, "x0", SharedInt27%, TmpStr$
        END IF
      NEXT Idx5%
    END IF
  END IF
  IF TmpVal18% = 1 THEN
    TmpStr$ = GetLangStr$(481)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(482)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(491)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + "." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "p0", Idx4%, TmpStr$
    TmpStr$ = GetLangStr$(483)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(484)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(485)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + "." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "e0", CurVcr.LeftId, TmpStr$
  END IF
  IF TmpVal19% = 1 THEN
    TmpStr$ = GetLangStr$(486) + RTRIM$(CurVcr.LeftName) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(487)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(490)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + "." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", CurVcr.LeftId, TmpStr$
    TmpStr$ = GetLangStr$(488)
    TmpStr$ = TmpStr$ + GetPlanetName$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(489)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(491)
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
  IF SharedInt33%(Arg%) >= 150 THEN
    TextArg$ = GetLangStr$(492)
    TextArg$ = TextArg$ + GetStormName$(Arg%) + SharedVar2
  ELSE
    TextArg$ = GetLangStr$(493)
    TextArg$ = TextArg$ + GetLangStr$(494) + STR$(Arg%) + SharedVar2
  END IF
  TextArg$ = TextArg$ + GetLangStr$(495) + STR$(SharedInt30%(Arg%)) + "," + STR$(SharedInt31%(Arg%)) + ")" + SharedVar2
  RecPos& = 32000000
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    RecPos2& = SharedInt11%(Idx%) - SharedInt30%(Arg%)
    RecPos3& = SharedInt12%(Idx%) - SharedInt31%(Arg%)
    RecPos4& = RecPos3& ^ 2# + RecPos2& ^ 2#
    IF RecPos4& < RecPos& THEN
      TmpVal% = Idx%
      RecPos& = RecPos4&
    END IF
  NEXT Idx%
  TmpSng! = SharedInt30%(Arg%) - SharedInt11%(TmpVal%)
  TmpSng2! = SharedInt31%(Arg%) - SharedInt12%(TmpVal%)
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
    TmpStr$ = GetLangStr$(496)
  END IF
  IF TmpVal2% <= 22.5 THEN
    TmpStr$ = GetLangStr$(496)
  END IF
  IF TmpVal2% > 22.5 AND TmpVal2% <= 67.5 THEN
    TmpStr$ = GetLangStr$(497)
  END IF
  IF TmpVal2% > 67.5 AND TmpVal2% <= 112.5 THEN
    TmpStr$ = GetLangStr$(498)
  END IF
  IF TmpVal2% > 112.5 AND TmpVal2% <= 157.5 THEN
    TmpStr$ = GetLangStr$(499)
  END IF
  IF TmpVal2% > 157.5 AND TmpVal2% <= 202.5 THEN
    TmpStr$ = GetLangStr$(500)
  END IF
  IF TmpVal2% > 202.5 AND TmpVal2% <= 247.5 THEN
    TmpStr$ = GetLangStr$(501)
  END IF
  IF TmpVal2% > 247.5 AND TmpVal2% <= 292.5 THEN
    TmpStr$ = GetLangStr$(502)
  END IF
  IF TmpVal2% > 292.5 AND TmpVal2% <= 337.5 THEN
    TmpStr$ = GetLangStr$(503)
  END IF
  RecPos& = SQR(ABS(RecPos&)) * SGN(RecPos&)
  TextArg$ = TextArg$ + TmpStr$ + GetLangStr$(505) + GetPlanetName$(TmpVal%) + SharedVar2
  TextArg$ = TextArg$ + GetLangStr$(504) + STR$(TmpVal%) + SharedVar2
  TextArg$ = TextArg$ + STR$(RecPos&) + " LY from planet" + SharedVar2
  TextArg$ = TextArg$ + GetLangStr$(506) + STR$(SharedInt33%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + GetLangStr$(507) + STR$(SharedInt35%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + GetLangStr$(508) + STR$(SharedInt34%(Arg%)) + SharedVar2
  TextArg$ = TextArg$ + GetLangStr$(509) + STR$(SharedInt32%(Arg%)) + SharedVar2
  SELECT CASE SharedInt33%(Arg%)
  CASE IS < 50
    TmpStr2$ = GetLangStr$(510)
    TmpStr3$ = GetLangStr$(511)
  CASE IS < 100
    TmpStr2$ = GetLangStr$(512)
    TmpStr3$ = GetLangStr$(513)
  CASE IS < 150
    TmpStr2$ = GetLangStr$(514)
    TmpStr3$ = GetLangStr$(515)
  CASE IS < 200
    TmpStr2$ = GetLangStr$(516)
    TmpStr3$ = GetLangStr$(517)
  CASE IS < 500
    TmpStr2$ = GetLangStr$(518)
    TmpStr3$ = GetLangStr$(519)
  END SELECT
  TextArg$ = TextArg$ + GetLangStr$(520) + TmpStr2$ + SharedVar2
  TextArg$ = TextArg$ + TmpStr3$ + SharedVar2
  IF SharedInt33%(Arg%) MOD 2 = 1 THEN
    TextArg$ = TextArg$ + GetLangStr$(521)
  ELSE
    TextArg$ = TextArg$ + GetLangStr$(522)
  END IF
END SUB

' -----------------------------------------------------------------------------
' GetLangStr$ - Look up localized host message string from language file
' -----------------------------------------------------------------------------
FUNCTION GetLangStr$ (Arg%)
  DIM RecPos&, TmpVal%, RecPos2&
  RecPos& = SharedInt26%(15)
  RecPos3& = (Arg% - 1) * 6 + 100
  IF RecPos3& < 100& OR RecPos3& > 6000& THEN
    PrintHostLog "Language Error " + STR$(Arg%)
    EXIT FUNCTION
  END IF
  GET #RecPos&, RecPos3&, RecPos2&
  RecPos3& = RecPos3& + 4&
  GET #RecPos&, RecPos3&, TmpVal%
  IF TmpVal% < 0 OR TmpVal% > 500 THEN
    PrintHostLog "Language Error Length: " + STR$(Arg%)
    EXIT FUNCTION
  END IF
  IF RecPos2& < 6000& OR RecPos2& > 40000 THEN
    PrintHostLog "Language Pointer Error: " + STR$(Arg%)
    EXIT FUNCTION
  END IF
  IF TmpVal% > 0 THEN
    StrBuf$ = STRING$(TmpVal%, 32)
    GET #RecPos&, RecPos2&, StrBuf$
    GetLangStr$ = StrBuf$
  ELSE
    GetLangStr$ = ""
  END IF
END FUNCTION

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
  PrintHostLog GetLangStr$(523)
  TmpVal% = SharedInt26%(1)
  RecPos2& = 107&
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      TmpVal2% = CurShip.UnloadTarget
      IF TmpVal2% > 0 AND TmpVal2% <= 500 AND SharedInt13%(TmpVal2%) = CurShip.Owner THEN
        CurShip.UnloadClans = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
    END IF
  NEXT Idx&
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      TmpVal2% = CurShip.UnloadTarget
      IF CurShip.Neutronium > 0 OR CurShip.UnloadNeut > 0 THEN
        IF TmpVal2% > 0 AND TmpVal2% < 501 THEN
          CurPlanetId% = TmpVal2%
          IF SharedInt11%(CurPlanetId%) = ShipX%(Idx&) AND SharedInt12%(CurPlanetId%) = ShipY%(Idx&) THEN
            LoadPlanetRec
            IF CurPlanet.ColClans > 250000 THEN
              CurPlanet.ColClans = 250000
            END IF
            IF CurPlanet.Owner = 0 THEN
              CurPlanet.ColClans = 0&
            END IF
            IF CurPlanet.Owner <> CurShip.Owner AND CurShip.UnloadClans > 0 THEN
              IF CurShip.HullId = 69 AND CurShip.UnloadClans >= 10 AND Cfg.AllowImperialAssault = 1 THEN
                IF CurShip.Damage = 0 THEN
                  CurPlanet.ColClans = CurShip.UnloadClans
                  CurShip.UnloadClans = 0
                  CurPlanet.Defense = 0
                  TmpStr$ = GetLangStr$(524)
                  TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + GetLangStr$(525)
                  TmpStr$ = TmpStr$ + GetLangStr$(526)
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(527) + STR$(TmpVal2%) + SharedVar2
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(528)
                    TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + GetLangStr$(529)
                  ELSE
                    TmpStr$ = TmpStr$ + GetLangStr$(530)
                  END IF
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = GetLangStr$(531)
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + GetLangStr$(532)
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + SharedVar2
                    TmpStr$ = TmpStr$ + GetLangStr$(533)
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                  CurPlanet.Owner = CurShip.Owner
                  CurPlanet.FriendlyCode = "ZZT"
                  SharedVar8(TmpVal2%) = CurPlanet.FriendlyCode
                  SharedInt13%(TmpVal2%) = CurShip.Owner
                  IF SharedInt14%(TmpVal2%) > 0 THEN
                    TurnNum% = TmpVal2%
                    LoadBaseRec
                    CurBase.Owner = CurShip.Owner
                    SharedInt14%(TmpVal2%) = CurShip.Owner
                    FOR Idx2% = 1 TO 20
                      CurBase.HullStock(Idx2%) = 0
                    NEXT Idx2%
                    CurBase.BuildHull = 0
                    CurBase.BuildEngine = 0
                    CurBase.BuildBeamCount = 0
                    CurBase.BuildTorpType = 0
                    CurBase.BuildTorpCount = 0
                    CurBase.BuildUnused = 0
                    CurBase.BaseMission = 0
                    CurBase.RecycleAction = 0
                    SaveBaseRec
                  END IF
                ELSE
                  TmpStr$ = GetLangStr$(534)
                  TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
                  TmpStr$ = TmpStr$ + "ID: " + STR$(Idx&) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(535) + STR$(CurShip.Damage) + "% damage" + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(536)
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner <> CurShip.Owner THEN
                    TmpStr$ = GetLangStr$(537) + TmpStr$
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                END IF
              ELSE
                IF CurPlanet.Owner > 0 THEN
                  RecPos3& = CurShip.UnloadClans
                  RecPos3& = Cfg.GroundKillRatio(CurShip.Owner) * RecPos3&
                  RecPos4& = CurPlanet.ColClans
                  RecPos4& = Cfg.GroundDefRatio(CurPlanet.Owner) * RecPos4&
                  RecPos4& = RecPos4& * (CurPlanet.Defense / 20! + 1)
                  IF RecPos3& > RecPos4& THEN
                    RecPos3& = RecPos3& - RecPos4&
                    CurShip.UnloadClans = RecPos3& / Cfg.GroundKillRatio(CurShip.Owner)
                    CurPlanet.ColClans = 0&
                  ELSE
                    RecPos4& = RecPos4& - RecPos3&
                    RecPos4& = RecPos4& / (CurPlanet.Defense / 20! + 1)
                    CurPlanet.ColClans = RecPos4& / Cfg.GroundDefRatio(CurPlanet.Owner)
                    CurShip.UnloadClans = 0
                  END IF
                END IF
                IF CurShip.UnloadClans > CurPlanet.ColClans THEN
                  TmpStr$ = GetLangStr$(538)
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(539)
                    TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + GetLangStr$(540)
                  ELSE
                    TmpStr$ = TmpStr$ + GetLangStr$(541)
                  END IF
                  TmpStr$ = TmpStr$ + GetLangStr$(542)
                  SendPlayerMsg CurShip.Owner, "s0", CurShip.ShipId, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = GetLangStr$(543)
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + GetLangStr$(544)
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + GetLangStr$(545)
                    TmpStr$ = TmpStr$ + GetLangStr$(546)
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                  CurShip.UnloadClans = CurShip.UnloadClans - CurPlanet.ColClans
                  CurPlanet.Owner = CurShip.Owner
                  SharedInt13%(TmpVal2%) = CurShip.Owner
                  SharedVar8(TmpVal2%) = CurPlanet.FriendlyCode
                  IF SharedInt14%(TmpVal2%) > 0 THEN
                    TurnNum% = TmpVal2%
                    LoadBaseRec
                    CurBase.Owner = CurShip.Owner
                    SharedInt14%(TmpVal2%) = CurShip.Owner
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
                    SharedInt14%(TmpVal2%) = 0
                  END IF
                ELSE
                  CurPlanet.ColClans = CurPlanet.ColClans - CurShip.UnloadClans
                  CurShip.UnloadClans = 0
                  TmpStr$ = GetLangStr$(547)
                  TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(548)
                  TmpStr$ = TmpStr$ + GetRaceName$(CurPlanet.Owner, 3) + GetLangStr$(549)
                  TmpStr$ = TmpStr$ + GetLangStr$(550)
                  SendPlayerMsg CurShip.Owner, "p0", TmpVal2%, TmpStr$
                  IF CurPlanet.Owner > 0 THEN
                    TmpStr$ = GetLangStr$(551)
                    TmpStr$ = TmpStr$ + GetPlanetName$(TmpVal2%) + SharedVar2
                    TmpStr$ = TmpStr$ + GetLangStr$(552)
                    TmpStr$ = TmpStr$ + GetRaceName$(CurShip.Owner, 3) + GetLangStr$(553)
                    SendPlayerMsg CurPlanet.Owner, "p0", TmpVal2%, TmpStr$
                  END IF
                END IF
              END IF
            END IF
            IF CurPlanet.Owner <> CurShip.Owner AND CurPlanet.Owner > 0 THEN
              TmpStr$ = GetLangStr$(554) + GetPlanetName$(TmpVal2%) + SharedVar2
              TmpStr$ = TmpStr$ + CurShip.ShipName + GetLangStr$(555)
              TmpStr$ = TmpStr$ + GetLangStr$(556)
              IF CurShip.UnloadNeut > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadNeut) + GetLangStr$(557)
              END IF
              IF CurShip.UnloadTrit > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadTrit) + GetLangStr$(558)
              END IF
              IF CurShip.UnloadDur > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadDur) + GetLangStr$(559)
              END IF
              IF CurShip.UnloadMoly > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadMoly) + GetLangStr$(560)
              END IF
              IF CurShip.UnloadSupp > 0 THEN
                TmpStr$ = TmpStr$ + STR$(CurShip.UnloadSupp) + GetLangStr$(561)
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

' -----------------------------------------------------------------------------
' CalcShipMassLong& - Compute total ship mass as a long integer
' -----------------------------------------------------------------------------
FUNCTION CalcShipMassLong& (Arg%, Arg2%)
  DIM RecPos&, Idx&, RecPos2&, RecPos3&
  TmpVal% = CurBaseId%
  IF TmpVal% > 0 THEN
    SaveShipRec
  END IF
  RecPos2& = SharedInt11%(Arg2%)
  RecPos3& = SharedInt12%(Arg2%)
  RecPos& = 0&
  FOR Idx& = 1 TO 500&
    IF ShipX%(Idx&) = RecPos2& AND ShipY%(Idx&) = RecPos3& AND ShipOwn%(Idx&) = Arg% THEN
      CurBaseId% = Idx&
      LoadShipRec
      RecPos& = CurShip.Colonists + RecPos&
      RecPos& = CurShip.TransferClans + RecPos&
    END IF
  NEXT Idx&
  IF TmpVal% > 0 THEN
    CurBaseId% = TmpVal%
    LoadShipRec
  END IF
  CalcShipMassLong& = RecPos&
END FUNCTION
