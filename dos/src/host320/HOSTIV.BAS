' =============================================================================
' HOSTIV.BAS - VGA Planets Host 3.20 Hazards & Extended Events Module
'
' Processes ion storms, Loki anti-cloak, meteor impacts, news events, and
' extended host turn subsystems.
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
DECLARE SUB LoadBaseRec ()
DECLARE SUB LoadHullSpec (Arg%)
DECLARE SUB LoadPlanetRec ()
DECLARE SUB LoadShipRec ()
DECLARE FUNCTION GetPlanetName$ (Arg%)
DECLARE SUB SendPlayerMsg (Arg%, TextArg$, Arg2%, TextArg2$)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB SaveBaseRec ()
DECLARE SUB SavePlanetRec ()
DECLARE SUB SaveShipRec ()
DECLARE FUNCTION GetStormName$ (Arg%)
DECLARE FUNCTION VcrRandLookup% (Arg%, Arg2%)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB FormatIonStormMsg (TextArg$, Arg%)
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB RunRandomNewsEvents ()
DECLARE SUB RunIonStorms ()
DECLARE SUB RunLokiAntiCloak ()
DECLARE SUB RunMeteorImpacts ()
COMMON SHARED SharedLong&(), SharedLong2&(), SharedLong3&(), SharedLong4&(), SharedLong5&(), SharedLong6&(), SharedLong7&(), SharedLong8&()
COMMON SHARED SharedLong9&(), SharedLong10&(), SharedLong11&(), SharedLong12&(), SharedLong13&(), SharedLong14&(), SharedLong15&(), SharedLong16&()
COMMON SHARED CurShipId%, CurPlanetId%, CurBaseId%, TurnNum%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, UnusedSlot AS STRING * 60, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot2%, UnusedSlot3%, CurVcr AS VcrRec
COMMON SHARED UnusedSlot5%, UnusedSlot6%, TargetList() AS TargetRec, SharedInt3%(), ShipX%(), ShipY%(), ShipOwn%(), SharedInt7%()
COMMON SHARED ShipClk%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), PlanX%(), PlanY%(), PlanOwn%(), BaseOwn%()
COMMON SHARED SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedInt20%(), SharedInt21%(), HostCfg AS HostConfigRec, SharedInt22%()
COMMON SHARED SharedInt23%(), MineOwn%(), MineUnits&(), MineFC() AS STRING * 3, MineFlg%(), SharedVar2 AS STRING * 1, ModInt25%, ModInt26%
COMMON SHARED SharedLong18&(), SharedVar3() AS STRING * 25, SharedVar4() AS STRING * 25, SharedInt26%(), SharedInt27%(), UnusedSlot7%, SharedInt29%(), SharedInt30%()
COMMON SHARED SharedInt31%(), SharedInt32%(), SharedInt33%(), SharedInt34%(), SharedInt35%(), SharedInt36%(), SharedInt37%(), SharedInt38%()
COMMON SHARED SharedInt39%(), SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, UnusedSlot8%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3
COMMON SHARED SharedInt41%(), CurUfo AS UfoRec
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
' RunRandomNewsEvents - Process gambling ships, native events, and news flashes
' -----------------------------------------------------------------------------
SUB RunRandomNewsEvents
  DIM ArrA%(11)
  DIM Idx%
  RecPos& = 1000000000
  FOR Idx2& = 1 TO 11&
    IF SharedInt16%(Idx2&) = 1 THEN
      RecPos2& = 0&
      RecPos3& = 0&
      DO WHILE RecPos3& = 0& AND RecPos2& < 730&
        IF SharedLong&(Idx2&) < 0& THEN
          GOSUB SubLoc
        END IF
        IF SharedLong3&(Idx2&) < 0& THEN
          GOSUB SubLoc2
        END IF
        IF SharedLong5&(Idx2&) < 0& THEN
          GOSUB SubLoc3
        END IF
        IF SharedLong11&(Idx2&) < 0& THEN
          GOSUB SubLoc4
        END IF
        IF SharedLong7&(Idx2&) < 0& THEN
          GOSUB SubLoc5
        END IF
        IF SharedLong13&(Idx2&) < 0& THEN
          GOSUB SubLoc6
        END IF
        IF SharedLong9&(Idx2&) < 0& THEN
          GOSUB SubLoc7
        END IF
        IF SharedLong15&(Idx2&) < 0& THEN
          GOSUB SubLoc8
        END IF
        RecPos3& = 1&
        RecPos2& = RecPos2& + 1&
        IF SharedLong2&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong&(Idx2&) > -RecPos& THEN
            SharedLong&(Idx2&) = SharedLong&(Idx2&) - RecPos&
            SharedLong2&(Idx2&) = SharedLong2&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong4&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong3&(Idx2&) > -RecPos& THEN
            SharedLong3&(Idx2&) = SharedLong3&(Idx2&) - RecPos&
            SharedLong4&(Idx2&) = SharedLong4&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong6&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong5&(Idx2&) > -RecPos& THEN
            SharedLong5&(Idx2&) = SharedLong5&(Idx2&) - RecPos&
            SharedLong6&(Idx2&) = SharedLong6&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong12&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong11&(Idx2&) > -RecPos& THEN
            SharedLong11&(Idx2&) = SharedLong11&(Idx2&) - RecPos&
            SharedLong12&(Idx2&) = SharedLong12&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong8&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong7&(Idx2&) > -RecPos& THEN
            SharedLong7&(Idx2&) = SharedLong7&(Idx2&) - RecPos&
            SharedLong8&(Idx2&) = SharedLong8&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong14&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong13&(Idx2&) > -RecPos& THEN
            SharedLong13&(Idx2&) = SharedLong13&(Idx2&) - RecPos&
            SharedLong14&(Idx2&) = SharedLong14&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong10&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong9&(Idx2&) > -RecPos& THEN
            SharedLong9&(Idx2&) = SharedLong9&(Idx2&) - RecPos&
            SharedLong10&(Idx2&) = SharedLong10&(Idx2&) - 1&
          END IF
        END IF
        IF SharedLong16&(Idx2&) > 0& THEN
          RecPos3& = 0&
          IF SharedLong15&(Idx2&) > -RecPos& THEN
            SharedLong15&(Idx2&) = SharedLong15&(Idx2&) - RecPos&
            SharedLong16&(Idx2&) = SharedLong16&(Idx2&) - 1&
          END IF
        END IF
      LOOP
    END IF
  NEXT Idx2&
  EXIT SUB
