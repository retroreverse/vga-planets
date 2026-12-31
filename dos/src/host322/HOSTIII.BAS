' =============================================================================
' HOSTIII.BAS - VGA Planets Host 3.22.047 Special Missions & Integrity Module
'
' Handles beam transfers, cloning, colonization, glory devices, mine sweeping,
' terraforming, super-refit, scoring, and universe mass checks.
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
DECLARE FUNCTION HostRand100% ()
DECLARE FUNCTION IsAlly% (Arg%, Arg2%)
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadEngineSpec (Arg%)
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE SUB InitNewShipRec ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec ()
DECLARE SUB SavePlanetRec ()
DECLARE SUB SaveShipRec ()
DECLARE SUB PrintHostLog (TextArg$)
DECLARE FUNCTION GetLangStr$ (Arg%)
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB RunBeamTransferCodes ()
DECLARE SUB CheckCheatDetect ()
DECLARE SUB ReportConfigDiff ()
DECLARE SUB RunChunneling ()
DECLARE SUB RunShipCloning ()
DECLARE SUB RunColonizeAndDisasm ()
DECLARE SUB RunGloryDevices ()
DECLARE SUB ValidateTurnFile (Arg%)
DECLARE SUB CheckVph35Dll (LongArg&, LongArg2&)
DECLARE SUB SendPriorityPoints ()
DECLARE SUB LoadAllHostFiles ()
DECLARE SUB WriteScoreLog ()
DECLARE SUB CheckMineTorpSpec ()
DECLARE SUB RunMineSweeping ()
DECLARE SUB CalcAllShipMasses ()
DECLARE SUB AppendNewMsg (Arg%, TextArg$)
DECLARE SUB RunSuperRefit ()
DECLARE SUB UniverseMassCheck2 ()
DECLARE SUB UniverseMassCheck1 ()
DECLARE SUB RunRandomNewsEvents ()
DECLARE FUNCTION YesNoStr$ (Arg%)
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED UnusedSlot8%, UnusedSlot4%, TargetList() AS TargetRec, SharedInt2%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt6%()
COMMON SHARED ShipClk%(), SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), SharedInt12%(), SharedInt13%(), SharedInt14%()
COMMON SHARED SharedInt15%(), SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), Cfg AS HostConfigRec, SharedInt21%()
COMMON SHARED SharedInt22%(), MOwn%(), SharedLong17&(), SharedVar() AS STRING * 3, MFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt25%(), SharedInt26%(), UnusedSlot11%, SharedInt28%(), SharedInt29%(), SharedInt30%()
COMMON SHARED SharedInt31%(), SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%()
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, SharedInt39%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt40%()
COMMON SHARED CurUfo AS UfoRec, UnusedSlot5%, SharedVar9() AS STRING * 3, SharedInt41%(), SharedInt42%(), SharedInt43%(), SharedInt44%(), SharedInt45%()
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
' RunBeamTransferCodes - Process bdm/btm/btf beam transfer friendly codes
' -----------------------------------------------------------------------------
SUB RunBeamTransferCodes
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&
  PrintHostLog GetLangStr$(562)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      IF LCASE$(SharedVar7(Idx%)) = "bdm" THEN
        GOSUB SubLoc
      END IF
      IF LCASE$(SharedVar7(Idx%)) = "btm" THEN
        GOSUB SubLoc2
      END IF
      IF LCASE$(SharedVar7(Idx%)) = "btf" THEN
        GOSUB SubLoc3
      END IF
      IF LCASE$(SharedVar7(Idx%)) = "btt" THEN
        GOSUB SubLoc4
      END IF
      IF LCASE$(LEFT$(SharedVar7(Idx%), 2)) = "gs" THEN
        GOSUB SubLoc5
      END IF
    END IF
  NEXT Idx%
  FOR Idx2% = 1 TO 500
    IF SharedInt13%(Idx2%) > 0 THEN
      IF LCASE$(SharedVar8(Idx2%)) = "bum" THEN
        GOSUB SubLoc6
      END IF
    END IF
  NEXT Idx2%
  EXIT SUB
SubLoc:
  TmpVal% = 0
  FOR Idx3% = 1 TO 500
    IF SharedInt11%(Idx3%) = ShipX%(Idx%) THEN
      IF SharedInt12%(Idx3%) = ShipY%(Idx%) THEN
        TmpVal% = Idx3%
        EXIT FOR
      END IF
    END IF
  NEXT Idx3%
  IF TmpVal% > 0 THEN
    CurBaseId% = Idx%
    CurPlanetId% = TmpVal%
    LoadShipRec
    LoadPlanetRec
    CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
    CurShip.Credits = 0
    SaveShipRec
    SavePlanetRec
  END IF
  RETURN
SubLoc6:
  CurPlanetId% = Idx2%
  LoadPlanetRec
  TmpVal2% = 1
  RecPos& = CurPlanet.Credits
  RecPos2& = 0&
  TmpVal3% = SharedInt11%(Idx2%)
  TmpVal4% = SharedInt12%(Idx2%)
  TmpVal5% = SharedInt13%(Idx2%)
  GOSUB SubLoc7
  CurPlanetId% = Idx2%
  LoadPlanetRec
  CurPlanet.Credits = RecPos2&
  SavePlanetRec
  RETURN
SubLoc2:
  CurBaseId% = Idx%
  LoadShipRec
  TmpVal2% = 1
  RecPos& = CurShip.Credits
  RecPos2& = 0&
  TmpVal3% = ShipX%(Idx%)
  TmpVal4% = ShipY%(Idx%)
  TmpVal5% = ShipOwn%(Idx%)
  GOSUB SubLoc7
  CurBaseId% = Idx%
  LoadShipRec
  CurShip.Credits = RecPos2&
  SaveShipRec
  RETURN
SubLoc4:
  CurBaseId% = Idx%
  LoadShipRec
  IF CurShip.TorpType = 0 OR CurShip.TorpCount = 0 THEN
    RETURN
  END IF
  TmpVal2% = 2
  RecPos& = CurShip.Ammo
  TmpVal6% = CurShip.TorpType
  RecPos2& = 0&
  TmpVal3% = ShipX%(Idx%)
  TmpVal4% = ShipY%(Idx%)
  TmpVal5% = ShipOwn%(Idx%)
  GOSUB SubLoc7
  CurBaseId% = Idx%
  LoadShipRec
  CurShip.Ammo = RecPos2&
  SaveShipRec
  RETURN
SubLoc3:
  CurBaseId% = Idx%
  LoadShipRec
  IF CurShip.Bays = 0 THEN
    RETURN
  END IF
  TmpVal2% = 3
  RecPos& = CurShip.Ammo
  RecPos2& = 0&
  TmpVal3% = ShipX%(Idx%)
  TmpVal4% = ShipY%(Idx%)
  TmpVal5% = ShipOwn%(Idx%)
  GOSUB SubLoc7
  CurBaseId% = Idx%
  LoadShipRec
  CurShip.Ammo = RecPos2&
  SaveShipRec
  RETURN
SubLoc7:
  RecPos3& = 0&
  FOR Idx3% = 1 TO 500
    IF ShipX%(Idx3%) = TmpVal3% AND ShipY%(Idx3%) = TmpVal4% AND ShipOwn%(Idx3%) > 0 AND Idx3% <> Idx% AND ShipOwn%(Idx3%) <> TmpVal5% THEN
      SELECT CASE TmpVal2%
      CASE 1
        RecPos3& = RecPos3& + 1&
      CASE 2
        CurBaseId% = Idx3%
        LoadShipRec
        IF CurShip.TorpType = TmpVal6% THEN
          RecPos3& = RecPos3& + 1&
        END IF
      CASE 3
        CurBaseId% = Idx3%
        LoadShipRec
        IF CurShip.Bays > 0 THEN
          RecPos3& = RecPos3& + 1&
        END IF
      END SELECT
    END IF
  NEXT Idx3%
  IF RecPos3& > 0& THEN
    RecPos4& = FIX(RecPos& / RecPos3&)
    RecPos2& = RecPos& - RecPos4& * RecPos3&
    FOR Idx3% = 1 TO 500
      IF ShipX%(Idx3%) = TmpVal3% AND ShipY%(Idx3%) = TmpVal4% AND ShipOwn%(Idx3%) > 0 AND Idx3% <> Idx% AND ShipOwn%(Idx3%) <> TmpVal5% THEN
        SELECT CASE TmpVal2%
        CASE 1
          CurBaseId% = Idx3%
          LoadShipRec
          RecPos7& = CurShip.Credits
          RecPos7& = RecPos4& + RecPos7&
          RecPos5& = RecPos7& - 10000&
          IF RecPos5& > 0& THEN
            RecPos2& = RecPos2& + RecPos5&
            RecPos7& = 10000&
          END IF
          CurShip.Credits = RecPos7&
          SaveShipRec
        CASE 2
          CurBaseId% = Idx3%
          LoadShipRec
          IF CurShip.TorpType = TmpVal6% THEN
            LoadHullSpec CurShip.HullId
            TmpVal7% = HostRand100%
            RecPos6& = RecPos4&
            RecPos5& = RecPos6& - TmpVal7%
            IF RecPos5& > 0& THEN
              RecPos2& = RecPos2& + RecPos5&
              RecPos6& = TmpVal7%
            END IF
            CurShip.Ammo = CurShip.Ammo + RecPos6&
            SaveShipRec
          END IF
        CASE 3
          CurBaseId% = Idx3%
          LoadShipRec
          IF CurShip.Bays > 0 THEN
            LoadHullSpec CurShip.HullId
            TmpVal7% = HostRand100%
            RecPos6& = RecPos4&
            RecPos5& = RecPos6& - TmpVal7%
            IF RecPos5& > 0& THEN
              RecPos2& = RecPos2& + RecPos5&
              RecPos6& = TmpVal7%
            END IF
            CurShip.Ammo = CurShip.Ammo + RecPos6&
            SaveShipRec
          END IF
        END SELECT
      END IF
    NEXT Idx3%
    IF RecPos2& > 0& THEN
      FOR Idx3% = 1 TO 500
        IF RecPos2& = 0& THEN EXIT FOR
        IF ShipX%(Idx3%) = TmpVal3% AND ShipY%(Idx3%) = TmpVal4% AND ShipOwn%(Idx3%) > 0 AND Idx3% <> Idx% AND ShipOwn%(Idx3%) <> TmpVal5% THEN
          SELECT CASE TmpVal2%
          CASE 1
            CurBaseId% = Idx3%
            LoadShipRec
            RecPos6& = RecPos2&
            RecPos2& = 0&
            RecPos7& = CurShip.Credits
            RecPos7& = RecPos6& + RecPos7&
            RecPos5& = RecPos7& - 10000&
            IF RecPos5& > 0& THEN
              RecPos2& = RecPos5&
              RecPos7& = 10000&
            END IF
            CurShip.Credits = RecPos7&
            SaveShipRec
          CASE 2
            CurBaseId% = Idx3%
            LoadShipRec
            IF CurShip.TorpType = TmpVal6% THEN
              LoadHullSpec CurShip.HullId
              TmpVal7% = HostRand100%
              RecPos6& = RecPos2&
              RecPos2& = 0&
              RecPos5& = RecPos6& - TmpVal7%
              IF RecPos5& > 0& THEN
                RecPos2& = RecPos5&
                RecPos6& = TmpVal7%
              END IF
              CurShip.Ammo = CurShip.Ammo + RecPos6&
              SaveShipRec
            END IF
          CASE 3
            CurBaseId% = Idx3%
            LoadShipRec
            IF CurShip.Bays > 0 THEN
              LoadHullSpec CurShip.HullId
              TmpVal7% = HostRand100%
              RecPos6& = RecPos2&
              RecPos2& = 0&
              RecPos5& = RecPos6& - TmpVal7%
              IF RecPos5& > 0& THEN
                RecPos2& = RecPos5&
                RecPos6& = TmpVal7%
              END IF
              CurShip.Ammo = CurShip.Ammo + RecPos6&
              SaveShipRec
            END IF
          END SELECT
        END IF
      NEXT Idx3%
    END IF
  END IF
  IF RecPos2& < 0& THEN
    RecPos2& = 0&
  END IF
  IF RecPos3& = 0& THEN
    RecPos2& = RecPos&
  END IF
  RETURN
