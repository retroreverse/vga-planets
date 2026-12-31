' =============================================================================
' HOSTIV.BAS - VGA Planets Host 3.22.047 Hazards & Extended Events Module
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
DECLARE FUNCTION GetStormName$ (Arg%)
DECLARE SUB SimCombatBattle (Param AS VcrRec)
DECLARE FUNCTION VcrRandLookup% (Arg%, Arg2%)
DECLARE SUB PrintHostLog (TextArg$)
DECLARE SUB FormatIonStormMsg (TextArg$, Arg%)
DECLARE FUNCTION GetLangStr$ (Arg%)
DECLARE FUNCTION IsRegisteredHost% ()
DECLARE SUB AppendNewMsg (Arg%, TextArg$)
DECLARE SUB RunAlchemyShips ()
DECLARE SUB RunRandomNewsEvents ()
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
DECLARE FUNCTION YesNoStr$ (Arg%)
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
COMMON SHARED SharedLong19&(), SharedLong20&(), SharedVar5() AS STRING * 25, SharedVar6() AS STRING * 25, UnusedSlot12%, SharedVar7() AS STRING * 3, SharedVar8() AS STRING * 3, SharedInt40%()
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
' RunAlchemyShips - Convert supplies and fuel on refinery and alchemy ships
' -----------------------------------------------------------------------------
SUB RunAlchemyShips
  DIM RecPos&, RecPos2&, Spare%, Spare2%, Idx&
  PrintHostLog GetLangStr$(14)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos2& = 107&
      RecPos& = (Idx& - 1&) * RecPos2& + 3&
      GET #TmpVal%, RecPos&, CurShip
      IF CurShip.HullId = 97 AND Cfg.AllowBuildFighters = 1 THEN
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
        SharedInt8%(Idx&) = SharedInt8%(Idx&) + TmpVal2% \ 100
        IF SharedInt8%(Idx&) > 25000 THEN
          SharedInt8%(Idx&) = 25000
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
        SharedInt8%(Idx&) = SharedInt8%(Idx&) + TmpVal2% / 100!
        IF SharedInt8%(Idx&) > 25000 THEN
          SharedInt8%(Idx&) = 25000
        END IF
      END IF
      PUT #TmpVal%, RecPos&, CurShip
    END IF
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' RunRandomNewsEvents - Process gambling ships, native events, and news flashes
' -----------------------------------------------------------------------------
SUB RunRandomNewsEvents
  DIM ArrA%(11)
  DIM Idx%
  RecPos& = 1000000000
  FOR Idx2& = 1 TO 11&
    IF SharedInt15%(Idx2&) = 1 THEN
      RecPos2& = 0&
      RecPos3& = 0&
      DO WHILE RecPos3& = 0& AND RecPos2& < 30&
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
      IF SharedLong&(Idx2&) < 0& OR SharedLong3&(Idx2&) < 0& OR SharedLong5&(Idx2&) < 0& OR SharedLong11&(Idx2&) < 0& OR SharedLong15&(Idx2&) < 0& OR SharedLong9&(Idx2&) < 0& OR SharedLong13&(Idx2&) < 0& OR SharedLong7&(Idx2&) < 0& THEN
        GOSUB SubLoc9
      END IF
    END IF
  NEXT Idx2&
  EXIT SUB
SubLoc:
  TmpStr$ = GetLangStr$(779) + STR$(ABS(SharedLong&(Idx2&))) + GetLangStr$(780)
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
    IF SharedLong&(Idx2&) < 0& AND SharedInt13%(Idx3&) = Idx2& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      SharedLong&(Idx2&) = SharedLong&(Idx2&) + CurPlanet.Credits * .800000011920929#
      CurPlanet.Credits = 0&
      CurPlanet.ColHappy = CurPlanet.ColHappy - 40
      SavePlanetRec
    END IF
  NEXT Idx3&
  RETURN
SubLoc2:
  FOR Idx3& = 1 TO 500&
    IF ShipOwn%(Idx3&) = Idx2& AND SharedLong3&(Idx2&) < 0& THEN
      CurBaseId% = Idx3&
      LoadShipRec
      IF CurShip.Bays > 0 AND CurShip.Ammo > 0 THEN
        TmpStr$ = GetLangStr$(781)
        TmpStr$ = TmpStr$ + CurShip.ShipName + "   ID:" + STR$(CurShip.ShipId) + SharedVar2
        TmpStr$ = TmpStr$ + STR$(ABS(SharedLong3&(Idx2&))) + GetLangStr$(782)
        TmpStr$ = TmpStr$ + GetLangStr$(783)
        SendPlayerMsg INT(Idx2&), "e0", 0, TmpStr$
        SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + CurShip.Ammo
        CurShip.Damage = CurShip.Damage + CurShip.Ammo * .5 + 10
        CurShip.Ammo = 0
        SaveShipRec
      END IF
    END IF
  NEXT Idx3&
  FOR Idx3& = 1 TO 500&
    IF SharedInt14%(Idx3&) = Idx2& AND SharedLong3&(Idx2&) < 0& THEN
      TmpStr$ = GetLangStr$(784)
      SendPlayerMsg INT(Idx2&), "d0", 0, TmpStr$
      TurnNum% = Idx3&
      LoadBaseRec
      SharedLong3&(Idx2&) = SharedLong3&(Idx2&) + CurBase.Fighters
      CurBase.Fighters = 0
      SaveBaseRec
    END IF
  NEXT Idx3&
  RETURN
SubLoc3:
  TmpStr$ = GetLangStr$(785)
  TmpStr$ = TmpStr$ + STR$(ABS(SharedLong5&(Idx2&))) + GetLangStr$(786)
  SendPlayerMsg INT(Idx2&), "p0", 0, TmpStr$
  FOR Idx3& = 1 TO 500&
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong5&(Idx2&) < 0& THEN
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
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong11&(Idx2&) < 0& THEN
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
        TmpStr$ = GetLangStr$(787)
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + GetLangStr$(788)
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
        TmpStr$ = GetLangStr$(789) + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(790)
        SendPlayerMsg INT(Idx2&), "e0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc5:
  FOR Idx3& = 1 TO 500&
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong7&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfDur > 0& THEN
        SharedLong7&(Idx2&) = SharedLong7&(Idx2&) + CurPlanet.SurfDur
        CurPlanet.SurfDur = 0&
        SavePlanetRec
        TmpStr$ = GetLangStr$(791)
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + GetLangStr$(792)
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
        TmpStr$ = GetLangStr$(793) + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(794)
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc6:
  FOR Idx3& = 1 TO 500&
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong13&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfTrit > 0& THEN
        SharedLong13&(Idx2&) = SharedLong13&(Idx2&) + CurPlanet.SurfTrit
        CurPlanet.SurfTrit = 0&
        SavePlanetRec
        TmpStr$ = GetLangStr$(795)
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(796)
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
        TmpStr$ = GetLangStr$(797) + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(798)
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc7:
  FOR Idx3& = 1 TO 500&
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong9&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.SurfMoly > 0& THEN
        SharedLong9&(Idx2&) = SharedLong9&(Idx2&) + CurPlanet.SurfMoly
        CurPlanet.SurfMoly = 0&
        SavePlanetRec
        TmpStr$ = GetLangStr$(799)
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + GetLangStr$(800)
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
        TmpStr$ = GetLangStr$(801) + CurShip.ShipName + "  ID:" + STR$(Idx3&) + SharedVar2
        TmpStr$ = TmpStr$ + GetLangStr$(802)
        SendPlayerMsg INT(Idx2&), "p0", INT(Idx3&), TmpStr$
      END IF
    END IF
  NEXT Idx3&
  RETURN
SubLoc8:
  FOR Idx3& = 1 TO 500&
    IF SharedInt13%(Idx3&) = Idx2& AND SharedLong15&(Idx2&) < 0& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      IF CurPlanet.ColClans > 0& THEN
        SharedLong15&(Idx2&) = SharedLong15&(Idx2&) + CurPlanet.ColClans
        CurPlanet.ColClans = 0&
        SavePlanetRec
        TmpStr$ = GetLangStr$(803)
        TmpStr$ = TmpStr$ + GetPlanetName$(INT(Idx3&)) + "  ID:" + STR$(Idx3&) + GetLangStr$(804)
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
        TmpStr$ = GetLangStr$(805) + CurShip.ShipName + "  ID:" + STR$(Idx3&) + GetLangStr$(806)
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
  PrintHostLog GetLangStr$(807) + STR$(Idx2&) + GetLangStr$(808)
  COLOR 7
  TmpStr$ = GetLangStr$(809)
  Idx% = Idx2&
  TmpStr$ = TmpStr$ + GetRaceName$(Idx%, 1) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(810)
  FOR Idx% = 1 TO 11
    IF SharedInt15%(Idx%) = 1 THEN
      SendPlayerMsg Idx%, "c0", 0, TmpStr$
    END IF
  NEXT Idx%
  FOR Idx3& = 1 TO 500&
    IF SharedInt14%(Idx3&) = Idx2& THEN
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
    ELSEIF SharedInt13%(Idx3&) = Idx2& THEN
      CurPlanetId% = Idx3&
      LoadPlanetRec
      CurPlanet.ColClans = 0&
      SavePlanetRec
    END IF
  NEXT Idx3&
END SUB