SubLoc:
  TmpStr$ = "<< News Flash! >>" + SharedVar2
  TmpStr$ = TmpStr$ + SharedVar2 + STR$(ABS(SharedLong&(Idx2&))) + " credits" + SharedVar2
  TmpStr$ = TmpStr$ + "have been discovered to be " + SharedVar2
  TmpStr$ = TmpStr$ + "counterfeit! The colonists" + SharedVar2
  TmpStr$ = TmpStr$ + "are very upset about this!" + SharedVar2
  SendPlayerMsg INT(Idx2&), "p0", 0, TmpStr$
  FOR Idx3& = 1 TO 500&
    IF SharedLong&(Idx2&) < 0& AND ShipOwn%(Idx3&) = Idx2& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      SharedLong&(Idx2&) = SharedLong&(Idx2&) + CurShip.Credits * .8
      CurShip.Credits = 0
      SaveShipRec
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF SharedLong&(Idx2&) < 0& AND PlanOwn%(Idx3&) = Idx2& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      SharedLong&(Idx2&) = SharedLong&(Idx2&) + CurPlanet.Credits * .800000011920929#
      CurPlanet.Credits = 0&
      CurPlanet.ColHappy = CurPlanet.ColHappy - 40
      SavePlanetRec
    END IF
  NEXT Idx3&
  IF SharedLong&(Idx2&) < 0& THEN
    GOSUB SubLoc9
  END IF
  RETURN
SubLoc2:
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong3&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Bays > 0 AND CurShip.Ammo > 0 THEN
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + CurShip.ShipName + "   ID:" + STR$(CurShip.ShipId) + SharedVar2
        TmpStr$ = TmpStr$ + STR$(ABS(SharedLong3&(Idx2&))) + " fighers have" + SharedVar2
        TmpStr$ = TmpStr$ + "caught fire and exploded!" + SharedVar2
        TmpStr$ = TmpStr$ + "All fighters destroyed." + SharedVar2
        TmpStr$ = TmpStr$ + "We are taking heavy damage!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "e0", 0, TmpStr$
        SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + CurShip.Ammo
        CurShip.Damage = CurShip.Damage + CurShip.Ammo * .5 + 10
        CurShip.Ammo = 0
        SaveShipRec
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF BaseOwn%(Idx3&) = Idx2& AND SharedLong3&(Idx2&) < 0& THEN
      TmpStr$ = "<< Distress Call >>" + SharedVar2 + SharedVar2
      TmpStr$ = TmpStr$ + "ALL starbase fighters have" + SharedVar2
      TmpStr$ = TmpStr$ + "disappeared!" + SharedVar2
      TmpStr$ = TmpStr$ + "We don't know why!" + SharedVar2
      SendPlayerMsg INT(Idx2&), "d0", 0, TmpStr$
      TurnNum% = Idx3&
      LoadBaseRec
      SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + CurBase.Fighters
      CurBase.Fighters = 0
      SaveBaseRec
    END IF
  NEXT Idx3&
  SharedLong3&(Idx2&) = 0&
  RETURN
SubLoc3:
  TmpStr$ = "<< News Flash! >>" + SharedVar2 + SharedVar2
  TmpStr$ = TmpStr$ + STR$(ABS(SharedLong5&(Idx2&))) + " KT of" + SharedVar2
  TmpStr$ = TmpStr$ + "our supplies have been " + SharedVar2
  TmpStr$ = TmpStr$ + "tainted!!!"
  SendPlayerMsg INT(Idx2&), "p0", 0, TmpStr$
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong5&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      SharedLong5&(Idx2&) = SharedLong5&(Idx2&) + CurPlanet.Supplies
      CurPlanet.Supplies = 0&
      SavePlanetRec
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong5&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      SharedLong5&(Idx2&) = SharedLong5&(Idx2&) + CurShip.Supplies
      CurShip.Supplies = 0
      SaveShipRec
    END IF
  NEXT Idx3&
  RETURN
SubLoc4:
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong11&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfNeut > 0& THEN
        SharedLong11&(Idx2&) = SharedLong11&(Idx2&) + CurPlanet.SurfNeut
        CurPlanet.SurfNeut = 0&
        CurPlanet.Mines = 0
        CurPlanet.Factories = 0
        CurPlanet.Defense = 0
        CurPlanet.ColClans = 7&
        IF CurPlanet.NativeClans > 0& THEN
          CurPlanet.NativeClans = 1000&
        END IF
        SavePlanetRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our fuel dump has" + SharedVar2
        TmpStr$ = TmpStr$ + "EXPLODED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong11&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Neutronium > 0 THEN
        SharedLong11&(Idx2&) = SharedLong11&(Idx2&) + CurShip.Neutronium
        CurShip.Neutronium = 0
        CurShip.Damage = CurShip.Damage + 45
        SaveShipRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From:" + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our fuel tank has " + SharedVar2
        TmpStr$ = TmpStr$ + "RUPTURED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "e0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc5:
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong7&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfDur > 0& THEN
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) + CurPlanet.SurfDur
        CurPlanet.SurfDur = 0&
        SavePlanetRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our duranium dump has" + SharedVar2
        TmpStr$ = TmpStr$ + "EXPLODED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong7&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Duranium > 0 THEN
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) + CurShip.Duranium
        CurShip.Duranium = 0
        SaveShipRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From:" + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our duranium has " + SharedVar2
        TmpStr$ = TmpStr$ + "VANISHED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  IF SharedLong7&(Idx2&) < 0& THEN
    GOSUB SubLoc9
  END IF
  RETURN
SubLoc6:
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong13&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfTrit > 0& THEN
        SharedLong13&(Idx2&) = SharedLong13&(Idx2&) + CurPlanet.SurfTrit
        CurPlanet.SurfTrit = 0&
        SavePlanetRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our tritanium dump has" + SharedVar2
        TmpStr$ = TmpStr$ + "EXPLODED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong13&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Tritanium > 0 THEN
        SharedLong13&(Idx2&) = SharedLong13&(Idx2&) + CurShip.Tritanium
        CurShip.Tritanium = 0
        SaveShipRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From:" + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our tritanium has " + SharedVar2
        TmpStr$ = TmpStr$ + "VANISHED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  IF SharedLong13&(Idx2&) < 0& THEN
    GOSUB SubLoc9
  END IF
  RETURN
SubLoc7:
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong9&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfMoly > 0& THEN
        SharedLong9&(Idx2&) = SharedLong9&(Idx2&) + CurPlanet.SurfMoly
        CurPlanet.SurfMoly = 0&
        SavePlanetRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our molybdenum dump has" + SharedVar2
        TmpStr$ = TmpStr$ + "EXPLODED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong9&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Molybdenum > 0 THEN
        SharedLong9&(Idx2&) = SharedLong9&(Idx2&) + CurShip.Molybdenum
        CurShip.Molybdenum = 0
        SaveShipRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From:" + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our molybdenum has " + SharedVar2
        TmpStr$ = TmpStr$ + "VANISHED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  IF SharedLong9&(Idx2&) < 0& THEN
    GOSUB SubLoc9
  END IF
  RETURN
