' =============================================================================
' HOSTIII.BAS - VGA Planets Host 3.20 Special Missions & Integrity Module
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
DECLARE FUNCTION HostRand100% ()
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
DECLARE SUB RunTerraforming ()
DECLARE SUB CalcAllShipMasses ()
DECLARE SUB AppendNewMsg (Arg%, TextArg$)
DECLARE SUB RunSuperRefit ()
DECLARE SUB UniverseMassCheck2 ()
DECLARE SUB UniverseMassCheck1 ()
DECLARE FUNCTION YesNoStr$ (Arg%)
DECLARE SUB RunRandomNewsEvents ()
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED UnusedSlot5%, UnusedSlot6%, TargetList() AS TargetRec, SharedInt3%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt7%()
COMMON SHARED ShipClk%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), PlanX%(), PlanY%(), PlanOwn%(), BaseOwn%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), SharedInt21%(), HostCfg AS HostConfigRec, SharedInt22%()
COMMON SHARED SharedInt23%(), MineOwn%(), MineUnits&(), MineFC() AS STRING * 3, MineFlg%(), SharedVar2 AS STRING * 1, GameDir$, SharedLong18&()
COMMON SHARED SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt26%(), SharedInt27%(), UnusedSlot7%, SharedInt29%(), SharedInt30%(), SharedInt31%()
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
' RunBeamTransferCodes - Process bdm/btm/btf/bdm beam transfer friendly codes
' -----------------------------------------------------------------------------
SUB RunBeamTransferCodes
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&, RecPos6&, RecPos7&
  PrintHostLog "Beam Transfer Friendly Codes"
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
    IF PlanOwn%(Idx2%) > 0 THEN
      IF LCASE$(SharedVar8(Idx2%)) = "bum" THEN
        GOSUB SubLoc6
      END IF
    END IF
  NEXT Idx2%
  EXIT SUB