' -----------------------------------------------------------------------------
' RunStarbaseOps - Process starbase defense, fighters, recycling, and refit missions
' -----------------------------------------------------------------------------
SUB RunStarbaseOps
  DIM Spare%, Spare2%
  PrintHostLog GetLangStr$(15)
  FOR Idx% = 1 TO 500
    IF SharedInt14%(Idx%) > 0 THEN
      TurnNum% = Idx%
      LoadBaseRec
      CurPlanetId% = Idx%
      LoadPlanetRec
      IF SharedInt14%(Idx%) <> CurBase.Owner THEN
        PrintHostLog GetLangStr$(16) + STR$(Idx%)
        CurBase.Owner = SharedInt14%(Idx%)
      END IF
      IF Cfg.FreeBaseFighters(CurBase.Owner) > 0 THEN
        TmpVal% = Cfg.FreeBaseFighters(CurBase.Owner)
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
      IF CurBase.Fighters > 60 THEN
        CurBase.Fighters = 60
      END IF
      SELECT CASE CurBase.BaseMission
      CASE 1
        FOR Idx2% = 1 TO 500
          IF ShipOwn%(Idx2%) > 0 AND SharedInt11%(Idx%) = ShipX%(Idx2%) AND SharedInt12%(Idx%) = ShipY%(Idx2%) AND (SharedInt13%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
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
          IF ShipOwn%(Idx2%) > 0 AND SharedInt11%(Idx%) = ShipX%(Idx2%) AND SharedInt12%(Idx%) = ShipY%(Idx2%) AND (SharedInt13%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
            CurBaseId% = Idx2%
            LoadShipRec
            LoadHullSpec CurShip.HullId
            IF CurShip.TorpCount > 0 AND CurShip.TorpType > 0 THEN
              PrintHostLog GetLangStr$(17)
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
          IF ShipOwn%(Idx2%) > 0 AND SharedInt11%(Idx%) = ShipX%(Idx2%) AND SharedInt12%(Idx%) = ShipY%(Idx2%) AND (SharedInt13%(Idx%) = ShipOwn%(Idx2%) OR SharedVar8(Idx%) = SharedVar7(Idx2%)) THEN
          IF (SharedInt13%(Idx%) = ShipOwn%(Idx2%) OR LCASE$(CurPlanet.FriendlyCode) <> "bum" AND LCASE$(CurPlanet.FriendlyCode) <> "dmp") THEN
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
          END IF
        NEXT Idx2%
      CASE 5
        CurBase.Damage = CurBase.Damage - 5
        IF CurBase.Damage < 0 THEN
          CurBase.Damage = 0
        END IF
      END SELECT
      CurShipId% = SharedInt14%(Idx%)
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
            LoadHullSpec SharedInt2%(Idx3%, CurShipId%)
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
' BuildStarbaseShips - Build queued starships at starbases using priority build points
' -----------------------------------------------------------------------------
SUB BuildStarbaseShips
  DIM ArrA%(1 TO 11)
  PrintHostLog GetLangStr$(18)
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
  TmpVal2% = TmpVal%
  TmpVal3% = TmpVal2%
  TmpVal4% = 1
  TmpVal5% = 0
  TmpVal6% = 0
  TmpVal7% = 0
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpVal7% = TmpVal7% + 1
    END IF
  NEXT Idx%
  PrintHostLog "Ship Count: " + STR$(TmpVal7%)
  DO WHILE TmpVal6% < 100 AND TmpVal4% > 0
    TmpVal6% = TmpVal6% + 1
    TmpVal4% = 0
    TmpVal8% = 0
    IF TmpVal7% > 450 THEN
      FOR Idx2% = 1 TO 11
        IF SharedInt40%(Idx2%) > 20 AND ArrA%(Idx2%) < 99 THEN
          IF SharedInt40%(Idx2%) > TmpVal8% AND ArrA%(Idx2%) < 11 THEN
            TmpVal8% = SharedInt40%(Idx2%)
            TmpVal4% = Idx2%
          ELSE
            IF SharedInt40%(Idx2%) > TmpVal8% AND ArrA%(Idx2%) > 10 AND ArrA%(TmpVal4%) > 10 THEN
              TmpVal8% = SharedInt40%(Idx2%)
              TmpVal4% = Idx2%
            ELSEIF ArrA%(TmpVal4%) > 10 AND ArrA%(Idx2%) < 11 THEN
              TmpVal8% = SharedInt40%(Idx2%)
              TmpVal4% = Idx2%
            END IF
          END IF
        END IF
      NEXT Idx2%
      PrintHostLog "Highest PBP = " + STR$(TmpVal8%)
      PrintHostLog "Race = " + STR$(TmpVal4%)
      IF TmpVal4% > 0 THEN
        FOR Idx3% = 1 TO 9
          TmpStr$ = LTRIM$(RTRIM$("pb" + LTRIM$(STR$(Idx3%))))
          FOR Idx4% = 1 TO 500
            TmpVal% = TmpVal% + 1
            IF TmpVal% > 500 THEN
              TmpVal% = 1
            END IF
            IF SharedInt14%(TmpVal%) = TmpVal4% THEN
              TurnNum% = TmpVal%
              LoadBaseRec
              IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
                TmpStr2$ = RTRIM$(LTRIM$(LCASE$(SharedVar8(TmpVal%))))
                IF TmpStr2$ = TmpStr$ THEN
                  PrintHostLog "Try: BUILDING PBx SHIP! pb" + STR$(Idx3%)
                  PrintHostLog GetLangStr$(19)
                  GOSUB SubLoc10
                  IF TmpVal4% > 0 THEN
                    SharedInt40%(TmpVal4%) = SharedInt40%(TmpVal4%) - TmpVal9%
                    ArrA%(TmpVal4%) = ArrA%(TmpVal4%) + 1
                  END IF
                  GOTO LocLbl
                END IF
              END IF
            END IF
          NEXT Idx4%
        NEXT Idx3%
        FOR Idx4% = 1 TO 500
          TmpVal% = TmpVal% + 1
          IF TmpVal% > 500 THEN
            TmpVal% = 1
          END IF
          IF SharedInt14%(TmpVal%) = TmpVal4% THEN
            TurnNum% = TmpVal%
            LoadBaseRec
            IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
              PrintHostLog GetLangStr$(19)
              PrintHostLog "Try: Highest PBP Build PBP: " + STR$(SharedInt40%(TmpVal4%)) + "  Race: " + STR$(TmpVal4%)
              GOSUB SubLoc10
              IF TmpVal4% > 0 THEN
                SharedInt40%(TmpVal4%) = SharedInt40%(TmpVal4%) - TmpVal9%
                ArrA%(TmpVal4%) = ArrA%(TmpVal4%) + 1
              END IF
              GOTO LocLbl
            END IF
          END IF
        NEXT Idx4%
        ArrA%(TmpVal4%) = 99
        PrintHostLog "Race = " + STR$(TmpVal4%) + " is not building ships"
      END IF
    END IF
LocLbl:
  LOOP
  TmpVal4% = 0
  TmpVal6% = 0
  TmpVal5% = 0
  TmpVal% = TmpVal2%
  TmpVal3% = TmpVal%
  DO WHILE TmpVal6% < 500 AND TmpVal4% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% > 500 THEN
      TmpVal% = 1
    END IF
    TmpVal6% = TmpVal6% + 1
    IF SharedInt14%(TmpVal%) > 0 THEN
      TurnNum% = TmpVal%
      LoadBaseRec
      IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
        TmpVal10% = 0
        IF (SharedInt43%(TmpVal%) AND 1) > 0 THEN
          TmpVal10% = 1
        END IF
        IF TmpVal10% = 0 THEN
          PrintHostLog GetLangStr$(20)
          PrintHostLog "Try: Normal Ship Build"
          GOSUB SubLoc10
        ELSE
          PrintHostLog GetLangStr$(21)
        END IF
      END IF
    END IF
  LOOP
  FileNum% = FREEFILE
  OPEN GameDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  PUT #FileNum%, 449&, TmpVal3%
  CLOSE #FileNum%
  EXIT SUB
SubLoc10:
  IF CurBase.BuildHull > 0 AND CurBase.BuildHull < 21 THEN
    TmpVal11% = SharedInt2%(CurBase.BuildHull, SharedInt14%(TmpVal%))
    LoadHullSpec TmpVal11%
    TmpVal9% = (CurHull.Mass + 49) \ 50
    IF TmpVal9% < 1 THEN
      TmpVal9% = 1
    END IF
    TmpVal12% = CurBase.BuildEngine
    TmpVal13% = CurBase.EngineStock(TmpVal12%)
    IF TmpVal12% > 0 AND TmpVal11% > 0 AND TmpVal11% < 106 AND CurHull.MaxEngines <= TmpVal13% THEN
      TmpVal14% = CurBase.BuildBeamType
      TmpVal15% = CurBase.BuildBeamCount
      IF TmpVal15% < 1 THEN
        TmpVal14% = 0
      END IF
      TmpVal16% = CurBase.BuildTorpType
      TmpVal17% = CurBase.BuildTorpCount
      IF TmpVal17% < 1 THEN
        TmpVal16% = 0
      END IF
      TmpVal18% = CurBase.BuildUnused
      IF TmpVal15% > CurHull.MaxBeams THEN
        TmpVal15% = CurHull.MaxBeams
        IF TmpVal15% = 0 THEN
          TmpVal14% = 0
        END IF
      END IF
      IF TmpVal17% > CurHull.MaxTorps THEN
        TmpVal17% = CurHull.MaxTorps
        IF TmpVal17% = 0 THEN
          TmpVal16% = 0
        END IF
      END IF
      IF TmpVal16% > 0 THEN
        LoadTorpSpec TmpVal16%
        IF CurBase.TubeStock(TmpVal16%) < TmpVal17% THEN
          TmpVal16% = 0
          TmpVal17% = 0
        END IF
      END IF
      IF TmpVal14% > 0 THEN
        LoadBeamSpec TmpVal14%
        IF CurBase.BeamStock(TmpVal14%) < TmpVal15% THEN
          TmpVal14% = 0
          TmpVal15% = 0
        END IF
      END IF
      IF TmpVal18% > CurHull.MaxBays THEN
        TmpVal18% = CurHull.MaxBays
      END IF
      Idx% = RND * 490 + 1
      IF ShipOwn%(Idx%) > 0 THEN
        TmpVal19% = 0
        FOR Idx5% = 1 TO 500
          Idx% = Idx% + 1
          IF Idx% > 500 THEN
            Idx% = 1
          END IF
          IF ShipOwn%(Idx%) = 0 AND TmpVal19% = 0 THEN
            TmpVal19% = Idx%
            EXIT FOR
          END IF
        NEXT Idx5%
        Idx% = TmpVal19%
      END IF
      IF Idx% = 0 THEN
        TmpStr3$ = GetLangStr$(22)
        TmpVal9% = 0
        WriteErrorLog TmpStr3$
        TmpVal4% = -1
        PrintHostLog "Build FAILED! (at ship limit)"
      ELSE
        PrintHostLog "Build SUCCESS!!!"
        ShipOwn%(Idx%) = SharedInt14%(TmpVal%)
        InitNewShipRec
        CurShip.ShipId = Idx%
        CurShip.Owner = SharedInt14%(TmpVal%)
        StrBuf$ = STRING$(3, SharedInt14%(TmpVal%) + 64)
        CurShip.FriendlyCode = StrBuf$
        SharedVar7(Idx%) = StrBuf$
        CurShip.HullId = TmpVal11%
        CurShip.EngineId = TmpVal12%
        CurShip.BeamType = TmpVal14%
        CurShip.BeamCount = TmpVal15%
        CurShip.TorpType = TmpVal16%
        CurShip.TorpCount = TmpVal17%
        CurShip.Crew = CurHull.MaxCrew
        CurShip.Bays = CurHull.MaxBays
        CurShip.PosX = SharedInt11%(TmpVal%)
        CurShip.PosY = SharedInt12%(TmpVal%)
        CurShip.Owner = SharedInt13%(TmpVal%)
        ShipX%(Idx%) = CurShip.PosX
        ShipY%(Idx%) = CurShip.PosY
        ShipOwn%(Idx%) = SharedInt13%(TmpVal%)
        CurShip.ShipName = RTRIM$(LTRIM$(CurHull.HullName)) + STR$(Idx%)
        CurBaseId% = Idx%
        SaveShipRec
        CurBase.HullStock(CurBase.BuildHull) = CurBase.HullStock(CurBase.BuildHull) - 1
        IF TmpVal12% > 0 THEN
          CurBase.EngineStock(TmpVal12%) = CurBase.EngineStock(TmpVal12%) - CurHull.MaxEngines
        END IF
        IF TmpVal14% > 0 AND TmpVal15% > 0 THEN
          CurBase.BeamStock(TmpVal14%) = CurBase.BeamStock(TmpVal14%) - TmpVal15%
        END IF
        IF TmpVal16% > 0 AND TmpVal17% > 0 THEN
          CurBase.TubeStock(TmpVal16%) = CurBase.TubeStock(TmpVal16%) - TmpVal17%
        END IF
        IF TmpVal18% > 0 THEN
          CurBase.Fighters = CurBase.Fighters - TmpVal18%
        END IF
        CurBase.BuildHull = 0
        CurBase.BuildEngine = 0
        CurBase.BuildBeamType = 0
        CurBase.BuildBeamCount = 0
        CurBase.BuildTorpType = 0
        CurBase.BuildTorpCount = 0
        CurBase.BuildUnused = 0
        SaveBaseRec
        TmpVal20% = CurShip.ShipId
        FOR Idx% = 1 TO 500
          IF ShipOwn%(Idx%) > 0 THEN
            CurBaseId% = Idx%
            LoadShipRec
            IF CurShip.Mission = 8 AND CurShip.InterceptTarget = TmpVal20% THEN
              CurShip.InterceptTarget = 0
              CurShip.Mission = 0
              SaveShipRec
            END IF
          END IF
        NEXT Idx%
        TmpStr3$ = GetLangStr$(23) + SharedVar2 + SharedVar2
        TmpStr3$ = TmpStr3$ + GetLangStr$(24) + CurHull.HullName + SharedVar2
        TmpStr3$ = TmpStr3$ + GetLangStr$(25) + SharedVar2
        TmpStr3$ = TmpStr3$ + GetLangStr$(26) + GetPlanetName$(TmpVal%) + SharedVar2
        TmpStr3$ = TmpStr3$ + GetLangStr$(27) + SharedVar2
        SendPlayerMsg SharedInt14%(TmpVal%), "d0", TmpVal%, TmpStr3$
        SharedInt43%(TmpVal%) = SharedInt43%(TmpVal%) OR 1
        TmpVal3% = TmpVal%
      END IF
    ELSE
      TmpStr3$ = GetLangStr$(28) + STR$(SharedInt14%(TmpVal%)) + GetLangStr$(29)
      WriteErrorLog TmpStr3$
      CurBase.BuildHull = 0
      CurBase.BuildEngine = 0
      CurBase.BuildBeamType = 0
      CurBase.BuildBeamCount = 0
      CurBase.BuildTorpType = 0
      CurBase.BuildTorpCount = 0
      CurBase.BuildUnused = 0
      SaveBaseRec
      TmpVal9% = 0
    END IF
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' ProcessUfoFile - Read and update UFO.HST general object records
' -----------------------------------------------------------------------------
SUB ProcessUfoFile
  DIM RecPos&, RecPos2&, Idx&
  TmpStr$ = "UFO.HST"
  SharedInt48% = 100
  IF LEN(DIR$(GameDir$ + TmpStr$)) > 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    RecPos2& = 78&
    FileLen% = LOF(FileNum%) / RecPos2&
    IF FileLen% > 100 THEN
      IF FileLen% > 1000 THEN
        FileLen% = 1000
      END IF
      FOR Idx& = 100 TO FileLen%
        RecPos& = (Idx& - 1&) * RecPos2& + 1&
        GET #FileNum%, RecPos&, CurUfo
        IF CurUfo.ColorCode > 0 THEN
          SharedInt48% = Idx&
        END IF
      NEXT Idx&
    END IF
    CLOSE #FileNum%
    FileNum% = FREEFILE
    OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
    RecPos2& = 78&
    FOR Idx& = 1 TO SharedInt48%
      RecPos& = (Idx& - 1&) * RecPos2& + 1&
      GET #FileNum%, RecPos&, CurUfo
    NEXT Idx&
    CLOSE #FileNum%
  END IF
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
  PrintHostLog GetLangStr$(811)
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
  IF Cfg.DeleteOldMsgs = 0 THEN
    PrintHostLog GetLangStr$(812)
  ELSE
    PrintHostLog GetLangStr$(813)
  END IF
  FileNum% = FREEFILE
  OPEN GameDir$ + "MESSPNT.OLD" FOR BINARY AS #FileNum%
  FileNum2% = FREEFILE
  OPEN GameDir$ + "MESS.OLD" FOR BINARY AS #FileNum2%
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    PrintHostLog GetLangStr$(814)
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = TmpVal3%
      RecPos& = (RecPos& - 1&) * 8& + 3&
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        IF SharedInt20%(TmpVal4%) = 0 AND Cfg.DeleteOldMsgs = 0 AND ArrA%(TmpVal4%) < 100 THEN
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
        TmpStr2$ = GetLangStr$(815) + STR$(TmpVal4%) + GetLangStr$(816) + STR$(TmpVal3%)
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
    PrintHostLog GetLangStr$(817)
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = TmpVal3%
      RecPos& = (RecPos& - 1&) * 8& + 3&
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
        TmpStr2$ = GetLangStr$(818) + STR$(TmpVal4%) + GetLangStr$(819) + STR$(TmpVal3%)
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
  FileNum% = SharedInt26%(3)
  GET #FileNum%, 1&, TmpVal2%
  IF TmpVal2% > 0 THEN
    TmpVal3% = 1
    PrintHostLog GetLangStr$(820)
    DO WHILE TmpVal3% <= TmpVal2%
      RecPos& = TmpVal3%
      RecPos& = (RecPos& - 1&) * 8& + 3&
      GET #FileNum%, RecPos&, TmpVal4%
      IF TmpVal4% > 0 AND TmpVal4% < 12 THEN
        RecPos2& = RecPos& + 2&
        RecPos3& = RecPos2& + 4&
        GET #FileNum%, RecPos2&, RecPos4&
        GET #FileNum%, RecPos3&, TmpVal5%
        StrBuf$ = STRING$(TmpVal5%, 32)
        FileNum2% = SharedInt26%(4)
        GET #FileNum2%, RecPos4&, StrBuf$
        RecPos4& = TmpVal5% + RecPos4&
        AppendNewMsg TmpVal4%, StrBuf$
        PRINT ".";
      ELSE
        TmpStr2$ = GetLangStr$(821) + STR$(TmpVal4%) + GetLangStr$(822) + STR$(TmpVal3%)
      END IF
      TmpVal3% = TmpVal3% + 1
    LOOP
    PRINT
  END IF
  CLOSE #SharedInt26%(3)
  CLOSE #SharedInt26%(4)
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
  SharedInt26%(3) = FREEFILE
  OPEN GameDir$ + "MESSPNT.TMP" FOR BINARY AS #SharedInt26%(3)
  SharedInt26%(4) = FREEFILE
  OPEN GameDir$ + "MESS.TMP" FOR BINARY AS #SharedInt26%(4)
END SUB

' -----------------------------------------------------------------------------
' ScanUfoObjects - Report visible UFO objects to nearby ships and planets
' -----------------------------------------------------------------------------
SUB ScanUfoObjects
  DIM ArrA&(500)
  DIM BufB%(500)
  FOR Idx% = 1 TO 500
    DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, Spare%, Spare2%, Spare3%, Spare4%
    SharedInt46%(Idx%) = 0
  NEXT Idx%
  FOR Idx2% = 1 TO 11
    IF SharedInt15%(Idx2%) = 1 THEN
      FOR Idx% = 1 TO 500
        ArrA&(Idx%) = 2000000000
        BufB%(Idx%) = 0
      NEXT Idx%
      TmpVal% = 3
      DIM Idx2%, TmpVal2%, Idx3%, TmpVal3%
      PrintHostLog GetRaceName$(Idx2%, TmpVal%) + GetLangStr$(109)
      FOR Idx4% = 1 TO 500
        IF SharedInt13%(Idx4%) = Idx2% THEN
          FOR Idx5% = 1 TO 500
            IF ShipOwn%(Idx5%) > 0 AND ShipOwn%(Idx5%) <> Idx2% AND ShipClk%(Idx5%) = 0 THEN
              RecPos2& = ShipX%(Idx5%) - SharedInt11%(Idx4%)
              RecPos3& = ShipY%(Idx5%) - SharedInt12%(Idx4%)
              RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
              IF ArrA&(Idx5%) > RecPos& THEN
                ArrA&(Idx5%) = RecPos&
              END IF
            END IF
          NEXT Idx5%
        END IF
      NEXT Idx4%
      PrintHostLog GetRaceName$(Idx2%, 3) + GetLangStr$(110)
      FOR Idx4% = 1 TO 500
        IF ShipOwn%(Idx4%) = Idx2% THEN
          FOR Idx5% = 1 TO 500
            IF ShipOwn%(Idx5%) > 0 AND ShipOwn%(Idx5%) <> Idx2% THEN
              RecPos2& = ShipX%(Idx5%) - ShipX%(Idx4%)
              RecPos3& = ShipY%(Idx5%) - ShipY%(Idx4%)
              RecPos& = RecPos2& ^ 2# + RecPos3& ^ 2#
              IF ArrA&(Idx5%) > RecPos& THEN
                ArrA&(Idx5%) = RecPos&
              END IF
            END IF
          NEXT Idx5%
        END IF
      NEXT Idx4%
      RecPos4& = Cfg.ScanRange
      RecPos4& = RecPos4& * RecPos4&
      TmpVal4% = 0
      FOR Idx4% = 1 TO 500
        IF ArrA&(Idx4%) < RecPos4& AND ShipClk%(Idx4%) = 0 AND ShipOwn%(Idx4%) <> Idx2% AND ShipOwn%(Idx4%) > 0 THEN
          BufB%(Idx4%) = 1
          TmpVal4% = TmpVal4% + 1
        END IF
      NEXT Idx4%
      FOR Idx4% = 1 TO 500
        TmpVal5% = 0
        IF BufB%(Idx4%) = 1 THEN
          FOR Idx5% = 1 TO 500
            IF ShipX%(Idx4%) = SharedInt11%(Idx5%) AND ShipY%(Idx4%) = SharedInt12%(Idx5%) THEN
              IF SharedInt13%(Idx5%) <> Idx2% THEN
                TmpVal5% = 1
                EXIT FOR
              END IF
            END IF
          NEXT Idx5%
          IF TmpVal5% = 1 THEN
            FOR Idx5% = 1 TO 500
              IF ShipOwn%(Idx5%) = Idx2% AND ShipX%(Idx5%) = ShipX%(Idx4%) THEN
                IF ShipY%(Idx5%) = ShipY%(Idx4%) THEN
                  TmpVal5% = 0
                  EXIT FOR
                END IF
              END IF
            NEXT Idx5%
          END IF
        END IF
        IF TmpVal5% = 1 THEN
          BufB%(Idx4%) = 0
        END IF
      NEXT Idx4%
      TmpVal2% = 2! ^ (Idx2% - 1)
      FOR Idx4% = 1 TO 500
        IF BufB%(Idx4%) = 1 THEN
          SharedInt46%(Idx4%) = SharedInt46%(Idx4%) OR TmpVal2%
        END IF
      NEXT Idx4%
    END IF
  NEXT Idx2%
  FOR Idx2% = 1 TO 11
    IF SharedInt15%(Idx2%) = 1 THEN
      FOR Idx3% = 1 TO 11
        IF SharedInt15%(Idx3%) THEN
          IF Idx2% <> Idx3% THEN
            IF IsAlly%(Idx2%, Idx3%) = 1 THEN
              IF IsAlly%(Idx3%, Idx2%) = 1 THEN
                TmpVal2% = 2! ^ (Idx2% - 1)
                TmpVal3% = 2! ^ (Idx3% - 1)
                IF (SharedInt42%(Idx3%) AND TmpVal2%) > 0 THEN
                  FOR Idx4% = 1 TO 500
                    IF ShipOwn%(Idx4%) = Idx3% THEN
                      SharedInt46%(Idx4%) = SharedInt46%(Idx4%) OR TmpVal2%
                    END IF
                  NEXT Idx4%
                  FOR Idx4% = 1 TO 500
                    IF ShipOwn%(Idx4%) <> Idx2% THEN
                      IF (SharedInt46%(Idx4%) AND TmpVal3%) > 0 THEN
                        SharedInt46%(Idx4%) = SharedInt46%(Idx4%) OR TmpVal2%
                      END IF
                    END IF
                  NEXT Idx4%
                END IF
              END IF
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' ScanEnemyTargets - Scan nearby enemy ships for planets and ships into ETEMP*.TMP
' -----------------------------------------------------------------------------
SUB ScanEnemyTargets
  DIM ArrA%(500)
  DIM ArrA2%(500)
  DIM Spare%, Spare2%, Spare3%, Spare4%, Spare5%, Spare6%, Spare7%, Spare8%, RecPos&, RecPos2&, TmpVal%
  TmpStr$ = GameDir$ + "phoney.hst"
  IF LEN(DIR$(TmpStr$)) > 0 THEN
    FileNum% = FREEFILE
    OPEN TmpStr$ FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 500
      RecPos2& = (Idx% - 1) * 2 + 1
      GET #FileNum%, RecPos2&, ArrA2%(Idx%)
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  TmpVal% = 2! ^ (CurShipId% - 1)
  TmpVal2% = 0
  FOR Idx2% = 1 TO 500
    IF (SharedInt46%(Idx2%) AND TmpVal%) > 0 THEN
      ArrA%(Idx2%) = 1
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx2%
  PrintHostLog STR$(TmpVal2%) + GetLangStr$(111)
  TmpVal2% = 0
  FOR Idx2% = 1 TO 500
    IF ArrA%(Idx2%) = 1 THEN
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx2%
  IF SharedInt38%(CurShipId%) = 0 THEN
    TmpVal2% = 0
    FOR Idx2% = 1 TO 500
      IF ArrA%(Idx2%) = 1 THEN
        TmpVal2% = TmpVal2% + 1
        IF TmpVal2% > 50 THEN
          ArrA%(Idx2%) = 0
        END IF
      END IF
    NEXT Idx2%
  END IF
  FileNum% = FREEFILE
  TmpStr2$ = GameDir$ + "ETEMP" + LTRIM$(STR$(CurShipId%)) + ".TMP"
  OPEN TmpStr2$ FOR BINARY AS #FileNum%
  RecPos& = 0&
  PUT #FileNum%, 1&, RecPos&
  SharedInt47% = TmpVal2%
  TmpVal3% = 0
  FOR Idx2% = 1 TO 500
    IF ArrA%(Idx2%) = 1 THEN
      TmpVal3% = TmpVal3% + 1
      CurBaseId% = Idx2%
      LoadShipRec
      GOSUB SubLoc11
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
      IF ArrA2%(Idx2%) > 0 AND ArrA2%(Idx2%) <= 105 THEN
        TargetList(TmpVal3%).HullId = ArrA2%(Idx2%)
      END IF
      TargetList(TmpVal3%).Heading = TmpVal4%
      TargetList(TmpVal3%).ShipName = CurShip.ShipName
      IF TmpVal3% = 50 THEN
        GOSUB SubLoc12
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal3% <> SharedInt47% THEN
    TmpStr3$ = GetLangStr$(112)
    WriteErrorLog TmpStr3$
  END IF
  CLOSE #FileNum%
  EXIT SUB
SubLoc12:
  RecPos& = RecPos& + 1&
  PUT #FileNum%, 1&, RecPos&
  RecPos2& = (RecPos& - 1&) * 34& + 5&
  FOR Idx% = 1 TO 20
    MID$(TargetList(50).ShipName, Idx%, 1) = CHR$(ASC(MID$(TargetList(50).ShipName, Idx%, 1)) XOR 155 - Idx% AND 255)
  NEXT Idx%
  PUT #FileNum%, RecPos2&, TargetList(50)
  TargetList(50).ShipId = 0
  TargetList(50).Owner = 0
  TargetList(50).Warp = 0
  TmpVal3% = 49
  SharedInt47% = 49
  RETURN
SubLoc11:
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
' RunIonStorms - Move, grow, weaken, and spawn ion storms and drag ships
' -----------------------------------------------------------------------------
SUB RunIonStorms
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, RecPos5&
  PrintHostLog GetLangStr$(823)
  FOR Idx% = 1 TO 500
    IF ShipOwn%(Idx%) > 0 THEN
      TmpVal% = TmpVal% + 1
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 50
    IF SharedInt33%(Idx%) > 0 THEN
      TmpVal2% = TmpVal2% + 1
    END IF
  NEXT Idx%
  TmpVal3% = Cfg.IonStormActivity
  PrintHostLog GetLangStr$(824) + STR$(TmpVal3%) + GetLangStr$(825)
  IF TmpVal3% > 50 THEN
    TmpVal3% = 50
  END IF
  IF Cfg.IonStormActivity = 0 THEN
    TmpVal3% = 0
  END IF
  DO WHILE TmpVal2% > TmpVal3%
    TmpVal4% = 30000
    FOR Idx% = 1 TO 50
      IF SharedInt33%(Idx%) > 0 AND SharedInt33%(Idx%) < TmpVal4% THEN
        TmpVal5% = Idx%
        TmpVal4% = SharedInt33%(Idx%)
      END IF
    NEXT Idx%
    PrintHostLog GetLangStr$(826) + STR$(TmpVal5%) + GetLangStr$(827)
    SharedInt33%(TmpVal5%) = 0
    TmpVal2% = TmpVal2% - 1
  LOOP
  PrintHostLog GetLangStr$(828) + STR$(TmpVal2%) + GetLangStr$(829)
  FOR Idx% = 1 TO 50
    IF SharedInt33%(Idx%) > 0 AND (SharedInt30%(Idx%) > 4000 OR SharedInt30%(Idx%) < 0 OR SharedInt31%(Idx%) > 4000 OR SharedInt31%(Idx%) < 0) THEN
      SharedInt33%(Idx%) = 0
      PrintHostLog GetLangStr$(830) + STR$(Idx%) + GetLangStr$(831)
      TmpVal2% = TmpVal2% - 1
    END IF
  NEXT Idx%
  PrintHostLog GetLangStr$(832)
  FOR Idx2% = 1 TO 50
    IF SharedInt33%(Idx2%) > 0 THEN
      TmpSng! = SharedInt35%(Idx2%)
      TmpSng! = TmpSng! / 57.3
      SharedInt34%(Idx2%) = 3
      IF RND < .4 THEN
        SharedInt34%(Idx2%) = 4
      END IF
      IF RND < .2 THEN
        SharedInt34%(Idx2%) = 2
      END IF
      IF SharedInt32%(Idx2%) < 200 THEN
        SharedInt34%(Idx2%) = 6
      END IF
      IF SharedInt33%(Idx2%) > 250 THEN
        SharedInt34%(Idx2%) = 8
      END IF
      TmpVal6% = SharedInt34%(Idx2%) * SharedInt34%(Idx2%)
      RecPos2& = SIN(TmpSng!) * TmpVal6%
      RecPos3& = COS(TmpSng!) * TmpVal6%
      SharedInt30%(Idx2%) = SharedInt30%(Idx2%) + RecPos2&
      SharedInt31%(Idx2%) = SharedInt31%(Idx2%) + RecPos3&
      SharedInt35%(Idx2%) = SharedInt35%(Idx2%) + (RND * 20 - 10)
      IF SharedInt35%(Idx2%) > 359 THEN
        SharedInt35%(Idx2%) = SharedInt35%(Idx2%) - 360
      END IF
      IF SharedInt35%(Idx2%) < 0 THEN
        SharedInt35%(Idx2%) = SharedInt35%(Idx2%) + 360
      END IF
      IF SharedInt33%(Idx2%) MOD 2 = 1 THEN
        SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + INT(RND * 5) * 2
        SharedInt32%(Idx2%) = SharedInt32%(Idx2%) - RND * 3
        IF SharedInt32%(Idx2%) <= 0 THEN
          SharedInt32%(Idx2%) = ABS(SharedInt32%(Idx2%)) + 1
          SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + 1
        END IF
        IF INT(RND * 100) = 13! THEN
          SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + 1
        END IF
        IF SharedInt33%(Idx2%) > 320 AND INT(RND * 40) = 13! THEN
          SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + 1
        END IF
        IF SharedInt33%(Idx2%) > 500 AND INT(RND * 10) = 5! THEN
          SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + 1
        END IF
      ELSE
        SharedInt33%(Idx2%) = SharedInt33%(Idx2%) - INT(RND * 5) * 2 - 4
        IF SharedInt33%(Idx2%) < 0 THEN
          SharedInt33%(Idx2%) = 0
        END IF
        IF INT(RND * 30) = 13! THEN
          SharedInt33%(Idx2%) = SQR(SharedInt33%(Idx2%))
          SharedInt32%(Idx2%) = SharedInt32%(Idx2%) * 2
        END IF
        IF SharedInt33%(Idx2%) < 0 THEN
          SharedInt33%(Idx2%) = 0
        END IF
        SharedInt32%(Idx2%) = SharedInt32%(Idx2%) + RND * 10
      END IF
    END IF
  NEXT Idx2%
  PrintHostLog GetLangStr$(833)
  FOR Idx2% = 1 TO 50
    IF SharedInt33%(Idx2%) > 0 THEN
      FOR Idx3% = 1 TO 50
        IF SharedInt33%(Idx3%) > 0 AND Idx2% <> Idx3% THEN
          RecPos2& = SharedInt30%(Idx2%) - SharedInt30%(Idx3%)
          RecPos3& = SharedInt31%(Idx2%) - SharedInt31%(Idx3%)
          RecPos2& = RecPos2& * RecPos2&
          RecPos3& = RecPos3& * RecPos3&
          RecPos4& = SharedInt32%(Idx2%)
          RecPos4& = RecPos4& * RecPos4&
          RecPos5& = SharedInt32%(Idx3%)
          RecPos5& = RecPos5& * RecPos5&
          RecPos& = RecPos2& - RecPos5& - RecPos4& + RecPos3&
          IF RecPos& < 0& THEN
            TmpSng! = SharedInt33%(Idx2%) / (SharedInt33%(Idx2%) + SharedInt33%(Idx3%))
            RecPos2& = SharedInt30%(Idx3%) - SharedInt30%(Idx2%)
            RecPos3& = SharedInt31%(Idx3%) - SharedInt31%(Idx2%)
            TmpVal7% = RecPos2& * TmpSng! + SharedInt30%(Idx2%)
            TmpVal8% = RecPos3& * TmpSng! + SharedInt31%(Idx2%)
            IF SharedInt33%(Idx2%) > SharedInt33%(Idx3%) THEN
              SharedInt32%(Idx2%) = SharedInt32%(Idx2%) + SQR(SharedInt32%(Idx3%))
              SharedInt33%(Idx2%) = SharedInt33%(Idx2%) + SQR(SharedInt33%(Idx3%))
              SharedInt33%(Idx3%) = 0
              SharedInt30%(Idx2%) = TmpVal7%
              SharedInt31%(Idx2%) = TmpVal8%
            END IF
            IF SharedInt33%(Idx3%) > SharedInt33%(Idx2%) THEN
              SharedInt32%(Idx3%) = SharedInt32%(Idx3%) + SQR(SharedInt32%(Idx2%))
              SharedInt33%(Idx3%) = SharedInt33%(Idx3%) + SQR(SharedInt33%(Idx2%))
              SharedInt33%(Idx2%) = 0
              SharedInt30%(Idx3%) = TmpVal7%
              SharedInt31%(Idx3%) = TmpVal8%
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  PrintHostLog GetLangStr$(834)
  FOR Idx2% = 1 TO 50
    IF SharedInt33%(Idx2%) > 0 THEN
      FOR Idx3% = 1 TO 500
        IF ShipOwn%(Idx3%) > 0 THEN
          RecPos2& = SharedInt30%(Idx2%) - ShipX%(Idx3%)
          RecPos3& = SharedInt31%(Idx2%) - ShipY%(Idx3%)
          RecPos2& = RecPos2& * RecPos2&
          RecPos3& = RecPos3& * RecPos3&
          RecPos4& = SharedInt32%(Idx2%)
          RecPos& = SQR(RecPos2& + RecPos3&) - RecPos4&
          IF RecPos& < 0& THEN
            IF ShipClk%(Idx3%) > 0 THEN
              CurBaseId% = Idx3%
              LoadShipRec
              IF CurShip.HullId <> 31 AND CurShip.HullId <> 29 THEN
                ShipClk%(Idx3%) = 0
              END IF
            END IF
            IF SharedInt33%(Idx2%) > 150 AND ShipClk%(Idx3%) = 0 THEN
              GOSUB SubLoc13
            END IF
          END IF
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx2%
  PrintHostLog GetLangStr$(835)
  FOR Idx2% = 1 TO 50
    IF SharedInt33%(Idx2%) > 0 THEN
      IF SharedInt33%(Idx2%) < 150 THEN
        TmpStr$ = GetLangStr$(836)
      ELSE
        TmpStr$ = GetLangStr$(837)
      END IF
      FormatIonStormMsg TmpStr2$, Idx2%
      TmpStr$ = TmpStr$ + TmpStr2$
      FOR Idx4% = 1 TO 11
        IF SharedInt15%(Idx4%) = 1 THEN
          TmpVal5% = 0
          FOR Idx% = 1 TO 500
            IF ShipOwn%(Idx%) = Idx4% THEN
              RecPos2& = ShipX%(Idx%) - SharedInt30%(Idx2%)
              RecPos2& = RecPos2& ^ 2#
              RecPos3& = ShipY%(Idx%) - SharedInt31%(Idx2%)
              RecPos3& = RecPos3& ^ 2#
              RecPos4& = SharedInt32%(Idx2%)
              RecPos4& = RecPos4& * RecPos4&
              IF RecPos2& - RecPos4& + RecPos3& < 250000 THEN
                TmpVal5% = 1
                EXIT FOR
              END IF
            END IF
          NEXT Idx%
          IF TmpVal5% = 0 THEN
            FOR Idx% = 1 TO 500
              IF SharedInt13%(Idx%) = Idx4% THEN
                RecPos2& = SharedInt11%(Idx%) - SharedInt30%(Idx2%)
                RecPos2& = RecPos2& ^ 2#
                RecPos3& = SharedInt12%(Idx%) - SharedInt31%(Idx2%)
                RecPos3& = RecPos3& ^ 2#
                RecPos4& = SharedInt32%(Idx2%)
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
  PrintHostLog GetLangStr$(838)
  FOR Idx5% = 1 TO 3
    IF TmpVal3% > TmpVal2% AND RND * 4 < Idx5% THEN
      TmpVal9% = 0
      TmpVal10% = 0
      TmpVal11% = RND * 49 + 1
      DO WHILE TmpVal10% < 50 AND TmpVal9% = 0
        TmpVal10% = TmpVal10% + 1
        IF SharedInt33%(TmpVal11%) = 0 THEN
          TmpVal9% = TmpVal11%
        END IF
        TmpVal11% = TmpVal11% + 1
        IF TmpVal11% > 50 THEN
          TmpVal11% = 1
        END IF
      LOOP
      IF TmpVal9% > 0 THEN
        PrintHostLog GetLangStr$(839)
        TmpVal12% = RND * 359
        RecPos& = RND * 500 + 700
        SharedInt30%(TmpVal9%) = SIN(TmpVal12% / 57.3) * RecPos& + 2000#
        SharedInt31%(TmpVal9%) = COS(TmpVal12% / 57.3) * RecPos& + 2000#
        TmpVal12% = TmpVal12% + 140 + RND * 80
        IF TmpVal12% > 359 THEN
          TmpVal12% = TmpVal12% - 360
        END IF
        IF TmpVal12% < 0 THEN
          TmpVal12% = TmpVal12% + 360
        END IF
        SharedInt35%(TmpVal9%) = TmpVal12%
        SharedInt32%(TmpVal9%) = RND * 200
        SharedInt33%(TmpVal9%) = TmpVal% * RND / 5
        SharedInt34%(TmpVal9%) = RND * 3 + 5
        IF SharedInt33%(TmpVal9%) < 150 THEN
          TmpStr$ = GetLangStr$(840)
        ELSE
          TmpStr$ = GetLangStr$(841)
        END IF
        TmpStr$ = TmpStr$ + GetLangStr$(842)
        FormatIonStormMsg TmpStr2$, TmpVal9%
        TmpStr$ = TmpStr$ + TmpStr2$
        FOR Idx% = 1 TO 11
          IF SharedInt15%(Idx%) = 1 THEN
            SendPlayerMsg Idx%, "i0", TmpVal9%, TmpStr$
          END IF
        NEXT Idx%
      END IF
    END IF
  NEXT Idx5%
  PrintHostLog GetLangStr$(843)
  TmpVal13% = 8191
  FOR Idx6% = 1 TO 500
    IF MOwn%(Idx6%) > 0 THEN
      TmpVal5% = 0
      FOR Idx4% = 1 TO 50
        IF SharedInt33%(Idx4%) > 0 THEN
          RecPos4& = SharedInt32%(Idx4%)
          RecPos4& = RecPos4& * RecPos4&
          RecPos2& = SharedInt21%(Idx6%) - SharedInt30%(Idx4%)
          RecPos3& = SharedInt22%(Idx6%) - SharedInt31%(Idx4%)
          RecPos& = RecPos2& ^ 2# + (RecPos3& ^ 2# - RecPos4&)
          IF RecPos& < 0& THEN
            TmpVal5% = 1
          END IF
        END IF
      NEXT Idx4%
      IF TmpVal5% = 1 AND Cfg.IonStormsHideMines = 1 THEN
        MFlg%(Idx6%) = MFlg%(Idx6%) OR CLNG(2! ^ 12!)
      ELSE
        MFlg%(Idx6%) = MFlg%(Idx6%) AND TmpVal13%
      END IF
    END IF
  NEXT Idx6%
  EXIT SUB
SubLoc13:
  TmpVal14% = CSNG(SharedInt34%(Idx2%)) * SharedInt34%(Idx2%) * .75
  TmpSng! = SharedInt35%(Idx2%)
  TmpSng! = TmpSng! / 57.3
  RecPos2& = SIN(TmpSng!) * TmpVal14%
  RecPos3& = COS(TmpSng!) * TmpVal14%
  CurBaseId% = Idx3%
  LoadShipRec
  ShipX%(Idx3%) = ShipX%(Idx3%) + RecPos2&
  ShipY%(Idx3%) = ShipY%(Idx3%) + RecPos3&
  CurShip.PosX = ShipX%(Idx3%)
  CurShip.PosY = ShipY%(Idx3%)
  TmpVal15% = SharedInt33%(Idx2%) - SharedInt6%(Idx3%) - SharedInt8%(Idx3%)
  TmpVal16% = CurShip.Crew * .3 + (TmpVal15% - SharedInt8%(Idx3%))
  IF TmpVal16% < 0 THEN
    TmpVal16% = 0
  END IF
  IF TmpVal16% > CurShip.Crew THEN
    TmpVal16% = CurShip.Crew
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
  TmpVal17% = (SharedInt33%(Idx2%) - 150) / 20!
  IF TmpVal17% < 0 THEN
    TmpVal17% = 0
  END IF
  SharedInt8%(Idx3%) = SharedInt8%(Idx3%) + TmpVal17%
  SharedInt9%(Idx3%) = 0
  IF TmpVal15% < 0 THEN
    TmpVal15% = 0
  END IF
  IF SharedInt33%(Idx2%) > 410 THEN
    GOSUB SubLoc14
    SaveShipRec
  ELSE
    SaveShipRec
    TmpStr$ = GetLangStr$(844) + CurShip.ShipName + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(845) + STR$(Idx3%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(846) + GetStormName$(Idx2%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(847) + STR$(Idx2%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(848)
    TmpStr$ = TmpStr$ + STR$(TmpVal14%) + GetLangStr$(849) + STR$(TmpVal15%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(850) + STR$(TmpVal16%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(851)
    SendPlayerMsg ShipOwn%(Idx3%), "e0", Idx3%, TmpStr$
  END IF
  RETURN
SubLoc14:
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
  TmpStr$ = GetLangStr$(852) + CurShip.ShipName + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(853) + STR$(Idx3%) + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(854)
  TmpStr$ = TmpStr$ + GetStormName$(Idx2%) + " ID #" + STR$(Idx2%) + GetLangStr$(855) + STR$(RecPos&) + " LY" + SharedVar2
  TmpStr$ = TmpStr$ + GetLangStr$(856) + STR$(CurShip.Damage) + " %" + SharedVar2
  SendPlayerMsg ShipOwn%(Idx3%), "e0", Idx3%, TmpStr$
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunLokiAntiCloak - Process Loki class tachyon field decloaking of nearby ships
' -----------------------------------------------------------------------------
SUB RunLokiAntiCloak
  DIM RecPos&, RecPos2&, RecPos3&, TmpVal%, TmpVal2%
  DIM ArrA%(1 TO 500)
  DIM Idx%
  PrintHostLog GetLangStr$(857)
  IF Cfg.HostOption336 = 1 THEN
    TmpVal% = 2
  ELSE
    TmpVal% = 3
  END IF
  TmpVal2% = 0
  FOR Idx2% = 1 TO 500
    IF ShipOwn%(Idx2%) > 0 THEN
      CurBaseId% = Idx2%
      LoadShipRec
      CurShipId% = ShipOwn%(Idx2%)
      IF CurShip.Damage < 20 AND CurShip.Neutronium > 0 AND CurShip.HullId = 7 AND IsRegisteredHost% = 0 AND ShipOwn%(Idx2%) > 0 THEN
        TmpVal2% = TmpVal2% + 1
        ArrA%(TmpVal2%) = Idx2%
      END IF
    END IF
  NEXT Idx2%
  IF TmpVal2% = 0 THEN
    EXIT SUB
  END IF
  FOR Idx3% = 1 TO 500
    IF ShipClk%(Idx3%) = 1 AND ShipOwn%(Idx3%) > TmpVal% THEN
      FOR Idx% = 1 TO TmpVal2%
        Idx2% = ArrA%(Idx%)
        RecPos& = ShipX%(Idx2%) - ShipX%(Idx3%)
        RecPos2& = ShipY%(Idx2%) - ShipY%(Idx3%)
        RecPos3& = ABS(RecPos& * RecPos&) + ABS(RecPos2& * RecPos2&)
        IF RecPos3& <= 120& THEN
          CurBaseId% = Idx2%
          LoadShipRec
          CurShipId% = ShipOwn%(Idx2%)
          TmpStr$ = CurShip.ShipName
          CurBaseId% = Idx3%
          LoadShipRec
          ShipClk%(Idx3%) = 0
          TmpStr2$ = GetLangStr$(858) + TmpStr$ + SharedVar2
          TmpStr2$ = TmpStr2$ + "ID #" + STR$(Idx2%) + GetLangStr$(859) + STR$(ShipX%(Idx3%)) + "," + STR$(ShipY%(Idx3%)) + " )" + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(860) + STR$(Idx3%) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(861) + CurShip.ShipName + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(862) + GetRaceName$(ShipOwn%(Idx3%), 3) + SharedVar2
          SendPlayerMsg ShipOwn%(Idx2%), "s0", Idx2%, TmpStr2$
          TmpStr2$ = GetLangStr$(863) + CurShip.ShipName + SharedVar2
          TmpStr2$ = TmpStr2$ + "ID #" + STR$(Idx3%) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(864) + STR$(Idx2%) + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(861) + TmpStr$ + SharedVar2
          TmpStr2$ = TmpStr2$ + GetLangStr$(862) + GetRaceName$(ShipOwn%(Idx2%), 3) + SharedVar2
          SendPlayerMsg ShipOwn%(Idx3%), "s0", Idx3%, TmpStr2$
        END IF
      NEXT Idx%
    END IF
  NEXT Idx3%
END SUB

' -----------------------------------------------------------------------------
' UpdateMineCodes - Match each minefield's friendly code to its nearest planet
' -----------------------------------------------------------------------------
SUB UpdateMineCodes
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&
  PrintHostLog GetLangStr$(865)
  FOR Idx% = 1 TO 500
    TmpVal% = 0
    IF MOwn%(Idx%) > 0 THEN
      RecPos3& = 200000000
      FOR Idx2% = 1 TO 500
        IF SharedInt13%(Idx2%) = MOwn%(Idx%) THEN
          RecPos& = SharedInt21%(Idx%) - SharedInt11%(Idx2%)
          RecPos2& = SharedInt22%(Idx%) - SharedInt12%(Idx2%)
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
    SharedVar(Idx%) = TmpStr$
  NEXT Idx%
  FOR Idx3% = 1 TO 11
    SharedVar9(Idx3%) = "AAA"
  NEXT Idx3%
  FOR Idx2% = 1 TO 500
    IF SharedInt13%(Idx2%) > 0 AND SharedInt13%(Idx2%) < 12 THEN
      IF LCASE$(LEFT$(SharedVar8(Idx2%), 2)) = "mf" THEN
        SharedVar9(SharedInt13%(Idx2%)) = SharedVar8(Idx2%)
      END IF
    END IF
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' RunTerraforming - Process Boiling/Eros/Onyx science ship terraforming missions
' -----------------------------------------------------------------------------
SUB RunTerraforming
  IF Cfg.AllowScienceMissions = 1 THEN
    PrintHostLog GetLangStr$(744)
    FOR Idx% = 1 TO 500
      IF ShipOwn%(Idx%) > 0 THEN
        FOR Idx2% = 1 TO 500
          IF ShipX%(Idx%) = SharedInt11%(Idx2%) AND ShipY%(Idx%) = SharedInt12%(Idx2%) THEN
            CurBaseId% = Idx%
            LoadShipRec
            IF CurShip.Neutronium > 0 THEN
              IF CurShip.HullId = 3 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp > 50 THEN
                  CurPlanet.Temp = CurPlanet.Temp - 1
                  TmpStr$ = GetLangStr$(745)
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(746) + STR$(100 - CurPlanet.Temp) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "t0", Idx2%, TmpStr$
                END IF
                SavePlanetRec
              END IF
              IF CurShip.HullId = 8 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp < 50 THEN
                  CurPlanet.Temp = CurPlanet.Temp + 1
                  TmpStr$ = GetLangStr$(747)
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(748) + STR$(100 - CurPlanet.Temp) + SharedVar2
                  SendPlayerMsg CurShip.Owner, "t0", Idx2%, TmpStr$
                END IF
                SavePlanetRec
              END IF
              IF CurShip.HullId = 64 THEN
                CurPlanetId% = Idx2%
                LoadPlanetRec
                IF CurPlanet.Temp > 0 THEN
                  CurPlanet.Temp = CurPlanet.Temp - 1
                  TmpStr$ = GetLangStr$(747)
                  TmpStr$ = TmpStr$ + GetPlanetName$(Idx2%) + "  ID#" + STR$(Idx2%) + SharedVar2
                  TmpStr$ = TmpStr$ + GetLangStr$(749) + STR$(100 - CurPlanet.Temp) + SharedVar2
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
' RunSensorSweep - Process Sensor Sweep and Bioscan ship missions
' -----------------------------------------------------------------------------
SUB RunSensorSweep
  DIM ArrA%(500)
  DIM ArrA2%(500)
  DIM RecPos&, RecPos2&, RecPos3&, Spare%, Spare2%, RecPos4&, RecPos5&, Idx&, RecPos6&
  RANDOMIZE TIMER
  PrintHostLog GetLangStr$(866)
  TmpVal% = SharedInt26%(1)
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      ShipOwn%(Idx&) = CurShip.Owner
      IF CurShip.Mission = 10 AND CurShip.Neutronium > 0 AND CurShip.Damage < Cfg.DamageForCloakFail THEN
        ShipClk%(CurShip.ShipId) = 1
      ELSE
        ShipClk%(CurShip.ShipId) = 0
      END IF
      IF CurShip.Mission = 9 AND CurShip.Neutronium > 0 AND CurShip.Owner = 3 AND CurShip.Damage < Cfg.DamageForCloakFail THEN
        SELECT CASE CurShip.HullId
        CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
          ShipClk%(CurShip.ShipId) = 1
        CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
          ShipClk%(CurShip.ShipId) = 1
        END SELECT
      END IF
    END IF
  NEXT Idx&
  IF Cfg.AllowAntiCloak = 1 THEN
    RunLokiAntiCloak
  END IF
  RecPos6& = Cfg.SensorRange
  RecPos6& = RecPos6& * RecPos6&
  FOR Idx& = 1 TO 500&
    IF ShipOwn%(Idx&) > 0 THEN
      RecPos5& = 107&
      RecPos4& = (Idx& - 1&) * RecPos5& + 3&
      GET #TmpVal%, RecPos4&, CurShip
      IF ShipClk%(Idx&) = 1 AND CurShip.HullId <> 31 AND CurShip.HullId <> 29 THEN
        TmpSng! = Cfg.CloakFuelBurn
        LoadHullSpec CurShip.HullId
        TmpSng2! = CurHull.Mass
        TmpSng! = TmpSng! * TmpSng2! / 100
        IF Cfg.CloakFuelBurn > TmpSng! THEN
          TmpSng! = Cfg.CloakFuelBurn
        END IF
        CurShip.Neutronium = CurShip.Neutronium - INT(TmpSng!)
        IF CurShip.Neutronium < 0 THEN
          CurShip.Neutronium = CurShip.Neutronium + INT(TmpSng!)
          ShipClk%(Idx&) = 0
        END IF
        PUT #TmpVal%, RecPos4&, CurShip
      END IF
      IF ShipClk%(CurShip.ShipId) = 1 THEN
        TmpSng3! = Cfg.CloakFailRate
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
          RecPos& = CurShip.PosX - SharedInt11%(Idx2%)
          RecPos2& = CurShip.PosY - SharedInt12%(Idx2%)
          RecPos3& = RecPos& ^ 2# + RecPos2& ^ 2#
          IF RecPos3& < RecPos6& THEN
            IF (CurShip.HullId = 84 OR CurShip.HullId = 9 OR CurShip.HullId = 96) AND SharedInt13%(Idx2%) <> CurShip.Owner THEN
              CurPlanetId% = Idx2%
              LoadPlanetRec
              IF Cfg.AllowBioscanners = 1 THEN
                GOSUB SubLoc15
              END IF
            END IF
            IF SharedInt13%(Idx2%) > 0 AND SharedInt13%(Idx2%) <> CurShip.Owner THEN
              CurPlanetId% = Idx2%
              LoadPlanetRec
              IF RND * 15 > CurPlanet.Defense AND (CurPlanet.Factories > 15 OR CurPlanet.Mines > 20) AND (ArrA%(Idx2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
                TmpVal4% = CurPlanet.Factories + CurPlanet.Mines
                TmpStr$ = GetLangStr$(867)
                IF TmpVal4% > 100 THEN
                  TmpStr$ = GetLangStr$(868)
                END IF
                TmpStr2$ = GetLangStr$(869) + CurShip.ShipName + SharedVar2
                TmpStr2$ = TmpStr2$ + GetLangStr$(870) + SharedVar2
                TmpStr2$ = TmpStr2$ + TmpStr$ + SharedVar2
                TmpStr2$ = TmpStr2$ + GetLangStr$(871) + GetPlanetName$(Idx2%) + SharedVar2
                TmpStr2$ = TmpStr2$ + GetLangStr$(872) + STR$(Idx2%) + SharedVar2
                TmpStr2$ = TmpStr2$ + GetLangStr$(873) + GetRaceName$(SharedInt13%(Idx2%), 3) + GetLangStr$(874)
                SendPlayerMsg CurShip.Owner, "z0", Idx2%, TmpStr2$
                ArrA%(Idx2%) = ArrA%(Idx2%) OR CLNG(2! ^ ShipOwn%(Idx&))
              END IF
            END IF
          END IF
        NEXT Idx2%
      END IF
    END IF
  NEXT Idx&
  PrintHostLog GetLangStr$(875) + STR$(Cfg.CloakFailRate) + " %"
  PrintHostLog GetLangStr$(876) + STR$(TmpVal2%) + GetLangStr$(877) + STR$(TmpVal2% + TmpVal3%) + GetLangStr$(878)
  TmpSng4! = TmpVal2%
  TmpSng5! = TmpVal3% + TmpVal2%
  IF TmpSng5! > 0! THEN
    TmpSng6! = TmpSng4! / TmpSng5! * 100
    PrintHostLog GetLangStr$(879) + STR$(TmpSng6!) + " %"
  END IF
  EXIT SUB
SubLoc15:
  IF (RND <= .2 OR CurShip.HullId = 84) AND CurPlanet.Defense < 20 AND (ArrA2%(Idx2%) AND CLNG(2! ^ ShipOwn%(Idx&))) = 0& THEN
    SELECT CASE CurPlanet.NativeRace
    CASE 0
      TmpStr$ = GetLangStr$(880)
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
      TmpStr$ = GetLangStr$(881)
    END SELECT
    IF CurPlanet.Owner = 8 AND CurPlanet.NativeClans > 0& THEN
      IF CurShip.Owner <> 8 AND CurShip.Owner <> 10 THEN
        TmpStr$ = "Amorphous Worms"
      END IF
    END IF
    TmpStr2$ = GetLangStr$(882) + CurShip.ShipName + SharedVar2
    TmpStr2$ = TmpStr2$ + "ID #" + STR$(CurShip.ShipId) + SharedVar2
    TmpStr2$ = TmpStr2$ + GetLangStr$(883)
    IF CurPlanet.NativeClans < 1& AND CurPlanet.NativeRace > 0 THEN
      TmpStr2$ = TmpStr2$ + GetLangStr$(884)
    END IF
    TmpStr2$ = TmpStr2$ + TmpStr$ + SharedVar2
    TmpStr2$ = TmpStr2$ + GetLangStr$(885) + GetPlanetName$(Idx2%) + SharedVar2
    TmpStr2$ = TmpStr2$ + GetLangStr$(886) + STR$(Idx2%) + SharedVar2
    IF CurPlanet.NativeClans > 0& THEN
      TmpStr2$ = TmpStr2$ + GetLangStr$(887)
      TmpStr2$ = TmpStr2$ + STR$(CurPlanet.NativeClans) + GetLangStr$(888)
    END IF
    TmpStr2$ = TmpStr2$ + GetLangStr$(889) + STR$(100 - CurPlanet.Temp) + SharedVar2
    SendPlayerMsg CurShip.Owner, "z0", Idx2%, TmpStr2$
    ArrA2%(Idx2%) = ArrA2%(Idx2%) OR CLNG(2! ^ ShipOwn%(Idx&))
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunShipToShipCombat - Match hostile ships at same coordinates and run VCR battles
' -----------------------------------------------------------------------------
SUB RunShipToShipCombat
  DIM RecPos&, RecPos2&
  DIM ArrA%(500)
  DIM Spare%, Spare2%, Spare3%, Spare4%, RecPos3&
  DIM BufB&(11, 2)
  DIM BufB2&(11, 2)
  IF LEN(DIR$(GameDir$ + "TONS.HST")) > 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "TONS.HST" FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 11
      RecPos& = (Idx% - 1) * 4 + 1
      GET #FileNum%, RecPos&, BufB&(Idx%, 1)
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  IF LEN(DIR$(GameDir$ + "TONS2.HST")) > 0 THEN
    FileNum% = FREEFILE
    OPEN GameDir$ + "TONS2.HST" FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO 11
      RecPos& = (Idx% - 1) * 4 + 1
      GET #FileNum%, RecPos&, BufB2&(Idx%, 1)
    NEXT Idx%
    CLOSE #FileNum%
  END IF
  PrintHostLog GetLangStr$(418)
  FileNum2% = FREEFILE
  OPEN GameDir$ + "VCR.HST" FOR OUTPUT AS #FileNum2%
  CLOSE #FileNum2%
  TmpVal% = 0
  TmpVal2% = 1
  FOR Idx2% = 1 TO 500
    TmpVal3% = 1050
    TmpVal4% = 0
    FOR Idx3% = 1 TO 500
      IF SharedInt25%(Idx3%) < TmpVal3% AND ShipOwn%(Idx3%) > 0 THEN
        TmpVal3% = SharedInt25%(Idx3%)
        TmpVal4% = Idx3%
      END IF
    NEXT Idx3%
    IF TmpVal4% > 0 THEN
      ArrA%(TmpVal2%) = TmpVal4%
      TmpVal2% = TmpVal2% + 1
      SharedInt25%(TmpVal4%) = 1050
    ELSE
      EXIT FOR
    END IF
  NEXT Idx2%
  OPEN GameDir$ + "VCR.HST" FOR BINARY AS #FileNum2%
  FOR Idx4% = 500 TO 1 STEP -1
    FOR Idx5% = 1 TO 500
      IF Idx4% <> Idx5% AND ShipOwn%(Idx4%) > 0 AND ShipOwn%(Idx5%) > 0 AND ShipOwn%(Idx4%) <> ShipOwn%(Idx5%) AND ShipX%(Idx4%) = ShipX%(Idx5%) AND ShipY%(Idx4%) = ShipY%(Idx5%) THEN
        IF IsAlly%(ShipOwn%(Idx4%), ShipOwn%(Idx5%)) = 0 THEN
          CurBaseId% = Idx4%
          LoadShipRec
          IF CurShip.Mission = 8 AND CurShip.InterceptTarget = Idx5% THEN
            SELECT CASE CurShip.HullId
            CASE 21, 22, 25, 26, 27, 28, 29, 47, 31
              GOSUB SubLoc16
            CASE 32, 33, 45, 38, 36, 43, 46, 44, 45
              GOSUB SubLoc16
            END SELECT
          END IF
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
            IF IsAlly%(ShipOwn%(Idx4%), ShipOwn%(Idx5%)) = 0 THEN
              GOSUB SubLoc16
            END IF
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
  FileNum% = FREEFILE
  OPEN GameDir$ + "TONS2.HST" FOR BINARY AS #FileNum%
  FOR Idx% = 1 TO 11
    RecPos& = (Idx% - 1) * 4 + 1
    BufB2&(Idx%, 1) = BufB2&(Idx%, 1) + BufB2&(Idx%, 2)
    PUT #FileNum%, RecPos&, BufB2&(Idx%, 1)
    PUT #FileNum%, RecPos& + 44&, BufB2&(Idx%, 2)
  NEXT Idx%
  CLOSE #FileNum%
  EXIT SUB
SubLoc16:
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
  IF Cfg.AllowCloakedAttack = 0 THEN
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
    IF CurShip.Bays = 0 AND OtherShip.Bays = 0 THEN
      TmpVal4% = 0
    END IF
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
    PrintHostLog GetLangStr$(419)
    RANDOMIZE TIMER
    CurVcr.Seed = INT(RND * 110) + 1
    CurVcr.Signature = 0
    CurVcr.RightTemp = 0
    LoadHullSpec CurShip.HullId
    CurVcr.BattleType = CurHull.Mass
    TmpVal8% = (CurHull.Mass + 100) \ 100
    TmpVal9% = CurHull.Mass
    TmpVal10% = TmpVal9%
    RecPos3& = CurHull.TechLevel
    TmpVal10% = TmpVal10% * RecPos3&
    LoadEngineSpec CurShip.EngineId
    IF Cfg.AllowEngineShield = 1 THEN
      CurVcr.BattleType = CurVcr.BattleType + CurEngine.CostCredits * (Cfg.EngineShieldPct / 100!)
    END IF
    CurVcr.LeftPic = CurHull.PicId
    IF CurVcr.LeftPic = 16 AND CurShip.EngineId = 9 THEN
      CurVcr.LeftPic = 30
    END IF
    TmpVal11% = CurHull.CostMoly
    TmpVal12% = CurHull.CostDur
    TmpVal13% = CurHull.CostTrit
    TmpVal14% = CurShip.Neutronium
    LoadHullSpec OtherShip.HullId
    CurVcr.LeftMass = CurHull.Mass
    TmpVal15% = (CurHull.Mass + 100) \ 100
    LoadEngineSpec OtherShip.EngineId
    IF Cfg.AllowEngineShield = 1 THEN
      CurVcr.LeftMass = CurVcr.LeftMass + CurEngine.CostCredits * (Cfg.EngineShieldPct / 100!)
    END IF
    CurVcr.RightPic = CurHull.PicId
    IF CurVcr.RightPic = 16 AND OtherShip.EngineId = 9 THEN
      CurVcr.RightPic = 30
    END IF
    TmpVal16% = CurHull.CostMoly
    TmpVal17% = CurHull.Mass
    TmpVal18% = TmpVal17%
    RecPos3& = CurHull.TechLevel
    TmpVal18% = TmpVal18% * RecPos3&
    TmpVal19% = CurHull.CostDur
    TmpVal20% = CurHull.CostTrit
    TmpVal21% = OtherShip.Neutronium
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
    IF CurVcr.LeftHull > 10 THEN
      CurVcr.LeftHull = 10
    END IF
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
    IF CurVcr.RightHull > 10 THEN
      CurVcr.RightHull = 10
    END IF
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
    CurVcr.LeftShields = SharedInt9%(Idx5%)
    CurVcr.RightShields = SharedInt9%(Idx4%)
    TmpVal22% = 100 - CurVcr.LeftDamage
    TmpVal23% = 100 - CurVcr.RightDamage
    IF CurVcr.LeftShields > TmpVal22% THEN
      CurVcr.LeftShields = TmpVal22%
    END IF
    IF CurVcr.RightShields > TmpVal23% THEN
      CurVcr.RightShields = TmpVal23%
    END IF
    IF RND > .4 THEN
      IF CurVcr.LeftMass > 140 AND CurVcr.LeftBeamCount > 0 THEN
        CurVcr.LeftMass = CurVcr.LeftMass + 360
      END IF
    END IF
    IF CurVcr.LeftRace <> 1 OR Cfg.AllowFedCrewBonus <> 1 THEN
      TmpVal24% = 10 - CurVcr.LeftDamage \ 10
      IF CurVcr.LeftRace = 2 THEN
        TmpVal24% = 15 - CurVcr.LeftDamage \ 10
      END IF
      IF TmpVal24% < 0 THEN
        TmpVal24% = 0
      END IF
      IF CurVcr.LeftBeamCount > TmpVal24% THEN
        CurVcr.LeftBeamCount = TmpVal24%
      END IF
      IF CurVcr.LeftAmmo > TmpVal24% THEN
        CurVcr.LeftAmmo = TmpVal24%
      END IF
      IF CurVcr.LeftBeamType > TmpVal24% THEN
        CurVcr.LeftBeamType = TmpVal24%
      END IF
    END IF
    IF CurVcr.RightRace <> 1 OR Cfg.AllowFedCrewBonus <> 1 THEN
      TmpVal25% = 10 - CurVcr.RightDamage \ 10
      IF CurVcr.RightRace = 2 THEN
        TmpVal25% = 15 - CurVcr.RightDamage \ 10
      END IF
      IF TmpVal25% < 0 THEN
        TmpVal25% = 0
      END IF
      IF CurVcr.RightBeamCount > TmpVal25% THEN
        CurVcr.RightBeamCount = TmpVal25%
      END IF
      IF CurVcr.RightAmmo > TmpVal25% THEN
        CurVcr.RightAmmo = TmpVal25%
      END IF
      IF CurVcr.RightBeamType > TmpVal25% THEN
        CurVcr.RightBeamType = TmpVal25%
      END IF
    END IF
    IF Cfg.AllowFedCrewBonus = 1 THEN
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
    RecPos4& = TmpVal%
    RecPos& = (RecPos4& - 1&) * RecPos2& + 3&
    PUT #FileNum2%, RecPos&, CurVcr
    PUT #FileNum2%, 1&, TmpVal%
    PRINT GetLangStr$(420);
    SimCombatBattle CurVcr
    PrintHostLog ""
    SharedInt9%(Idx5%) = CurVcr.LeftShields
    SharedInt9%(Idx4%) = CurVcr.RightShields
    TmpVal26% = 0
    TmpVal27% = 0
    TmpVal28% = 0
    TmpVal29% = 0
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
      TmpVal28% = 1
      ShipOwn%(Idx5%) = 0
      CurShip.Owner = 0
      SharedInt8%(Idx5%) = 0
    ELSE
      IF CurVcr.LeftCrew < 1 THEN
        TmpVal26% = 1
        ShipOwn%(Idx5%) = CurVcr.RightRace
        CurShip.Owner = CurVcr.RightRace
        CurShip.Crew = 10
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      END IF
    END IF
    IF CurShip.Owner = 6 AND TmpVal28% = 0 AND TmpVal26% = 0 AND (CurVcr.RightDamage > 99 AND CurVcr.RightRace <> 2 OR CurVcr.RightDamage > 149 AND CurVcr.RightRace = 2) THEN
      LoadHullSpec CurShip.HullId
      CurShip.Neutronium = CurShip.Neutronium + TmpVal21%
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        CurShip.Neutronium = CurHull.MaxFuel
      END IF
      DO WHILE HostRand100% > 0 AND TmpVal16% > 0
        TmpVal16% = TmpVal16% - 1
        CurShip.Molybdenum = CurShip.Molybdenum + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal20% > 0
        TmpVal20% = TmpVal20% - 1
        CurShip.Tritanium = CurShip.Tritanium + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal19% > 0
        TmpVal19% = TmpVal19% - 1
        CurShip.Duranium = CurShip.Duranium + 1
      LOOP
      TmpStr$ = GetLangStr$(421) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(422)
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
      TmpVal29% = 1
      ShipOwn%(Idx4%) = 0
      CurShip.Owner = 0
      SharedInt8%(Idx4%) = 0
    ELSE
      IF CurVcr.RightCrew < 1 THEN
        TmpVal27% = 1
        ShipOwn%(Idx4%) = CurVcr.LeftRace
        CurShip.Owner = CurVcr.LeftRace
        CurShip.Crew = 10
        CurShip.Mission = 0
        CurShip.PrimaryEnemy = 0
      END IF
    END IF
    IF CurShip.Owner = 6 AND TmpVal29% = 0 AND TmpVal27% = 0 AND (CurVcr.LeftDamage > 99 AND CurVcr.LeftRace <> 2 OR CurVcr.LeftDamage > 149 AND CurVcr.LeftRace = 2) THEN
      LoadHullSpec CurShip.HullId
      CurShip.Neutronium = CurShip.Neutronium + TmpVal14%
      IF CurShip.Neutronium > CurHull.MaxFuel THEN
        CurShip.Neutronium = CurHull.MaxFuel
      END IF
      DO WHILE HostRand100% > 0 AND TmpVal11% > 0
        TmpVal11% = TmpVal11% - 1
        CurShip.Molybdenum = CurShip.Molybdenum + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal13% > 0
        TmpVal13% = TmpVal13% - 1
        CurShip.Tritanium = CurShip.Tritanium + 1
      LOOP
      DO WHILE HostRand100% > 0 AND TmpVal12% > 0
        TmpVal12% = TmpVal12% - 1
        CurShip.Duranium = CurShip.Duranium + 1
      LOOP
      TmpStr$ = GetLangStr$(423)
      TmpStr$ = TmpStr$ + GetLangStr$(268) + CurShip.ShipName + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(424)
      SendPlayerMsg 6, "s0", CurShip.ShipId, TmpStr$
    END IF
    CurBaseId% = CurVcr.RightId
    SaveShipRec
    GOSUB SubLoc17
  END IF
  RETURN
SubLoc17:
  IF TmpVal27% = 0 AND TmpVal26% = 0 AND TmpVal29% = 0 AND TmpVal28% = 0 THEN
    TmpStr$ = GetLangStr$(425)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(426)
    TmpStr$ = TmpStr$ + CurVcr.RightName + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(427)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
    TmpStr$ = GetLangStr$(428)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(429)
    TmpStr$ = TmpStr$ + CurVcr.LeftName + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
  END IF
  IF TmpVal28% = 1 THEN
    TmpStr$ = GetLangStr$(430)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(431)
    TmpStr$ = TmpStr$ + CurVcr.RightName + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.RightRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(432)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
    TmpStr$ = GetLangStr$(433)
    TmpStr$ = TmpStr$ + GetLangStr$(434) + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(435)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(437) + STR$(TmpVal8%) + " K.P." + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx4%, TmpStr$
    IF CurVcr.RightRace > 0 AND CurVcr.RightRace < 12 THEN
      SharedInt40%(CurVcr.RightRace) = SharedInt40%(CurVcr.RightRace) + TmpVal8%
      BufB&(CurVcr.RightRace, 2) = BufB&(CurVcr.RightRace, 2) + TmpVal9%
      BufB2&(CurVcr.RightRace, 2) = BufB2&(CurVcr.RightRace, 2) + TmpVal10%
    END IF
    SharedInt8%(Idx4%) = SharedInt8%(Idx4%) + 20
    IF SharedInt8%(Idx4%) > 25000 THEN
      SharedInt8%(Idx4%) = 25000
    END IF
    TmpStr$ = GetLangStr$(438)
    TmpStr$ = TmpStr$ + GetLangStr$(439)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx4%)) + " ," + STR$(ShipY%(Idx4%)) + " )" + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(440)
    TmpStr$ = TmpStr$ + CurVcr.LeftName + SharedVar2
    SharedInt27% = SharedInt27% + 1
    IF SharedInt27% <= 50 THEN
      SharedInt28%(SharedInt27%) = ShipX%(Idx4%)
      SharedInt29%(SharedInt27%) = ShipY%(Idx4%)
      FOR Idx8% = 1 TO 11
        IF CurVcr.LeftRace <> Idx8% AND CurVcr.RightRace <> Idx8% AND SharedInt15%(Idx8%) = 1 THEN
          SendPlayerMsg Idx8%, "x0", SharedInt27%, TmpStr$
        END IF
      NEXT Idx8%
    END IF
  END IF
  IF TmpVal29% = 1 THEN
    TmpStr$ = GetLangStr$(441)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(442)
    TmpStr$ = TmpStr$ + CurVcr.LeftName + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "a " + GetRaceName$(CurVcr.LeftRace, 3) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(443)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
    TmpStr$ = GetLangStr$(444)
    TmpStr$ = TmpStr$ + GetLangStr$(445) + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(446)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(447) + STR$(TmpVal15%) + " K.P." + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx5%, TmpStr$
    IF CurVcr.LeftRace > 0 AND CurVcr.RightRace < 12 THEN
      SharedInt40%(CurVcr.LeftRace) = SharedInt40%(CurVcr.LeftRace) + TmpVal15%
      BufB&(CurVcr.LeftRace, 2) = BufB&(CurVcr.LeftRace, 2) + TmpVal17%
      BufB2&(CurVcr.LeftRace, 2) = BufB2&(CurVcr.LeftRace, 2) + TmpVal18%
    END IF
    SharedInt8%(Idx5%) = SharedInt8%(Idx5%) + 20
    IF SharedInt8%(Idx5%) > 25000 THEN
      SharedInt8%(Idx5%) = 25000
    END IF
    TmpStr$ = GetLangStr$(448)
    TmpStr$ = TmpStr$ + GetLangStr$(449)
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(450)
    TmpStr$ = TmpStr$ + CurVcr.RightName + SharedVar2
    SharedInt27% = SharedInt27% + 1
    IF SharedInt27% <= 50 THEN
      SharedInt28%(SharedInt27%) = ShipX%(Idx4%)
      SharedInt29%(SharedInt27%) = ShipY%(Idx4%)
      FOR Idx8% = 1 TO 11
        IF CurVcr.LeftRace <> Idx8% AND CurVcr.RightRace <> Idx8% AND SharedInt15%(Idx8%) = 1 THEN
          SendPlayerMsg Idx8%, "x0", SharedInt27%, TmpStr$
        END IF
      NEXT Idx8%
    END IF
  END IF
  IF TmpVal26% = 1 THEN
    TmpStr$ = GetLangStr$(451)
    TmpStr$ = TmpStr$ + GetLangStr$(452) + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(453)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx4%, TmpStr$
    SharedInt8%(Idx4%) = SharedInt8%(Idx4%) + 40
    IF SharedInt8%(Idx4%) > 25000 THEN
      SharedInt8%(Idx4%) = 25000
    END IF
    TmpStr$ = GetLangStr$(454)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(455)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(456)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx4%, TmpStr$
  END IF
  IF TmpVal27% = 1 THEN
    TmpStr$ = GetLangStr$(457)
    TmpStr$ = TmpStr$ + GetLangStr$(458) + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(459)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.RightRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.LeftRace, "f0", Idx5%, TmpStr$
    SharedInt8%(Idx5%) = SharedInt8%(Idx5%) + 40
    IF SharedInt8%(Idx5%) > 25000 THEN
      SharedInt8%(Idx5%) = 25000
    END IF
    TmpStr$ = GetLangStr$(460)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.RightName) + " ID #" + STR$(Idx4%) + SharedVar2
    TmpStr$ = TmpStr$ + GetLangStr$(461)
    TmpStr$ = TmpStr$ + GetRaceName$(CurVcr.LeftRace, 3) + GetLangStr$(436)
    TmpStr$ = TmpStr$ + RTRIM$(CurVcr.LeftName) + " ID #" + STR$(Idx5%) + SharedVar2
    TmpStr$ = TmpStr$ + "(" + STR$(ShipX%(Idx5%)) + " ," + STR$(ShipY%(Idx5%)) + ")" + SharedVar2
    SendPlayerMsg CurVcr.RightRace, "f0", Idx5%, TmpStr$
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' RunMeteorImpacts - Generate small and large meteor impacts on random planets
' -----------------------------------------------------------------------------
SUB RunMeteorImpacts
  DIM RecPos&, RecPos2&, RecPos3&, RecPos4&, TmpSng!
  IF Cfg.SmallMeteorOdds > 0 THEN
    PRINT GetLangStr$(890)
    TmpSng! = Cfg.SmallMeteorOdds / 100!
    FOR Idx% = 1 TO 500
      IF RND < TmpSng! THEN
        CurPlanetId% = Idx%
        LoadPlanetRec
        RecPos& = 0&
        RecPos2& = 0&
        RecPos3& = 0&
        RecPos4& = 0&
        IF CurPlanet.CoreNeut < 257600 THEN
          RecPos& = VcrRandLookup%(INT(Cfg.SmallMinNeut), INT(Cfg.SmallMaxMoly))
        END IF
        IF CurPlanet.CoreDur < 349990 THEN
          RecPos2& = VcrRandLookup%(INT(Cfg.SmallMinDur), INT(Cfg.SmallMaxDur))
        END IF
        IF CurPlanet.CoreTrit < 320001 THEN
          RecPos3& = VcrRandLookup%(INT(Cfg.SmallMinTrit), INT(Cfg.SmallMaxTrit))
        END IF
        IF CurPlanet.CoreMoly < 120032 THEN
          RecPos4& = VcrRandLookup%(INT(Cfg.SmallMinMoly), INT(Cfg.SmallMaxMoly))
        END IF
        CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos&
        CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos2&
        CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos3&
        CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos4&
        TmpStr$ = GetLangStr$(891) + GetPlanetName$(Idx%) + CHR$(13)
        TmpStr$ = TmpStr$ + GetLangStr$(892)
        TmpStr$ = TmpStr$ + STR$(RecPos&) + GetLangStr$(893)
        TmpStr$ = TmpStr$ + STR$(RecPos2&) + GetLangStr$(894)
        TmpStr$ = TmpStr$ + STR$(RecPos3&) + GetLangStr$(895)
        TmpStr$ = TmpStr$ + STR$(RecPos4&) + GetLangStr$(896)
        SavePlanetRec
        IF SharedInt13%(Idx%) > 0 AND SharedInt13%(Idx%) < 12 AND Cfg.SendMeteorMsgs = 1 THEN
          SendPlayerMsg SharedInt13%(Idx%), "y0", Idx%, TmpStr$
        END IF
        PRINT "H";
      ELSE
        PRINT "m";
      END IF
    NEXT Idx%
    PRINT
  END IF
  IF Cfg.LargeMeteorCount > 0 THEN
    PRINT GetLangStr$(897)
    FOR Idx2% = 1 TO Cfg.LargeMeteorCount
      Idx% = RND * 499 + 1
      PRINT GetLangStr$(898) + STR$(Idx%) + GetLangStr$(899)
      CurPlanetId% = Idx%
      LoadPlanetRec
      RecPos& = 0&
      RecPos2& = 0&
      RecPos3& = 0&
      RecPos4& = 0&
      IF CurPlanet.CoreNeut < 257600 THEN
        RecPos& = VcrRandLookup%(INT(Cfg.LargeMinNeut), INT(Cfg.LargeMaxNeut))
      END IF
      IF CurPlanet.CoreDur < 349990 THEN
        RecPos2& = VcrRandLookup%(INT(Cfg.LargeMinDur), INT(Cfg.LargeMaxDur))
      END IF
      IF CurPlanet.CoreTrit < 320001 THEN
        RecPos3& = VcrRandLookup%(INT(Cfg.LargeMinTrit), INT(Cfg.LargeMaxTrit))
      END IF
      IF CurPlanet.CoreMoly < 120032 THEN
        RecPos4& = VcrRandLookup%(INT(Cfg.LargeMinMoly), INT(Cfg.LargeMaxMoly))
      END IF
      CurPlanet.CoreNeut = CurPlanet.CoreNeut + RecPos&
      CurPlanet.CoreDur = CurPlanet.CoreDur + RecPos2&
      CurPlanet.CoreTrit = CurPlanet.CoreTrit + RecPos3&
      CurPlanet.CoreMoly = CurPlanet.CoreMoly + RecPos4&
      TmpStr$ = GetLangStr$(900) + GetPlanetName$(Idx%) + SharedVar2
      TmpStr$ = TmpStr$ + GetLangStr$(901)
      TmpStr$ = TmpStr$ + STR$(RecPos&) + GetLangStr$(902)
      TmpStr$ = TmpStr$ + STR$(RecPos2&) + GetLangStr$(903)
      TmpStr$ = TmpStr$ + STR$(RecPos3&) + GetLangStr$(904)
      TmpStr$ = TmpStr$ + STR$(RecPos4&) + GetLangStr$(905)
      TmpStr2$ = GetLangStr$(906) + GetPlanetName$(Idx%) + CHR$(13)
      TmpStr2$ = TmpStr2$ + GetLangStr$(907) + STR$(Idx%) + " )" + SharedVar2
      TmpStr2$ = TmpStr2$ + CHR$(13)
      TmpStr2$ = TmpStr2$ + GetLangStr$(908)
      TmpStr2$ = TmpStr2$ + STR$(RecPos&) + GetLangStr$(909)
      TmpStr2$ = TmpStr2$ + STR$(RecPos2&) + GetLangStr$(910)
      TmpStr2$ = TmpStr2$ + STR$(RecPos3&) + GetLangStr$(911)
      TmpStr2$ = TmpStr2$ + STR$(RecPos4&) + GetLangStr$(912)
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
        IF Idx3% = SharedInt13%(Idx%) THEN
          IF Cfg.SendMeteorMsgs = 1 AND SharedInt15%(Idx3%) > 0 THEN
            SendPlayerMsg Idx3%, "y0", Idx%, TmpStr$
          END IF
        ELSEIF Cfg.SendMeteorMsgs = 1 AND SharedInt15%(Idx3%) > 0 THEN
          SendPlayerMsg Idx3%, "y0", Idx%, TmpStr2$
        END IF
      NEXT Idx3%
      SavePlanetRec
    NEXT Idx2%
  END IF
  PrintHostLog GetLangStr$(913)
  TmpVal% = RND * 100
  IF TmpVal% < Cfg.LargeMeteorOdds THEN
    Idx% = RND * 499 + 1
    PrintHostLog STR$(Idx%) + GetLangStr$(914)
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
    TmpStr$ = GetLangStr$(915) + GetPlanetName$(Idx%) + GetLangStr$(916)
    TmpStr$ = TmpStr$ + STR$(RecPos&) + GetLangStr$(917)
    TmpStr$ = TmpStr$ + STR$(RecPos3&) + GetLangStr$(918)
    TmpStr$ = TmpStr$ + STR$(RecPos2&) + GetLangStr$(919)
    TmpStr$ = TmpStr$ + STR$(RecPos4&) + GetLangStr$(920)
    TmpStr2$ = GetLangStr$(921) + GetPlanetName$(Idx%) + SharedVar2
    TmpStr2$ = TmpStr2$ + GetLangStr$(922) + STR$(Idx%) + " )" + SharedVar2
    TmpStr2$ = TmpStr2$ + SharedVar2 + GetLangStr$(923)
    TmpStr2$ = TmpStr2$ + STR$(RecPos&) + GetLangStr$(924)
    TmpStr2$ = TmpStr2$ + STR$(RecPos3&) + GetLangStr$(925)
    TmpStr2$ = TmpStr2$ + STR$(RecPos2&) + GetLangStr$(926)
    TmpStr2$ = TmpStr2$ + STR$(RecPos4&) + GetLangStr$(927)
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
      IF Idx3% = SharedInt13%(Idx%) THEN
        IF SharedInt15%(Idx3%) > 0 THEN
          SendPlayerMsg Idx3%, "y0", Idx%, TmpStr$
        END IF
      ELSEIF SharedInt15%(Idx3%) > 0 THEN
        SendPlayerMsg Idx3%, "y0", Idx%, TmpStr2$
      END IF
    NEXT Idx3%
    SavePlanetRec
  END IF
END SUB

' -----------------------------------------------------------------------------
' YesNoStr$ - Convert boolean flag to localized Yes/No string
' -----------------------------------------------------------------------------
FUNCTION YesNoStr$ (Arg%)
  IF Arg% = 0 THEN
    YesNoStr$ = GetLangStr$(777) + SharedVar2
  ELSE
    YesNoStr$ = GetLangStr$(778) + SharedVar2
  END IF
END FUNCTION