SubLoc8:
  FOR Idx3& = 1 TO 500&
    IF PlanOwn%(Idx3&) = Idx2& AND SharedLong15&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.ColClans > 0& THEN
        SharedLong15&(Idx2&) = SharedLong15&(Idx2&) + CurPlanet.ColClans
        CurPlanet.ColClans = 0&
        SavePlanetRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our colonists  have" + SharedVar2
        TmpStr$ = TmpStr$ + "all died! Plague!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong15&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Colonists > 0 THEN
        SharedLong15&(Idx2&) = SharedLong15&(Idx2&) + CurShip.Colonists
        CurShip.Colonists = 0
        SaveShipRec
        TmpStr$ = "<< Distress Call! >>" + SharedVar2 + SharedVar2
        TmpStr$ = TmpStr$ + "From:" + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + "Our colonists have " + SharedVar2
        TmpStr$ = TmpStr$ + "VANISHED!" + SharedVar2
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc9:
  IF ArrA%(Idx2&) = 1 THEN
    RETURN
  END IF
  ArrA%(Idx2&) = 1
  COLOR 12
  PrintHostLog "Tim Continuum is destroying all player #" + STR$(Idx2&) + "'s"
  PrintHostLog "starbases for trying to cheat!"
  COLOR 7
  TmpStr$ = "<<< Subspace Message >>>" + SharedVar2
  TmpStr$ = TmpStr$ + " This is the Tim Continuum" + SharedVar2
  TmpStr$ = TmpStr$ + " We are attacking the: " + SharedVar2
  Idx% = Idx2&
  TmpStr$ = TmpStr$ + GetRaceName$(Idx%, 1) + SharedVar2
  TmpStr$ = TmpStr$ + " They are cheating!" + SharedVar2
  TmpStr$ = TmpStr$ + " All their starbases" + SharedVar2
  TmpStr$ = TmpStr$ + " have been blasted!" + SharedVar2
  FOR Idx% = 1 TO 11
    IF SharedInt16%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "c0", 0, TmpStr$
    END IF
  NEXT Idx%
  FOR Idx3& = 1 TO 500&
    IF BaseOwn%(Idx3&) = Idx2& THEN
      TurnNum% = Idx3&
      LoadBaseRec
      CurBase.HullTech = 1
      CurBase.EngineTech = 1
      CurBase.BeamTech = 1
      CurBase.TorpTech = 1
      FOR Idx4& = 1 TO 10&
        CurBase.TubeStock(Idx4&) = 0
        CurBase.BeamStock(Idx4&) = 0
        CurBase.TorpStock(Idx4&) = 0
      NEXT Idx4&
      FOR Idx4& = 1 TO 9&
        CurBase.EngineStock(Idx4&) = 0
      NEXT Idx4&
      FOR Idx4& = 1 TO 20&
        CurBase.HullStock(Idx4&) = 0
      NEXT Idx4&
      CurBase.Fighters = 0
      CurBase.BuildHull = 0
      CurBase.BuildEngine = 0
      CurBase.BuildBeamType = 0
      CurBase.BuildBeamCount = 0
      CurBase.BuildTorpType = 0
      CurBase.BuildTorpCount = 0
      CurBase.BuildUnused = 0
      CurBase.Defense = 0
      CurBase.Damage = 90
    END IF
  NEXT Idx3&
END SUB