SubLoc5:
  TmpStr$ = RIGHT$(SharedVar7(Idx%), 1)
  IF TmpStr$ = "-" THEN
    TmpStr$ = "x"
  END IF
  TmpVal8% = VAL(TmpStr$)
  IF LCASE$(TmpStr$) = "a" THEN
    TmpVal8% = 10
  END IF
  IF LCASE$(TmpStr$) = "b" THEN
    TmpVal8% = 11
  END IF
  TmpVal% = 0
  CurShipId% = ShipOwn%(Idx%)
  IF ShipOwn%(Idx%) <> TmpVal8% AND TmpVal8% > 0 THEN
    FOR Idx3% = 1 TO 500
      IF ShipOwn%(Idx3%) = TmpVal8% AND ShipX%(Idx%) = ShipX%(Idx3%) AND ShipY%(Idx%) = ShipY%(Idx3%) THEN
        CurBaseId% = Idx3%
        LoadShipRec
        IF CurShip.Colonists > 0 THEN
          TmpVal% = 1
        END IF
      END IF
    NEXT Idx3%
    IF TmpVal% = 1 THEN
      CurBaseId% = Idx%
      LoadShipRec
      CurShip.Owner = TmpVal8%
      ShipOwn%(Idx%) = TmpVal8%
      CurShip.Mission = 0
      SaveShipRec
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' CheckCheatDetect - Detect tampered ship/planet records
' -----------------------------------------------------------------------------
SUB CheckCheatDetect
  FOR Idx% = 1 TO 500
    IF SharedInt14%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      CurPlanetId% = Idx%
      LoadPlanetRec
      TmpVal% = CurBase.Owner
      IF TmpVal% > 0 AND TmpVal% <> 6 THEN
        IF RTRIM$(SharedVar3(TmpVal%)) = "VGA Planets shareware" THEN
          IF CurBase.HullTech > 6 AND CurPlanet.NativeRace <> 1 THEN
            FOR Idx2% = CurBase.HullTech TO 7 STEP -1
              CurPlanet.Credits = (Idx2% - 1) * 100 + CurPlanet.Credits
            NEXT Idx2%
            CurBase.HullTech = 6
          END IF
          IF CurBase.EngineTech > 7 AND CurPlanet.NativeRace <> 8 THEN
            FOR Idx2% = CurBase.EngineTech TO 8 STEP -1
              CurPlanet.Credits = (Idx2% - 1) * 100 + CurPlanet.Credits
            NEXT Idx2%
            CurBase.EngineTech = 7
          END IF
          IF CurBase.TorpTech > 6 AND CurPlanet.NativeRace <> 9 THEN
            FOR Idx2% = CurBase.TorpTech TO 7 STEP -1
              CurPlanet.Credits = (Idx2% - 1) * 100 + CurPlanet.Credits
            NEXT Idx2%
            CurBase.TorpTech = 6
          END IF
          IF CurBase.BeamTech > 6 AND CurPlanet.NativeRace <> 7 THEN
            FOR Idx2% = CurBase.BeamTech TO 7 STEP -1
              CurPlanet.Credits = (Idx2% - 1) * 100 + CurPlanet.Credits
            NEXT Idx2%
            CurBase.BeamTech = 6
          END IF
        END IF
      END IF
      SavePlanetRec
      SaveBaseRec
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ReportConfigDiff - Compare HCONFIG.HST against OLDFIG.HST and notify players
' -----------------------------------------------------------------------------
SUB ReportConfigDiff
  DIM FixedBuf AS STRING * 328, FixedBuf2 AS STRING * 328, Spare%, Spare2%, Spare3%, Spare4%, Spare5%, Spare6%
  DIM Spare7%, Spare8%, Spare9%, Spare10%, Spare11%, Spare12%, Spare13%, Spare14%, Spare15%, Spare16%, Spare17%, Spare18%
  DIM Spare19%, Spare20%, Spare21%, Spare22%, Spare23%, Spare24%, Spare25%, Spare26%, Spare27%, Spare28%, Spare29%, Spare30%
  DIM Spare31%, Spare32%, Spare33%, Spare34%, Spare35%, Spare36%, Spare37%, Spare38%, Spare39%, Spare40%, Spare41%, Spare42%
  DIM Spare43%, Spare44%, Spare45%, Spare46%, Spare47%, Spare48%, Spare49%, Spare50%, Spare51%, Spare52%, Spare53%, Spare54%
  DIM Spare55%, Spare56%, Spare57%, Spare58%, Spare59%, Spare60%, Spare61%, Spare62%, Spare63%, Spare64%, Spare65%, Spare66%
  DIM Spare67%, Spare68%, Spare69%, Spare70%, Spare71%, Spare72%, Spare73%, Spare74%, Spare75%, Spare76%, Spare77%, Spare78%
  DIM Spare79%, Spare80%, Spare81%, Spare82%, Spare83%, Spare84%, Spare85%, Spare86%, Spare87%, Spare88%, Spare89%, Spare90%
  DIM Spare91%, Spare92%, Spare93%, Spare94%, Spare95%, Spare96%, Spare97%, Spare98%, Spare99%, Spare100%, Spare101%, Spare102%
  DIM Spare103%, Spare104%, Spare105%, Spare106%, Spare107%, Spare108%, Spare109%, Spare110%, Spare111%, Spare112%, Spare113%, Spare114%
  DIM Spare115%, Spare116%, Spare117%, Spare118%, Spare119%, Spare120%, Spare121%, Spare122%, Spare123%, Spare124%, Spare125%, Spare126%
  DIM Spare127%, Spare128%, Spare129%, Spare130%, Spare131%, Spare132%, Spare133%, Spare134%, Spare135%, Spare136%, Spare137%, Spare138%
  DIM Spare139%, Spare140%, Spare141%, Spare142%, Spare143%, Spare144%, Spare145%, Spare146%, Spare147%, Spare148%, Spare149%, Spare150%
  DIM Spare151%, Spare152%, Spare153%, Spare154%, Spare155%, Spare156%, Spare157%, Spare158%, Spare159%, Spare160%, Spare161%, Spare162%
  DIM Spare163%, Spare164%, Spare165%, Spare166%, Spare167%, Spare168%, Spare169%, Spare170%
  DIM ArrA%(11)
  TmpVal% = 2
  IF LEN(DIR$(GameDir$ + "OLDFIG.HST")) > 0 THEN
    TmpVal% = 1
  END IF
  FileNum% = FREEFILE
  IF TmpVal% = 1 THEN
    OPEN GameDir$ + "OLDFIG.HST" FOR BINARY AS #FileNum%
    IF LOF(FileNum%) >= 328& THEN
      GET #FileNum%, 1&, FixedBuf
    ELSE
      TmpVal% = 2
    END IF
    CLOSE #FileNum%
  END IF
  IF TmpVal% = 1 THEN
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    IF LOF(FileNum%) >= 328& THEN
      GET #FileNum%, 1&, FixedBuf2
    ELSE
      TmpVal% = 2
    END IF
    CLOSE #FileNum%
  END IF
  IF TmpVal% = 1 THEN
    FOR Idx% = 1 TO 328
      IF MID$(FixedBuf, Idx%, 1) <> MID$(FixedBuf2, Idx%, 1) THEN
        TmpVal% = 2
      END IF
    NEXT Idx%
  END IF
  FOR Idx% = 1 TO 11
    IF SharedInt38%(Idx%) = 1 THEN
      ArrA%(Idx%) = 1
    END IF
    IF TmpVal% = 2 THEN
      ArrA%(Idx%) = 1
    END IF
    FOR Idx2% = 1 TO 500
      IF SharedInt13%(Idx2%) = Idx% THEN
        IF SharedVar8(Idx2%) = "con" OR SharedVar8(Idx2%) = "HCF" THEN
          ArrA%(Idx%) = 1
        END IF
      END IF
      IF SharedInt13%(Idx2%) = Idx% THEN
        IF LCASE$(SharedVar8(Idx2%)) = "noc" THEN
          ArrA%(Idx%) = 0
        END IF
      END IF
    NEXT Idx2%
    IF SharedInt15%(Idx%) = 0 THEN
      ArrA%(Idx%) = 0
    END IF
  NEXT Idx%
  OPEN GameDir$ + "OLDFIG.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, Cfg
  CLOSE #FileNum%
  TmpStr$ = GetLangStr$(563)
  IF TmpVal% <> 2 THEN
    TmpStr$ = TmpStr$ + GetLangStr$(564)
  ELSE
    TmpStr$ = TmpStr$ + SharedVar2
  END IF
  TmpStr$ = TmpStr$ + GetLangStr$(565)
  TmpStr$ = TmpStr$ + GetLangStr$(566) + STR$(Cfg.RecycleRate) + " % " + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(567)
  TmpStr$ = TmpStr$ + GetLangStr$(568) + STR$(Cfg.LargeMeteorOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(569) + YesNoStr$(Cfg.AllowMines)
  TmpStr$ = TmpStr$ + GetLangStr$(570) + YesNoStr$(Cfg.AllowAlchemy)
  TmpStr$ = TmpStr$ + GetLangStr$(571) + YesNoStr$(Cfg.DeleteOldMsgs)
  TmpStr$ = TmpStr$ + GetLangStr$(572) + YesNoStr$(Cfg.DisablePasswords)
  TmpStr$ = TmpStr$ + GetRaceName$(10, 3) + GetLangStr$(573) + YesNoStr$(Cfg.RebelsBuildFighters)
  TmpStr$ = TmpStr$ + GetRaceName$(11, 3) + GetLangStr$(573) + YesNoStr$(Cfg.ColoniesBuildFighters)
  TmpStr$ = TmpStr$ + GetRaceName$(9, 3) + GetLangStr$(573) + YesNoStr$(Cfg.RobotsBuildFighters)
  TmpStr$ = TmpStr$ + GetLangStr$(574) + STR$(Cfg.CloakFailRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetRaceName$(5, 3) + GetLangStr$(575) + YesNoStr$(Cfg.RobCloakedShips)
  TmpStr$ = TmpStr$ + GetRaceName$(8, 3) + GetLangStr$(576) + STR$(Cfg.DarkSenseRange) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(577)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(Cfg.GroundKillRatio(Idx%))
      IF Cfg.GroundKillRatio(Idx%) > 9 THEN
        TmpStr$ = TmpStr$ + " : 1" + SharedVar2
      ELSE
        TmpStr$ = TmpStr$ + "  : 1" + SharedVar2
      END IF
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + GetLangStr$(578) + STR$(Cfg.ScanRange) + SharedVar2
  TmpStr$ = TmpStr$ + GetRaceName$(2, 3) + GetLangStr$(579) + YesNoStr$(Cfg.AllowHiss)
  TmpStr$ = TmpStr$ + GetRaceName$(10, 3) + GetLangStr$(580) + YesNoStr$(Cfg.AllowRebelGround)
  TmpStr$ = TmpStr$ + GetRaceName$(1, 3) + GetLangStr$(581) + YesNoStr$(Cfg.AllowSuperRefit)
  TmpStr$ = TmpStr$ + GetLangStr$(582) + YesNoStr$(Cfg.AllowWebMines)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(583)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(Cfg.GroundDefRatio(Idx%))
      IF Cfg.GroundDefRatio(Idx%) > 9 THEN
        TmpStr$ = TmpStr$ + " : 1" + SharedVar2
      ELSE
        TmpStr$ = TmpStr$ + "  : 1" + SharedVar2
      END IF
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + GetLangStr$(584) + STR$(Cfg.CloakFuelBurn) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(585) + STR$(Cfg.SensorRange) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(586) + YesNoStr$(Cfg.AllowNewNatives)
  TmpStr$ = TmpStr$ + GetLangStr$(587) + YesNoStr$(Cfg.AllowPlanetsAttack)
  TmpStr$ = TmpStr$ + GetLangStr$(588) + STR$(Cfg.BorgAssimRate) + " %" + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(589)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(Cfg.FreeBaseFighters(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + GetLangStr$(590) + STR$(Cfg.WebDecayRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(591) + STR$(Cfg.MineDecayRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(592) + STR$(Cfg.MaxMineRadius) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(593) + STR$(Cfg.TransuraniumRate) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(594) + STR$(Cfg.StructDecayRate) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(595)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(Cfg.RaceMiningRate(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + GetLangStr$(596) + YesNoStr$(Cfg.ClimateLimitsPop)
  TmpStr$ = TmpStr$ + GetLangStr$(597) + YesNoStr$(Cfg.AllowNoFuelMove)
  TmpStr$ = TmpStr$ + GetLangStr$(598) + STR$(Cfg.MineHitOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(599) + STR$(Cfg.WebHitOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(600) + STR$(Cfg.MineScanRange) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(601)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(Cfg.RaceTaxRate(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + GetLangStr$(602) + YesNoStr$(Cfg.MinesDestroyMines)
  TmpStr$ = TmpStr$ + GetLangStr$(603) + YesNoStr$(Cfg.AllowEngineShield)
  TmpStr$ = TmpStr$ + GetLangStr$(604) + STR$(Cfg.EngineShieldPct) + " %" + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(605)
  TmpStr$ = TmpStr$ + GetLangStr$(606) + STR$(Cfg.ColFighterSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(607) + YesNoStr$(Cfg.ColFighterSweepWeb)
  TmpStr$ = TmpStr$ + GetLangStr$(608) + STR$(Cfg.MineSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(609) + STR$(Cfg.WebSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(610) + STR$(Cfg.HissEffectRate) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(611) + STR$(Cfg.RobFailOdds) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(612) + YesNoStr$(Cfg.PlanetsAttackRebels)
  TmpStr$ = TmpStr$ + GetLangStr$(613) + YesNoStr$(Cfg.PlanetsAttackKlingons)
  TmpStr$ = TmpStr$ + GetLangStr$(614) + STR$(Cfg.MineSweepRange) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(615) + STR$(Cfg.WebSweepRange) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(616) + YesNoStr$(Cfg.AllowScienceMissions)
  TmpStr$ = TmpStr$ + GetLangStr$(617) + STR$(Cfg.CloakedMineHitOdds / 10!) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(618) + STR$(Cfg.DamageForCloakFail) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(619) + YesNoStr$(Cfg.AllowFedCrewBonus)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(620)
  TmpStr$ = TmpStr$ + GetLangStr$(621) + YesNoStr$(Cfg.AllowOneEngineTow)
  TmpStr$ = TmpStr$ + GetLangStr$(622) + YesNoStr$(Cfg.AllowHyperjump)
  TmpStr$ = TmpStr$ + GetLangStr$(623) + STR$(Cfg.ClimateDeathRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(624) + YesNoStr$(Cfg.AllowGravityWells)
  TmpStr$ = TmpStr$ + GetLangStr$(625) + YesNoStr$(Cfg.CrystalsPreferDesert)
  TmpStr$ = TmpStr$ + GetLangStr$(626) + YesNoStr$(Cfg.WebHit)
  TmpStr$ = TmpStr$ + GetLangStr$(627) + YesNoStr$(Cfg.ClimateLimitsPop2)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(628)
  TmpStr$ = TmpStr$ + GetLangStr$(629) + STR$(Cfg.MaxPlanetIncome) + " mc" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(630) + STR$(Cfg.IonStormActivity) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(631) + YesNoStr$(Cfg.AllowChunneling)
  TmpStr$ = TmpStr$ + GetLangStr$(632) + YesNoStr$(Cfg.AllowDeluxeSuperSpy)
  TmpStr$ = TmpStr$ + GetLangStr$(633) + YesNoStr$(Cfg.IonStormsHideMines)
  TmpStr$ = TmpStr$ + GetLangStr$(634) + YesNoStr$(Cfg.AllowGloryDevice)
  TmpStr$ = TmpStr$ + GetLangStr$(635) + YesNoStr$(Cfg.AllowAntiCloak)
  TmpStr$ = TmpStr$ + GetLangStr$(636) + YesNoStr$(Cfg.AllowGamblingShips)
  TmpStr$ = TmpStr$ + GetLangStr$(637) + YesNoStr$(Cfg.AllowCloakedAttack)
  TmpStr$ = TmpStr$ + GetLangStr$(638) + YesNoStr$(Cfg.AllowShipCloning)
  TmpStr$ = TmpStr$ + GetLangStr$(639) + YesNoStr$(Cfg.AllowBoardingParties)
  TmpStr$ = TmpStr$ + GetLangStr$(640) + YesNoStr$(Cfg.AllowImperialAssault)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = GetLangStr$(641)
  TmpStr$ = TmpStr$ + GetLangStr$(642) + STR$(Cfg.RamScoopFuelPerLY) + " kt" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(643) + STR$(Cfg.HullTechNotSlowed) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(644) + YesNoStr$(Cfg.AllowBuildFighters)
  TmpStr$ = TmpStr$ + GetLangStr$(645) + YesNoStr$(Cfg.AllowBioscanners)
  IF Cfg.HostOption336 <> 1 THEN
    Cfg.HostOption336 = 0
  END IF
  TmpStr$ = TmpStr$ + "Loki Decloaks Birds " + YesNoStr$(Cfg.HostOption336)
  IF Cfg.HostOption338 <> 1 THEN
    Cfg.HostOption338 = 0
  END IF
  TmpStr$ = TmpStr$ + "VPA Extra Features " + YesNoStr$(Cfg.HostOption338)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 11
    TmpVal2% = 0
    IF SharedInt15%(Idx%) = 1 THEN
      TmpStr$ = "FF / ff Allies:" + SharedVar2
      FOR Idx3% = 1 TO 11
        IF Idx% <> Idx3% THEN
          IF SharedInt15%(Idx3%) THEN
            IF IsAlly%(Idx%, Idx3%) = 1 THEN
              IF (CLNG(2! ^ (Idx3% - 1)) AND SharedInt42%(Idx%)) > 0& THEN
                TmpStr$ = TmpStr$ + "Race: " + STR$(Idx3%) + " YES / "
              ELSE
                TmpStr$ = TmpStr$ + "Race: " + STR$(Idx3%) + " yes / "
              END IF
              IF IsAlly%(Idx3%, Idx%) = 1 THEN
                IF (CLNG(2! ^ (Idx% - 1)) AND SharedInt42%(Idx3%)) > 0& THEN
                  TmpStr$ = TmpStr$ + "YES" + SharedVar2
                ELSE
                  TmpStr$ = TmpStr$ + "yes" + SharedVar2
                END IF
              ELSE
                TmpStr$ = TmpStr$ + "NO" + SharedVar2
              END IF
              TmpVal2% = 1
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
    IF TmpVal2% = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' RunChunneling - Process Firecloud warp chunnel jumps and navigation reports
' -----------------------------------------------------------------------------
SUB RunChunneling
  DIM RecPos&, RecPos2&, RecPos3&
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpStr$ = ""
      FOR Idx2% = 1 TO 3
        IF INSTR("0123456789", MID$(SharedVar7(Idx%), Idx2%, 1)) > 0 THEN
          TmpStr$ = TmpStr$ + MID$(SharedVar7(Idx%), Idx2%, 1)
        END IF
      NEXT Idx2%
      TmpVal% = VAL(TmpStr$)
      IF LEN(TmpStr$) < 3 THEN
        TmpVal% = 0
      END IF
      IF TmpVal% > 0 AND TmpVal% <= 500 AND ShipOwn%(TmpVal%) = ShipOwn%(Idx%) THEN
        RecPos& = ShipX%(TmpVal%) - ShipX%(Idx%)
        RecPos& = RecPos& * RecPos&
        RecPos2& = ShipY%(TmpVal%) - ShipY%(Idx%)
        RecPos2& = RecPos2& * RecPos2&
        RecPos3& = SQR(RecPos& + RecPos2&)
        IF RecPos3& >= 100& THEN
          CurBaseId% = Idx%
          LoadShipRec
          TmpVal2% = CurShip.PosX
          TmpVal3% = CurShip.PosY
          TmpStr2$ = CurShip.ShipName
          IF CurShip.Warp = 0 AND CurShip.HullId = 56 AND CurShip.Neutronium >= 50 THEN
            CurBaseId% = TmpVal%
            LoadShipRec
            IF CurShip.HullId = 56 AND CurShip.Warp = 0 AND CurShip.Neutronium > 0 THEN
              TmpVal4% = CurShip.PosX
              TmpVal5% = CurShip.PosY
              IF (SharedInt43%(TmpVal%) AND 2) = 0 AND (SharedInt43%(Idx%) AND 2) = 0 THEN
                TmpVal6% = 0
              ELSE
                TmpVal6% = 1
              END IF
              IF (SharedInt43%(TmpVal%) AND 4) > 0 THEN
                TmpVal6% = 1
              END IF
              IF (SharedInt43%(Idx%) AND 4) > 0 THEN
                TmpVal6% = 1
              END IF
              IF TmpVal6% = 0 THEN
                GOSUB SubLoc8
              END IF
            END IF
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc8:
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) > 0 AND ShipX%(Idx2%) = TmpVal2% AND ShipY%(Idx2%) = TmpVal3% THEN
      CurBaseId% = Idx2%
      LoadShipRec
      IF CurShip.FriendlyCode = TmpStr$ OR ShipClk%(Idx2%) = 1 OR CurShip.Warp = 0 OR ShipOwn%(Idx2%) = ShipOwn%(Idx%) OR CurShip.Neutronium = 0 THEN
        SharedInt9%(Idx2%) = 0
        CurShip.PosX = TmpVal4%
        CurShip.PosY = TmpVal5%
        ShipX%(Idx2%) = TmpVal4%
        ShipY%(Idx2%) = TmpVal5%
        IF Idx2% = Idx% THEN
          CurShip.Neutronium = CurShip.Neutronium - 50
        END IF
        TmpStr3$ = GetLangStr$(646) + CurShip.ShipName + SharedVar2
        TmpStr3$ = TmpStr3$ + "ID #" + STR$(Idx2%) + SharedVar2
        IF Idx2% = Idx% THEN
          TmpStr3$ = TmpStr3$ + GetLangStr$(647)
        ELSE
          TmpStr3$ = TmpStr3$ + GetLangStr$(648)
          TmpStr3$ = TmpStr3$ + TmpStr2$ + " ID #" + STR$(Idx%) + SharedVar2
          TmpStr3$ = TmpStr3$ + GetLangStr$(649)
        END IF
        TmpStr3$ = TmpStr3$ + GetLangStr$(650) + STR$(RecPos3&) + SharedVar2
        SendPlayerMsg CurShip.Owner, "s0", Idx2%, TmpStr3$
        SaveShipRec
        PrintHostLog TmpStr3$
      END IF
    END IF
  NEXT Idx2%
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipCloning - Process 'cln' starship cloning orders at starbases
' -----------------------------------------------------------------------------
SUB RunShipCloning
  TmpVal% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  TmpVal2% = 651
  DIM RecPos&
  PrintHostLog GetLangStr$(TmpVal2%)
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) > 0 THEN
      IF LCASE$(SharedVar7(Idx2%)) = "cln" THEN
        CurShipId% = ShipOwn%(Idx2%)
        IF IsRegisteredHost% = 0 THEN
          FOR Idx3% = 1 TO 500
            IF SharedInt11%(Idx3%) = ShipX%(Idx2%) AND SharedInt12%(Idx3%) = ShipY%(Idx2%) THEN
              PrintHostLog "Clone XY good"
              IF SharedInt13%(Idx3%) = ShipOwn%(Idx2%) AND SharedInt14%(Idx3%) = ShipOwn%(Idx2%) THEN
                PrintHostLog "Clone Base Good"
                IF ShipOwn%(Idx2%) <> 5 AND ShipOwn%(Idx2%) <> 7 THEN
                  PrintHostLog "Clone Race Good"
                  IF (SharedInt43%(Idx3%) AND 1) = 0 THEN
                    PrintHostLog "Clone flag good"
                    TmpVal3% = 0
                    IF TmpVal3% = 0 THEN
                      GOSUB SubLoc9
                    END IF
                  END IF
                END IF
              END IF
            END IF
          NEXT Idx3%
        END IF
      END IF
    END IF
  NEXT Idx2%
  EXIT SUB
SubLoc9:
  TmpVal4% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) = 0 THEN
      TmpVal4% = Idx%
      EXIT FOR
    END IF
  NEXT Idx%
  IF TmpVal4% = 0 THEN
    PrintHostLog GetLangStr$(652)
  ELSEIF ShipOwn%(Idx2%) < 12 THEN
    CurBaseId% = Idx2%
    LoadShipRec
    CurShip.Warp = 0
    SaveShipRec
    TmpVal5% = 0
    FOR Idx% = 1 TO 20
      IF SharedInt2%(Idx%, ShipOwn%(Idx2%)) = CurShip.HullId THEN
        TmpVal5% = 1
        EXIT FOR
      END IF
    NEXT Idx%
    IF TmpVal5% = 1 THEN
      TmpStr$ = GetLangStr$(653) + STR$(Idx3%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(654) + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(655)
      SendPlayerMsg SharedInt14%(Idx3%), "d0", Idx3%, TmpStr$
    END IF
    IF TmpVal5% = 0 THEN
      TurnNum% = Idx3%
      LoadBaseRec
      LoadHullSpec CurShip.HullId
      TmpVal5% = 0
      IF CurBase.HullTech < CurHull.TechLevel THEN
        TmpVal5% = 1
      END IF
      PRINT "Base Slot: "; Idx3%
      IF CurShip.EngineId > 0 THEN
        LoadEngineSpec CurShip.EngineId
        IF CurBase.EngineTech < CurEngine.TechLevel THEN
          TmpVal5% = 1
        END IF
      END IF
      IF CurBase.BeamTech + 1 < CurShip.BeamType THEN
        TmpVal5% = 1
      END IF
      IF CurBase.TorpTech + 1 < CurShip.TorpType THEN
        TmpVal5% = 1
      END IF
      IF TmpVal5% = 1 THEN
        TmpStr$ = GetLangStr$(656) + STR$(Idx3%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(657) + CurShip.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(658)
        SendPlayerMsg SharedInt14%(Idx3%), "d0", Idx3%, TmpStr$
      ELSE
        TmpVal5% = 0
        CurPlanetId% = Idx3%
        LoadPlanetRec
        LoadEngineSpec CurShip.EngineId
        RecPos& = CurHull.CostCredits + CurEngine.CostCredits * CLNG(CurHull.MaxEngines)
        TmpVal6% = CurEngine.CostMoly * CurHull.MaxEngines + CurHull.CostMoly
        TmpVal7% = CurEngine.CostDur * CurHull.MaxEngines + CurHull.CostDur
        TmpVal8% = CurEngine.CostTrit * CurHull.MaxEngines + CurHull.CostTrit
        IF CurShip.BeamCount > 0 THEN
          LoadBeamSpec CurShip.BeamType
          RecPos& = CurShip.BeamCount * CLNG(CurBeam.CostCredits) + RecPos&
          TmpVal6% = TmpVal6% + CurShip.BeamCount * CurBeam.CostMoly
          TmpVal7% = TmpVal7% + CurShip.BeamCount * CurBeam.CostDur
          TmpVal8% = TmpVal8% + CurShip.BeamCount * CurBeam.CostTrit
        END IF
        IF CurShip.TorpCount > 0 THEN
          LoadTorpSpec CurShip.TorpType
          RecPos& = CurShip.TorpCount * CLNG(CurTorp.TubeCost) + RecPos&
          TmpVal6% = TmpVal6% + CurShip.TorpCount * CurTorp.CostMoly
          TmpVal7% = TmpVal7% + CurShip.TorpCount * CurTorp.CostDur
          TmpVal8% = TmpVal8% + CurShip.TorpCount * CurTorp.CostTrit
        END IF
        RecPos& = RecPos& * 2&
        TmpVal5% = 0
        IF RecPos& > CurPlanet.Credits THEN
          TmpVal5% = 1
        END IF
        IF TmpVal6% > CurPlanet.SurfMoly THEN
          TmpVal5% = 1
        END IF
        IF TmpVal7% > CurPlanet.SurfDur THEN
          TmpVal5% = 1
        END IF
        IF TmpVal8% > CurPlanet.SurfTrit THEN
          TmpVal5% = 1
        END IF
        IF TmpVal5% = 1 THEN
          TmpStr$ = GetLangStr$(659) + STR$(Idx3%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(660) + CurShip.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(661) + STR$(RecPos&) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(662) + STR$(TmpVal7%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(663) + STR$(TmpVal8%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(664) + STR$(TmpVal6%) + SharedVar2
          SendPlayerMsg SharedInt14%(Idx3%), "d0", Idx3%, TmpStr$
        END IF
        IF TmpVal5% = 0 THEN
          CurPlanet.Credits = CurPlanet.Credits - RecPos&
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - TmpVal6%
          CurPlanet.SurfDur = CurPlanet.SurfDur - TmpVal7%
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - TmpVal8%
          SavePlanetRec
          CurShip.ShipId = TmpVal4%
          CurShip.Colonists = 0
          CurShip.Credits = 0
          CurShip.Crew = CurHull.MaxCrew
          CurShip.Warp = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          CurShip.Ammo = 0
          SharedVar7(TmpVal4%) = "NcL"
          CurShip.FriendlyCode = "NcL"
          CurShip.Mission = 0
          CurShip.Damage = 0
          CurShip.Neutronium = 0
          CurShip.Duranium = 0
          CurShip.Tritanium = 0
          CurShip.Molybdenum = 0
          CurShip.Supplies = 0
          CurShip.TowTarget = 0
          CurShip.PrimaryEnemy = 0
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
          CurShip.PosX = ShipX%(Idx2%)
          CurShip.PosY = ShipY%(Idx2%)
          ShipX%(TmpVal4%) = ShipX%(Idx2%)
          ShipY%(TmpVal4%) = ShipY%(Idx2%)
          IF ShipOwn%(Idx2%) < 12 AND TmpVal% > 450 THEN
            IF SharedInt40%(ShipOwn%(Idx2%)) > 20 THEN
              SharedInt40%(ShipOwn%(Idx2%)) = SharedInt40%(ShipOwn%(Idx2%)) - (CurHull.Mass + 50) \ 50
            END IF
          END IF
          CurBaseId% = TmpVal4%
          SaveShipRec
          TmpStr$ = GetLangStr$(665) + STR$(Idx3%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(666) + CurShip.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(667)
          TmpStr$ = TmpStr$ + GetLangStr$(668) + STR$(RecPos&) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(669) + STR$(TmpVal7%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(670) + STR$(TmpVal8%) + SharedVar2
          TmpStr$ = TmpStr$ + GetLangStr$(671) + STR$(TmpVal6%) + SharedVar2
          SendPlayerMsg SharedInt14%(Idx3%), "d0", Idx3%, TmpStr$
          SharedInt43%(Idx3%) = SharedInt43%(Idx3%) OR 1
        END IF
      END IF
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunColonizeAndDisasm - Process Colonize mission and ship recycling/disassembly
' -----------------------------------------------------------------------------
SUB RunColonizeAndDisasm
  DIM RecPos&, RecPos2&, Idx&, RecPos3&, RecPos4&, RecPos5&
  PrintHostLog GetLangStr$(672)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.Mission = 6 AND CurShip.Neutronium > 0 THEN
        TmpVal2% = 0
        FOR Idx2% = 1 TO 500
          IF SharedInt11%(Idx2%) = ShipX%(Idx&) THEN
            IF SharedInt12%(Idx2%) = ShipY%(Idx&) THEN
              TmpVal2% = Idx2%
            END IF
          END IF
        NEXT Idx2%
        IF TmpVal2% > 0 THEN
          IF SharedInt13%(TmpVal2%) = ShipOwn%(Idx&) OR SharedInt13%(TmpVal2%) = 0 THEN
            TmpStr$ = GetLangStr$(673) + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At: " + GetPlanetName$(TmpVal2%) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(674)
            SharedInt13%(TmpVal2%) = ShipOwn%(Idx&)
            CurPlanetId% = TmpVal2%
            LoadPlanetRec
            CurPlanet.ColClans = CurShip.Colonists + CLNG(CurShip.Crew \ 100) + CurPlanet.ColClans + 1&
            CurPlanet.SurfNeut = CurShip.Neutronium + CurPlanet.SurfNeut
            CurPlanet.SurfDur = CurShip.Duranium + CurPlanet.SurfDur
            CurPlanet.SurfTrit = CurShip.Tritanium + CurPlanet.SurfTrit
            CurPlanet.SurfMoly = CurShip.Molybdenum + CurPlanet.SurfMoly
            CurPlanet.Supplies = CurShip.Supplies + CurPlanet.Supplies
            CurPlanet.Credits = CurShip.Credits + CurPlanet.Credits
            CurPlanet.Owner = ShipOwn%(Idx&)
            LoadHullSpec CurShip.HullId
            TmpVal3% = ((100 - CurShip.Damage) \ 100) * CurHull.Mass + CurShip.Ammo + CurHull.MaxEngines + TmpVal4% * 2 + TmpVal5% * 2
            CurPlanet.Supplies = TmpVal3% + CurPlanet.Supplies
            RecPos3& = CurHull.CostDur
            RecPos4& = CurHull.CostTrit
            RecPos5& = CurHull.CostMoly
            LoadEngineSpec CurShip.EngineId
            RecPos4& = CurEngine.CostTrit * CurHull.MaxEngines + RecPos4&
            RecPos3& = CurEngine.CostDur * CurHull.MaxEngines + RecPos3&
            RecPos5& = CurEngine.CostMoly * CurHull.MaxEngines + RecPos5&
            IF CurShip.Bays > 0 THEN
              RecPos4& = 3 * CurShip.Ammo + RecPos4&
              RecPos5& = CurShip.Ammo * 2 + RecPos5&
            END IF
            IF CurShip.BeamType > 0 AND CurShip.BeamCount > 0 THEN
              LoadBeamSpec CurShip.BeamType
              RecPos3& = CurBeam.CostDur * CurShip.BeamCount + RecPos3&
              RecPos4& = CurBeam.CostTrit * CurShip.BeamCount + RecPos4&
              RecPos5& = CurBeam.CostMoly * CurShip.BeamCount + RecPos5&
            END IF
            RecPos3& = Cfg.RecycleRate * RecPos3& \ 100&
            RecPos4& = Cfg.RecycleRate * RecPos4& \ 100&
            RecPos5& = Cfg.RecycleRate * RecPos5& \ 100&
            CurPlanet.SurfDur = CurPlanet.SurfDur + RecPos3&
            CurPlanet.SurfTrit = CurPlanet.SurfTrit + RecPos4&
            CurPlanet.SurfMoly = CurPlanet.SurfMoly + RecPos5&
            IF Cfg.RecycleRate > 0 THEN
              TmpStr$ = TmpStr$ + GetLangStr$(675)
              TmpStr$ = TmpStr$ + " " + STR$(RecPos4&) + GetLangStr$(676)
              TmpStr$ = TmpStr$ + " " + STR$(RecPos3&) + GetLangStr$(677)
              TmpStr$ = TmpStr$ + " " + STR$(RecPos5&) + GetLangStr$(678)
            END IF
            PrintHostLog STR$(Cfg.RecycleRate) + GetLangStr$(679)
            SendPlayerMsg ShipOwn%(Idx&), "p0", CurPlanetId%, TmpStr$
            SavePlanetRec
            ShipOwn%(Idx&) = 0
            InitNewShipRec
            SharedVar7(Idx&) = "AAA"
            RecPos2& = 107&
            RecPos& = (Idx& - 1&) * RecPos2& + 3&
            PUT #TmpVal%, RecPos&, CurShip
          ELSEIF SharedInt13%(TmpVal2%) > 0 AND SharedInt13%(TmpVal2%) <> ShipOwn%(Idx&) THEN
            TmpStr$ = GetLangStr$(680) + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At: " + GetPlanetName$(TmpVal2%) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(681)
            SendPlayerMsg ShipOwn%(Idx&), "p0", TmpVal2%, TmpStr$
          END IF
        END IF
      END IF
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' RunGloryDevices - Detonate D19/Saber glory devices ('pop'/'trg' friendly codes)
' -----------------------------------------------------------------------------
SUB RunGloryDevices
  PrintHostLog GetLangStr$(682)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpVal% = ShipOwn%(Idx%)
      TmpVal2% = 0
      IF SharedVar7(Idx%) = "pop" THEN
        CurBaseId% = Idx%
        LoadShipRec
        IF CurShip.HullId = 39 OR CurShip.HullId = 41 THEN
          TmpVal2% = 1
        END IF
      END IF
      IF SharedVar7(Idx%) = "trg" THEN
        CurBaseId% = Idx%
        LoadShipRec
        IF CurShip.HullId = 39 OR CurShip.HullId = 41 THEN
          FOR Idx2% = 1 TO 500
  IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) <> ShipOwn%(Idx%) AND ShipY%(Idx2%) = ShipY%(Idx%) AND ShipX%(Idx2%) = ShipX%(Idx%) AND ShipClk%(Idx2%) = 1 AND Idx% <> Idx2% AND (ShipOwn%(Idx2%) = CurShip.PrimaryEnemy OR CurShip.Mission = 4) THEN
              IF IsAlly%(ShipOwn%(Idx%), ShipOwn%(Idx2%)) = 0 THEN
                TmpVal2% = 1
              END IF
            END IF
          NEXT Idx2%
        END IF
      END IF
      IF TmpVal2% = 1 THEN
        IF CurShip.HullId = 39 THEN
          TmpSng! = .2
        END IF
        IF CurShip.HullId = 41 THEN
          TmpSng! = .1
        END IF
        TmpStr$ = GetLangStr$(683)
        TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + "ID #" + STR$(Idx%) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(684)
        TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx%)) + "," + STR$(ShipY%(Idx%)) + ")" + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(685) + CurShip.FriendlyCode + SharedVar2
        SendPlayerMsg CurShip.Owner, "s0", 0, TmpStr$
        CurShip.Owner = 0
        IF TmpVal% < 12 THEN
          SharedInt40%(TmpVal%) = SharedInt40%(TmpVal%) + 1
        END IF
        SaveShipRec
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND ShipX%(Idx2%) = ShipX%(Idx%) AND ShipY%(Idx2%) = ShipY%(Idx%) AND Idx2% <> Idx% THEN
            CurBaseId% = Idx2%
            LoadShipRec
            LoadHullSpec CurShip.HullId
            TmpSng2! = 10000! / (CurHull.Mass + 1)
            IF ShipOwn%(Idx2%) = TmpVal% OR ShipOwn%(Idx2%) = 4 THEN
              TmpSng2! = TmpSng2! * TmpSng!
            END IF
            CurShip.Damage = CurShip.Damage + TmpSng2!
            IF ShipClk%(Idx2%) = 1 AND CurShip.Damage > Cfg.DamageForCloakFail THEN
              ShipClk%(Idx2%) = 0
            END IF
            TmpStr$ = GetLangStr$(686)
            TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + CurHull.HullName + SharedVar2
            TmpStr$ = TmpStr$ + "ID #" + STR$(Idx2%) + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(687) + STR$(ShipX%(Idx%)) + " ," + STR$(ShipY%(Idx%)) + " )" + SharedVar2
            TmpStr$ = TmpStr$ + GetLangStr$(688) + STR$(CurShip.Damage) + "%" + SharedVar2
            SendPlayerMsg CurShip.Owner, "e0", CurBaseId%, TmpStr$
            TmpStr2$ = GetRaceName$(CurShip.Owner, 2)
            TmpStr$ = GetLangStr$(689) + TmpStr2$ + SharedVar2 + TmpStr$
            IF CurShip.Owner <> TmpVal% THEN
              SendPlayerMsg TmpVal%, "e0", CurBaseId%, TmpStr$
            END IF
            ShipClk%(Idx2%) = 0
            IF CurShip.Owner <> 2 AND CurShip.Damage >= 100 OR CurShip.Damage >= 150 AND CurShip.Owner = 2 THEN
              TmpVal3% = (CurHull.Mass + 100) \ 100
              IF ShipOwn%(Idx2%) <> TmpVal% AND TmpVal% <= 12 THEN
                SharedInt40%(TmpVal%) = TmpVal3% + SharedInt40%(TmpVal%)
              END IF
              ShipOwn%(Idx2%) = 0
              CurShip.Owner = 0
            END IF
            SaveShipRec
          END IF
        NEXT Idx2%
        FOR Idx2% = 1 TO 500
          IF SharedInt11%(Idx2%) = ShipX%(Idx%) AND SharedInt12%(Idx2%) = ShipY%(Idx%) THEN
            CurPlanetId% = Idx2%
            LoadPlanetRec
            IF SharedInt13%(Idx2%) <> TmpVal% THEN
              IF CurPlanet.Owner <> 2 AND CurPlanet.Owner <> 7 THEN
                CurPlanet.ColClans = CurPlanet.ColClans * .6000000238418579#
              END IF
            END IF
            IF CurPlanet.NativeRace = 5 AND CurPlanet.NativeClans > 0& THEN
              CurPlanet.Supplies = CurPlanet.NativeClans \ 10& + CurPlanet.Supplies
              CurPlanet.NativeClans = 0&
              CurPlanet.NativeRace = 0
            END IF
            IF SharedInt13%(Idx2%) <> TmpVal% THEN
              IF CurPlanet.NativeRace <> 3 AND CurPlanet.NativeRace <> 2 THEN
                CurPlanet.NativeClans = CurPlanet.NativeClans * .6000000238418579#
              END IF
              CurPlanet.Factories = CurPlanet.Factories * .75
              CurPlanet.Defense = CurPlanet.Defense * .75
              CurPlanet.Mines = CurPlanet.Mines * .75
            END IF
            SavePlanetRec
          END IF
        NEXT Idx2%
        ShipOwn%(Idx%) = 0
      END IF
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ValidateTurnFile - Verify player .TRN header, checksum, and registration key
' -----------------------------------------------------------------------------
SUB ValidateTurnFile (Arg%)
  DIM FixedBuf AS STRING * 18, FixedBuf2 AS STRING * 1, FileLen&, FileLen2&, FixedBuf3 AS STRING * 50
  DIM FixedBuf4 AS STRING * 50, RecPos&, RecPos2&, FixedBuf5 AS STRING * 25, FixedBuf6 AS STRING * 25
  DIM FixedBuf7 AS STRING * 25, FixedBuf8 AS STRING * 25
  Arg% = 0
  FileNum& = FREEFILE
  OPEN GameDir$ + "LASTTURN.HST" FOR BINARY AS #FileNum&
  GET #FileNum&, 1&, FixedBuf
  CLOSE #FileNum&
  RecPos3& = 13&
  FOR Idx& = 1 TO 18&
    RecPos3& = ASC(MID$(FixedBuf, Idx&, 1)) * 3 + RecPos3&
  NEXT Idx&
  TmpStr$ = "PLAYER" + LTRIM$(STR$(CurShipId%)) + ".TRN"
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&) - 256&
  FileLen2& = LOF(FileNum&) - 571&
  IF FileLen2& > 0& THEN
    StrBuf$ = STRING$(6, 32)
    GET #FileNum&, FileLen2&, StrBuf$
    IF StrBuf$ = "VER3.5" THEN
      PrintHostLog "Version 3.50 Client Detected"
      CheckVph35Dll CLNG(SharedInt39% - 1), RecPos4&
      SharedLong20&(CurShipId%) = RecPos4&
      SharedInt38%(CurShipId%) = 1
      RecPos5& = FileLen2& + 8&
      GET #FileNum&, RecPos5&, RecPos&
      RecPos5& = RecPos5& + 4&
      GET #FileNum&, RecPos5&, RecPos2&
      RecPos5& = RecPos5& + 4&
      GET #FileNum&, RecPos5&, FixedBuf5
      RecPos5& = RecPos5& + 25&
      GET #FileNum&, RecPos5&, FixedBuf6
      RecPos5& = RecPos5& + 25&
      GET #FileNum&, RecPos5&, FixedBuf7
      RecPos5& = RecPos5& + 25&
      GET #FileNum&, RecPos5&, FixedBuf8
      RecPos5& = RecPos5& + 25&
      GET #FileNum&, RecPos5&, FixedBuf3
      RecPos5& = RecPos5& + 50&
      GET #FileNum&, RecPos5&, FixedBuf4
      RecPos5& = RecPos5& + 50&
      SharedLong19&(CurShipId%) = (RecPos& XOR RecPos2&) AND 2147483647
      FOR Idx& = 1 TO 25&
        MID$(SharedVar5(CurShipId%), Idx&, 1) = CHR$(ASC(MID$(FixedBuf5, Idx&, 1)) XOR ASC(MID$(FixedBuf6, Idx&, 1)) AND 255)
        MID$(SharedVar6(CurShipId%), Idx&, 1) = CHR$(ASC(MID$(FixedBuf7, Idx&, 1)) XOR ASC(MID$(FixedBuf8, Idx&, 1)) AND 255)
      NEXT Idx&
      IF SharedLong20&(CurShipId%) <> SharedLong19&(CurShipId%) THEN
        PrintHostLog "Data collision Player: " + STR$(CurShipId%)
      ELSE
        PrintHostLog "Windows Client Reports OK, Player: " + STR$(CurShipId%)
      END IF
    END IF
  END IF
  IF FileLen& < 0& THEN
    TmpStr2$ = GetLangStr$(690) + TmpStr$ + GetLangStr$(691)
    WriteErrorLog TmpStr2$
    CLOSE #FileNum&
    EXIT SUB
  END IF
  RecPos6& = RecPos3&
  FOR Idx2& = 1 TO FileLen&
    GET #FileNum&, Idx2&, FixedBuf2
    RecPos3& = ASC(FixedBuf2) + RecPos3&
  NEXT Idx2&
  RecPos7& = FileLen& + 1&
  GET #FileNum&, RecPos7&, RecPos8&
  IF RecPos3& <> RecPos8& THEN
    TmpStr2$ = "ERROR : " + TmpStr$ + GetLangStr$(692)
    WriteErrorLog TmpStr2$
    RecPos9& = 0&
    FileNum2& = FREEFILE
    OPEN GameDir$ + "temp.trn" FOR OUTPUT AS #FileNum2&
    CLOSE #FileNum2&
    OPEN GameDir$ + "temp.trn" FOR BINARY AS #FileNum2&
    FOR Idx2& = FileLen& TO 1& STEP -1&
      GET #FileNum&, Idx2&, FixedBuf2
      RecPos10& = ASC(FixedBuf2)
      IF RecPos9& = 0& AND RecPos10& = 26& THEN
        PRINT "."
      ELSE
        RecPos9& = 1&
        PUT #FileNum2&, Idx2&, FixedBuf2
      END IF
    NEXT Idx2&
    CLOSE #FileNum2&
    PrintHostLog ""
    CLOSE #FileNum&
    KILL GameDir$ + TmpStr$
    NAME GameDir$ + "temp.trn" AS GameDir$ + TmpStr$
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum&
    FileLen& = LOF(FileNum&) - 256&
    IF FileLen& < 0& THEN
      TmpStr2$ = "ERROR: " + TmpStr$ + GetLangStr$(693)
      WriteErrorLog TmpStr2$
      CLOSE #FileNum&
      EXIT SUB
    END IF
    RecPos3& = RecPos6&
    FOR Idx2& = 1 TO FileLen&
      GET #FileNum&, Idx2&, FixedBuf2
      RecPos3& = ASC(FixedBuf2) + RecPos3&
    NEXT Idx2&
    RecPos7& = FileLen& + 1&
    GET #FileNum&, RecPos7&, RecPos8&
    IF RecPos3& = RecPos8& THEN
      TmpStr2$ = GetLangStr$(694)
      WriteErrorLog TmpStr2$
    ELSE
      TmpStr2$ = GetLangStr$(695) + TmpStr$ + "  )"
      WriteErrorLog TmpStr2$
      CLOSE #FileNum&
      EXIT SUB
    END IF
  END IF
  RecPos3& = 668&
  FOR Idx& = 1 TO 25&
    RecPos7& = Idx& * 4& + FileLen& + 5&
    GET #FileNum&, RecPos7&, RecPos11&
    RecPos3& = RecPos3& + RecPos11&
    RecPos11& = RecPos11& \ Idx& \ 13&
    IF RecPos11& < 256& THEN
      MID$(SharedVar3(CurShipId%), Idx&, 1) = CHR$(RecPos11&)
    END IF
  NEXT Idx&
  FOR Idx& = 1 TO 25&
    RecPos7& = Idx& * 4& + FileLen& + 105&
    GET #FileNum&, RecPos7&, RecPos11&
    RecPos3& = RecPos3& + RecPos11&
    RecPos11& = RecPos11& \ Idx& \ 13&
    IF RecPos11& < 32& THEN
      RecPos11& = 32&
    END IF
    IF RecPos11& < 256& THEN
      MID$(SharedVar4(CurShipId%), Idx&, 1) = CHR$(RecPos11&)
    END IF
  NEXT Idx&
  RecPos7& = FileLen& + 209&
  GET #FileNum&, RecPos7&, RecPos11&
  IF RecPos3& <> RecPos11& THEN
    TmpStr2$ = GetLangStr$(696) + STR$(CurShipId%) + GetLangStr$(697)
    WriteErrorLog TmpStr2$
    TmpStr2$ = GetLangStr$(698)
    WriteErrorLog TmpStr2$
    CLOSE #FileNum&
    EXIT SUB
  END IF
  FOR Idx& = 1 TO 11&
    RecPos7& = (Idx& - 1&) * 4& + FileLen& + 213&
    GET #FileNum&, RecPos7&, SharedLong18&(CurShipId%, Idx&)
  NEXT Idx&
  CLOSE #FileNum&
  TmpStr3$ = SharedVar2 + CHR$(10)
  OPEN GameDir$ + "REG.LOG" FOR BINARY AS #FileNum&
  FileLen& = LOF(FileNum&) + 1&
  IF SharedInt38%(CurShipId%) = 0 THEN
    TmpStr4$ = "Player " + STR$(CurShipId%) + " " + GetRaceName$(CurShipId%, 1) + TmpStr3$
    TmpStr4$ = TmpStr4$ + SharedVar3(CurShipId%) + TmpStr3$
    TmpStr4$ = TmpStr4$ + SharedVar4(CurShipId%) + TmpStr3$ + TmpStr3$
    PUT #FileNum&, FileLen&, TmpStr4$
  ELSE
    TmpStr4$ = "Player " + STR$(CurShipId%) + " " + GetRaceName$(CurShipId%, 1) + TmpStr3$
    TmpStr4$ = TmpStr4$ + FixedBuf3 + TmpStr3$
    TmpStr4$ = TmpStr4$ + FixedBuf4 + TmpStr3$ + TmpStr3$
    TmpStr4$ = TmpStr4$ + "Serial Number: " + SharedVar3(CurShipId%) + TmpStr3$
    TmpStr4$ = TmpStr4$ + "Reg Date: " + SharedVar4(CurShipId%) + TmpStr3$ + TmpStr3$
    PUT #FileNum&, FileLen&, TmpStr4$
  END IF
  CLOSE #FileNum&
  TmpStr5$ = CHR$(92) + CHR$(79) + CHR$(81) + CHR$(45) + CHR$(59) + CHR$(61)
  FOR Idx& = 1 TO LEN(TmpStr5$)
    MID$(TmpStr5$, Idx&, 1) = CHR$(ASC(MID$(TmpStr5$, Idx&, 1)) - 10)
  NEXT Idx&
  IF LEFT$(SharedVar4(CurShipId%), 6) = TmpStr5$ THEN
    Arg% = 0
    EXIT SUB
  END IF
  Arg% = 1
END SUB

' -----------------------------------------------------------------------------
' CheckVph35Dll - Check presence of VPH35.DLL helper file
' -----------------------------------------------------------------------------
SUB CheckVph35Dll (LongArg&, LongArg2&)
  RecPos& = 344&
  RecPos2& = 1854&
  RecPos3& = LongArg&
  DO WHILE RecPos3& > 311&
    RecPos3& = RecPos3& - 311&
  LOOP
  IF LEN(DIR$("vph35.dll")) = 0 THEN
    PrintHostLog GetLangStr$(699)
    END
  END IF
  PrintHostLog "NN = " + STR$(RecPos3&)
  FileNum& = FREEFILE
  OPEN "VPH35.DLL" FOR BINARY AS #FileNum&
  RecPos4& = (RecPos3& - 1&) * 4& + RecPos&
  RecPos5& = (RecPos3& - 1&) * 4& + RecPos2&
  GET #FileNum&, RecPos4&, RecPos6&
  GET #FileNum&, RecPos5&, RecPos7&
  CLOSE #FileNum&
  LongArg2& = (RecPos6& XOR RecPos7&) AND 2147483647
END SUB

' -----------------------------------------------------------------------------
' SendPriorityPoints - Send priority build points summary message to all races
' -----------------------------------------------------------------------------
SUB SendPriorityPoints
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) = 1 THEN
      TmpStr$ = GetLangStr$(700)
      FOR Idx2% = 1 TO 11
        IF IsAlly%(Idx%, Idx2%) = 1 THEN
          TmpStr2$ = "+"
        ELSE
          TmpStr2$ = " "
        END IF
        IF IsAlly%(Idx2%, Idx%) = 1 THEN
          TmpStr2$ = TmpStr2$ + "!"
        ELSE
          TmpStr2$ = TmpStr2$ + " "
        END IF
        IF SharedInt15%(Idx2%) = 1 THEN
          TmpStr$ = TmpStr$ + LEFT$(GetRaceName$(Idx2%, 3) + TmpStr2$ + " :                ", 15) + STR$(SharedInt40%(Idx2%)) + SharedVar2
        END IF
      NEXT Idx2%
      TmpStr$ = TmpStr$ + "HOST Version 3.22.047 " + SharedVar2
      TmpStr$ = TmpStr$ + "Compiled: March 4th, 2003" + SharedVar2
      SendPlayerMsg Idx%, "c0", 0, TmpStr$
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' LoadAllHostFiles - Load HCONFIG.HST, GEN.HST, SHIPXY, MINES, XYPLAN, and GREY
' -----------------------------------------------------------------------------
SUB LoadAllHostFiles
  DIM RecPos&, Idx&, RecPos2&
  REDIM ShipX%(500)
  REDIM ShipY%(500)
  REDIM ShipOwn%(500)
  REDIM SharedInt6%(500)
  REDIM SharedInt21%(500)
  REDIM SharedInt22%(500)
  REDIM MOwn%(500)
  REDIM SharedLong17&(500)
  REDIM MFlg%(500)
  REDIM SharedInt11%(500)
  REDIM SharedInt12%(500)
  REDIM SharedInt13%(500)
  REDIM SharedInt8%(500)
  REDIM SharedInt30%(50)
  REDIM SharedInt31%(50)
  REDIM SharedInt32%(50)
  REDIM SharedInt33%(50)
  REDIM SharedInt35%(50)
  REDIM SharedInt36%(50)
  REDIM SharedInt37%(50)
  REDIM SharedVar7(500) AS STRING * 3
  REDIM SharedVar8(500) AS STRING * 3
  REDIM SharedVar(500) AS STRING * 3
  REDIM SharedInt43%(500)
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIPXY.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, ShipX%(Idx2%)
    GET #FileNum%,, ShipY%(Idx2%)
    GET #FileNum%,, ShipOwn%(Idx2%)
    GET #FileNum%,, SharedInt6%(Idx2%)
    IF ShipOwn%(Idx2%) > 12 OR ShipOwn%(Idx2%) < 1 THEN
      ShipOwn%(Idx2%) = 0
    END IF
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum% = FREEFILE
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt21%(Idx2%)
    GET #FileNum%,, SharedInt22%(Idx2%)
    GET #FileNum%,, MOwn%(Idx2%)
    GET #FileNum%,, SharedLong17&(Idx2%)
    GET #FileNum%,, MFlg%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum% = FREEFILE
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt11%(Idx2%)
    GET #FileNum%,, SharedInt12%(Idx2%)
    GET #FileNum%,, SharedInt13%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  RecPos2& = 107&
  PrintHostLog GetLangStr$(701)
  FileNum% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurShip
    ShipOwn%(Idx&) = CurShip.Owner
    SharedVar7(Idx&) = CurShip.FriendlyCode
    FOR Idx2% = 1 TO 3
      IF MID$(SharedVar7(Idx&), Idx2%, 1) = "@" THEN
        MID$(SharedVar7(Idx&), Idx2%, 1) = "A"
      END IF
    NEXT Idx2%
    IF CurShip.ShipId <> Idx& AND CurShip.ShipId > 0 THEN
      PrintHostLog "/////"
      PrintHostLog "Error: in ship database"
      PrintHostLog "    Ship ID: " + STR$(Idx&) + " has been damaged"
      PrintHostLog "    Ship has been destroyed"
      CurShip.ShipId = 0
      CurShip.Owner = 0
      ShipOwn%(Idx&) = 0
      PUT #FileNum%, RecPos&, CurShip
    END IF
  NEXT Idx&
  PrintHostLog GetLangStr$(702)
  RecPos2& = 85&
  FileNum% = SharedInt26%(9)
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurPlanet
    IF CurPlanet.Owner > 0 THEN
      SharedInt13%(Idx&) = CurPlanet.Owner
    END IF
    IF CurPlanet.PlanetId <> Idx& THEN
      TmpStr$ = GetLangStr$(703)
      WriteErrorLog TmpStr$
    END IF
    SharedVar8(Idx&) = CurPlanet.FriendlyCode
    FOR Idx2% = 1 TO 3
      IF MID$(SharedVar8(Idx&), Idx2%, 1) = "@" THEN
        MID$(SharedVar8(Idx&), Idx2%, 1) = "A"
      END IF
    NEXT Idx2%
  NEXT Idx&
  RecPos2& = 156&
  FileNum% = SharedInt26%(10)
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurBase
    SharedInt14%(Idx&) = CurBase.Owner
  NEXT Idx&
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 11
    RecPos& = Idx2% * 2 + 45
    GET #FileNum%, RecPos&, SharedInt15%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum2% = FREEFILE
  OPEN "hull.txt" FOR BINARY AS #FileNum2%
  FileNum% = FREEFILE
  OPEN "TRUEHULL.DAT" FOR BINARY AS #FileNum%
  FOR Idx3% = 1 TO 11
    TmpStr2$ = "Race " + STR$(Idx3%) + CHR$(13) + CHR$(10)
    FOR Idx2% = 1 TO 20
      RecPos& = (Idx2% - 1) * 2 + (Idx3% - 1) * 40 + 1
      GET #FileNum%, RecPos&, SharedInt2%(Idx2%, Idx3%)
      TmpStr2$ = TmpStr2$ + "," + STR$(SharedInt2%(Idx2%, Idx3%))
    NEXT Idx2%
    TmpStr2$ = TmpStr2$ + CHR$(13) + CHR$(10)
    PUT #FileNum2%,, TmpStr2$
  NEXT Idx3%
  CLOSE #FileNum%
  CLOSE #FileNum2%
  TmpStr3$ = "GREY.HST"
  IF LEN(DIR$(GameDir$ + TmpStr3$)) > 0 THEN
    OPEN GameDir$ + TmpStr3$ FOR BINARY AS #FileNum%
    FOR Idx2% = 1 TO 500
      RecPos& = (Idx2% - 1) * 2 + 1
      GET #FileNum%, RecPos&, SharedInt8%(Idx2%)
    NEXT Idx2%
    RecPos2& = 16&
    FOR Idx2% = 1 TO 50
      RecPos& = (Idx2% - 1) * RecPos2& + 1001&
      GET #FileNum%, RecPos&, SharedInt30%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt31%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt32%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt33%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt35%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt36%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt37%(Idx2%)
    NEXT Idx2%
    FOR Idx2% = 1 TO 11
      RecPos& = (Idx2% - 1) * 2 + 1801
      GET #FileNum%, RecPos&, SharedInt40%(Idx2%)
    NEXT Idx2%
    FOR Idx2% = 1 TO 11
      RecPos& = (Idx2% - 1) * 2 + 1823
      GET #FileNum%, RecPos&, SharedInt41%(Idx2%)
    NEXT Idx2%
    FOR Idx2% = 1 TO 500
      RecPos& = (Idx2% - 1) * 2 + 1848
      GET #FileNum%, RecPos&, SharedInt43%(Idx2%)
    NEXT Idx2%
    IF LOF(FileNum%) > 2852& THEN
      FOR Idx2% = 1 TO 11
        RecPos& = (Idx2% - 1) * 2 + 2848
        GET #FileNum%, RecPos&, SharedInt42%(Idx2%)
      NEXT Idx2%
    ELSE
      FOR Idx2% = 1 TO 11
        SharedInt42%(Idx2%) = 0
      NEXT Idx2%
    END IF
    CLOSE #FileNum%
  END IF
  TmpVal% = 0
  IF LEN(DIR$(GameDir$ + "HCONFIG.HST")) > 0 THEN
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    IF LOF(FileNum%) < 336& THEN
      PrintHostLog GetLangStr$(704)
      TmpVal% = 1
    ELSE
      GET #FileNum%, 1&, Cfg
    END IF
    CLOSE #FileNum%
  ELSE
    TmpVal% = 1
    PrintHostLog GetLangStr$(705)
  END IF
  IF TmpVal% = 1 THEN
    Cfg.RecycleRate = 75
    Cfg.LargeMeteorOdds = 2
    Cfg.AllowMines = 1
    Cfg.AllowAlchemy = 1
    Cfg.DeleteOldMsgs = 0
    Cfg.DisablePasswords = 0
    FOR Idx2% = 1 TO 11
      Cfg.GroundKillRatio(Idx2%) = 1
      Cfg.GroundDefRatio(Idx2%) = 1
      Cfg.FreeBaseFighters(Idx2%) = 0
      Cfg.RaceMiningRate(Idx2%) = 100
      Cfg.RaceTaxRate(Idx2%) = 100
    NEXT Idx2%
    Cfg.GroundKillRatio(2) = 30
    Cfg.GroundDefRatio(2) = 10
    Cfg.GroundKillRatio(4) = 15
    Cfg.GroundDefRatio(4) = 5
    Cfg.FreeBaseFighters(8) = 5
    Cfg.RaceMiningRate(1) = 70
    Cfg.RaceMiningRate(2) = 200
    Cfg.RaceTaxRate(1) = 200
    Cfg.RebelsBuildFighters = 1
    Cfg.ColoniesBuildFighters = 1
    Cfg.RobotsBuildFighters = 1
    Cfg.CloakFailRate = 0
    Cfg.RobCloakedShips = 0
    Cfg.ScanRange = 300
    Cfg.DarkSenseRange = 200
    Cfg.AllowHiss = 1
    Cfg.AllowRebelGround = 1
    Cfg.AllowSuperRefit = 1
    Cfg.AllowWebMines = 1
    Cfg.CloakFuelBurn = 5
    Cfg.SensorRange = 200
    Cfg.AllowNewNatives = 1
    Cfg.AllowPlanetsAttack = 1
    Cfg.BorgAssimRate = 100
    Cfg.WebDecayRate = 5
    Cfg.MineDecayRate = 5
    Cfg.MaxMineRadius = 150
    Cfg.TransuraniumRate = 5
    Cfg.StructDecayRate = 1
    Cfg.ClimateLimitsPop = 0
    Cfg.AllowNoFuelMove = 1
    Cfg.MineHitOdds = 1
    Cfg.WebHitOdds = 5
    Cfg.MineScanRange = 200
    Cfg.MinesDestroyMines = 1
    Cfg.AllowEngineShield = 0
    Cfg.EngineShieldPct = 50
    Cfg.ColFighterSweepRate = 20
    Cfg.ColFighterSweepWeb = 0
    Cfg.MineSweepRate = 4
    Cfg.WebSweepRate = 3
    Cfg.HissEffectRate = 5
    Cfg.RobFailOdds = 1
    Cfg.PlanetsAttackRebels = 0
    Cfg.PlanetsAttackKlingons = 0
    Cfg.MineSweepRange = 5
    Cfg.WebSweepRange = 0
    Cfg.AllowScienceMissions = 1
    Cfg.CloakedMineHitOdds = 5
    Cfg.DamageForCloakFail = 1
    Cfg.AllowFedCrewBonus = 1
    Cfg.SmallMeteorOdds = 0
    Cfg.SmallMinNeut = 10&
    Cfg.SmallMinDur = 10&
    Cfg.SmallMinTrit = 10&
    Cfg.SmallMinMoly = 10&
    Cfg.SmallMaxNeut = 200
    Cfg.SmallMaxNeutHi = 0
    Cfg.SmallMaxDur = 200&
    Cfg.SmallMaxTrit = 200&
    Cfg.SmallMaxMoly = 200&
    Cfg.LargeMeteorCount = 0
    Cfg.LargeMinNeut = 100&
    Cfg.LargeMinDur = 100&
    Cfg.LargeMinTrit = 100&
    Cfg.LargeMinMoly = 100&
    Cfg.LargeMaxNeut = 10000&
    Cfg.LargeMaxDur = 9000&
    Cfg.LargeMaxTrit = 9000&
    Cfg.LargeMaxMoly = 7000&
    Cfg.SendMeteorMsgs = 1
    Cfg.AllowOneEngineTow = 0
    Cfg.AllowHyperjump = 1
    Cfg.ClimateDeathRate = 10
    Cfg.AllowGravityWells = 1
    Cfg.CrystalsPreferDesert = 1
    Cfg.WebHit = 0
    Cfg.ClimateLimitsPop2 = 1
    Cfg.MaxPlanetIncome = 5000&
    Cfg.IonStormActivity = 5
    Cfg.AllowChunneling = 1
    Cfg.AllowDeluxeSuperSpy = 1
    Cfg.IonStormsHideMines = 1
    Cfg.AllowGloryDevice = 1
    Cfg.AllowAntiCloak = 1
    Cfg.AllowGamblingShips = 1
    Cfg.AllowCloakedAttack = 1
    Cfg.AllowShipCloning = 1
    Cfg.AllowBoardingParties = 1
    Cfg.AllowImperialAssault = 1
    Cfg.RamScoopFuelPerLY = 2
    Cfg.AllowBuildFighters = 1
    Cfg.AllowBioscanners = 1
    Cfg.HullTechNotSlowed = 7
    Cfg.HostOption336 = 0
    Cfg.HostOption338 = 0
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, Cfg
    CLOSE #FileNum%
  END IF
  FOR Idx2% = 1 TO 11
    IF Cfg.GroundKillRatio(Idx2%) < 1 THEN
      Cfg.GroundKillRatio(Idx2%) = 1
    END IF
    IF Cfg.GroundDefRatio(Idx2%) < 1 THEN
      Cfg.GroundDefRatio(Idx2%) = 1
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' WriteScoreLog - Compute player scores and write SCORE.LOG and GEN.HST scores
' -----------------------------------------------------------------------------
SUB WriteScoreLog
  DIM ArrA&(11)
  FOR Idx% = 1 TO 11
    SharedInt16%(Idx%) = 0
    SharedInt19%(Idx%) = 0
    SharedInt18%(Idx%) = 0
    SharedInt17%(Idx%) = 0
  NEXT Idx%
  IF LEN(DIR$("noscore.pln")) = 0 THEN
    FOR Idx% = 1 TO 500
      IF SharedInt13%(Idx%) > 0 AND SharedInt13%(Idx%) < 12 THEN
        SharedInt16%(SharedInt13%(Idx%)) = SharedInt16%(SharedInt13%(Idx%)) + 1
      END IF
      IF SharedInt14%(Idx%) > 0 AND SharedInt14%(Idx%) < 12 THEN
        IF SharedInt13%(Idx%) = SharedInt14%(Idx%) THEN
          SharedInt19%(SharedInt14%(Idx%)) = SharedInt19%(SharedInt14%(Idx%)) + 1
        END IF
      END IF
      IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) < 12 THEN
        CurBaseId% = Idx%
        LoadShipRec
        IF CurShip.BeamCount = 0 AND CurShip.TorpCount = 0 AND CurShip.Bays = 0 THEN
          SharedInt18%(ShipOwn%(Idx%)) = SharedInt18%(ShipOwn%(Idx%)) + 1
        ELSE
          SharedInt17%(ShipOwn%(Idx%)) = SharedInt17%(ShipOwn%(Idx%)) + 1
        END IF
      END IF
    NEXT Idx%
    FOR Idx% = 1 TO 11
      RecPos& = SharedInt16%(Idx%)
      RecPos2& = SharedInt17%(Idx%)
      RecPos3& = SharedInt18%(Idx%)
      RecPos4& = SharedInt19%(Idx%)
      ArrA&(Idx%) = RecPos& * 10& + RecPos2& * 10& + RecPos4& * 120& + RecPos3&
    NEXT Idx%
  ELSE
    PrintHostLog "Score Disabled"
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "SCORE.LOG" FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
  OPEN GameDir$ + "SCORE.LOG" FOR BINARY AS #FileNum%
  TmpStr$ = TmpStr$ + GetLangStr$(706)
  TmpStr$ = TmpStr$ + CHR$(10)
  TmpStr$ = TmpStr$ + GetLangStr$(707)
  TmpStr$ = TmpStr$ + CHR$(10)
  PUT #FileNum%,, TmpStr$
  PrintHostLog TmpStr$
  FOR Idx% = 1 TO 11
    RecPos5& = 0&
    TmpVal% = 0
    FOR Idx2% = 1 TO 11
      IF ArrA&(Idx2%) > 0& THEN
        IF ArrA&(Idx2%) >= RecPos5& THEN
          TmpVal% = Idx2%
          RecPos5& = ArrA&(Idx2%)
        END IF
      END IF
    NEXT Idx2%
    IF TmpVal% > 0 THEN
      TmpStr$ = " " + GetRaceName$(TmpVal%, 3)
      DO WHILE LEN(TmpStr$) < 13
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(ArrA&(TmpVal%))
      DO WHILE LEN(TmpStr$) < 22
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt16%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 31
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt19%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 41
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt17%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 51
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt18%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 61
        TmpStr$ = TmpStr$ + " "
      LOOP
      ArrA&(TmpVal%) = -1&
      TmpStr$ = TmpStr$ + SharedVar2 + CHR$(10)
      PUT #FileNum%,, TmpStr$
      PrintHostLog TmpStr$
    END IF
  NEXT Idx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' CheckMineTorpSpec - Load torpedo spec for mine-laying calculations
' -----------------------------------------------------------------------------
SUB CheckMineTorpSpec
  IF CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
    CurShipId% = CurShip.Owner
    IF IsRegisteredHost% = 0 THEN
      LoadTorpSpec CurShip.TorpType
      DO WHILE CurShip.Credits >= CurTorp.TorpCost AND CurShip.Molybdenum > 0 AND CurShip.Tritanium > 0 AND CurShip.Duranium > 0
        CurShip.Credits = CurShip.Credits - CurTorp.TorpCost
        CurShip.Molybdenum = CurShip.Molybdenum - 1
        CurShip.Tritanium = CurShip.Tritanium - 1
        CurShip.Duranium = CurShip.Duranium - 1
        CurShip.Ammo = CurShip.Ammo + 1
      LOOP
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' RunMineSweeping - Process Mine Sweep mission and Colonial fighter mine sweeping
' -----------------------------------------------------------------------------
SUB RunMineSweeping
  DIM Idx&, RecPos&, RecPos2&, Spare%, Spare2%, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&, RecPos9&, RecPos10&, RecPos11&, RecPos12&
  TmpVal% = 2! ^ 12! + 1
  FOR Idx2% = 1 TO 11
    MFlg%(Idx2%) = MFlg%(Idx2%) AND TmpVal%
  NEXT Idx2%
  PrintHostLog GetLangStr$(708)
  RecPos12& = Cfg.MineScanRange
  TmpVal2% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 AND ShipOwn%(Idx&) <= 11 THEN
      RecPos3& = 107&
      RecPos& = (Idx& - 1&) * RecPos3& + 3&
      GET #TmpVal2%, RecPos&, CurShip
      IF CurShip.Mission = 2 AND CurShip.Neutronium > 0 THEN
        CurShipId% = CurShip.Owner
        FOR Idx3% = 1 TO 500
          IF (MFlg%(Idx3%) AND CLNG(2! ^ 12!)) = 0& OR CurShip.Owner = 11 THEN
            TmpVal3% = 0
            IF CurShip.Owner > 0 AND CurShip.Owner < 12 AND MOwn%(Idx3%) > 0 AND MOwn%(Idx3%) < 12 AND CurShip.FriendlyCode = SharedVar9(MOwn%(Idx3%)) THEN
              IF SharedVar9(MOwn%(Idx3%)) <> "AAA" THEN
                TmpVal3% = 1
              END IF
            END IF
            IF TmpVal3% = 0 AND SharedVar(Idx3%) <> CurShip.FriendlyCode AND SharedLong17&(Idx3%) > 0& AND MOwn%(Idx3%) > 0 AND MOwn%(Idx3%) < 13 AND MOwn%(Idx3%) <> CurShipId% THEN
              RecPos4& = CurShip.PosX - SharedInt21%(Idx3%)
              RecPos5& = CurShip.PosY - SharedInt22%(Idx3%)
              RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#) - SQR(SharedLong17&(Idx3%))
              IF RecPos6& < RecPos12& THEN
                MFlg%(Idx3%) = MFlg%(Idx3%) OR CLNG(2! ^ ShipOwn%(Idx&))
                TmpStr$ = GetLangStr$(709) + CurShip.ShipName + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(710) + LTRIM$(STR$(SharedInt21%(Idx3%)))
                TmpStr$ = TmpStr$ + " , " + LTRIM$(STR$(SharedInt22%(Idx3%))) + " )" + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(711) + GetRaceName$(MOwn%(Idx3%), 3) + GetLangStr$(712)
                IF RecPos6& > 0& THEN
                  TmpStr$ = TmpStr$ + GetLangStr$(713) + STR$(RecPos6&) + GetLangStr$(714)
                ELSE
                  TmpStr$ = TmpStr$ + GetLangStr$(715)
                END IF
                TmpStr$ = TmpStr$ + GetLangStr$(716) + STR$(SharedLong17&(Idx3%)) + GetLangStr$(717)
                TmpStr$ = TmpStr$ + GetLangStr$(718) + STR$(Idx3%) + SharedVar2
                TmpStr$ = TmpStr$ + GetLangStr$(719) + STR$(INT(SQR(SharedLong17&(Idx3%)) * 2#)) + GetLangStr$(720)
                IF CurShip.BeamCount = 0 THEN
                  IF CurShip.Owner < 11 THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(721)
                  END IF
                ELSE
                  IF (MFlg%(Idx3%) AND 1) = 0 THEN
                    TmpVal4% = Cfg.MineSweepRange
                    TmpVal5% = Cfg.MineSweepRate
                  ELSE
                    TmpVal4% = Cfg.WebSweepRange
                    TmpVal5% = Cfg.WebSweepRate
                  END IF
                  IF TmpVal4% < RecPos6& THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(722) + STR$(RecPos6& - TmpVal4%) + GetLangStr$(723)
                  ELSEIF IsAlly%(CurShip.Owner, MOwn%(Idx3%)) = 0 THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(724)
                    RecPos8& = CurShip.BeamCount
                    RecPos9& = CurShip.BeamType
                    RecPos10& = TmpVal5%
                    RecPos11& = RecPos8& * RecPos9& * RecPos9& * RecPos10&
                    IF SharedLong17&(Idx3%) < RecPos11& THEN
                      RecPos11& = SharedLong17&(Idx3%)
                    END IF
                    SharedLong17&(Idx3%) = SharedLong17&(Idx3%) - RecPos11&
                    TmpStr$ = TmpStr$ + STR$(RecPos11&) + GetLangStr$(725)
                  END IF
                END IF
                IF CurShip.Owner = 11 AND CurShip.Bays > 0 AND CurShip.Ammo > 0 AND RecPos6& < 101& AND MOwn%(Idx3%) <> 11 AND ((MFlg%(Idx3%) AND 1) = 0 OR (MFlg%(Idx3%) AND 1) = 1 AND Cfg.ColFighterSweepWeb = 1) THEN
                  IF IsAlly%(CurShip.Owner, MOwn%(Idx3%)) = 0 THEN
                    RecPos8& = CurShip.Ammo
                    RecPos9& = Cfg.ColFighterSweepRate
                    RecPos11& = RecPos8& * RecPos9&
                    IF SharedLong17&(Idx3%) < RecPos11& THEN
                      RecPos11& = SharedLong17&(Idx3%)
                    END IF
                    SharedLong17&(Idx3%) = SharedLong17&(Idx3%) - RecPos11&
                    TmpStr$ = TmpStr$ + GetLangStr$(726) + STR$(RecPos11&) + GetLangStr$(727)
                  END IF
                END IF
                TmpStr$ = TmpStr$ + STR$(SharedLong17&(Idx3%)) + GetLangStr$(728)
                IF SharedLong17&(Idx3%) < 1& THEN
                  MOwn%(Idx3%) = 0
                END IF
                SendPlayerMsg ShipOwn%(Idx&), "m0", Idx3%, TmpStr$
              END IF
            END IF
          END IF
        NEXT Idx3%
        FOR Idx3% = 1 TO 500
          IF SharedLong17&(Idx3%) > 0& AND MOwn%(Idx3%) = CurShipId% THEN
            RecPos4& = CurShip.PosX - SharedInt21%(Idx3%)
            RecPos5& = CurShip.PosY - SharedInt22%(Idx3%)
            RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#) - SQR(SharedLong17&(Idx3%))
            IF RecPos6& < RecPos12& THEN
              TmpStr$ = GetLangStr$(729) + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(730) + STR$(SharedInt21%(Idx3%)) + " , " + STR$(SharedInt22%(Idx3%)) + " )" + SharedVar2
              TmpStr$ = TmpStr$ + GetLangStr$(731) + STR$(SharedLong17&(Idx3%)) + GetLangStr$(732)
              TmpStr$ = TmpStr$ + STR$(Idx3%) + SharedVar2
              IF (MFlg%(Idx3%) AND 1) = 1 THEN
                TmpStr$ = TmpStr$ + GetLangStr$(733)
              END IF
              IF RecPos6& > 0& THEN
                TmpStr$ = TmpStr$ + GetLangStr$(734) + STR$(RecPos6&) + GetLangStr$(735)
              ELSE
                TmpStr$ = TmpStr$ + GetLangStr$(736)
                IF CurShip.FriendlyCode = "msc" AND IsRegisteredHost% = 0 AND CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
                  LoadHullSpec CurShip.HullId
                  RecPos2& = HostRand100%
                  RecPos8& = CurShip.TorpType
                  RecPos2& = RecPos2& * RecPos8& * RecPos8&
                  IF CurShip.Owner = 9 THEN
                    RecPos2& = RecPos2& * 4&
                  END IF
                  IF SharedLong17&(Idx3%) < RecPos2& THEN
                    RecPos2& = SharedLong17&(Idx3%)
                  END IF
                  SharedLong17&(Idx3%) = SharedLong17&(Idx3%) - RecPos2&
                  IF CurShip.TorpType > 0 THEN
                    TmpVal6% = RecPos2& \ RecPos8& * RecPos8&
                    IF CurShip.Owner = 9 THEN
                      TmpVal6% = TmpVal6% \ 4
                    END IF
                    CurShip.Ammo = CurShip.Ammo + TmpVal6%
                    RecPos3& = 107&
                    RecPos& = (Idx& - 1&) * RecPos3& + 3&
                    PUT #TmpVal2%, RecPos&, CurShip
                  END IF
                  TmpStr$ = TmpStr$ + GetLangStr$(737) + STR$(RecPos2&) + GetLangStr$(738)
                  IF (MFlg%(Idx3%) AND 1) = 1 THEN
                    TmpStr$ = TmpStr$ + GetLangStr$(739)
                  END IF
                  TmpStr$ = TmpStr$ + GetLangStr$(740) + STR$(TmpVal6%) + GetLangStr$(741)
                END IF
              END IF
              TmpVal7% = 0
              RecPos7& = 100000000
              FOR Idx2% = 1 TO 500
                IF SharedInt13%(Idx2%) = CurShipId% THEN
                  RecPos4& = SharedInt11%(Idx2%) - SharedInt21%(Idx3%)
                  RecPos5& = SharedInt12%(Idx2%) - SharedInt22%(Idx3%)
                  RecPos6& = RecPos4& ^ 2# + RecPos5& ^ 2#
                  IF RecPos6& < RecPos7& THEN
                    TmpVal7% = Idx2%
                    RecPos7& = RecPos6&
                  END IF
                END IF
              NEXT Idx2%
              IF TmpVal7% > 0 THEN
                IF MOwn%(Idx3%) > 0 AND MOwn%(Idx3%) < 12 AND SharedVar9(MOwn%(Idx3%)) <> "AAA" THEN
                  TmpStr$ = TmpStr$ + GetLangStr$(742) + SharedVar9(MOwn%(Idx3%)) + SharedVar2
                END IF
                TmpStr$ = TmpStr$ + GetLangStr$(743) + STR$(TmpVal7%) + SharedVar2
              END IF
              SendPlayerMsg ShipOwn%(Idx&), "m0", Idx3%, TmpStr$
            END IF
          END IF
        NEXT Idx3%
      END IF
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' CalcAllShipMasses - Compute total mass of all 500 ships for movement and combat
' -----------------------------------------------------------------------------
SUB CalcAllShipMasses
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PrintHostLog GetLangStr$(750)
  TmpVal% = SharedInt26%(1)
  TmpVal2% = SharedInt26%(6)
  TmpVal3% = SharedInt26%(11)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      TmpVal4% = 0
      CurBaseId% = Idx&
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      TmpStr$ = LEFT$(CurShip.FriendlyCode + "AAA", 3)
      TmpStr2$ = ""
      FOR Idx2% = 1 TO 3
        TmpStr3$ = MID$(TmpStr$, Idx2%, 1)
        IF INSTR("0123456789", TmpStr3$) > 0 THEN
          TmpStr2$ = TmpStr2$ + TmpStr3$
        END IF
      NEXT Idx2%
      IF LEN(TmpStr2$) < 3 THEN
        TmpVal5% = 1000
      ELSE
        TmpVal5% = VAL(TmpStr2$)
      END IF
      IF CurShip.Neutronium < 1 THEN
        TmpVal5% = 1000
      END IF
      IF TmpVal5% = 0 THEN
        SharedInt25%(Idx&) = 1000
      ELSE
        SharedInt25%(Idx&) = TmpVal5%
      END IF
      IF SharedInt25%(Idx&) >= 1000 THEN
        IF CurShip.Mission <> 4 THEN
          SharedInt25%(Idx&) = SharedInt25%(Idx&) + 10
        END IF
        IF CurShip.PrimaryEnemy = 0 THEN
          SharedInt25%(Idx&) = SharedInt25%(Idx&) + 5
        END IF
      END IF
      IF CurShip.Neutronium < 1 THEN
        CurShip.Mission = 0
        CurShip.Neutronium = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Duranium < 1 THEN
        CurShip.Duranium = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Tritanium < 1 THEN
        CurShip.Tritanium = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Molybdenum < 1 THEN
        CurShip.Molybdenum = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Mission < 7 AND (CurShip.TowTarget > 0 OR CurShip.InterceptTarget > 0) THEN
        CurShip.TowTarget = 0
        CurShip.InterceptTarget = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Neutronium < 1 THEN
        CurShip.TowTarget = 0
        CurShip.InterceptTarget = 0
        CurShip.Mission = 0
        IF Cfg.AllowNoFuelMove = 0 THEN
          CurShip.Warp = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
        END IF
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.ShipId > 500 THEN
        PrintHostLog GetLangStr$(751) + STR$(CurShip.ShipId)
        CurShip.Owner = 0
        CurShip.ShipId = 0
        ShipOwn%(Idx&) = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Bays < 1 AND CurShip.TorpCount < 1 AND CurShip.Ammo > 0 THEN
        CurShip.Ammo = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.FriendlyCode = "mkt" THEN
        CheckMineTorpSpec
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 99 AND CurShip.Owner <> 2 THEN
        CurShip.Owner = 0
        CurShip.ShipId = 0
        ShipOwn%(Idx&) = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 151 AND CurShip.Owner = 2 THEN
        CurShip.Owner = 0
        CurShip.ShipId = 0
        ShipOwn%(Idx&) = 0
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Bays > 0 AND (CurShip.TorpCount > 0 OR CurShip.TorpType > 0) THEN
        CurShip.TorpType = 0
        CurShip.TorpCount = 0
        PrintHostLog "Fixed: Dirty Carrier"
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 0 AND CurShip.Supplies >= 5 THEN
        DO WHILE CurShip.Damage > 0 AND CurShip.Supplies >= 5
          CurShip.Damage = CurShip.Damage - 1
          CurShip.Supplies = CurShip.Supplies - 5
        LOOP
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Damage > 10 THEN
        TmpVal6% = 10 - CurShip.Damage \ 10
        IF CurShip.Owner = 2 THEN
          TmpVal6% = TmpVal6% + 4
        END IF
        IF CurShip.Warp > TmpVal6% THEN
          CurShip.Warp = TmpVal6%
        END IF
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF ShipClk%(Idx&) = 1 AND CurShip.Damage >= Cfg.DamageForCloakFail THEN
        ShipClk%(Idx&) = 0
      END IF
      LoadHullSpec CurShip.HullId
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        PrintHostLog GetLangStr$(752) + STR$(Idx&)
        PrintHostLog CurShip.ShipName + " " + CurHull.HullName + " " + STR$(CurShip.Neutronium)
        PrintHostLog GetLangStr$(753) + STR$(CurShip.Owner)
        CurShip.Neutronium = CurHull.MaxFuel
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      TmpVal7% = 0
      IF CurShip.BeamType > 0 THEN
        RecPos2& = 36&
        RecPos& = (CurShip.BeamType - 1) * RecPos2& + 1&
        GET #TmpVal2%, RecPos&, CurBeam
        TmpVal7% = TmpVal7% + CurBeam.Mass * CurShip.BeamCount
      END IF
      IF CurShip.TowTarget > 0 AND CurShip.Mission <> 7 AND CurShip.Mission < 20 THEN
        CurShip.TowTarget = 0
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.Mission = 7 AND (CurShip.TowTarget = Idx& OR CurHull.MaxEngines < 2 AND Cfg.AllowOneEngineTow = 0) THEN
        CurShip.Mission = 0
        CurShip.TowTarget = 0
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.TorpType > 0 THEN
        RecPos2& = 38&
        RecPos& = (CurShip.TorpType - 1) * RecPos2& + 1&
        GET #TmpVal3%, RecPos&, CurTorp
        TmpVal7% = TmpVal7% + CurTorp.Mass * CurShip.TorpCount
      END IF
      TmpVal4% = CurShip.Ammo + CurShip.Molybdenum + CurShip.Tritanium
      TmpVal4% = CurShip.Duranium + TmpVal4% + CurShip.Colonists + CurShip.Supplies
      IF CurHull.MaxCargo < TmpVal4% THEN
        PrintHostLog GetLangStr$(754)
        DO WHILE CurHull.MaxCargo < TmpVal4%
          IF CurShip.Ammo > 0 THEN
            CurShip.Ammo = CurShip.Ammo - 1
          END IF
          IF CurShip.Molybdenum > 0 THEN
            CurShip.Molybdenum = CurShip.Molybdenum - 1
          END IF
          IF CurShip.Tritanium > 0 THEN
            CurShip.Tritanium = CurShip.Tritanium - 1
          END IF
          IF CurShip.Duranium > 0 THEN
            CurShip.Duranium = CurShip.Duranium - 1
          END IF
          IF CurShip.Supplies > 0 THEN
            CurShip.Supplies = CurShip.Supplies - 1
          END IF
          IF CurShip.Colonists > 0 THEN
            CurShip.Colonists = CurShip.Colonists - 1
          END IF
          TmpVal4% = CurShip.Ammo + CurShip.Molybdenum + CurShip.Tritanium
          TmpVal4% = CurShip.Duranium + TmpVal4% + CurShip.Colonists + CurShip.Supplies
        LOOP
        RecPos2& = 107&
        RecPos& = (Idx& - 1&) * RecPos2& + 3&
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      TmpVal8% = TmpVal4% + CurHull.Mass + CurShip.Neutronium + TmpVal7%
      SharedInt6%(Idx&) = TmpVal8%
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' AppendNewMsg - Append an encoded message to MESSPNT.NEW and MESS.NEW
' -----------------------------------------------------------------------------
SUB AppendNewMsg (Arg%, TextArg$)
  DIM RecPos&, RecPos2&, Spare%, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&, RecPos8&
  IF TextArg$ = "" THEN
    EXIT SUB
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.NEW" FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  TmpVal% = TmpVal% + 1
  PUT #FileNum%, 1&, TmpVal%
  RecPos3& = TmpVal%
  RecPos3& = (RecPos3& - 1&) * 8& + 3&
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal2% = LEN(TextArg$)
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
  OPEN GameDir$ + "MESS.NEW" FOR BINARY AS #FileNum%
  PUT #FileNum%, RecPos&, TextArg$
  RecPos& = TmpVal2% + RecPos&
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' RunSuperRefit - Process Federation Super Refit mission at friendly starbases
' -----------------------------------------------------------------------------
SUB RunSuperRefit
  DIM Idx&, RecPos&, RecPos2&
  PrintHostLog GetLangStr$(755)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) = 1 THEN
      RecPos& = 107&
      RecPos2& = (Idx& - 1&) * RecPos& + 3&
      GET #TmpVal%, RecPos2&, CurShip
      IF CurShip.Owner = 1 AND CurShip.Neutronium > 0 AND CurShip.Mission = 9 AND Cfg.AllowSuperRefit = 1 THEN
        GOSUB SubLoc10
        PUT #TmpVal%, RecPos2&, CurShip
      END IF
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc10:
  TmpVal2% = 0
  FOR Idx2% = 1 TO 500
    IF SharedInt11%(Idx2%) = ShipX%(Idx&) AND SharedInt12%(Idx2%) = ShipY%(Idx&) AND SharedInt13%(Idx2%) = CurShip.Owner THEN
      IF SharedInt14%(Idx2%) = CurShip.Owner THEN
        TmpVal2% = Idx2%
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal2% = 0 THEN
    RETURN
  END IF
  TurnNum% = TmpVal2%
  LoadBaseRec
  LoadHullSpec CurShip.HullId
  CurBase.EngineStock(CurShip.EngineId) = CurBase.EngineStock(CurShip.EngineId) + CurHull.MaxEngines
  IF CurShip.BeamType > 0 THEN
    CurBase.BeamStock(CurShip.BeamType) = CurBase.BeamStock(CurShip.BeamType) + CurShip.BeamCount
  END IF
  IF CurShip.TorpType > 0 THEN
    CurBase.TubeStock(CurShip.TorpType) = CurBase.TubeStock(CurShip.TorpType) + CurShip.TorpCount
  END IF
  IF CurShip.Bays = 0 THEN
    IF CurShip.TorpType > 0 THEN
      CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) + CurShip.Ammo
    END IF
    CurShip.Ammo = 0
  END IF
  CurShip.BeamCount = 0
  CurShip.TorpCount = 0
  TmpVal3% = 0
  CurShip.EngineId = 1
  FOR Idx2% = 1 TO 9
    IF CurBase.EngineStock(Idx2%) >= CurHull.MaxEngines THEN
      TmpVal3% = Idx2%
    END IF
  NEXT Idx2%
  IF TmpVal3% > 0 THEN
    CurBase.EngineStock(TmpVal3%) = CurBase.EngineStock(TmpVal3%) - CurHull.MaxEngines
    CurShip.EngineId = TmpVal3%
  END IF
  TmpVal3% = 0
  FOR Idx2% = 1 TO 10
    IF CurBase.BeamStock(Idx2%) >= CurHull.MaxBeams THEN
      TmpVal3% = Idx2%
    END IF
  NEXT Idx2%
  IF TmpVal3% > 0 AND CurHull.MaxBeams > 0 THEN
    CurBase.BeamStock(TmpVal3%) = CurBase.BeamStock(TmpVal3%) - CurHull.MaxBeams
    CurShip.BeamCount = CurHull.MaxBeams
    CurShip.BeamType = TmpVal3%
  END IF
  TmpVal3% = 0
  FOR Idx2% = 1 TO 10
    IF CurBase.TubeStock(Idx2%) >= CurHull.MaxTorps THEN
      TmpVal3% = Idx2%
    END IF
  NEXT Idx2%
  IF TmpVal3% > 0 AND CurHull.MaxTorps > 0 THEN
    CurBase.TubeStock(TmpVal3%) = CurBase.TubeStock(TmpVal3%) - CurHull.MaxTorps
    CurShip.TorpCount = CurHull.MaxTorps
    CurShip.TorpType = TmpVal3%
  END IF
  IF CurHull.MaxTorps > 0 AND CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
    DO WHILE HostRand100% > 0 AND CurBase.TorpStock(CurShip.TorpType) > 0
      CurBase.TorpStock(CurShip.TorpType) = CurBase.TorpStock(CurShip.TorpType) - 1
      CurShip.Ammo = CurShip.Ammo + 1
    LOOP
  END IF
  SaveBaseRec
  RETURN
END SUB

' -----------------------------------------------------------------------------
' UniverseMassCheck2 - Post-turn universe mineral and mass conservation check
' -----------------------------------------------------------------------------
SUB UniverseMassCheck2
  RecPos& = 1000000000
  PrintHostLog GetLangStr$(756)
  RecPos2& = SharedInt26%(9)
  PrintHostLog GetLangStr$(757)
  FOR Idx& = 1 TO 500&
    IF SharedInt13%(Idx&) > 0 THEN
      RecPos3& = 85&
      RecPos4& = (Idx& - 1&) * RecPos3& + 3&
      GET #RecPos2&, RecPos4&, CurPlanet
      IF CurPlanet.Owner > 0 AND CurPlanet.Owner < 12 THEN
        Idx2& = CurPlanet.Owner
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurPlanet.Credits
        RecPos5& = CurPlanet.Defense
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos5& * 10&
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - RecPos5&
        RecPos5& = CurPlanet.Factories
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos5& * 3&
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - RecPos5&
        RecPos5& = CurPlanet.Mines
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos5& * 4&
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - RecPos5&
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - CurPlanet.Supplies
        SharedLong11&(Idx2&) = SharedLong11&(Idx2&) - CurPlanet.SurfNeut
        SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurPlanet.SurfMoly
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurPlanet.SurfDur
        SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurPlanet.SurfTrit
        SharedLong15&(Idx2&) = SharedLong15&(Idx2&) - CurPlanet.ColClans
        GOSUB SubLoc11
      ELSE
        SharedInt13%(Idx&) = 0
      END IF
    END IF
  NEXT Idx&
  PrintHostLog GetLangStr$(758)
  RecPos6& = SharedInt26%(1)
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) > 0 THEN
      RecPos3& = 107&
      RecPos4& = (Idx3& - 1&) * RecPos3& + 3&
      GET #RecPos6&, RecPos4&, CurShip
      IF CurShip.Owner > 0 AND CurShip.Owner < 12 THEN
        Idx2& = CurShip.Owner
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurShip.Credits
        IF CurShip.Bays > 0 THEN
          SharedLong3&(Idx2&) = SharedLong3&(Idx2&) - CurShip.Ammo
        END IF
        IF CurShip.TorpCount > 0 THEN
          Idx4& = CurShip.TorpType
          RecPos5& = CurShip.Ammo
          LoadTorpSpec INT(Idx4&)
          FOR Idx5& = 1 TO RecPos5&
            SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurTorp.TorpCost
            SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - 1&
            SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - 1&
            SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - 1&
          NEXT Idx5&
        END IF
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - CurShip.Supplies - CurShip.UnloadSupp - CurShip.TransferSupp
        SharedLong11&(Idx2&) = SharedLong11&(Idx2&) - CurShip.Neutronium - CurShip.UnloadNeut - CurShip.TransferNeut
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurShip.Duranium - CurShip.UnloadDur - CurShip.TransferDur
        SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurShip.Tritanium - CurShip.UnloadTrit - CurShip.TransferTrit
        SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurShip.Molybdenum - CurShip.UnloadMoly - CurShip.TransferMoly
        SharedLong15&(Idx2&) = SharedLong15&(Idx2&) - CurShip.Colonists - CurShip.UnloadClans - CurShip.TransferClans
        GOSUB SubLoc11
      ELSE
        ShipOwn%(Idx3&) = 0
      END IF
    END IF
  NEXT Idx3&
  PrintHostLog GetLangStr$(759)
  RecPos3& = 156&
  RecPos7& = SharedInt26%(10)
  FOR Idx3& = 1 TO 500&
    IF SharedInt14%(Idx3&) > 0 THEN
      RecPos4& = (Idx3& - 1&) * RecPos3& + 3&
      GET #RecPos7&, RecPos4&, CurBase
      IF CurBase.Owner > 0 AND CurBase.Owner < 12 AND SharedInt13%(Idx3&) = SharedInt14%(Idx3&) THEN
        Idx2& = CurBase.Owner
        SharedLong3&(Idx2&) = SharedLong3&(Idx2&) - CurBase.Fighters
        FOR Idx4& = 1 TO 10&
          IF Idx4& > 1& THEN
            IF CurBase.HullTech >= Idx4& THEN
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - (Idx4& - 1&) * 100&
            END IF
            IF CurBase.TorpTech >= Idx4& THEN
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - (Idx4& - 1&) * 100&
            END IF
            IF CurBase.BeamTech >= Idx4& THEN
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - (Idx4& - 1&) * 100&
            END IF
            IF CurBase.EngineTech >= Idx4& THEN
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - (Idx4& - 1&) * 100&
            END IF
          END IF
          IF CurBase.BeamStock(Idx4&) > 0 THEN
            RecPos5& = CurBase.BeamStock(Idx4&)
            LoadBeamSpec INT(Idx4&)
            FOR Idx5& = 1 TO RecPos5&
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurBeam.CostCredits
              SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurBeam.CostDur
              SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurBeam.CostTrit
              SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurBeam.CostMoly
            NEXT Idx5&
          END IF
          IF CurBase.TubeStock(Idx4&) > 0 THEN
            RecPos5& = CurBase.TubeStock(Idx4&)
            LoadTorpSpec INT(Idx4&)
            FOR Idx5& = 1 TO RecPos5&
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurTorp.TubeCost
              SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurTorp.CostDur
              SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurTorp.CostTrit
              SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurTorp.CostMoly
            NEXT Idx5&
          END IF
          IF CurBase.TorpStock(Idx4&) > 0 THEN
            RecPos5& = CurBase.TorpStock(Idx4&)
            LoadTorpSpec INT(Idx4&)
            FOR Idx5& = 1 TO RecPos5&
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurTorp.TorpCost
              SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - 1&
              SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - 1&
              SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - 1&
            NEXT Idx5&
          END IF
          IF Idx4& < 10& AND CurBase.EngineStock(Idx4&) > 0 THEN
            RecPos5& = CurBase.EngineStock(Idx4&)
            LoadEngineSpec INT(Idx4&)
            FOR Idx5& = 1 TO RecPos5&
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurEngine.CostCredits
              SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurEngine.CostDur
              SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurEngine.CostTrit
              SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurEngine.CostMoly
            NEXT Idx5&
          END IF
        NEXT Idx4&
        FOR Idx4& = 1 TO 20&
          IF CurBase.HullStock(Idx4&) > 0 THEN
            RecPos5& = CurBase.HullStock(Idx4&)
            LoadHullSpec SharedInt2%(Idx4&, Idx2&)
            FOR Idx5& = 1 TO RecPos5&
              SharedLong&(Idx2&) = SharedLong&(Idx2&) - CurHull.CostCredits
              SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - CurHull.CostDur
              SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - CurHull.CostTrit
              SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - CurHull.CostMoly
            NEXT Idx5&
          END IF
        NEXT Idx4&
        RecPos5& = CurBase.Defense
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos5& * 10&
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - RecPos5&
        GOSUB SubLoc11
      ELSE
        PrintHostLog GetLangStr$(760)
        CurBase.Owner = 0
        PUT #RecPos7&, RecPos4&, CurBase
        SharedInt14%(Idx3&) = 0
      END IF
    END IF
  NEXT Idx3&
  FOR Idx2& = 1 TO 11&
    DO WHILE SharedLong&(Idx2&) < 0& AND SharedLong5&(Idx2&) > 0&
      IF SharedLong2&(Idx2&) > 0& AND SharedLong&(Idx2&) > -RecPos& THEN
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos&
        SharedLong2&(Idx2&) = SharedLong2&(Idx2&) - 1&
      END IF
      IF SharedLong6&(Idx2&) > 0& AND SharedLong5&(Idx2&) > -RecPos& THEN
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - RecPos&
        SharedLong6&(Idx2&) = SharedLong6&(Idx2&) - 1&
      END IF
      DO WHILE SharedLong&(Idx2&) < 0& AND SharedLong5&(Idx2&) > 0&
        SharedLong&(Idx2&) = SharedLong&(Idx2&) + 1&
        SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - 1&
      LOOP
    LOOP
  NEXT Idx2&
  FOR Idx2& = 1 TO 11&
    IF SharedLong4&(Idx2&) > 0& AND SharedLong3&(Idx2&) > -RecPos& THEN
      SharedLong3&(Idx2&) = SharedLong3&(Idx2&) - RecPos&
      SharedLong4&(Idx2&) = SharedLong4&(Idx2&) - 1&
    END IF
    IF SharedLong12&(Idx2&) > 0& AND SharedLong11&(Idx2&) > -RecPos& THEN
      SharedLong11&(Idx2&) = SharedLong11&(Idx2&) - RecPos&
      SharedLong12&(Idx2&) = SharedLong12&(Idx2&) - 1&
    END IF
    IF SharedLong8&(Idx2&) > 0& AND SharedLong7&(Idx2&) > -RecPos& THEN
      SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - RecPos&
      SharedLong8&(Idx2&) = SharedLong8&(Idx2&) - 1&
    END IF
    IF SharedLong14&(Idx2&) > 0& AND SharedLong13&(Idx2&) > -RecPos& THEN
      SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - RecPos&
      SharedLong14&(Idx2&) = SharedLong14&(Idx2&) - 1&
    END IF
    IF SharedLong10&(Idx2&) > 0& AND SharedLong9&(Idx2&) > -RecPos& THEN
      SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - RecPos&
      SharedLong10&(Idx2&) = SharedLong10&(Idx2&) - 1&
    END IF
    IF SharedLong16&(Idx2&) > 0& AND SharedLong15&(Idx2&) > -RecPos& THEN
      SharedLong15&(Idx2&) = SharedLong15&(Idx2&) - RecPos&
      SharedLong16&(Idx2&) = SharedLong16&(Idx2&) - 1&
    END IF
  NEXT Idx2&
  FOR Idx2& = 1 TO 11&
    DO WHILE SharedLong5&(Idx2&) > 0&
      SharedLong&(Idx2&) = SharedLong&(Idx2&) + SharedLong5&(Idx2&)
      SharedLong5&(Idx2&) = 0&
      IF SharedLong&(Idx2&) > RecPos& THEN
        SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos&
        SharedLong2&(Idx2&) = SharedLong2&(Idx2&) + 1&
      END IF
      GOSUB SubLoc11
    LOOP
    DO WHILE SharedLong3&(Idx2&) < 0& AND SharedLong&(Idx2&) >= 100& AND SharedLong13&(Idx2&) >= 3& AND SharedLong9&(Idx2&) >= 2&
      SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + 1&
      SharedLong&(Idx2&) = SharedLong&(Idx2&) - 100&
      SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - 3&
      SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - 2&
      GOSUB SubLoc11
    LOOP
  NEXT Idx2&
  FOR Idx2& = 1 TO 11&
    RecPos8& = 0&
    RecPos9& = 0&
    IF SharedInt15%(Idx2&) = 1 THEN
      RecPos9& = 0&
      IF SharedLong&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong3&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong5&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong11&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong7&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong13&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong9&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF SharedLong15&(Idx2&) < 0& THEN
        RecPos8& = 1&
      END IF
      IF RecPos8& = 1& THEN
        COLOR 12
        PrintHostLog GetLangStr$(761) + LEFT$(GetRaceName$(INT(Idx2&), 1) + "                    ", 30) + "  >> RED <<"
        PrintHostLog GetLangStr$(762)
        PrintHostLog GetLangStr$(763) + GetRaceName$(INT(Idx2&), 1)
        IF SharedLong&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(764) + STR$(SharedLong&(Idx2&))
        END IF
        IF SharedLong3&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(765) + STR$(SharedLong3&(Idx2&))
        END IF
        IF SharedLong5&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(766) + STR$(SharedLong5&(Idx2&))
        END IF
        IF SharedLong11&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(767) + STR$(SharedLong11&(Idx2&))
        END IF
        IF SharedLong7&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(768) + STR$(SharedLong7&(Idx2&))
        END IF
        IF SharedLong13&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(769) + STR$(SharedLong13&(Idx2&))
        END IF
        IF SharedLong9&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(770) + STR$(SharedLong9&(Idx2&))
        END IF
        IF SharedLong15&(Idx2&) <> 0& THEN
          PrintHostLog GetLangStr$(771) + STR$(SharedLong15&(Idx2&))
        END IF
        COLOR 7
      ELSEIF RecPos9& <> 1& THEN
        COLOR 10
        PrintHostLog GetLangStr$(772) + LEFT$(GetRaceName$(INT(Idx2&), 1) + "                    ", 30) + " >> GREEN <<"
        COLOR 7
      END IF
    END IF
  NEXT Idx2&
  RunRandomNewsEvents
  EXIT SUB
SubLoc11:
  IF SharedLong&(Idx2&) < 0& AND SharedLong2&(Idx2&) > 0& THEN
    SharedLong&(Idx2&) = SharedLong&(Idx2&) + RecPos&
    SharedLong2&(Idx2&) = SharedLong2&(Idx2&) - 1&
  END IF
  IF SharedLong3&(Idx2&) < 0& AND SharedLong4&(Idx2&) > 0& THEN
    SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + RecPos&
    SharedLong4&(Idx2&) = SharedLong4&(Idx2&) - 1&
  END IF
  IF SharedLong5&(Idx2&) < 0& AND SharedLong6&(Idx2&) > 0& THEN
    SharedLong5&(Idx2&) = SharedLong5&(Idx2&) + RecPos&
    SharedLong6&(Idx2&) = SharedLong6&(Idx2&) - 1&
  END IF
  IF SharedLong7&(Idx2&) < 0& AND SharedLong8&(Idx2&) > 0& THEN
    SharedLong7&(Idx2&) = SharedLong7&(Idx2&) + RecPos&
    SharedLong8&(Idx2&) = SharedLong8&(Idx2&) - 1&
  END IF
  IF SharedLong11&(Idx2&) < 0& AND SharedLong12&(Idx2&) > 0& THEN
    SharedLong11&(Idx2&) = SharedLong11&(Idx2&) + RecPos&
    SharedLong12&(Idx2&) = SharedLong12&(Idx2&) - 1&
  END IF
  IF SharedLong13&(Idx2&) < 0& AND SharedLong14&(Idx2&) > 0& THEN
    SharedLong13&(Idx2&) = SharedLong13&(Idx2&) + RecPos&
    SharedLong14&(Idx2&) = SharedLong14&(Idx2&) - 1&
  END IF
  IF SharedLong9&(Idx2&) < 0& AND SharedLong10&(Idx2&) > 0& THEN
    SharedLong9&(Idx2&) = SharedLong9&(Idx2&) + RecPos&
    SharedLong10&(Idx2&) = SharedLong10&(Idx2&) - 1&
  END IF
  IF SharedLong15&(Idx2&) < 0& AND SharedLong16&(Idx2&) > 0& THEN
    SharedLong15&(Idx2&) = SharedLong15&(Idx2&) + RecPos&
    SharedLong16&(Idx2&) = SharedLong16&(Idx2&) - 1&
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' UniverseMassCheck1 - Pre-turn universe mineral and mass conservation check
' -----------------------------------------------------------------------------
SUB UniverseMassCheck1
  RecPos& = 1000000000
  PrintHostLog GetLangStr$(773)
  RecPos2& = SharedInt26%(9)
  PrintHostLog GetLangStr$(774)
  FOR Idx& = 1 TO 500&
    IF SharedInt13%(Idx&) > 0 THEN
      RecPos3& = 85&
      RecPos4& = (Idx& - 1&) * RecPos3& + 3&
      GET #RecPos2&, RecPos4&, CurPlanet
      IF CurPlanet.Owner > 0 AND CurPlanet.Owner < 12 THEN
        RecPos5& = CurPlanet.Owner
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurPlanet.Credits
        RecPos6& = CurPlanet.Defense
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + RecPos6& * 10&
        SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) + RecPos6&
        RecPos6& = CurPlanet.Factories
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + RecPos6& * 3&
        SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) + RecPos6&
        RecPos6& = CurPlanet.Mines
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + RecPos6& * 4&
        SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) + RecPos6&
        SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) + CurPlanet.Supplies
        SharedLong11&(RecPos5&) = SharedLong11&(RecPos5&) + CurPlanet.SurfNeut
        SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurPlanet.SurfMoly
        SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurPlanet.SurfDur
        SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurPlanet.SurfTrit
        SharedLong15&(RecPos5&) = SharedLong15&(RecPos5&) + CurPlanet.ColClans
        GOSUB SubLoc12
      END IF
    END IF
  NEXT Idx&
  PrintHostLog GetLangStr$(775)
  RecPos7& = SharedInt26%(1)
  FOR Idx2& = 1 TO 500&
    IF ShipOwn%(Idx2&) > 0 THEN
      RecPos3& = 107&
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #RecPos7&, RecPos4&, CurShip
      IF CurShip.Owner > 0 AND CurShip.Owner < 12 THEN
        RecPos5& = CurShip.Owner
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurShip.Credits
        IF CurShip.Bays > 0 THEN
          SharedLong3&(RecPos5&) = SharedLong3&(RecPos5&) + CurShip.Ammo
        END IF
        IF CurShip.TorpCount > 0 THEN
          Idx3& = CurShip.TorpType
          RecPos6& = CurShip.Ammo
          LoadTorpSpec INT(Idx3&)
          FOR Idx4& = 1 TO RecPos6&
            SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurTorp.TorpCost
            SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + 1&
            SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + 1&
            SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + 1&
          NEXT Idx4&
        END IF
        SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) + CurShip.Supplies + CurShip.UnloadSupp + CurShip.TransferSupp
        SharedLong11&(RecPos5&) = SharedLong11&(RecPos5&) + CurShip.Neutronium + CurShip.UnloadNeut + CurShip.TransferNeut
        SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurShip.Duranium + CurShip.UnloadDur + CurShip.TransferDur
        SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurShip.Tritanium + CurShip.UnloadTrit + CurShip.TransferTrit
        SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurShip.Molybdenum + CurShip.UnloadMoly + CurShip.TransferMoly
        SharedLong15&(RecPos5&) = SharedLong15&(RecPos5&) + CurShip.Colonists + CurShip.UnloadClans + CurShip.TransferClans
        GOSUB SubLoc12
      END IF
    END IF
  NEXT Idx2&
  PrintHostLog GetLangStr$(776)
  RecPos3& = 156&
  RecPos8& = SharedInt26%(10)
  FOR Idx2& = 1 TO 500&
    IF SharedInt14%(Idx2&) > 0 THEN
      RecPos4& = (Idx2& - 1&) * RecPos3& + 3&
      GET #RecPos8&, RecPos4&, CurBase
      IF CurBase.Owner > 0 AND CurBase.Owner < 12 THEN
        RecPos5& = CurBase.Owner
        SharedLong3&(RecPos5&) = SharedLong3&(RecPos5&) + CurBase.Fighters
        FOR Idx3& = 1 TO 10&
          IF Idx3& > 1& THEN
            IF CurBase.HullTech >= Idx3& THEN
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + (Idx3& - 1&) * 100&
            END IF
            IF CurBase.TorpTech >= Idx3& THEN
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + (Idx3& - 1&) * 100&
            END IF
            IF CurBase.BeamTech >= Idx3& THEN
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + (Idx3& - 1&) * 100&
            END IF
            IF CurBase.EngineTech >= Idx3& THEN
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + (Idx3& - 1&) * 100&
            END IF
          END IF
          IF CurBase.BeamStock(Idx3&) > 0 THEN
            RecPos6& = CurBase.BeamStock(Idx3&)
            LoadBeamSpec INT(Idx3&)
            FOR Idx4& = 1 TO RecPos6&
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurBeam.CostCredits
              SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurBeam.CostDur
              SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurBeam.CostTrit
              SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurBeam.CostMoly
            NEXT Idx4&
          END IF
          IF CurBase.TubeStock(Idx3&) > 0 THEN
            RecPos6& = CurBase.TubeStock(Idx3&)
            LoadTorpSpec INT(Idx3&)
            FOR Idx4& = 1 TO RecPos6&
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurTorp.TubeCost
              SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurTorp.CostDur
              SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurTorp.CostTrit
              SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurTorp.CostMoly
            NEXT Idx4&
          END IF
          IF CurBase.TorpStock(Idx3&) > 0 THEN
            RecPos6& = CurBase.TorpStock(Idx3&)
            LoadTorpSpec INT(Idx3&)
            FOR Idx4& = 1 TO RecPos6&
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurTorp.TorpCost
              SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + 1&
              SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + 1&
              SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + 1&
            NEXT Idx4&
          END IF
          IF Idx3& < 10& AND CurBase.EngineStock(Idx3&) > 0 THEN
            RecPos6& = CurBase.EngineStock(Idx3&)
            LoadEngineSpec INT(Idx3&)
            FOR Idx4& = 1 TO RecPos6&
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurEngine.CostCredits
              SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurEngine.CostDur
              SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurEngine.CostTrit
              SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurEngine.CostMoly
            NEXT Idx4&
          END IF
        NEXT Idx3&
        FOR Idx3& = 1 TO 20&
          IF CurBase.HullStock(Idx3&) > 0 THEN
            RecPos6& = CurBase.HullStock(Idx3&)
            LoadHullSpec SharedInt2%(Idx3&, RecPos5&)
            FOR Idx4& = 1 TO RecPos6&
              SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + CurHull.CostCredits
              SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + CurHull.CostDur
              SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) + CurHull.CostTrit
              SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) + CurHull.CostMoly
            NEXT Idx4&
          END IF
        NEXT Idx3&
        RecPos6& = CurBase.Defense
        SharedLong&(RecPos5&) = SharedLong&(RecPos5&) + RecPos6& * 10&
        SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) + RecPos6&
        GOSUB SubLoc12
      END IF
    END IF
  NEXT Idx2&
  EXIT SUB
SubLoc12:
  IF SharedLong&(RecPos5&) > RecPos& THEN
    SharedLong&(RecPos5&) = SharedLong&(RecPos5&) - RecPos&
    SharedLong2&(RecPos5&) = SharedLong2&(RecPos5&) + 1&
  END IF
  IF SharedLong3&(RecPos5&) > RecPos& THEN
    SharedLong3&(RecPos5&) = SharedLong3&(RecPos5&) - RecPos&
    SharedLong4&(RecPos5&) = SharedLong4&(RecPos5&) + 1&
  END IF
  IF SharedLong5&(RecPos5&) > RecPos& THEN
    SharedLong5&(RecPos5&) = SharedLong5&(RecPos5&) - RecPos&
    SharedLong6&(RecPos5&) = SharedLong6&(RecPos5&) + 1&
  END IF
  IF SharedLong7&(RecPos5&) > RecPos& THEN
    SharedLong7&(RecPos5&) = SharedLong7&(RecPos5&) - RecPos&
    SharedLong8&(RecPos5&) = SharedLong8&(RecPos5&) + 1&
  END IF
  IF SharedLong11&(RecPos5&) > RecPos& THEN
    SharedLong11&(RecPos5&) = SharedLong11&(RecPos5&) - RecPos&
    SharedLong12&(RecPos5&) = SharedLong12&(RecPos5&) + 1&
  END IF
  IF SharedLong13&(RecPos5&) > RecPos& THEN
    SharedLong13&(RecPos5&) = SharedLong13&(RecPos5&) - RecPos&
    SharedLong14&(RecPos5&) = SharedLong14&(RecPos5&) + 1&
  END IF
  IF SharedLong9&(RecPos5&) > RecPos& THEN
    SharedLong9&(RecPos5&) = SharedLong9&(RecPos5&) - RecPos&
    SharedLong10&(RecPos5&) = SharedLong10&(RecPos5&) + 1&
  END IF
  IF SharedLong15&(RecPos5&) > RecPos& THEN
    SharedLong15&(RecPos5&) = SharedLong15&(RecPos5&) - RecPos&
    SharedLong16&(RecPos5&) = SharedLong16&(RecPos5&) + 1&
  END IF
  RETURN
END SUB