SubLoc:
  TmpVal% = 0
  FOR Idx3% = 1 TO 500
    IF PlanX%(Idx3%) = ShipX%(Idx%) THEN
      IF PlanY%(Idx3%) = ShipY%(Idx%) THEN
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
  TmpVal3% = PlanX%(Idx2%)
  TmpVal4% = PlanY%(Idx2%)
  TmpVal5% = PlanOwn%(Idx2%)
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
  TmpVal8% = VAL(TmpStr$)
  IF LCASE$(TmpStr$) = "a" THEN
    TmpVal8% = 10
  END IF
  IF LCASE$(TmpStr$) = "b" THEN
    TmpVal8% = 11
  END IF
  TmpVal% = 0
  CurShipId% = ShipOwn%(Idx%)
  IF ShipOwn%(Idx%) <> TmpVal8% AND TmpVal8% > 0 AND IsRegisteredHost% = 0 THEN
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
' CheckCheatDetect - Detect tampered ship/planet records (CHEAT.EXE check)
' -----------------------------------------------------------------------------
SUB CheckCheatDetect
  PrintHostLog "CHEAT.EXE detect"
  FOR Idx% = 1 TO 500
    IF BaseOwn%(Idx%) > 0 THEN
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
  DIM Spare163%, Spare164%, Spare165%, Spare166%, Spare167%, Spare168%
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
    IF SharedInt39%(Idx%) = 1 THEN
      ArrA%(Idx%) = 1
    END IF
    IF TmpVal% = 2 THEN
      ArrA%(Idx%) = 1
    END IF
    IF ArrA%(Idx%) <> 1 THEN
      FOR Idx2% = 1 TO 500
        IF PlanOwn%(Idx2%) = Idx% THEN
          IF SharedVar8(Idx2%) = "con" OR SharedVar8(Idx2%) = "HCF" THEN
            ArrA%(Idx%) = 1
            EXIT FOR
          END IF
        END IF
      NEXT Idx2%
    END IF
    IF SharedInt16%(Idx%) = 0 THEN
      ArrA%(Idx%) = 0
    END IF
  NEXT Idx%
  OPEN GameDir$ + "OLDFIG.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 1&, HostCfg
  CLOSE #FileNum%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  IF TmpVal% <> 2 THEN
    TmpStr$ = TmpStr$ + "<< NO CHANGES HAVE BEEN MADE >>" + SharedVar2
  ELSE
    TmpStr$ = TmpStr$ + SharedVar2
  END IF
  TmpStr$ = TmpStr$ + "I have set the following:" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + "Colonize recycle rate : " + STR$(HostCfg.RecycleRate) + " % " + SharedVar2
  TmpStr$ = TmpStr$ + " ^ ( minerals recovered from hull )" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + "Odds of a meteor " + STR$(HostCfg.LargeMeteorOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Antiship space mines " + YesNoStr$(HostCfg.AllowMines)
  TmpStr$ = TmpStr$ + "Alchemy ships        " + YesNoStr$(HostCfg.AllowAlchemy)
  TmpStr$ = TmpStr$ + "Delete Old Messages  " + YesNoStr$(HostCfg.DeleteOldMsgs)
  TmpStr$ = TmpStr$ + "Disable Passwords    " + YesNoStr$(HostCfg.DisablePasswords)
  TmpStr$ = TmpStr$ + GetRaceName$(10, 3) + " Build fighters in space" + YesNoStr$(HostCfg.RebelsBuildFighters)
  TmpStr$ = TmpStr$ + GetRaceName$(11, 3) + " Build fighters in space" + YesNoStr$(HostCfg.ColoniesBuildFighters)
  TmpStr$ = TmpStr$ + GetRaceName$(9, 3) + " Build fighters in space" + YesNoStr$(HostCfg.RobotsBuildFighters)
  TmpStr$ = TmpStr$ + "Odds of cloak failure " + STR$(HostCfg.CloakFailRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + GetRaceName$(5, 3) + " rob cloaked ships" + YesNoStr$(HostCfg.RobCloakedShips)
  TmpStr$ = TmpStr$ + GetRaceName$(8, 3) + " Dark Sense range " + STR$(HostCfg.DarkSenseRange) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + "Ground Attack Kill Ratio " + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(HostCfg.GroundKillRatio(Idx%))
      IF HostCfg.GroundKillRatio(Idx%) > 9 THEN
        TmpStr$ = TmpStr$ + " : 1" + SharedVar2
      ELSE
        TmpStr$ = TmpStr$ + "  : 1" + SharedVar2
      END IF
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "Ships are visible at " + STR$(HostCfg.ScanRange) + SharedVar2
  TmpStr$ = TmpStr$ + GetRaceName$(2, 3) + " hiss mission " + YesNoStr$(HostCfg.AllowHiss)
  TmpStr$ = TmpStr$ + GetRaceName$(10, 3) + " ground attack " + YesNoStr$(HostCfg.AllowRebelGround)
  TmpStr$ = TmpStr$ + GetRaceName$(1, 3) + " super refit " + YesNoStr$(HostCfg.AllowSuperRefit)
  TmpStr$ = TmpStr$ + "Web mines " + YesNoStr$(HostCfg.AllowWebMines)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + "Ground Defense Kill Ratio" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(HostCfg.GroundDefRatio(Idx%))
      IF HostCfg.GroundDefRatio(Idx%) > 9 THEN
        TmpStr$ = TmpStr$ + " : 1" + SharedVar2
      ELSE
        TmpStr$ = TmpStr$ + "  : 1" + SharedVar2
      END IF
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "Cloak fuel burn per 100kt " + STR$(HostCfg.CloakFuelBurn) + SharedVar2
  TmpStr$ = TmpStr$ + "Range of sensors     " + STR$(HostCfg.SensorRange) + SharedVar2
  TmpStr$ = TmpStr$ + "New Natives          " + YesNoStr$(HostCfg.AllowNewNatives)
  TmpStr$ = TmpStr$ + "Planets attack ships " + YesNoStr$(HostCfg.AllowPlanetsAttack)
  TmpStr$ = TmpStr$ + "Assimilation rate    " + STR$(HostCfg.BorgAssimRate) + " %" + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + " Free fighters at starbases" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(HostCfg.FreeBaseFighters(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "web mine decay  " + STR$(HostCfg.WebDecayRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "mine decay      " + STR$(HostCfg.MineDecayRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "max mine radius " + STR$(HostCfg.MaxMineRadius) + SharedVar2
  TmpStr$ = TmpStr$ + "isotope TUDR    " + STR$(HostCfg.TransuraniumRate) + SharedVar2
  TmpStr$ = TmpStr$ + "structure decay " + STR$(HostCfg.StructDecayRate) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + " Mining rates" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(HostCfg.RaceMiningRate(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "Eat supplies?      " + YesNoStr$(HostCfg.ClimateLimitsPop)
  TmpStr$ = TmpStr$ + "0 Fuel ships move? " + YesNoStr$(HostCfg.AllowNoFuelMove)
  TmpStr$ = TmpStr$ + "Mine odds per LY   " + STR$(HostCfg.MineHitOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Web odds per LY    " + STR$(HostCfg.WebHitOdds) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Detect mine range  " + STR$(HostCfg.MineScanRange) + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + " Tax rates" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) THEN
      TmpStr$ = TmpStr$ + "  " + LEFT$(GetRaceName$(Idx%, 3) + "          ", 12) + STR$(HostCfg.RaceTaxRate(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "Mines destroy mines " + YesNoStr$(HostCfg.MinesDestroyMines)
  TmpStr$ = TmpStr$ + "Engine-Shield bonus " + YesNoStr$(HostCfg.AllowEngineShield)
  TmpStr$ = TmpStr$ + "E-S Bonus rate      " + STR$(HostCfg.EngineShieldPct) + " %" + SharedVar2
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2
  TmpStr$ = TmpStr$ + "Col Fgtr Mine sweep " + STR$(HostCfg.ColFighterSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + "Col Fgtr Web  sweep " + YesNoStr$(HostCfg.ColFighterSweepWeb)
  TmpStr$ = TmpStr$ + "Mine Sweep Rate     " + STR$(HostCfg.MineSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + "Web Sweep Rate      " + STR$(HostCfg.WebSweepRate) + SharedVar2
  TmpStr$ = TmpStr$ + "Hiss effect per ship" + STR$(HostCfg.HissEffectRate) + SharedVar2
  TmpStr$ = TmpStr$ + "Rob fail rate       " + STR$(HostCfg.RobFailOdds) + SharedVar2
  TmpStr$ = TmpStr$ + "ATT/NUK attack Reb  " + YesNoStr$(HostCfg.PlanetsAttackRebels)
  TmpStr$ = TmpStr$ + "ATT/NUK attack Fas  " + YesNoStr$(HostCfg.PlanetsAttackKlingons)
  TmpStr$ = TmpStr$ + "Mine Sweep Range    " + STR$(HostCfg.MineSweepRange) + SharedVar2
  TmpStr$ = TmpStr$ + "Web Sweep Range     " + STR$(HostCfg.WebSweepRange) + SharedVar2
  TmpStr$ = TmpStr$ + "Science Missions    " + YesNoStr$(HostCfg.AllowScienceMissions)
  TmpStr$ = TmpStr$ + "Cloaked Mine Odds   " + STR$(HostCfg.CloakedMineHitOdds / 10!) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Cloak Prevent Damage" + STR$(HostCfg.DamageForCloakFail) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Fed Crew Bonus      " + YesNoStr$(HostCfg.AllowFedCrewBonus)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + "One engine ships tow " + YesNoStr$(HostCfg.AllowOneEngineTow)
  TmpStr$ = TmpStr$ + "Hyper drive ships    " + YesNoStr$(HostCfg.AllowHyperjump)
  TmpStr$ = TmpStr$ + "Climate Death Rate   " + STR$(HostCfg.ClimateDeathRate) + " %" + SharedVar2
  TmpStr$ = TmpStr$ + "Gravity wells        " + YesNoStr$(HostCfg.AllowGravityWells)
  TmpStr$ = TmpStr$ + "Crystal desert advant" + YesNoStr$(HostCfg.CrystalsPreferDesert)
  TmpStr$ = TmpStr$ + "Mines destroy webs   " + YesNoStr$(HostCfg.MinesDestroyWebs)
  TmpStr$ = TmpStr$ + "Climate limits pop   " + YesNoStr$(HostCfg.ClimateLimitsPop2)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + "Max income per planet" + STR$(HostCfg.MaxPlanetIncome) + " mc" + SharedVar2
  TmpStr$ = TmpStr$ + "Ion Storms           " + STR$(HostCfg.IonStormActivity) + SharedVar2
  TmpStr$ = TmpStr$ + "Firecloud Chunnel    " + YesNoStr$(HostCfg.AllowChunneling)
  TmpStr$ = TmpStr$ + "Super-Spy Deluxe     " + YesNoStr$(HostCfg.AllowDeluxeSuperSpy)
  TmpStr$ = TmpStr$ + "Ion Storms hide mines" + YesNoStr$(HostCfg.IonStormsHideMines)
  TmpStr$ = TmpStr$ + "Fascist Glory Device " + YesNoStr$(HostCfg.AllowGloryDevice)
  TmpStr$ = TmpStr$ + "Loki anti-cloak      " + YesNoStr$(HostCfg.AllowAntiCloak)
  TmpStr$ = TmpStr$ + "Lady Royal Gambling  " + YesNoStr$(HostCfg.AllowGamblingShips)
  TmpStr$ = TmpStr$ + "Cloaked ships attack " + YesNoStr$(HostCfg.AllowCloakedAttack)
  TmpStr$ = TmpStr$ + "Ship cloning         " + YesNoStr$(HostCfg.AllowShipCloning)
  TmpStr$ = TmpStr$ + "Crys/Priv Boarding   " + YesNoStr$(HostCfg.AllowBoardingParties)
  TmpStr$ = TmpStr$ + "Imperial Assault      " + YesNoStr$(HostCfg.AllowImperialAssault)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "g0", 0, TmpStr$
    END IF
  NEXT Idx%
  TmpStr$ = "< Message from your Host >" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + "Cobol fuel per LY    " + STR$(HostCfg.RamScoopFuelPerLY) + " kt" + SharedVar2
  TmpStr$ = TmpStr$ + "Hull tech mine slow  " + STR$(HostCfg.HullTechNotSlowed) + SharedVar2
  TmpStr$ = TmpStr$ + "Aries makes fuel     " + YesNoStr$(HostCfg.AllowBuildFighters)
  TmpStr$ = TmpStr$ + "Bioscanners          " + YesNoStr$(HostCfg.AllowBioscanners)
  FOR Idx% = 1 TO 11
    IF ArrA%(Idx%) = 1 THEN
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
      IF TmpVal% > 0 AND TmpVal% <= 500 AND ShipOwn%(TmpVal%) = ShipOwn%(Idx%) THEN
        RecPos& = ShipX%(TmpVal%) - ShipX%(Idx%)
        RecPos& = RecPos& * RecPos&
        RecPos2& = ShipY%(TmpVal%) - ShipY%(Idx%)
        RecPos2& = RecPos2& * RecPos2&
        RecPos3& = RecPos& + RecPos2&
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
              GOSUB SubLoc8
              IF TmpVal6% = 0 THEN
                GOSUB SubLoc9
              END IF
            END IF
          END IF
        END IF
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc9:
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) > 0 AND ShipX%(Idx2%) = TmpVal2% AND ShipY%(Idx2%) = TmpVal3% THEN
      CurBaseId% = Idx2%
      LoadShipRec
      IF CurShip.FriendlyCode = TmpStr$ OR ShipClk%(Idx2%) = 1 OR CurShip.Warp = 0 OR ShipOwn%(Idx2%) = ShipOwn%(Idx%) OR CurShip.Neutronium = 0 THEN
        SharedInt10%(Idx2%) = 0
        CurShip.PosX = TmpVal4%
        CurShip.PosY = TmpVal5%
        ShipX%(Idx2%) = TmpVal4%
        ShipY%(Idx2%) = TmpVal5%
        IF Idx2% = Idx% THEN
          CurShip.Neutronium = CurShip.Neutronium - 50
        END IF
        TmpStr3$ = "<<< Navigation >>>" + SharedVar2
        TmpStr3$ = TmpStr3$ + "FROM: " + CurShip.ShipName + SharedVar2
        TmpStr3$ = TmpStr3$ + "ID #" + STR$(Idx2%) + SharedVar2
        IF Idx2% = Idx% THEN
          TmpStr3$ = TmpStr3$ + "We have engaged our" + SharedVar2
          TmpStr3$ = TmpStr3$ + "chunnel device." + SharedVar2
        ELSE
          TmpStr3$ = TmpStr3$ + "We have passed through" + SharedVar2
          TmpStr3$ = TmpStr3$ + "a warp chunnel." + SharedVar2
          TmpStr3$ = TmpStr3$ + "The Firecloud ship: " + SharedVar2
          TmpStr3$ = TmpStr3$ + TmpStr2$ + " ID #" + STR$(Idx%) + SharedVar2
          TmpStr3$ = TmpStr3$ + "opened the chunnel." + SharedVar2
        END IF
        TmpStr3$ = TmpStr3$ + "Chunnel Dist: " + STR$(INT(SQR(RecPos3&))) + SharedVar2
        SendPlayerMsg CurShip.Owner, "s0", Idx2%, TmpStr3$
        SaveShipRec
      END IF
    END IF
  NEXT Idx2%
  RETURN
SubLoc8:
  TmpVal6% = 0
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) > 0 AND ShipX%(Idx2%) = TmpVal2% AND ShipY%(Idx2%) = TmpVal3% AND Idx2% <> Idx% THEN
      CurBaseId% = Idx2%
      LoadShipRec
      IF CurShip.Neutronium > 0 AND CurShip.Mission = 7 THEN
        IF CurShip.TowTarget = Idx% THEN
          TmpVal6% = 1
          EXIT FOR
        END IF
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal6% = 0 THEN
    FOR Idx2% = 1 TO 500
      IF ShipOwn%(Idx2%) > 0 AND ShipX%(Idx2%) = TmpVal4% AND ShipY%(Idx2%) = TmpVal5% AND Idx2% <> TmpVal% THEN
        CurBaseId% = Idx2%
        LoadShipRec
        IF CurShip.Neutronium > 0 AND CurShip.Mission = 7 THEN
          IF CurShip.TowTarget = TmpVal% THEN
            TmpVal6% = 1
            EXIT FOR
          END IF
        END IF
      END IF
    NEXT Idx2%
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipCloning - Process 'cln' starship cloning orders at starbases
' -----------------------------------------------------------------------------
SUB RunShipCloning
  DIM StrBuf AS STRING * 500
  StrBuf = STRING$(500, 32)
  PrintHostLog "Cloning starships"
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 AND SharedVar7(Idx%) = "cln" THEN
      CurShipId% = ShipOwn%(Idx%)
      IF IsRegisteredHost% = 0 THEN
        FOR Idx2% = 1 TO 500
          IF PlanX%(Idx2%) = ShipX%(Idx%) AND PlanY%(Idx2%) = ShipY%(Idx%) AND PlanOwn%(Idx2%) = ShipOwn%(Idx%) AND BaseOwn%(Idx2%) = ShipOwn%(Idx%) AND ShipOwn%(Idx%) <> 5 AND ShipOwn%(Idx%) <> 7 AND MID$(StrBuf, Idx2%, 1) <> "X" THEN
            GOSUB SubLoc10
          END IF
        NEXT Idx2%
      END IF
    END IF
  NEXT Idx%
  EXIT SUB
SubLoc10:
  TmpVal% = 0
  FOR Idx3% = 1 TO 500
    IF ShipOwn%(Idx3%) = 0 THEN
      TmpVal% = Idx3%
      EXIT FOR
    END IF
  NEXT Idx3%
  IF TmpVal% = 0 THEN
    PrintHostLog "All 500 ship slots full"
  ELSEIF ShipOwn%(Idx%) < 12 THEN
    CurBaseId% = Idx%
    LoadShipRec
    CurShip.Warp = 0
    SaveShipRec
    TmpVal2% = 0
    FOR Idx3% = 1 TO 20
      IF SharedInt3%(Idx3%, ShipOwn%(Idx%)) = CurShip.HullId THEN
        TmpVal2% = 1
        EXIT FOR
      END IF
    NEXT Idx3%
    IF TmpVal2% = 1 THEN
      TmpStr$ = "<<< Space Dock Message >>>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + "From: Base ID Number :" + STR$(Idx2%) + SharedVar2
      TmpStr$ = TmpStr$ + "We can not clone " + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + "We can not clone our own" + SharedVar2
      TmpStr$ = TmpStr$ + "ship designs." + SharedVar2
      SendPlayerMsg BaseOwn%(Idx2%), "d0", Idx2%, TmpStr$
    END IF
    IF TmpVal2% = 0 THEN
      TurnNum% = Idx2%
      LoadBaseRec
      LoadHullSpec CurShip.HullId
      TmpVal2% = 0
      IF CurBase.HullTech < CurHull.TechLevel THEN
        TmpVal2% = 1
      END IF
      IF CurBase.EngineTech + 1 < CurShip.EngineId THEN
        TmpVal2% = 1
      END IF
      IF CurBase.BeamTech + 1 < CurShip.BeamType THEN
        TmpVal2% = 1
      END IF
      IF CurBase.TorpTech + 1 < CurShip.TorpType THEN
        TmpVal2% = 1
      END IF
      IF TmpVal2% = 1 THEN
        TmpStr$ = "<<< Space Dock Message >>>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From: Base ID Number :" + STR$(Idx2%) + SharedVar2
        TmpStr$ = TmpStr$ + "We can not clone " + CurShip.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + "We do not have the tech level" + SharedVar2
        TmpStr$ = TmpStr$ + "required." + SharedVar2
        SendPlayerMsg BaseOwn%(Idx2%), "d0", Idx2%, TmpStr$
      ELSE
        TmpVal2% = 0
        CurPlanetId% = Idx2%
        LoadPlanetRec
        LoadEngineSpec CurShip.EngineId
        TmpVal3% = CurEngine.CostCredits * CurHull.MaxEngines + CurHull.CostCredits
        TmpVal4% = CurEngine.CostMoly * CurHull.MaxEngines + CurHull.CostMoly
        TmpVal5% = CurEngine.CostDur * CurHull.MaxEngines + CurHull.CostDur
        TmpVal6% = CurEngine.CostTrit * CurHull.MaxEngines + CurHull.CostTrit
        IF CurShip.BeamCount > 0 THEN
          LoadBeamSpec CurShip.BeamType
          TmpVal3% = TmpVal3% + CurShip.BeamCount * CurBeam.CostCredits
          TmpVal4% = TmpVal4% + CurShip.BeamCount * CurBeam.CostMoly
          TmpVal5% = TmpVal5% + CurShip.BeamCount * CurBeam.CostDur
          TmpVal6% = TmpVal6% + CurShip.BeamCount * CurBeam.CostTrit
        END IF
        IF CurShip.TorpCount > 0 THEN
          LoadTorpSpec CurShip.TorpType
          TmpVal3% = TmpVal3% + CurShip.TorpCount * CurTorp.TubeCost
          TmpVal4% = TmpVal4% + CurShip.TorpCount * CurTorp.CostMoly
          TmpVal5% = TmpVal5% + CurShip.TorpCount * CurTorp.CostDur
          TmpVal6% = TmpVal6% + CurShip.TorpCount * CurTorp.CostTrit
        END IF
        TmpVal3% = TmpVal3% * 2
        TmpVal2% = 0
        IF TmpVal3% > CurPlanet.Credits THEN
          TmpVal2% = 1
        END IF
        IF TmpVal4% > CurPlanet.SurfMoly THEN
          TmpVal2% = 1
        END IF
        IF TmpVal5% > CurPlanet.SurfDur THEN
          TmpVal2% = 1
        END IF
        IF TmpVal6% > CurPlanet.SurfTrit THEN
          TmpVal2% = 1
        END IF
        IF TmpVal2% = 1 THEN
          TmpStr$ = "<<< Space Dock Message >>>" + SharedVar2 + SharedVar2
          TmpStr$ = TmpStr$ + "From: Base ID Number :" + STR$(Idx2%) + SharedVar2
          TmpStr$ = TmpStr$ + "We can not clone " + CurShip.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + "The planet lacks the minerals" + SharedVar2
          TmpStr$ = TmpStr$ + "and/or credits required." + SharedVar2
          TmpStr$ = TmpStr$ + "Megacredits Needed:" + STR$(TmpVal3%) + SharedVar2
          TmpStr$ = TmpStr$ + "Duranium:   " + STR$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + "Tritanium:  " + STR$(TmpVal6%) + SharedVar2
          TmpStr$ = TmpStr$ + "Molybdenum: " + STR$(TmpVal4%) + SharedVar2
          SendPlayerMsg BaseOwn%(Idx2%), "d0", Idx2%, TmpStr$
        END IF
        IF TmpVal2% = 0 THEN
          CurPlanet.Credits = CurPlanet.Credits - TmpVal3%
          CurPlanet.SurfMoly = CurPlanet.SurfMoly - TmpVal4%
          CurPlanet.SurfDur = CurPlanet.SurfDur - TmpVal5%
          CurPlanet.SurfTrit = CurPlanet.SurfTrit - TmpVal6%
          SavePlanetRec
          CurShip.ShipId = TmpVal%
          CurShip.Colonists = 0
          CurShip.Credits = 0
          CurShip.Crew = CurHull.MaxCrew
          CurShip.Warp = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
          CurShip.Ammo = 0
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
          CurShip.PosX = ShipX%(Idx%)
          CurShip.PosY = ShipY%(Idx%)
          ShipX%(TmpVal%) = ShipX%(Idx%)
          ShipY%(TmpVal%) = ShipY%(Idx%)
          IF ShipOwn%(Idx%) < 12 THEN
            IF SharedInt41%(ShipOwn%(Idx%)) > 20 THEN
              SharedInt41%(ShipOwn%(Idx%)) = SharedInt41%(ShipOwn%(Idx%)) - (CurHull.Mass + 50) \ 50
            END IF
          END IF
          CurBaseId% = TmpVal%
          SaveShipRec
          TmpStr$ = "<<< Space Dock Message >>>" + SharedVar2 + SharedVar2
          TmpStr$ = TmpStr$ + "From: Base ID Number :" + STR$(Idx2%) + SharedVar2
          TmpStr$ = TmpStr$ + "We have cloned " + CurShip.ShipName + SharedVar2
          TmpStr$ = TmpStr$ + "Materials used:" + SharedVar2
          TmpStr$ = TmpStr$ + "Megacredits:" + STR$(TmpVal3%) + SharedVar2
          TmpStr$ = TmpStr$ + "Duranium:   " + STR$(TmpVal5%) + SharedVar2
          TmpStr$ = TmpStr$ + "Tritanium:  " + STR$(TmpVal6%) + SharedVar2
          TmpStr$ = TmpStr$ + "Molybdenum: " + STR$(TmpVal4%) + SharedVar2
          SendPlayerMsg BaseOwn%(Idx2%), "d0", Idx2%, TmpStr$
          MID$(StrBuf, Idx2%, 1) = "X"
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
  PrintHostLog "Checking For New Colonization And Ship Disassembly"
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.Mission = 6 AND CurShip.Neutronium > 0 THEN
        TmpVal2% = 0
        FOR Idx2% = 1 TO 500
          IF PlanX%(Idx2%) = ShipX%(Idx&) THEN
            IF PlanY%(Idx2%) = ShipY%(Idx&) THEN
              TmpVal2% = Idx2%
            END IF
          END IF
        NEXT Idx2%
        IF TmpVal2% > 0 THEN
          IF PlanOwn%(TmpVal2%) = ShipOwn%(Idx&) OR PlanOwn%(TmpVal2%) = 0 THEN
            TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At: " + GetPlanetName$(TmpVal2%) + SharedVar2
            TmpStr$ = TmpStr$ + "We have landed the ship" + SharedVar2
            TmpStr$ = TmpStr$ + "on the planet's surface." + SharedVar2
            TmpStr$ = TmpStr$ + "We are disassembling" + SharedVar2
            TmpStr$ = TmpStr$ + "this ship and converting" + SharedVar2
            TmpStr$ = TmpStr$ + "it's parts into supplies" + SharedVar2
            TmpStr$ = TmpStr$ + "for the colony." + SharedVar2
            PlanOwn%(TmpVal2%) = ShipOwn%(Idx&)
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
            RecPos3& = HostCfg.RecycleRate * RecPos3& \ 100&
            RecPos4& = HostCfg.RecycleRate * RecPos4& \ 100&
            RecPos5& = HostCfg.RecycleRate * RecPos5& \ 100&
            CurPlanet.SurfDur = CurPlanet.SurfDur + RecPos3&
            CurPlanet.SurfTrit = CurPlanet.SurfTrit + RecPos4&
            CurPlanet.SurfMoly = CurPlanet.SurfMoly + RecPos5&
            IF HostCfg.RecycleRate > 0 THEN
              TmpStr$ = TmpStr$ + "Ship hull/weapons/engines recycled" + SharedVar2
              TmpStr$ = TmpStr$ + " " + STR$(RecPos4&) + " kt Tritanium" + SharedVar2
              TmpStr$ = TmpStr$ + " " + STR$(RecPos3&) + " kt Duranium" + SharedVar2
              TmpStr$ = TmpStr$ + " " + STR$(RecPos5&) + " kt Molybdenum" + SharedVar2
            END IF
            PrintHostLog STR$(HostCfg.RecycleRate) + " %  of the ship recycled"
            SendPlayerMsg ShipOwn%(Idx&), "p0", CurPlanetId%, TmpStr$
            SavePlanetRec
            IF ShipOwn%(Idx&) < 12 THEN
              SharedInt41%(ShipOwn%(Idx&)) = SharedInt41%(ShipOwn%(Idx&)) + 1
            END IF
            ShipOwn%(Idx&) = 0
            InitNewShipRec
            SharedVar7(Idx&) = "AAA"
            RecPos2& = 107&
            RecPos& = (Idx& - 1&) * RecPos2& + 3&
            PUT #TmpVal%, RecPos&, CurShip
          ELSEIF PlanOwn%(TmpVal2%) > 0 AND PlanOwn%(TmpVal2%) <> ShipOwn%(Idx&) THEN
            TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + "At:" + GetPlanetName$(TmpVal2%) + SharedVar2
            TmpStr$ = TmpStr$ + "There are enemy colonists" + SharedVar2
            TmpStr$ = TmpStr$ + "living on the planet." + SharedVar2
            TmpStr$ = TmpStr$ + "It would be unwise to" + SharedVar2
            TmpStr$ = TmpStr$ + "colonize, until the enemy" + SharedVar2
            TmpStr$ = TmpStr$ + "colonists are defeated." + SharedVar2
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
  PrintHostLog "Checking Glory Devices"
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
            IF ShipOwn%(Idx2%) > 0 AND ShipOwn%(Idx2%) <> ShipOwn%(Idx%) AND ShipY%(Idx2%) = ShipY%(Idx%) AND ShipX%(Idx2%) = ShipX%(Idx%) AND ShipClk%(Idx2%) = 1 AND Idx% <> Idx2% THEN
              IF ShipOwn%(Idx2%) = CurShip.PrimaryEnemy OR CurShip.Mission = 4 THEN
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
        TmpStr$ = "<<< Glory Device >>>" + SharedVar2
        TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
        TmpStr$ = TmpStr$ + "ID #" + STR$(Idx%) + SharedVar2
        TmpStr$ = TmpStr$ + "has exploded at:" + SharedVar2
        TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx%)) + "," + STR$(ShipY%(Idx%)) + ")" + SharedVar2
        TmpStr$ = TmpStr$ + "Friendly code: " + CurShip.FriendlyCode + SharedVar2
        SendPlayerMsg CurShip.Owner, "s0", 0, TmpStr$
        CurShip.Owner = 0
        IF TmpVal% < 12 THEN
          SharedInt41%(TmpVal%) = SharedInt41%(TmpVal%) + 1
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
            IF ShipClk%(Idx2%) = 1 AND CurShip.Damage > HostCfg.DamageForCloakFail THEN
              ShipClk%(Idx2%) = 0
            END IF
            TmpStr$ = "<<< DISTRESS CALL! >>>" + SharedVar2 + SharedVar2
            TmpStr$ = TmpStr$ + CurShip.ShipName + SharedVar2
            TmpStr$ = TmpStr$ + CurHull.HullName + SharedVar2
            TmpStr$ = TmpStr$ + "ID #" + STR$(Idx2%) + SharedVar2
            TmpStr$ = TmpStr$ + "Glory device!" + SharedVar2
            TmpStr$ = TmpStr$ + "We have been hit by" + SharedVar2
            TmpStr$ = TmpStr$ + "Level 6 shockwave!" + SharedVar2
            TmpStr$ = TmpStr$ + "AT: (" + STR$(ShipX%(Idx%)) + " ," + STR$(ShipY%(Idx%)) + " )" + SharedVar2
            TmpStr$ = TmpStr$ + "Damage is at " + STR$(CurShip.Damage) + "%" + SharedVar2
            SendPlayerMsg CurShip.Owner, "e0", CurBaseId%, TmpStr$
            TmpStr2$ = GetRaceName$(CurShip.Owner, 2)
            TmpStr$ = "<< MESSAGE FROM ENEMY >>" + SharedVar2 + TmpStr2$ + SharedVar2 + TmpStr$
            IF CurShip.Owner <> TmpVal% THEN
              SendPlayerMsg TmpVal%, "e0", CurBaseId%, TmpStr$
            END IF
            ShipClk%(Idx2%) = 0
            IF CurShip.Owner <> 2 AND CurShip.Damage > 100 OR CurShip.Damage > 150 AND CurShip.Owner = 2 THEN
              TmpVal3% = (CurHull.Mass + 100) \ 100
              IF ShipOwn%(Idx2%) <> TmpVal% AND TmpVal% <= 12 THEN
                SharedInt41%(TmpVal%) = TmpVal3% + SharedInt41%(TmpVal%)
              END IF
              ShipOwn%(Idx2%) = 0
              CurShip.Owner = 0
            END IF
            SaveShipRec
          END IF
        NEXT Idx2%
        FOR Idx2% = 1 TO 500
          IF PlanX%(Idx2%) = ShipX%(Idx%) AND PlanY%(Idx2%) = ShipY%(Idx%) THEN
            CurPlanetId% = Idx2%
            LoadPlanetRec
            IF PlanOwn%(Idx2%) <> TmpVal% THEN
              IF CurPlanet.Owner <> 2 AND CurPlanet.Owner <> 7 THEN
                CurPlanet.ColClans = CurPlanet.ColClans * .6000000238418579#
              END IF
            END IF
            IF CurPlanet.NativeRace = 5 AND CurPlanet.NativeClans > 0& THEN
              CurPlanet.Supplies = CurPlanet.NativeClans \ 10& + CurPlanet.Supplies
              CurPlanet.NativeClans = 0&
              CurPlanet.NativeRace = 0
            END IF
            IF PlanOwn%(Idx2%) <> TmpVal% THEN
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
      CheckVph35Dll CLNG(SharedInt40% - 1), RecPos4&
      SharedLong20&(CurShipId%) = RecPos4&
      SharedInt39%(CurShipId%) = 1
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
    TmpStr2$ = "ERROR: " + TmpStr$ + " Bad file size!"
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
    TmpStr2$ = "ERROR : " + TmpStr$ + " has been garbled. . . will try to fix. . ."
    WriteErrorLog TmpStr2$
    TmpStr2$ = "         xmodem or ymodem may be the cause"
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
      TmpStr2$ = "ERROR: " + TmpStr$ + " Bad file size!"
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
      TmpStr2$ = "    garbled data removed, file fixed "
      WriteErrorLog TmpStr2$
    ELSE
      TmpStr2$ = "        Unable to fix. . ."
      WriteErrorLog TmpStr2$
      TmpStr2$ = "ERROR : Data transmission error (or HACKER WARNING!)"
      WriteErrorLog TmpStr2$
      TmpStr2$ = "        using Xmodem and Ymodem can cause this error"
      WriteErrorLog TmpStr2$
      TmpStr2$ = "        because they change the size of the .TRN file"
      WriteErrorLog TmpStr2$
      TmpStr2$ = "        and fill the file with garbage"
      WriteErrorLog TmpStr2$
      TmpStr2$ = "  (error was in " + TmpStr$ + "  )"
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
    TmpStr2$ = "ERROR : Player #" + STR$(CurShipId%) + " seems to have a HACKED version"
    WriteErrorLog TmpStr2$
    TmpStr2$ = "ERROR : or DATA transmission error"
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
  IF SharedInt39%(CurShipId%) = 0 THEN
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
    PrintHostLog "VPH35.DLL is missing"
    PrintHostLog "Fatal error, can not run"
    END
  END IF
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
  TmpStr$ = "<<< Priority Points >>>" + SharedVar2
  TmpStr$ = TmpStr$ + "(For Ship Build Queue)" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) = 1 THEN
      TmpStr$ = TmpStr$ + LEFT$(GetRaceName$(Idx%, 3) + " :                ", 15) + STR$(SharedInt41%(Idx%)) + SharedVar2
    END IF
  NEXT Idx%
  TmpStr$ = TmpStr$ + "HOST Version 3.21" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) = 1 THEN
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
  REDIM SharedInt7%(500)
  REDIM SharedInt22%(500)
  REDIM SharedInt23%(500)
  REDIM MineOwn%(500)
  REDIM MineUnits&(500)
  REDIM MineFlg%(500)
  REDIM PlanX%(500)
  REDIM PlanY%(500)
  REDIM PlanOwn%(500)
  REDIM SharedInt9%(500)
  REDIM SharedInt31%(50)
  REDIM SharedInt32%(50)
  REDIM SharedInt33%(50)
  REDIM SharedInt34%(50)
  REDIM SharedInt36%(50)
  REDIM SharedInt37%(50)
  REDIM SharedInt38%(50)
  FileNum% = FREEFILE
  OPEN GameDir$ + "SHIPXY.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, ShipX%(Idx2%)
    GET #FileNum%,, ShipY%(Idx2%)
    GET #FileNum%,, ShipOwn%(Idx2%)
    GET #FileNum%,, SharedInt7%(Idx2%)
    IF ShipOwn%(Idx2%) > 12 OR ShipOwn%(Idx2%) < 1 THEN
      ShipOwn%(Idx2%) = 0
    END IF
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum% = FREEFILE
  OPEN GameDir$ + "MINES.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, SharedInt22%(Idx2%)
    GET #FileNum%,, SharedInt23%(Idx2%)
    GET #FileNum%,, MineOwn%(Idx2%)
    GET #FileNum%,, MineUnits&(Idx2%)
    GET #FileNum%,, MineFlg%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum% = FREEFILE
  OPEN GameDir$ + "XYPLAN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 500
    GET #FileNum%,, PlanX%(Idx2%)
    GET #FileNum%,, PlanY%(Idx2%)
    GET #FileNum%,, PlanOwn%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  RecPos2& = 107&
  PrintHostLog "Searching for ships"
  FileNum% = SharedInt27%(1)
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
  NEXT Idx&
  PrintHostLog "Searching for planets..."
  RecPos2& = 85&
  FileNum% = SharedInt27%(9)
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurPlanet
    IF CurPlanet.Owner > 0 THEN
      PlanOwn%(Idx&) = CurPlanet.Owner
    END IF
    IF CurPlanet.PlanetId <> Idx& THEN
      WriteErrorLog "Disk read/write error"
    END IF
    SharedVar8(Idx&) = CurPlanet.FriendlyCode
    FOR Idx2% = 1 TO 3
      IF MID$(SharedVar8(Idx&), Idx2%, 1) = "@" THEN
        MID$(SharedVar8(Idx&), Idx2%, 1) = "A"
      END IF
    NEXT Idx2%
  NEXT Idx&
  RecPos2& = 156&
  FileNum% = SharedInt27%(10)
  FOR Idx& = 1 TO 500&
    RecPos& = (Idx& - 1&) * RecPos2& + 3&
    GET #FileNum%, RecPos&, CurBase
    IF CurBase.Owner > 0 THEN
      BaseOwn%(Idx&) = CurBase.Owner
    END IF
  NEXT Idx&
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR Idx2% = 1 TO 11
    RecPos& = Idx2% * 2 + 45
    GET #FileNum%, RecPos&, SharedInt16%(Idx2%)
  NEXT Idx2%
  CLOSE #FileNum%
  FileNum2% = FREEFILE
  OPEN "hull.txt" FOR BINARY AS #FileNum2%
  FileNum% = FREEFILE
  OPEN "TRUEHULL.DAT" FOR BINARY AS #FileNum%
  FOR Idx3% = 1 TO 11
    TmpStr$ = "Race " + STR$(Idx3%) + CHR$(13) + CHR$(10)
    FOR Idx2% = 1 TO 20
      RecPos& = (Idx2% - 1) * 2 + (Idx3% - 1) * 40 + 1
      GET #FileNum%, RecPos&, SharedInt3%(Idx2%, Idx3%)
      TmpStr$ = TmpStr$ + "," + STR$(SharedInt3%(Idx2%, Idx3%))
    NEXT Idx2%
    TmpStr$ = TmpStr$ + CHR$(13) + CHR$(10)
    PUT #FileNum2%,, TmpStr$
  NEXT Idx3%
  CLOSE #FileNum%
  CLOSE #FileNum2%
  TmpStr2$ = "GREY.HST"
  IF LEN(DIR$(GameDir$ + TmpStr2$)) > 0 THEN
    OPEN GameDir$ + TmpStr2$ FOR BINARY AS #FileNum%
    FOR Idx2% = 1 TO 500
      RecPos& = (Idx2% - 1) * 2 + 1
      GET #FileNum%, RecPos&, SharedInt9%(Idx2%)
    NEXT Idx2%
    RecPos2& = 16&
    FOR Idx2% = 1 TO 50
      RecPos& = (Idx2% - 1) * RecPos2& + 1001&
      GET #FileNum%, RecPos&, SharedInt31%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt32%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt33%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt34%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt36%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt37%(Idx2%)
      RecPos& = RecPos& + 2&
      GET #FileNum%, RecPos&, SharedInt38%(Idx2%)
    NEXT Idx2%
    FOR Idx2% = 1 TO 11
      RecPos& = (Idx2% - 1) * 2 + 1801
      GET #FileNum%, RecPos&, SharedInt41%(Idx2%)
    NEXT Idx2%
    CLOSE #FileNum%
  END IF
  TmpVal% = 0
  IF LEN(DIR$(GameDir$ + "HCONFIG.HST")) > 0 THEN
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    IF LOF(FileNum%) < 336& THEN
      PrintHostLog "HCONFIG ERROR"
      PrintHostLog "HCONFIG.HST file is invalid"
      PrintHostLog "It is not a current version 3.2 file"
      PrintHostLog "Switching to internal default values."
      PrintHostLog "Use HCONFIG to edit config values"
      TmpVal% = 1
    ELSE
      GET #FileNum%, 1&, HostCfg
    END IF
    CLOSE #FileNum%
  ELSE
    TmpVal% = 1
    PrintHostLog "HCONFIG ERROR!"
    PrintHostLog "HCONFIG.HST not found"
    PrintHostLog "Switching to internal default values."
  END IF
  IF TmpVal% = 1 THEN
    HostCfg.RecycleRate = 75
    HostCfg.LargeMeteorOdds = 2
    HostCfg.AllowMines = 1
    HostCfg.AllowAlchemy = 1
    HostCfg.DeleteOldMsgs = 0
    HostCfg.DisablePasswords = 0
    FOR Idx2% = 1 TO 11
      HostCfg.GroundKillRatio(Idx2%) = 1
      HostCfg.GroundDefRatio(Idx2%) = 1
      HostCfg.FreeBaseFighters(Idx2%) = 0
      HostCfg.RaceMiningRate(Idx2%) = 100
      HostCfg.RaceTaxRate(Idx2%) = 100
    NEXT Idx2%
    HostCfg.GroundKillRatio(2) = 30
    HostCfg.GroundDefRatio(2) = 10
    HostCfg.GroundKillRatio(4) = 15
    HostCfg.GroundDefRatio(4) = 5
    HostCfg.FreeBaseFighters(8) = 5
    HostCfg.RaceMiningRate(1) = 70
    HostCfg.RaceMiningRate(2) = 200
    HostCfg.RaceTaxRate(1) = 200
    HostCfg.RebelsBuildFighters = 1
    HostCfg.ColoniesBuildFighters = 1
    HostCfg.RobotsBuildFighters = 1
    HostCfg.CloakFailRate = 0
    HostCfg.RobCloakedShips = 0
    HostCfg.ScanRange = 300
    HostCfg.DarkSenseRange = 200
    HostCfg.AllowHiss = 1
    HostCfg.AllowRebelGround = 1
    HostCfg.AllowSuperRefit = 1
    HostCfg.AllowWebMines = 1
    HostCfg.CloakFuelBurn = 5
    HostCfg.SensorRange = 200
    HostCfg.AllowNewNatives = 1
    HostCfg.AllowPlanetsAttack = 1
    HostCfg.BorgAssimRate = 100
    HostCfg.WebDecayRate = 5
    HostCfg.MineDecayRate = 5
    HostCfg.MaxMineRadius = 150
    HostCfg.TransuraniumRate = 5
    HostCfg.StructDecayRate = 1
    HostCfg.ClimateLimitsPop = 0
    HostCfg.AllowNoFuelMove = 1
    HostCfg.MineHitOdds = 1
    HostCfg.WebHitOdds = 5
    HostCfg.MineScanRange = 200
    HostCfg.MinesDestroyMines = 1
    HostCfg.AllowEngineShield = 0
    HostCfg.EngineShieldPct = 50
    HostCfg.ColFighterSweepRate = 20
    HostCfg.ColFighterSweepWeb = 0
    HostCfg.MineSweepRate = 4
    HostCfg.WebSweepRate = 3
    HostCfg.HissEffectRate = 5
    HostCfg.RobFailOdds = 1
    HostCfg.PlanetsAttackRebels = 0
    HostCfg.PlanetsAttackKlingons = 0
    HostCfg.MineSweepRange = 5
    HostCfg.WebSweepRange = 0
    HostCfg.AllowScienceMissions = 1
    HostCfg.CloakedMineHitOdds = 5
    HostCfg.DamageForCloakFail = 1
    HostCfg.AllowFedCrewBonus = 1
    HostCfg.SmallMeteorOdds = 0
    HostCfg.SmallMinNeut = 10&
    HostCfg.SmallMinDur = 10&
    HostCfg.SmallMinTrit = 10&
    HostCfg.SmallMinMoly = 10&
    HostCfg.SmallMaxNeut = 200
    HostCfg.SmallMaxNeutHi = 0
    HostCfg.SmallMaxDur = 200&
    HostCfg.SmallMaxTrit = 200&
    HostCfg.SmallMaxMoly = 200&
    HostCfg.LargeMeteorCount = 0
    HostCfg.LargeMinNeut = 100&
    HostCfg.LargeMinDur = 100&
    HostCfg.LargeMinTrit = 100&
    HostCfg.LargeMinMoly = 100&
    HostCfg.LargeMaxNeut = 10000&
    HostCfg.LargeMaxDur = 9000&
    HostCfg.LargeMaxTrit = 9000&
    HostCfg.LargeMaxMoly = 7000&
    HostCfg.SendMeteorMsgs = 1
    HostCfg.AllowOneEngineTow = 0
    HostCfg.AllowHyperjump = 1
    HostCfg.ClimateDeathRate = 10
    HostCfg.AllowGravityWells = 1
    HostCfg.CrystalsPreferDesert = 1
    HostCfg.MinesDestroyWebs = 0
    HostCfg.ClimateLimitsPop2 = 1
    HostCfg.MaxPlanetIncome = 5000&
    HostCfg.IonStormActivity = 5
    HostCfg.AllowChunneling = 1
    HostCfg.AllowDeluxeSuperSpy = 1
    HostCfg.IonStormsHideMines = 1
    HostCfg.AllowGloryDevice = 1
    HostCfg.AllowAntiCloak = 1
    HostCfg.AllowGamblingShips = 1
    HostCfg.AllowCloakedAttack = 1
    HostCfg.AllowShipCloning = 1
    HostCfg.AllowBoardingParties = 1
    HostCfg.AllowImperialAssault = 1
    HostCfg.RamScoopFuelPerLY = 2
    HostCfg.AllowBuildFighters = 1
    HostCfg.AllowBioscanners = 1
    HostCfg.HullTechNotSlowed = 7
    OPEN GameDir$ + "HCONFIG.HST" FOR BINARY AS #FileNum%
    PUT #FileNum%, 1&, HostCfg
    CLOSE #FileNum%
  END IF
  FOR Idx2% = 1 TO 11
    IF HostCfg.GroundKillRatio(Idx2%) < 1 THEN
      HostCfg.GroundKillRatio(Idx2%) = 1
    END IF
    IF HostCfg.GroundDefRatio(Idx2%) < 1 THEN
      HostCfg.GroundDefRatio(Idx2%) = 1
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' WriteScoreLog - Compute player scores and write SCORE.LOG and GEN.HST scores
' -----------------------------------------------------------------------------
SUB WriteScoreLog
  DIM ArrA&(11)
  FOR Idx% = 1 TO 11
    SharedInt17%(Idx%) = 0
    SharedInt20%(Idx%) = 0
    SharedInt19%(Idx%) = 0
    SharedInt18%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 500
    IF PlanOwn%(Idx%) > 0 AND PlanOwn%(Idx%) < 12 THEN
      SharedInt17%(PlanOwn%(Idx%)) = SharedInt17%(PlanOwn%(Idx%)) + 1
    END IF
    IF BaseOwn%(Idx%) > 0 AND BaseOwn%(Idx%) < 12 THEN
      IF PlanOwn%(Idx%) = BaseOwn%(Idx%) THEN
        SharedInt20%(BaseOwn%(Idx%)) = SharedInt20%(BaseOwn%(Idx%)) + 1
      END IF
    END IF
    IF ShipOwn%(Idx%) > 0 AND ShipOwn%(Idx%) < 12 THEN
      CurBaseId% = Idx%
      LoadShipRec
      IF CurShip.BeamCount = 0 AND CurShip.TorpCount = 0 AND CurShip.Bays = 0 THEN
        SharedInt19%(ShipOwn%(Idx%)) = SharedInt19%(ShipOwn%(Idx%)) + 1
      ELSE
        SharedInt18%(ShipOwn%(Idx%)) = SharedInt18%(ShipOwn%(Idx%)) + 1
      END IF
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 11
    RecPos& = SharedInt17%(Idx%)
    RecPos2& = SharedInt18%(Idx%)
    RecPos3& = SharedInt19%(Idx%)
    RecPos4& = SharedInt20%(Idx%)
    ArrA&(Idx%) = RecPos& * 10& + RecPos2& * 10& + RecPos4& * 120& + RecPos3&
  NEXT Idx%
  FileNum% = FREEFILE
  OPEN GameDir$ + "SCORE.LOG" FOR OUTPUT AS #FileNum%
  CLOSE #FileNum%
  OPEN GameDir$ + "SCORE.LOG" FOR BINARY AS #FileNum%
  TmpStr$ = TmpStr$ + "                              STAR      CAPITAL" + SharedVar2
  TmpStr$ = TmpStr$ + CHR$(10)
  TmpStr$ = TmpStr$ + "  RACE       SCORE    PLANETS  BASES     SHIPS     FREIGHTERS" + SharedVar2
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
      TmpStr$ = TmpStr$ + STR$(SharedInt17%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 31
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt20%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 41
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt18%(TmpVal%))
      DO WHILE LEN(TmpStr$) < 51
        TmpStr$ = TmpStr$ + " "
      LOOP
      TmpStr$ = TmpStr$ + STR$(SharedInt19%(TmpVal%))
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
    MineFlg%(Idx2%) = MineFlg%(Idx2%) AND TmpVal%
  NEXT Idx2%
  PrintHostLog "Checking For Ships Doing Mine Sweeping"
  RecPos12& = HostCfg.MineScanRange
  TmpVal2% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 AND ShipOwn%(Idx&) <= 11 THEN
      RecPos3& = 107&
      RecPos& = (Idx& - 1&) * RecPos3& + 3&
      GET #TmpVal2%, RecPos&, CurShip
      IF CurShip.Mission = 2 AND CurShip.Neutronium > 0 THEN
        CurShipId% = CurShip.Owner
        FOR Idx3% = 1 TO 500
          IF ((MineFlg%(Idx3%) AND CLNG(2! ^ 12!)) = 0& OR CurShip.Owner = 11) AND MineFC(Idx3%) <> CurShip.FriendlyCode AND MineUnits&(Idx3%) > 0& AND MineOwn%(Idx3%) > 0 AND MineOwn%(Idx3%) < 13 AND MineOwn%(Idx3%) <> CurShipId% THEN
            RecPos4& = CurShip.PosX - SharedInt22%(Idx3%)
            RecPos5& = CurShip.PosY - SharedInt23%(Idx3%)
            RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#) - SQR(MineUnits&(Idx3%))
            IF RecPos6& < RecPos12& THEN
              MineFlg%(Idx3%) = MineFlg%(Idx3%) OR CLNG(2! ^ ShipOwn%(Idx&))
              TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "We are scanning for mines" + SharedVar2
              TmpStr$ = TmpStr$ + "Enemy Mine field detected!" + SharedVar2
              TmpStr$ = TmpStr$ + "AT ( " + LTRIM$(STR$(SharedInt22%(Idx3%)))
              TmpStr$ = TmpStr$ + " , " + LTRIM$(STR$(SharedInt23%(Idx3%))) + " )" + SharedVar2
              TmpStr$ = TmpStr$ + "They are " + GetRaceName$(MineOwn%(Idx3%), 3) + " style mines." + SharedVar2
              IF RecPos6& > 0& THEN
                TmpStr$ = TmpStr$ + "We are" + STR$(RecPos6&) + " light years" + SharedVar2
                TmpStr$ = TmpStr$ + "from the outside edge of the field." + SharedVar2
              ELSE
                TmpStr$ = TmpStr$ + "We are INSIDE the mine field!" + SharedVar2
              END IF
              TmpStr$ = TmpStr$ + "There are " + STR$(MineUnits&(Idx3%)) + " mine units." + SharedVar2
              TmpStr$ = TmpStr$ + "Mine field ID Number : " + STR$(Idx3%) + SharedVar2
              TmpStr$ = TmpStr$ + "The field is " + STR$(INT(SQR(MineUnits&(Idx3%)) * 2#)) + " light years across." + SharedVar2
              IF CurShip.BeamCount = 0 THEN
                IF CurShip.Owner < 11 THEN
                  TmpStr$ = TmpStr$ + "This ship can not destroy mines." + SharedVar2
                  TmpStr$ = TmpStr$ + "This ship has no beam weapons." + SharedVar2
                END IF
              ELSE
                IF (MineFlg%(Idx3%) AND 1) = 0 THEN
                  TmpVal3% = HostCfg.MineSweepRange
                  TmpVal4% = HostCfg.MineSweepRate
                ELSE
                  TmpVal3% = HostCfg.WebSweepRange
                  TmpVal4% = HostCfg.WebSweepRate
                END IF
                IF TmpVal3% < RecPos6& THEN
                  TmpStr$ = TmpStr$ + "We must be " + STR$(RecPos6& - TmpVal3%) + "LY closer to" + SharedVar2
                  TmpStr$ = TmpStr$ + "target mines with beam weapons." + SharedVar2
                ELSE
                  TmpStr$ = TmpStr$ + "Ship is firing beam weapons at" + SharedVar2
                  TmpStr$ = TmpStr$ + "random, wide setting to clear mines." + SharedVar2
                  RecPos8& = CurShip.BeamCount
                  RecPos9& = CurShip.BeamType
                  RecPos10& = TmpVal4%
                  RecPos11& = RecPos8& * RecPos9& * RecPos9& * RecPos10&
                  IF MineUnits&(Idx3%) < RecPos11& THEN
                    RecPos11& = MineUnits&(Idx3%)
                  END IF
                  MineUnits&(Idx3%) = MineUnits&(Idx3%) - RecPos11&
                  TmpStr$ = TmpStr$ + STR$(RecPos11&) + " mines have been destroyed!" + SharedVar2
                END IF
              END IF
              IF CurShip.Owner = 11 AND CurShip.Bays > 0 AND CurShip.Ammo > 0 AND RecPos6& < 101& AND MineOwn%(Idx3%) <> 11 AND ((MineFlg%(Idx3%) AND 1) = 0 OR (MineFlg%(Idx3%) AND 1) = 1 AND HostCfg.ColFighterSweepWeb = 1) THEN
                RecPos8& = CurShip.Ammo
                RecPos9& = HostCfg.ColFighterSweepRate
                RecPos11& = RecPos8& * RecPos9&
                IF MineUnits&(Idx3%) < RecPos11& THEN
                  RecPos11& = MineUnits&(Idx3%)
                END IF
                MineUnits&(Idx3%) = MineUnits&(Idx3%) - RecPos11&
                TmpStr$ = TmpStr$ + "fighters destroy " + STR$(RecPos11&) + " mines!" + SharedVar2
              END IF
              TmpStr$ = TmpStr$ + STR$(MineUnits&(Idx3%)) + " mines remain." + SharedVar2
              IF MineUnits&(Idx3%) < 1& THEN
                MineOwn%(Idx3%) = 0
              END IF
              SendPlayerMsg ShipOwn%(Idx&), "m0", Idx3%, TmpStr$
            END IF
          END IF
        NEXT Idx3%
        FOR Idx3% = 1 TO 500
          IF MineUnits&(Idx3%) > 0& AND MineOwn%(Idx3%) = CurShipId% THEN
            RecPos4& = CurShip.PosX - SharedInt22%(Idx3%)
            RecPos5& = CurShip.PosY - SharedInt23%(Idx3%)
            RecPos6& = SQR(RecPos4& ^ 2# + RecPos5& ^ 2#) - SQR(MineUnits&(Idx3%))
            IF RecPos6& < RecPos12& THEN
              TmpStr$ = "<<< Sub Space Message >>>" + SharedVar2 + SharedVar2
              TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
              TmpStr$ = TmpStr$ + "We are scanning our mines" + SharedVar2
              TmpStr$ = TmpStr$ + "at (" + STR$(SharedInt22%(Idx3%)) + " , " + STR$(SharedInt23%(Idx3%)) + " )" + SharedVar2
              TmpStr$ = TmpStr$ + "Mine field contains " + STR$(MineUnits&(Idx3%)) + " mines." + SharedVar2
              TmpStr$ = TmpStr$ + "Mine field ID Number : " + STR$(Idx3%) + SharedVar2
              IF (MineFlg%(Idx3%) AND 1) = 1 THEN
                TmpStr$ = TmpStr$ + "It is a web style mine field." + SharedVar2
              END IF
              IF RecPos6& > 0& THEN
                TmpStr$ = TmpStr$ + "We are " + STR$(RecPos6&) + " LY to outside edge" + SharedVar2
              ELSE
                TmpStr$ = TmpStr$ + "We are in the mine field." + SharedVar2
                IF CurShip.FriendlyCode = "msc" AND IsRegisteredHost% = 0 AND CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
                  LoadHullSpec CurShip.HullId
                  RecPos2& = HostRand100%
                  RecPos8& = CurShip.TorpType
                  RecPos2& = RecPos2& * RecPos8& * RecPos8&
                  IF CurShip.Owner = 9 THEN
                    RecPos2& = RecPos2& * 4&
                  END IF
                  IF MineUnits&(Idx3%) < RecPos2& THEN
                    RecPos2& = MineUnits&(Idx3%)
                  END IF
                  MineUnits&(Idx3%) = MineUnits&(Idx3%) - RecPos2&
                  IF CurShip.TorpType > 0 THEN
                    TmpVal5% = RecPos2& \ RecPos8& * RecPos8&
                    IF CurShip.Owner = 9 THEN
                      TmpVal5% = TmpVal5% \ 4
                    END IF
                    CurShip.Ammo = CurShip.Ammo + TmpVal5%
                    RecPos3& = 107&
                    RecPos& = (Idx& - 1&) * RecPos3& + 3&
                    PUT #TmpVal2%, RecPos&, CurShip
                  END IF
                  TmpStr$ = TmpStr$ + "We have gathered up " + STR$(RecPos2&) + " mines." + SharedVar2
                  IF (MineFlg%(Idx3%) AND 1) = 1 THEN
                    TmpStr$ = TmpStr$ + " ( Web Style Mines )" + SharedVar2
                  END IF
                  TmpStr$ = TmpStr$ + "We have made " + STR$(TmpVal5%) + " new torpedoes" + SharedVar2
                END IF
              END IF
              TmpVal6% = 0
              RecPos7& = 100000000
              FOR Idx2% = 1 TO 500
                IF PlanOwn%(Idx2%) = CurShipId% THEN
                  RecPos4& = PlanX%(Idx2%) - SharedInt22%(Idx3%)
                  RecPos5& = PlanY%(Idx2%) - SharedInt23%(Idx3%)
                  RecPos6& = RecPos4& ^ 2# + RecPos5& ^ 2#
                  IF RecPos6& < RecPos7& THEN
                    TmpVal6% = Idx2%
                    RecPos7& = RecPos6&
                  END IF
                END IF
              NEXT Idx2%
              IF TmpVal6% > 0 THEN
                TmpStr$ = TmpStr$ + "Fcode Planet: ID# " + STR$(TmpVal6%) + SharedVar2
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
' RunTerraforming - Process Boiling/Eros/Onyx science ship terraforming missions
' -----------------------------------------------------------------------------
SUB RunTerraforming
  IF HostCfg.AllowScienceMissions = 1 THEN
    PrintHostLog "Science missions"
    FOR Idx% = 1 TO 500
      IF ShipOwn%(Idx%) > 0 THEN
        FOR Idx2% = 1 TO 500
          IF ShipX%(Idx%) = PlanX%(Idx2%) AND ShipY%(Idx%) = PlanY%(Idx2%) THEN
            CurBaseId% = Idx%
            LoadShipRec
            IF CurShip.Neutronium > 0 THEN
              IF CurShip.HullId = 3 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp > 50 THEN
                  CurPlanet.Temp = CurPlanet.Temp - 1
                  TmpStr$ = "<<<TERRAFORM STATUS>>>" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + "Planet is 1 unit hotter" + SharedVar2
                  TmpStr$ = TmpStr$ + "TEMP: " + STR$(100 - CurPlanet.Temp) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "t0", Idx2%, TmpStr$
                END IF
                SavePlanetRec
              END IF
              IF CurShip.HullId = 8 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp < 50 THEN
                  CurPlanet.Temp = CurPlanet.Temp + 1
                  TmpStr$ = "<<<TERRAFORM STATUS>>>" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + "Planet is 1 unit cooler" + SharedVar2
                  TmpStr$ = TmpStr$ + "TEMP: " + STR$(100 - CurPlanet.Temp) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "t0", Idx2%, TmpStr$
                END IF
                SavePlanetRec
              END IF
              IF CurShip.HullId = 64 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp > 1 THEN
                  CurPlanet.Temp = CurPlanet.Temp - 1
                  TmpStr$ = "<<<TERRAFORM STATUS>>>" + SharedVar2
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + "Planet is 1 unit hotter" + SharedVar2
                  TmpStr$ = TmpStr$ + "TEMP: " + STR$(100 - CurPlanet.Temp) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "t0", 0, TmpStr$
                END IF
                SavePlanetRec
              END IF
            END IF
          END IF
        NEXT Idx2%
      END IF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' CalcAllShipMasses - Compute total mass of all 500 ships for movement and combat
' -----------------------------------------------------------------------------
SUB CalcAllShipMasses
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PrintHostLog "Figuring mass of all ships."
  TmpVal% = SharedInt27%(1)
  TmpVal2% = SharedInt27%(6)
  TmpVal3% = SharedInt27%(11)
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
        SharedInt26%(Idx&) = 1000
      ELSE
        SharedInt26%(Idx&) = TmpVal5%
      END IF
      IF CurShip.Neutronium < 1 THEN
        CurShip.Mission = 0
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
        IF HostCfg.AllowNoFuelMove = 0 THEN
          CurShip.Warp = 0
          CurShip.WaypointDx = 0
          CurShip.WaypointDy = 0
        END IF
        PUT #TmpVal%, RecPos&, CurShip
      END IF
      IF CurShip.ShipId > 500 THEN
        PrintHostLog "Ship ID ERROR!!! " + STR$(CurShip.ShipId)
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
      IF (ABS(CurShip.WaypointDx) > 170 OR ABS(CurShip.WaypointDy) > 170) AND ShipOwn%(Idx&) <= 11 AND SharedInt39%(ShipOwn%(Idx&)) <> 1 THEN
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
      IF ShipClk%(Idx&) = 1 AND CurShip.Damage >= HostCfg.DamageForCloakFail THEN
        ShipClk%(Idx&) = 0
      END IF
      LoadHullSpec CurShip.HullId
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        PrintHostLog "Trimming Ship with too much fuel " + STR$(Idx&)
        PrintHostLog CurShip.ShipName + " " + CurHull.HullName + " " + STR$(CurShip.Neutronium)
        PrintHostLog "Race Number: " + STR$(CurShip.Owner)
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
      IF CurShip.Mission = 7 AND CurHull.MaxEngines < 2 AND HostCfg.AllowOneEngineTow = 0 THEN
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
        PrintHostLog "Trimming Overloaded Ship"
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
      SharedInt7%(Idx&) = TmpVal8%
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
  RecPos3& = (TmpVal% - 1) * 8 + 3
  RecPos4& = RecPos3& + 2&
  RecPos5& = RecPos4& + 4&
  TmpVal2% = LEN(TextArg$)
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
  PrintHostLog "Checking for Superrefit ships..."
  TmpVal% = SharedInt27%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) = 1 THEN
      RecPos& = 107&
      RecPos2& = (Idx& - 1&) * RecPos& + 3&
      GET #TmpVal%, RecPos2&, CurShip
      IF CurShip.Owner = 1 AND CurShip.Neutronium > 0 AND CurShip.Mission = 9 AND HostCfg.AllowSuperRefit = 1 THEN
        GOSUB SubLoc11
        PUT #TmpVal%, RecPos2&, CurShip
      END IF
    END IF
  NEXT Idx&
  EXIT SUB
SubLoc11:
  TmpVal2% = 0
  FOR Idx2% = 1 TO 500
    IF PlanX%(Idx2%) = ShipX%(Idx&) AND PlanY%(Idx2%) = ShipY%(Idx&) AND PlanOwn%(Idx2%) = CurShip.Owner THEN
      IF BaseOwn%(Idx2%) = CurShip.Owner THEN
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
  IF TmpVal3% > 1 THEN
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
  PrintHostLog "Universe Mass Check Two"
  RecPos2& = SharedInt27%(9)
  PrintHostLog "Planetary Check"
  FOR Idx& = 1 TO 500&
    IF PlanOwn%(Idx&) > 0 THEN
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
        GOSUB SubLoc12
      ELSE
        PlanOwn%(Idx&) = 0
      END IF
    END IF
  NEXT Idx&
  PrintHostLog "Ship Check"
  RecPos6& = SharedInt27%(1)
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
        GOSUB SubLoc12
      ELSE
        ShipOwn%(Idx3&) = 0
      END IF
    END IF
  NEXT Idx3&
  PrintHostLog "Base Check"
  RecPos3& = 156&
  RecPos7& = SharedInt27%(10)
  FOR Idx3& = 1 TO 500&
    IF BaseOwn%(Idx3&) > 0 THEN
      RecPos4& = (Idx3& - 1&) * RecPos3& + 3&
      GET #RecPos7&, RecPos4&, CurBase
      IF CurBase.Owner > 0 AND CurBase.Owner < 12 AND PlanOwn%(Idx3&) = BaseOwn%(Idx3&) THEN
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
            LoadHullSpec SharedInt3%(Idx4&, Idx2&)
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
        GOSUB SubLoc12
      ELSE
        PrintHostLog "Starbase Database Resized"
        CurBase.Owner = 0
        PUT #RecPos7&, RecPos4&, CurBase
        BaseOwn%(Idx3&) = 0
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
      GOSUB SubLoc12
    LOOP
    DO WHILE SharedLong3&(Idx2&) < 0& AND SharedLong&(Idx2&) >= 100& AND SharedLong13&(Idx2&) >= 3& AND SharedLong9&(Idx2&) >= 2&
      SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + 1&
      SharedLong&(Idx2&) = SharedLong&(Idx2&) - 100&
      SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - 3&
      SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - 2&
      GOSUB SubLoc12
    LOOP
  NEXT Idx2&
  FOR Idx2& = 1 TO 11&
    RecPos8& = 0&
    RecPos9& = 0&
    IF SharedInt16%(Idx2&) = 1 THEN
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
        PrintHostLog "Data Status:  " + LEFT$(GetRaceName$(INT(Idx2&), 1) + "                    ", 30) + "  >> RED <<"
        PrintHostLog "Missing Mass"
        PrintHostLog "RACE : " + GetRaceName$(INT(Idx2&), 1)
        IF SharedLong&(Idx2&) <> 0& THEN
          PrintHostLog "        Money: " + STR$(SharedLong&(Idx2&))
        END IF
        IF SharedLong3&(Idx2&) <> 0& THEN
          PrintHostLog "     Fighters: " + STR$(SharedLong3&(Idx2&))
        END IF
        IF SharedLong5&(Idx2&) <> 0& THEN
          PrintHostLog "     Supplies: " + STR$(SharedLong5&(Idx2&))
        END IF
        IF SharedLong11&(Idx2&) <> 0& THEN
          PrintHostLog "   Nuetronium: " + STR$(SharedLong11&(Idx2&))
        END IF
        IF SharedLong7&(Idx2&) <> 0& THEN
          PrintHostLog "     Duranium: " + STR$(SharedLong7&(Idx2&))
        END IF
        IF SharedLong13&(Idx2&) <> 0& THEN
          PrintHostLog "    Tritanium: " + STR$(SharedLong13&(Idx2&))
        END IF
        IF SharedLong9&(Idx2&) <> 0& THEN
          PrintHostLog "  Molybdenium: " + STR$(SharedLong9&(Idx2&))
        END IF
        IF SharedLong15&(Idx2&) <> 0& THEN
          PrintHostLog "    Colonists: " + STR$(SharedLong15&(Idx2&))
        END IF
        COLOR 7
      ELSEIF RecPos9& <> 1& THEN
        COLOR 10
        PrintHostLog "Data Status:  " + LEFT$(GetRaceName$(INT(Idx2&), 1) + "                    ", 30) + " >> GREEN <<"
        COLOR 7
      END IF
    END IF
  NEXT Idx2&
  RunRandomNewsEvents
  EXIT SUB
SubLoc12:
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
  PrintHostLog "Universe Mass Check One"
  RecPos2& = SharedInt27%(9)
  PrintHostLog "Planetary Check"
  FOR Idx& = 1 TO 500&
    IF PlanOwn%(Idx&) > 0 THEN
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
        GOSUB SubLoc13
      END IF
    END IF
  NEXT Idx&
  PrintHostLog "Ship Check"
  RecPos7& = SharedInt27%(1)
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
        GOSUB SubLoc13
      END IF
    END IF
  NEXT Idx2&
  PrintHostLog "Base Check"
  RecPos3& = 156&
  RecPos8& = SharedInt27%(10)
  FOR Idx2& = 1 TO 500&
    IF BaseOwn%(Idx2&) > 0 THEN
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
            LoadHullSpec SharedInt3%(Idx3&, RecPos5&)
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
        GOSUB SubLoc13
      END IF
    END IF
  NEXT Idx2&
  EXIT SUB
SubLoc13:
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

' -----------------------------------------------------------------------------
' YesNoStr$ - Convert boolean flag to ' YES' or ' NO'
' -----------------------------------------------------------------------------
FUNCTION YesNoStr$ (Arg%)
  IF Arg% = 0 THEN
    YesNoStr$ = " NO" + SharedVar2
  ELSE
    YesNoStr$ = " YES" + SharedVar2
  END IF
END FUNCTION