' -----------------------------------------------------------------------------
' RunIonStorms - Move, grow, weaken, and spawn ion storms and drag ships
' -----------------------------------------------------------------------------
SUB RunIonStorms
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&
  PrintHostLog "Ion storms"
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 50
    IF SharedInt34%(Idx%) > 0 THEN
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  TmpVal3% = HostCfg.IonStormActivity
  PrintHostLog "HConfig Set to " + STR$(TmpVal3%) + " storms"
  IF TmpVal3% > 50 THEN
    TmpVal3% = 50
  END IF
  IF HostCfg.IonStormActivity = 0 THEN
    TmpVal3% = 0
  END IF
  DO WHILE TmpVal2% > TmpVal3%
    TmpVal4% = 30000
    FOR Idx% = 1 TO 50
      IF SharedInt34%(Idx%) > 0 AND SharedInt34%(Idx%) < TmpVal4% THEN
        TmpVal5% = Idx%
        TmpVal4% = SharedInt34%(Idx%)
      END IF
    NEXT Idx%
    PrintHostLog "Storm ID#" + STR$(TmpVal5%) + " has broken up"
    SharedInt34%(TmpVal5%) = 0
    TmpVal2% = TmpVal2% - 1
  LOOP
  PrintHostLog "There are " + STR$(TmpVal2%) + " active storms"
  FOR Idx% = 1 TO 50
    IF SharedInt34%(Idx%) > 0 AND (SharedInt31%(Idx%) > 4000 OR SharedInt31%(Idx%) < 0 OR SharedInt32%(Idx%) > 4000 OR SharedInt32%(Idx%) < 0) THEN
      SharedInt34%(Idx%) = 0
      PrintHostLog "Storm ID#" + STR$(Idx%) + " has moved into deep space"
      TmpVal2% = TmpVal2% - 1
    END IF
  NEXT Idx%
  PrintHostLog "Moving ion storms"
  FOR Idx2% = 1 TO 50
    IF SharedInt34%(Idx2%) > 0 THEN
      TmpSng! = SharedInt36%(Idx2%)
      TmpSng! = TmpSng! / 57.3
      SharedInt35%(Idx2%) = 3
      IF RND < .4 THEN
        SharedInt35%(Idx2%) = 4
      END IF
      IF RND < .2 THEN
        SharedInt35%(Idx2%) = 2
      END IF
      IF SharedInt33%(Idx2%) < 200 THEN
        SharedInt35%(Idx2%) = 6
      END IF
      TmpVal6% = SharedInt35%(Idx2%) * SharedInt35%(Idx2%)
      RecPos2& = SIN(TmpSng!) * TmpVal6%
      RecPos3& = COS(TmpSng!) * TmpVal6%
      SharedInt31%(Idx2%) = SharedInt31%(Idx2%) + RecPos2&
      SharedInt32%(Idx2%) = SharedInt32%(Idx2%) + RecPos3&
      SharedInt36%(Idx2%) = SharedInt36%(Idx2%) + (RND * 20 - 10)
      IF SharedInt36%(Idx2%) > 359 THEN
        SharedInt36%(Idx2%) = SharedInt36%(Idx2%) - 360
      END IF
      IF SharedInt36%(Idx2%) < 0 THEN
        SharedInt36%(Idx2%) = SharedInt36%(Idx2%) + 360
      END IF
      IF SharedInt34%(Idx2%) MOD 2 = 1 THEN
        SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + INT(RND * 5) * 2
        SharedInt33%(Idx2%) = SharedInt33%(Idx2%) - RND * 3
        IF SharedInt33%(Idx2%) <= 0 THEN
          SharedInt33%(Idx2%) = ABS(SharedInt33%(Idx2%)) + 1
          SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + 1
        END IF
        IF INT(RND * 100) = 13! THEN
          SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + 1
        END IF
        IF SharedInt34%(Idx2%) > 320 AND INT(RND * 40) = 13! THEN
          SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + 1
        END IF
        IF SharedInt34%(Idx2%) > 500 AND INT(RND * 10) = 5! THEN
          SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + 1
        END IF
      ELSE
        SharedInt34%(Idx2%) = SharedInt34%(Idx2%) - INT(RND * 5) * 2 - 4
        IF SharedInt34%(Idx2%) < 0 THEN
          SharedInt34%(Idx2%) = 0
        END IF
        IF INT(RND * 30) = 13! THEN
          SharedInt34%(Idx2%) = SQR(SharedInt34%(Idx2%))
          SharedInt33%(Idx2%) = SharedInt33%(Idx2%) * 2
        END IF
        IF SharedInt34%(Idx2%) < 0 THEN
          SharedInt34%(Idx2%) = 0
        END IF
        SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + RND * 10
      END IF
    END IF
  NEXT Idx2%
  PrintHostLog "Ion storms joining"
  FOR Idx2% = 1 TO 50
    IF SharedInt34%(Idx2%) > 0 THEN
      FOR Idx3% = 1 TO 50
        IF SharedInt34%(Idx3%) > 0 AND Idx2% <> Idx3% THEN
          RecPos2& = SharedInt31%(Idx2%) - SharedInt31%(Idx3%)
          RecPos3& = SharedInt32%(Idx2%) - SharedInt32%(Idx3%)
          RecPos2& = RecPos2& * RecPos2&
          RecPos3& = RecPos3& * RecPos3&
          RecPos4& = SharedInt33%(Idx2%)
          RecPos4& = RecPos4& * RecPos4&
          RecPos5& = SharedInt33%(Idx3%)
          RecPos5& = RecPos5& * RecPos5&
          RecPos& = RecPos2& - RecPos5& - RecPos4& + RecPos3&
          IF RecPos& < 0& THEN
            TmpSng! = SharedInt34%(Idx2%) / (SharedInt34%(Idx2%) + SharedInt34%(Idx3%))
            RecPos2& = SharedInt31%(Idx3%) - SharedInt31%(Idx2%)
            RecPos3& = SharedInt32%(Idx3%) - SharedInt32%(Idx2%)
            TmpVal7% = RecPos2& * TmpSng! + SharedInt31%(Idx2%)
            TmpVal8% = RecPos3& * TmpSng! + SharedInt32%(Idx2%)
            IF SharedInt34%(Idx2%) > SharedInt34%(Idx3%) THEN
              SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + SQR(SharedInt33%(Idx3%))
              SharedInt34%(Idx2%) = SharedInt34%(Idx2%) + SQR(SharedInt34%(Idx3%))
              SharedInt34%(Idx3%) = 0
              SharedInt31%(Idx2%) = TmpVal7%
              SharedInt32%(Idx2%) = TmpVal8%
            END IF
            IF SharedInt34%(Idx3%) > SharedInt34%(Idx2%) THEN
              SharedInt33%(Idx3%) = SharedInt33%(Idx3%) + SQR(SharedInt33%(Idx2%))
              SharedInt34%(Idx3%) = SharedInt34%(Idx3%) + SQR(SharedInt34%(Idx2%))
              SharedInt34%(Idx2%) = 0
              SharedInt31%(Idx3%) = TmpVal7%
              SharedInt32%(Idx3%) = TmpVal8%
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  PrintHostLog "Ion storms affecting ships"
  FOR Idx2% = 1 TO 50
    IF SharedInt34%(Idx2%) > 0 THEN
      FOR Idx3% = 1 TO 500
        IF ShipOwn%(Idx3%) > 0 THEN
          RecPos2& = SharedInt31%(Idx2%) - ShipX%(Idx3%)
          RecPos3& = SharedInt32%(Idx2%) - ShipY%(Idx3%)
          RecPos2& = RecPos2& * RecPos2&
          RecPos3& = RecPos3& * RecPos3&
          RecPos4& = SharedInt33%(Idx2%)
          RecPos4& = RecPos4& * RecPos4&
          RecPos& = RecPos2& - RecPos4& + RecPos3&
          IF RecPos& < 0& THEN
            ShipClk%(Idx3%) = 0
            IF SharedInt34%(Idx2%) > 150 THEN
              GOSUB SubLoc10
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  PrintHostLog "Ion storm forecasts"
  FOR Idx2% = 1 TO 50
    IF SharedInt34%(Idx2%) > 0 THEN
      IF SharedInt34%(Idx2%) < 150 THEN
        TmpStr$ = "<<< ION Advisory >>>" + SharedVar2
      ELSE
        TmpStr$ = "<<< ION Storm Warning >>>" + SharedVar2
      END IF
      FormatIonStormMsg TmpStr2$, Idx2%
      TmpStr$ = TmpStr$ + TmpStr2$
      FOR Idx4% = 1 TO 11
        IF SharedInt16%(Idx4%) = 1 THEN
          TmpVal5% = 0
          FOR Idx% = 1 TO 500
            IF ShipOwn%(Idx%) = Idx4% THEN
              RecPos2& = ShipX%(Idx%) - SharedInt31%(Idx2%)
              RecPos2& = RecPos2& ^ 2#
              RecPos3& = ShipY%(Idx%) - SharedInt32%(Idx2%)
              RecPos3& = RecPos3& ^ 2#
              RecPos4& = SharedInt33%(Idx2%)
              RecPos4& = RecPos4& * RecPos4&
              IF RecPos2& - RecPos4& + RecPos3& < 250000 THEN
                TmpVal5% = 1
                EXIT FOR
              END IF
            END IF
          NEXT Idx%
          IF TmpVal5% = 0 THEN
            FOR Idx% = 1 TO 500
              IF PlanOwn%(Idx%) = Idx4% THEN
                RecPos2& = PlanX%(Idx%) - SharedInt31%(Idx2%)
                RecPos2& = RecPos2& ^ 2#
                RecPos3& = PlanY%(Idx%) - SharedInt32%(Idx2%)
                RecPos3& = RecPos3& ^ 2#
                RecPos4& = SharedInt33%(Idx2%)
                RecPos4& = RecPos4& * RecPos4&
                IF RecPos2& - RecPos4& + RecPos3& < 250000 THEN
                  TmpVal5% = 1
                  EXIT FOR
                END IF
              END IF
            NEXT Idx%
          END IF
          IF TmpVal5% = 1 THEN
            SendPlayerMsg Idx4%, "i0", Idx2%, TmpStr$
          END IF
        END IF
      NEXT Idx4%
    END IF
  NEXT Idx2%
  PrintHostLog "Checking for new ion storms forming"
  FOR Idx5% = 1 TO 3
    IF TmpVal3% > TmpVal2% AND RND * 4 < Idx5% THEN
      TmpVal9% = 0
      TmpVal10% = 0
      TmpVal11% = RND * 49 + 1
      DO WHILE TmpVal10% < 50 AND TmpVal9% = 0
        TmpVal10% = TmpVal10% + 1
        IF SharedInt34%(TmpVal11%) = 0 THEN
          TmpVal9% = TmpVal11%
        END IF
        TmpVal11% = TmpVal11% + 1
        IF TmpVal11% > 50 THEN
          TmpVal11% = 1
        END IF
      LOOP
      IF TmpVal9% > 0 THEN
        PrintHostLog "New ion storm formed"
        TmpVal12% = RND * 359
        RecPos& = RND * 500 + 700
        SharedInt31%(TmpVal9%) = SIN(TmpVal12% / 57.3) * RecPos& + 2000#
        SharedInt32%(TmpVal9%) = COS(TmpVal12% / 57.3) * RecPos& + 2000#
        TmpVal12% = TmpVal12% + 140 + RND * 80
        IF TmpVal12% > 359 THEN
          TmpVal12% = TmpVal12% - 360
        END IF
        IF TmpVal12% < 0 THEN
          TmpVal12% = TmpVal12% + 360
        END IF
        SharedInt36%(TmpVal9%) = TmpVal12%
        SharedInt33%(TmpVal9%) = RND * 200
        SharedInt34%(TmpVal9%) = TmpVal% / 2!
        SharedInt35%(TmpVal9%) = RND * 3 + 5
        IF SharedInt34%(TmpVal9%) < 150 THEN
          TmpStr$ = "<<< ION Advisory >>>" + SharedVar2
        ELSE
          TmpStr$ = "<<< ION Storm Warning >>>" + SharedVar2
        END IF
        TmpStr$ = TmpStr$ + "For the echo cluster" + SharedVar2
        TmpStr$ = TmpStr$ + "New Ion activity detected" + SharedVar2
        FormatIonStormMsg TmpStr2$, TmpVal9%
        TmpStr$ = TmpStr$ + TmpStr2$
        FOR Idx% = 1 TO 11
          IF SharedInt16%(Idx%) = 1 THEN
            SendPlayerMsg Idx%, "i0", TmpVal9%, TmpStr$
          END IF
        NEXT Idx%
      END IF
    END IF
  NEXT Idx5%
  PrintHostLog "Ion storms affecting mine fields"
  TmpVal13% = 8183
  FOR Idx6% = 1 TO 500
    IF MineOwn%(Idx6%) > 0 THEN
      TmpVal5% = 0
      FOR Idx4% = 1 TO 50
        IF SharedInt34%(Idx4%) > 0 THEN
          RecPos4& = SharedInt33%(Idx4%)
          RecPos4& = RecPos4& * RecPos4&
          RecPos2& = SharedInt22%(Idx6%) - SharedInt31%(Idx4%)
          RecPos3& = SharedInt23%(Idx6%) - SharedInt32%(Idx4%)
          RecPos& = RecPos2& ^ 2# + (RecPos3& ^ 2# - RecPos4&)
          IF RecPos& < 0& THEN
            TmpVal5% = 1
          END IF
        END IF
      NEXT Idx4%
      IF TmpVal5% = 1 AND HostCfg.IonStormsHideMines = 1 THEN
        MineFlg%(Idx6%) = MineFlg%(Idx6%) OR CLNG(2! ^ 12!)
      ELSE
        MineFlg%(Idx6%) = MineFlg%(Idx6%) AND TmpVal13%
      END IF
    END IF
  NEXT Idx6%
  EXIT SUB
SubLoc10:
  TmpVal14% = CSNG(SharedInt35%(Idx2%)) * SharedInt35%(Idx2%) * .75
  TmpSng! = SharedInt36%(Idx2%)
  TmpSng! = TmpSng! / 57.3
  RecPos2& = SIN(TmpSng!) * TmpVal14%
  RecPos3& = COS(TmpSng!) * TmpVal14%
  CurBaseId% = Idx3%
  LoadShipRec
  ShipX%(Idx3%) = ShipX%(Idx3%) + RecPos2&
  ShipY%(Idx3%) = ShipY%(Idx3%) + RecPos3&
  CurShip.PosX = ShipX%(Idx3%)
  CurShip.PosY = ShipY%(Idx3%)
  TmpVal15% = SharedInt34%(Idx2%) - SharedInt7%(Idx3%) - SharedInt9%(Idx3%)
  TmpVal16% = CurShip.Crew * .3 + (TmpVal15% - SharedInt9%(Idx3%))
  IF TmpVal16% < 0 THEN
    TmpVal16% = 0
  END IF
  IF CurShip.Neutronium = 0 THEN
    TmpVal15% = TmpVal15% + 50
  END IF
  TmpVal15% = TmpVal15% + (10 - CurShip.EngineId) * 20
  IF TmpVal15% > 0 THEN
    CurShip.Damage = CurShip.Damage + TmpVal15%
    CurShip.Crew = CurShip.Crew - TmpVal16%
    IF CurShip.Crew < 0 THEN
      CurShip.Crew = 0
      CurShip.Damage = CurShip.Damage + 150
    END IF
  END IF
  TmpVal17% = (SharedInt34%(Idx2%) - 150) / 20!
  IF TmpVal17% < 0 THEN
    TmpVal17% = 0
  END IF
  SharedInt9%(Idx3%) = SharedInt9%(Idx3%) + TmpVal17%
  SharedInt10%(Idx3%) = 0
  IF TmpVal15% < 0 THEN
    TmpVal15% = 0
  END IF
  IF SharedInt34%(Idx2%) > 410 THEN
    GOSUB SubLoc11
    SaveShipRec
  ELSE
    SaveShipRec
    TmpStr$ = "<<< ION Storm >>>" + SharedVar2
    TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + "Ship ID Number: " + STR$(Idx3%) + SharedVar2
    TmpStr$ = TmpStr$ + "Our ship is caught in" + SharedVar2
    TmpStr$ = TmpStr$ + "Ion Storm: " + GetStormName$(Idx2%) + SharedVar2
    TmpStr$ = TmpStr$ + "Ion Storm ID #" + STR$(Idx2%) + SharedVar2
    TmpStr$ = TmpStr$ + "We have been pulled" + SharedVar2
    TmpStr$ = TmpStr$ + STR$(TmpVal14%) + " LY off course." + SharedVar2
    TmpStr$ = TmpStr$ + "Damage Taken: " + STR$(TmpVal15%) + SharedVar2
    TmpStr$ = TmpStr$ + "Crew Killed : " + STR$(TmpVal16%) + SharedVar2
    TmpStr$ = TmpStr$ + "Shields are down."
    IF ShipClk%(Idx3%) = 1 THEN
      ShipClk%(Idx3%) = 0
      TmpStr$ = TmpStr$ + "Cloak has failed."
    END IF
    SendPlayerMsg ShipOwn%(Idx3%), "e0", Idx3%, TmpStr$
  END IF
  RETURN
SubLoc11:
  TmpVal18% = ShipX%(Idx3%)
  TmpVal19% = ShipY%(Idx3%)
  ShipX%(Idx3%) = RND * 2000 + 1000
  ShipY%(Idx3%) = RND * 2000 + 1000
  CurShip.PosX = ShipX%(Idx3%)
  CurShip.PosY = ShipY%(Idx3%)
  LoadHullSpec CurShip.HullId
  CurShip.Neutronium = CurHull.MaxFuel
  RecPos2& = ShipX%(Idx3%) - TmpVal18%
  RecPos3& = ShipY%(Idx3%) - TmpVal19%
  RecPos& = SQR(RecPos2& ^ 2# + RecPos3& ^ 2#)
  TmpStr$ = "<<< Energy Vortex! >>>" + SharedVar2
  TmpStr$ = TmpStr$ + "From: " + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + "Ship ID Number:" + STR$(Idx3%) + SharedVar2
  TmpStr$ = TmpStr$ + "Inside Ion storm" + SharedVar2
  TmpStr$ = TmpStr$ + GetStormName$(Idx2%) + " ID #" + STR$(Idx2%) + SharedVar2
  TmpStr$ = TmpStr$ + "our ship has hit an" + SharedVar2
  TmpStr$ = TmpStr$ + "energy vortex and was" + SharedVar2
  TmpStr$ = TmpStr$ + "thrown" + STR$(RecPos&) + " LY" + SharedVar2
  TmpStr$ = TmpStr$ + "The massive energy" + SharedVar2
  TmpStr$ = TmpStr$ + "flux was converted" + SharedVar2
  TmpStr$ = TmpStr$ + "to neutronic fuel in" + SharedVar2
  TmpStr$ = TmpStr$ + "engine warp core." + SharedVar2
  TmpStr$ = TmpStr$ + "Hull damage: " + STR$(CurShip.Damage) + " %" + SharedVar2
  SendPlayerMsg ShipOwn%(Idx3%), "e0", Idx3%, TmpStr$
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunLokiAntiCloak - Process Loki class tachyon field decloaking of nearby ships
' -----------------------------------------------------------------------------
SUB RunLokiAntiCloak
  DIM RecPos&, RecPos2&, RecPos3&
  PrintHostLog "Loki Class Starships Using Tachyon Field"
  FOR Idx% = 1 TO 500
    IF ShipClk%(Idx%) = 1 AND ShipOwn%(Idx%) > 2 THEN
      FOR Idx2% = 1 TO 500
        IF Idx% <> Idx2% AND ShipOwn%(Idx2%) > 0 THEN
          RecPos& = ShipX%(Idx2%) - ShipX%(Idx%)
          RecPos2& = ShipY%(Idx2%) - ShipY%(Idx%)
          RecPos3& = RecPos& * RecPos& + RecPos2& * RecPos2&
          IF RecPos3& <= 100& THEN
            CurBaseId% = Idx2%
            LoadShipRec
            CurShipId% = ShipOwn%(Idx2%)
            IF CurShip.Damage < 20 AND CurShip.Neutronium > 0 AND CurShip.HullId = 7 AND IsRegisteredHost% = 0 THEN
              TmpStr$ = CurShip.ShipName
              CurBaseId% = Idx%
              LoadShipRec
              ShipClk%(Idx%) = 0
              TmpStr2$ = "<<< Tachyon Report >>>" + SharedVar2 + SharedVar2
              TmpStr2$ = TmpStr2$ + "From: " + TmpStr$ + SharedVar2
              TmpStr2$ = TmpStr2$ + "ID #" + STR$(Idx2%) + SharedVar2
              TmpStr2$ = TmpStr2$ + "A cloaked ship has" + SharedVar2
              TmpStr2$ = TmpStr2$ + "been detected at" + SharedVar2
              TmpStr2$ = TmpStr2$ + "(" + STR$(ShipX%(Idx%)) + "," + STR$(ShipY%(Idx%)) + " )" + SharedVar2
              TmpStr2$ = TmpStr2$ + "Ship ID#" + STR$(Idx%) + SharedVar2
              TmpStr2$ = TmpStr2$ + "Name: " + CurShip.ShipName + SharedVar2
              TmpStr2$ = TmpStr2$ + "Race: " + GetRaceName$(ShipOwn%(Idx%), 3) + SharedVar2
              SendPlayerMsg ShipOwn%(Idx2%), "s0", Idx2%, TmpStr2$
              TmpStr2$ = "<<< Cloak Failure Report >>>" + SharedVar2 + SharedVar2
              TmpStr2$ = TmpStr2$ + "From: " + CurShip.ShipName + SharedVar2
              TmpStr2$ = TmpStr2$ + "ID #" + STR$(Idx%) + SharedVar2
              TmpStr2$ = TmpStr2$ + "We have been detected" + SharedVar2
              TmpStr2$ = TmpStr2$ + "by a Loki class ship." + SharedVar2
              TmpStr2$ = TmpStr2$ + "They found us with a" + SharedVar2
              TmpStr2$ = TmpStr2$ + "tachyon field. Our cloaking" + SharedVar2
              TmpStr2$ = TmpStr2$ + "device has failed." + SharedVar2
              TmpStr2$ = TmpStr2$ + "Loki Ship ID#" + STR$(Idx2%) + SharedVar2
              TmpStr2$ = TmpStr2$ + "Name: " + TmpStr$ + SharedVar2
              TmpStr2$ = TmpStr2$ + "Race: " + GetRaceName$(ShipOwn%(Idx2%), 3) + SharedVar2
              SendPlayerMsg ShipOwn%(Idx%), "s0", Idx%, TmpStr2$
            END IF
          END IF
        END IF
      NEXT Idx2%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' RunMeteorImpacts - Generate small and large meteor impacts on random planets
' -----------------------------------------------------------------------------
SUB RunMeteorImpacts
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  IF HostCfg.SmallMeteorOdds > 0 THEN
    PRINT "Small Meteors  m = Miss   H = Hit Planet"
    TmpSng! = HostCfg.SmallMeteorOdds / 100!
    FOR Idx% = 1 TO 500
      IF RND < TmpSng! THEN
        CurPlanetId% = Idx%
        LoadPlanetRec
        RecPos& = 0&
        RecPos2& = 0&
        RecPos3& = 0&
        RecPos4& = 0&
        IF CurPlanet.CoreNeut < 257600 THEN
          RecPos& = VcrRandLookup%(INT(HostCfg.SmallMinNeut), INT(HostCfg.SmallMaxMoly))
        END IF
        IF CurPlanet.CoreDur < 349990 THEN
          RecPos2& = VcrRandLookup%(INT(HostCfg.SmallMinDur), INT(HostCfg.SmallMaxDur))
        END IF
        IF CurPlanet.CoreTrit < 320001 THEN
          RecPos3& = VcrRandLookup%(INT(HostCfg.SmallMinTrit), INT(HostCfg.SmallMaxTrit))
        END IF
        IF CurPlanet.CoreMoly < 120032 THEN
          RecPos4& = VcrRandLookup%(INT(HostCfg.SmallMinMoly), INT(HostCfg.SmallMaxMoly))
        END IF
        CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos&
        CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos2&
        CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos3&
        CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos4&
        TmpStr$ = "<< Planetary Subspace Message >>" + CHR$(13)
        TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(Idx%) + CHR$(13)
        TmpStr$ = TmpStr$ + "Meteor shower!" + CHR$(13)
        TmpStr$ = TmpStr$ + "Small meteors have impacted" + CHR$(13)
        TmpStr$ = TmpStr$ + "on the planets surface," + CHR$(13)
        TmpStr$ = TmpStr$ + "no major damage to report" + CHR$(13)
        TmpStr$ = TmpStr$ + " Meteor ore content:" + CHR$(13)
        TmpStr$ = TmpStr$ + STR$(RecPos&) + " kt Neutronium" + CHR$(13)
        TmpStr$ = TmpStr$ + STR$(RecPos2&) + " kt Duranium" + CHR$(13)
        TmpStr$ = TmpStr$ + STR$(RecPos3&) + " kt Tritanium" + CHR$(13)
        TmpStr$ = TmpStr$ + STR$(RecPos4&) + " kt Molybdenum" + CHR$(13)
        SavePlanetRec
        IF PlanOwn%(Idx%) > 0 AND PlanOwn%(Idx%) < 12 AND HostCfg.SendMeteorMsgs = 1 THEN
          SendPlayerMsg PlanOwn%(Idx%), "y0", Idx%, TmpStr$
        END IF
        PRINT "H";
      ELSE
        PRINT "m";
      END IF
    NEXT Idx%
    PRINT
  END IF
  IF HostCfg.LargeMeteorCount > 0 THEN
    PRINT "Large Meteors"
    FOR Idx2% = 1 TO HostCfg.LargeMeteorCount
      Idx% = RND * 499 + 1
      PRINT "Planet :"; Idx%; " GIANT METEOR!!!!"
      CurPlanetId% = Idx%
      LoadPlanetRec
      RecPos& = 0&
      RecPos2& = 0&
      RecPos3& = 0&
      RecPos4& = 0&
      IF CurPlanet.CoreNeut < 257600 THEN
        RecPos& = VcrRandLookup%(INT(HostCfg.LargeMinNeut), INT(HostCfg.LargeMaxNeut))
      END IF
      IF CurPlanet.CoreDur < 349990 THEN
        RecPos2& = VcrRandLookup%(INT(HostCfg.LargeMinDur), INT(HostCfg.LargeMaxDur))
      END IF
      IF CurPlanet.CoreTrit < 320001 THEN
        RecPos3& = VcrRandLookup%(INT(HostCfg.LargeMinTrit), INT(HostCfg.LargeMaxTrit))
      END IF
      IF CurPlanet.CoreMoly < 120032 THEN
        RecPos4& = VcrRandLookup%(INT(HostCfg.LargeMinMoly), INT(HostCfg.LargeMaxMoly))
      END IF
      CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos&
      CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos2&
      CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos3&
      CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos4&
      TmpStr$ = "<< Planetary Subspace Message >>" + CHR$(13)
      TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(Idx%) + CHR$(13)
      TmpStr$ = TmpStr$ + "DISTRESS CALL" + CHR$(13)
      TmpStr$ = TmpStr$ + "MASSIVE METEOR IMPACT!!!" + CHR$(13)
      TmpStr$ = TmpStr$ + "MASSIVE DAMAGE" + CHR$(13)
      TmpStr$ = TmpStr$ + CHR$(13)
      TmpStr$ = TmpStr$ + " Meteor ore content:" + CHR$(13)
      TmpStr$ = TmpStr$ + STR$(RecPos&) + " kt Neutronium" + CHR$(13)
      TmpStr$ = TmpStr$ + STR$(RecPos2&) + " kt Duranium" + CHR$(13)
      TmpStr$ = TmpStr$ + STR$(RecPos3&) + " kt Tritanium" + CHR$(13)
      TmpStr$ = TmpStr$ + STR$(RecPos4&) + " kt Molybdenum" + CHR$(13)
      TmpStr2$ = "<< Deep Space Scanner Report >>" + CHR$(13)
      TmpStr2$ = TmpStr2$ + "We have detected a massive" + CHR$(13)
      TmpStr2$ = TmpStr2$ + "meteor impact on " + CHR$(13)
      TmpStr2$ = TmpStr2$ + "The planet: " + GetPlanetName$(Idx%) + CHR$(13)
      TmpStr2$ = TmpStr2$ + " ( planet ID number " + STR$(Idx%) + " )" + CHR$(13)
      TmpStr2$ = TmpStr2$ + CHR$(13)
      TmpStr2$ = TmpStr2$ + "Based on the resulting explosion" + CHR$(13)
      TmpStr2$ = TmpStr2$ + "the virtual neutrino spectrometers" + CHR$(13)
      TmpStr2$ = TmpStr2$ + "show meteor ore content to be:" + CHR$(13)
      TmpStr2$ = TmpStr2$ + STR$(RecPos&) + " kt Neutronium" + CHR$(13)
      TmpStr2$ = TmpStr2$ + STR$(RecPos2&) + " kt Duranium" + CHR$(13)
      TmpStr2$ = TmpStr2$ + STR$(RecPos3&) + " kt Tritanium" + CHR$(13)
      TmpStr2$ = TmpStr2$ + STR$(RecPos4&) + " kt Molybdenum" + CHR$(13)
      CurPlanet.Mines = CurPlanet.Mines * RND
      CurPlanet.Factories = CurPlanet.Factories * RND
      CurPlanet.Defense = CurPlanet.Defense * RND
      CurPlanet.ColClans = CurPlanet.ColClans * RND
      CurPlanet.Supplies = CurPlanet.Supplies * RND
      CurPlanet.NativeClans = CurPlanet.NativeClans * RND
      IF CurPlanet.NativeClans > 0& THEN
        CurPlanet.NativeHappy = CurPlanet.NativeHappy * RND
      END IF
      IF CurPlanet.ColClans > 0& THEN
        CurPlanet.ColHappy = CurPlanet.ColHappy * RND
      END IF
      FOR Idx3% = 1 TO 11
        IF Idx3% = PlanOwn%(Idx%) THEN
          IF HostCfg.SendMeteorMsgs = 1 AND SharedInt16%(Idx3%) > 0 THEN
            SendPlayerMsg Idx3%, "y0", Idx%, TmpStr$
          END IF
        ELSEIF HostCfg.SendMeteorMsgs = 1 AND SharedInt16%(Idx3%) > 0 THEN
          SendPlayerMsg Idx3%, "y0", Idx%, TmpStr2$
        END IF
      NEXT Idx3%
      SavePlanetRec
    NEXT Idx2%
  END IF
  PrintHostLog "Checking for meteor impacts..."
  TmpVal% = RND * 100
  IF TmpVal% < HostCfg.LargeMeteorOdds THEN
    Idx% = RND * 499 + 1
    PrintHostLog STR$(Idx%) + " GIANT METEOR!!!!"
    CurPlanetId% = Idx%
    LoadPlanetRec
    RecPos& = 0&
    RecPos2& = 0&
    RecPos3& = 0&
    RecPos4& = 0&
    IF CurPlanet.CoreNeut < 257600 THEN
      RecPos& = RND * 4570
    END IF
    IF CurPlanet.CoreDur < 349990 THEN
      RecPos2& = RND * 3500
    END IF
    IF CurPlanet.CoreTrit < 320001 THEN
      RecPos3& = RND * 3000
    END IF
    IF CurPlanet.CoreMoly < 120032 THEN
      RecPos4& = RND * 2200
    END IF
    CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos&
    CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos2&
    CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos3&
    CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos4&
    TmpStr$ = "<< Planetary Subspace Message >>" + SharedVar2
    TmpStr$ = TmpStr$ + "From: " + GetPlanetName$(Idx%) + SharedVar2
    TmpStr$ = TmpStr$ + "DISTRESS CALL" + SharedVar2
    TmpStr$ = TmpStr$ + "MASSIVE METEOR IMPACT!!!" + SharedVar2
    TmpStr$ = TmpStr$ + "MASSIVE DAMAGE" + SharedVar2
    TmpStr$ = TmpStr$ + SharedVar2
    TmpStr$ = TmpStr$ + " Meteor ore content:" + SharedVar2
    TmpStr$ = TmpStr$ + STR$(RecPos&) + " kt Neutronium" + SharedVar2
    TmpStr$ = TmpStr$ + STR$(RecPos3&) + " kt Tritanium" + SharedVar2
    TmpStr$ = TmpStr$ + STR$(RecPos2&) + " kt Duranium" + SharedVar2
    TmpStr$ = TmpStr$ + STR$(RecPos4&) + " kt Molybdenum" + SharedVar2
    TmpStr2$ = "<< Deep Space Scanner Report >>" + SharedVar2
    TmpStr2$ = TmpStr2$ + "We have detected a massive" + SharedVar2
    TmpStr2$ = TmpStr2$ + "meteor impact on " + SharedVar2
    TmpStr2$ = TmpStr2$ + "The planet: " + GetPlanetName$(Idx%) + SharedVar2
    TmpStr2$ = TmpStr2$ + " ( planet ID number " + STR$(Idx%) + " )" + SharedVar2
    TmpStr2$ = TmpStr2$ + SharedVar2
    TmpStr2$ = TmpStr2$ + "Based on the resulting explosion" + SharedVar2
    TmpStr2$ = TmpStr2$ + "the virtual neutrino spectrometers" + SharedVar2
    TmpStr2$ = TmpStr2$ + "show meteor ore content to be:" + SharedVar2
    TmpStr2$ = TmpStr2$ + STR$(RecPos&) + " kt Neutronium" + SharedVar2
    TmpStr2$ = TmpStr2$ + STR$(RecPos3&) + " kt Tritanium" + SharedVar2
    TmpStr2$ = TmpStr2$ + STR$(RecPos2&) + " kt Duranium" + SharedVar2
    TmpStr2$ = TmpStr2$ + STR$(RecPos4&) + " kt Molybdenum" + SharedVar2
    CurPlanet.Mines = CurPlanet.Mines * RND
    CurPlanet.Factories = CurPlanet.Factories * RND
    CurPlanet.Defense = CurPlanet.Defense * RND
    CurPlanet.ColClans = CurPlanet.ColClans * RND
    CurPlanet.Supplies = CurPlanet.Supplies * RND
    CurPlanet.DensityNeut = 90
    CurPlanet.DensityTrit = 85
    CurPlanet.DensityDur = RND * 60 + 30
    CurPlanet.DensityMoly = RND * 50 + 40
    CurPlanet.NativeClans = CurPlanet.NativeClans * RND
    IF CurPlanet.NativeClans > 0& THEN
      CurPlanet.NativeHappy = CurPlanet.NativeHappy * RND
    END IF
    IF CurPlanet.ColClans > 0& THEN
      CurPlanet.ColHappy = CurPlanet.ColHappy * RND
    END IF
    FOR Idx3% = 1 TO 11
      IF Idx3% = PlanOwn%(Idx%) THEN
        IF SharedInt16%(Idx3%) > 0 THEN
          SendPlayerMsg Idx3%, "y0", Idx%, TmpStr$
        END IF
      ELSEIF SharedInt16%(Idx3%) > 0 THEN
        SendPlayerMsg Idx3%, "y0", Idx%, TmpStr2$
      END IF
    NEXT Idx3%
    SavePlanetRec
  END IF
END SUB
