' =============================================================================
' VCRNOP.BAS - VGA Planets Host 3.22.047 Headless Combat Simulator
'
' Runs deterministic VCR combat math without VGA graphics and writes battle
' recordings to VCR.HST.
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
DECLARE SUB ChargeLeftWeapons ()
DECLARE SUB ChargeRightWeapons ()
DECLARE SUB DamageLeftShip (Arg%, Arg2%)
DECLARE SUB DamageRightShip (Arg%, Arg2%)
DECLARE SUB SimCombatBattle (Param AS VcrRec)
DECLARE SUB FireLeftBeam (Arg%)
DECLARE SUB FireRightBeam (Arg%)
DECLARE SUB ClearLeftFighter ()
DECLARE SUB ClearRightFighter ()
DECLARE SUB LoadVcrBeamSpec (Arg%)
DECLARE SUB LoadVcrTorpSpec (Arg%)
DECLARE SUB UpdateVcrFighters ()
DECLARE SUB LaunchLeftFighter (Arg%)
DECLARE SUB LaunchRightFighter (Arg%)
DECLARE FUNCTION VcrRandLookup% (Arg%, Arg2%)
DECLARE SUB LoadVcrDataPath ()
DECLARE SUB VcrHitHook ()
DECLARE SUB VcrSyncHook (Arg%)
DECLARE SUB VcrStatusHook (Arg%, Arg2%)
DECLARE SUB FireLeftTorpedo ()
DECLARE SUB FireRightTorpedo ()
DECLARE SUB AppendVcrRecord (Arg%)
DECLARE SUB ResetVcrState ()
DIM SHARED SimVcr AS VcrRec, SimTorp AS TorpSpecRec, SimBeam AS BeamSpecRec, SimSeed&, ModInt11%, ModInt12%, ModInt13%, UnusedSlot7%
DIM SHARED ModInt14%(10), ModInt15%(10), ModInt16%(20), ModInt17%(20), ModInt18%(20), ModInt19%(20), ModInt20%(10), ModInt21%(10)
DIM SHARED ModInt22%, ModInt23%, VcrDataDir$

' -----------------------------------------------------------------------------
' ChargeLeftWeapons - Advance beam, torpedo, and bay charge timers for left ship
' -----------------------------------------------------------------------------
SUB ChargeLeftWeapons
  IF SimVcr.LeftBeamType > 0 THEN
    FOR Idx% = 1 TO SimVcr.LeftBeamType
      ModInt14%(Idx%) = ModInt14%(Idx%) + VcrRandLookup%(0, 1)
      IF ModInt14%(Idx%) > 100 THEN
        ModInt14%(Idx%) = 100
      END IF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' ChargeRightWeapons - Advance beam, torpedo, and bay charge timers for right ship
' -----------------------------------------------------------------------------
SUB ChargeRightWeapons
  IF SimVcr.RightBeamType > 0 THEN
    FOR Idx% = 1 TO SimVcr.RightBeamType
      ModInt15%(Idx%) = ModInt15%(Idx%) + VcrRandLookup%(0, 1)
      IF ModInt15%(Idx%) > 100 THEN
        ModInt15%(Idx%) = 100
      END IF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' DamageLeftShip - Apply shield, hull, and crew damage to the left ship
' -----------------------------------------------------------------------------
SUB DamageLeftShip (Arg%, Arg2%)
  TmpVal% = SimVcr.LeftShields
  TmpVal% = TmpVal% - Arg% / (SimVcr.BattleType + 1) * 80 - 1
  IF TmpVal% < 0 THEN
    SimVcr.LeftShields = 0
    TmpVal% = ABS(TmpVal%)
    SimVcr.LeftDamage = SimVcr.LeftDamage + TmpVal% / (SimVcr.BattleType + 1) * 80 + 1
    TmpVal% = 0
  END IF
  IF SimVcr.LeftShields = 0 THEN
    SimVcr.LeftCrew = SimVcr.LeftCrew - Arg2% / (SimVcr.BattleType + 1) * 80
    IF SimVcr.LeftCrew < 0 THEN
      SimVcr.LeftCrew = 0
    END IF
  END IF
  SimVcr.LeftShields = TmpVal%
END SUB

' -----------------------------------------------------------------------------
' DamageRightShip - Apply shield, hull, and crew damage to the right ship
' -----------------------------------------------------------------------------
SUB DamageRightShip (Arg%, Arg2%)
  TmpVal% = SimVcr.RightShields
  TmpVal% = TmpVal% - Arg% / (SimVcr.LeftMass + 1) * 80 - 1
  IF TmpVal% < 0 THEN
    SimVcr.RightShields = 0
    TmpVal% = ABS(TmpVal%)
    SimVcr.RightDamage = SimVcr.RightDamage + TmpVal% / (SimVcr.LeftMass + 1) * 80 + 1
    IF SimVcr.RightTemp = 1 AND SimVcr.RightHull > 0 AND Arg% > 1 THEN
      TmpVal2% = 10 - SimVcr.RightDamage \ 10
      IF SimVcr.RightHull > TmpVal2% THEN
        SimVcr.RightHull = TmpVal2%
      END IF
    END IF
    TmpVal% = 0
  END IF
  IF SimVcr.RightShields = 0 THEN
    IF SimVcr.RightTemp = 0 THEN
      SimVcr.RightCrew = SimVcr.RightCrew - Arg2% / (SimVcr.LeftMass + 1) * 80
    END IF
    IF SimVcr.RightCrew < 0 THEN
      SimVcr.RightCrew = 0
    END IF
  END IF
  SimVcr.RightShields = TmpVal%
END SUB

' -----------------------------------------------------------------------------
' SimCombatBattle - Execute headless tick-by-tick VCR combat simulation
' -----------------------------------------------------------------------------
SUB SimCombatBattle (Param AS VcrRec)
  SimVcr = Param
  ResetVcrState
  VcrHitHook
  TmpVal% = 0
  FOR Idx% = 1 TO 20
    ModInt17%(Idx%) = 0
    ModInt19%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 10
    ModInt14%(Idx%) = 0
    ModInt15%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 10
    ModInt20%(Idx%) = 0
    ModInt21%(Idx%) = 0
  NEXT Idx%
  IF SimVcr.LeftShields = 100 THEN
    FOR Idx% = 1 TO 10
      ModInt20%(Idx%) = 30
      ModInt14%(Idx%) = 100
    NEXT Idx%
  END IF
  IF SimVcr.RightShields = 100 THEN
    FOR Idx% = 1 TO 10
      ModInt21%(Idx%) = 30
      ModInt15%(Idx%) = 100
    NEXT Idx%
  END IF
  CurRow% = CSRLIN
  CurCol% = POS(0)
  TmpVal2% = 100
  TmpVal3% = 100
  IF SimVcr.LeftRace = 2 THEN
    TmpVal2% = 151
  END IF
  IF SimVcr.RightRace = 2 THEN
    TmpVal3% = 151
  END IF
  DO WHILE SimVcr.LeftDamage < TmpVal2% AND SimVcr.RightDamage < TmpVal3% AND (SimVcr.LeftCrew > 0 AND SimVcr.RightCrew > 0 OR SimVcr.RightTemp = 1) AND TmpVal% < 2000
    TmpVal% = TmpVal% + 1
    IF ModInt13% > 30 THEN
      ModInt11% = ModInt11% + 1
      IF SimVcr.RightTemp = 0 THEN
        ModInt12% = ModInt12% - 1
      END IF
    END IF
    VcrHitHook
    ModInt13% = ABS(ModInt11% - ModInt12%)
    IF SimVcr.LeftBeamType > 0 AND ModInt13% < 200 THEN
      FOR Idx% = 1 TO SimVcr.LeftBeamType
        TmpVal4% = VcrRandLookup%(1, 20)
        IF ModInt14%(Idx%) > 50 AND TmpVal4% < 7 THEN
          FireLeftBeam Idx%
        END IF
      NEXT Idx%
    END IF
    IF SimVcr.LeftBeamType > 0 THEN
      FOR Idx% = 1 TO SimVcr.LeftBeamType
        TmpVal4% = VcrRandLookup%(1, 20)
        IF ModInt14%(Idx%) > 40 AND TmpVal4% < 5 THEN
          LaunchLeftFighter Idx%
        END IF
      NEXT Idx%
    END IF
    IF SimVcr.RightBeamType > 0 THEN
      FOR Idx% = 1 TO SimVcr.RightBeamType
        TmpVal4% = VcrRandLookup%(1, 20)
        IF ModInt15%(Idx%) > 40 AND TmpVal4% < 5 THEN
          LaunchRightFighter Idx%
        END IF
      NEXT Idx%
    END IF
    IF SimVcr.RightBeamType > 0 AND ModInt13% < 200 THEN
      FOR Idx% = 1 TO SimVcr.RightBeamType
        TmpVal4% = VcrRandLookup%(1, 20)
        IF ModInt15%(Idx%) > 50 AND TmpVal4% < 7 THEN
          FireRightBeam Idx%
        END IF
      NEXT Idx%
    END IF
    IF ModInt13% < 300 AND SimVcr.LeftAmmo > 0 AND SimVcr.LeftTorpType > 0 THEN
      FOR Idx% = 1 TO SimVcr.LeftAmmo
        IF SimVcr.LeftTorpType > 0 THEN
          TmpVal4% = VcrRandLookup%(1, 17)
          IF ModInt20%(Idx%) > 40 OR ModInt20%(Idx%) > 30 AND SimVcr.LeftBays > TmpVal4% THEN
            SimVcr.LeftTorpType = SimVcr.LeftTorpType - 1
            ModInt20%(Idx%) = 0
            FireLeftTorpedo
          END IF
          ModInt20%(Idx%) = ModInt20%(Idx%) + 1
        END IF
      NEXT Idx%
    END IF
    IF ModInt13% < 300 AND SimVcr.RightAmmo > 0 AND SimVcr.RightTorpType > 0 THEN
      FOR Idx% = 1 TO SimVcr.RightAmmo
        IF SimVcr.RightTorpType > 0 THEN
          TmpVal4% = VcrRandLookup%(1, 17)
          IF ModInt21%(Idx%) > 40 OR ModInt21%(Idx%) > 30 AND SimVcr.RightBays > TmpVal4% THEN
            SimVcr.RightTorpType = SimVcr.RightTorpType - 1
            ModInt21%(Idx%) = 0
            FireRightTorpedo
          END IF
          ModInt21%(Idx%) = ModInt21%(Idx%) + 1
        END IF
      NEXT Idx%
    END IF
    IF SimVcr.LeftBeamCount > 0 THEN
      TmpVal4% = VcrRandLookup%(1, 20)
      IF SimVcr.LeftBeamCount >= TmpVal4% AND SimVcr.LeftTorpType > 0 THEN
        ClearLeftFighter
      END IF
    END IF
    IF SimVcr.RightBeamCount > 0 THEN
      TmpVal4% = VcrRandLookup%(1, 20)
      IF SimVcr.RightBeamCount >= TmpVal4% AND SimVcr.RightTorpType > 0 THEN
        ClearRightFighter
      END IF
    END IF
    IF SimVcr.LeftBeamCount > 0 OR SimVcr.RightBeamCount > 0 THEN
      UpdateVcrFighters
    END IF
    ChargeLeftWeapons
    ChargeRightWeapons
    IF TmpVal% MOD 10 = 0 THEN
      TmpVal5% = TmpVal5% + 1
      IF TmpVal5% > 3 THEN
        TmpVal5% = 0
      END IF
      SELECT CASE TmpVal5%
      CASE 0
        TmpStr$ = "\"
      CASE 1
        TmpStr$ = "|"
      CASE 2
        TmpStr$ = "/"
      CASE 3
        TmpStr$ = "-"
      END SELECT
      LOCATE CurRow%, CurCol%
      PRINT TmpStr$;
    END IF
  LOOP
  FOR Idx% = 1 TO 20
    IF SimVcr.LeftBeamCount > 0 AND ModInt17%(Idx%) > 0 THEN
      SimVcr.LeftTorpType = SimVcr.LeftTorpType + 1
    END IF
    IF SimVcr.RightBeamCount > 0 AND ModInt19%(Idx%) > 0 THEN
      SimVcr.RightTorpType = SimVcr.RightTorpType + 1
    END IF
  NEXT Idx%
  VcrHitHook
  Param = SimVcr
END SUB

' -----------------------------------------------------------------------------
' FireLeftBeam - Fire a charged beam weapon from the left ship
' -----------------------------------------------------------------------------
SUB FireLeftBeam (Arg%)
  LoadVcrBeamSpec SimVcr.LeftHull
  TmpVal% = SimBeam.DamagePower * (ModInt14%(Arg%) / 100!)
  TmpVal2% = SimBeam.KillPower * (ModInt14%(Arg%) / 100!)
  IF SimVcr.LeftRace = 5 THEN
    TmpVal2% = 3 * TmpVal2%
  END IF
  DamageRightShip TmpVal%, TmpVal2%
  ModInt14%(Arg%) = 0
  VcrHitHook
END SUB

' -----------------------------------------------------------------------------
' FireRightBeam - Fire a charged beam weapon from the right ship
' -----------------------------------------------------------------------------
SUB FireRightBeam (Arg%)
  LoadVcrBeamSpec SimVcr.RightHull
  TmpVal% = SimBeam.DamagePower * (ModInt15%(Arg%) / 100!)
  TmpVal2% = SimBeam.KillPower * (ModInt15%(Arg%) / 100!)
  IF SimVcr.RightRace = 5 THEN
    TmpVal2% = 3 * TmpVal2%
  END IF
  DamageLeftShip TmpVal%, TmpVal2%
  ModInt15%(Arg%) = 0
  VcrHitHook
END SUB

' -----------------------------------------------------------------------------
' ClearLeftFighter - Clear left carrier fighter slot state
' -----------------------------------------------------------------------------
SUB ClearLeftFighter
  DO WHILE TmpVal% < 20 AND TmpVal2% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% = 9 THEN
      TmpVal% = 10
    END IF
    IF ModInt17%(TmpVal%) = 0 THEN
      SimVcr.LeftTorpType = SimVcr.LeftTorpType - 1
      ModInt17%(TmpVal%) = 1
      ModInt16%(TmpVal%) = ModInt11%
      TmpVal2% = 1
      TmpVal3% = TmpVal% * 8 + 20
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' ClearRightFighter - Clear right carrier fighter slot state
' -----------------------------------------------------------------------------
SUB ClearRightFighter
  DO WHILE TmpVal% < 20 AND TmpVal2% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% = 9 THEN
      TmpVal% = 10
    END IF
    IF ModInt19%(TmpVal%) = 0 THEN
      SimVcr.RightTorpType = SimVcr.RightTorpType - 1
      ModInt19%(TmpVal%) = 1
      ModInt18%(TmpVal%) = ModInt12%
      TmpVal2% = 1
      TmpVal3% = TmpVal% * 8 + 20
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' LoadVcrBeamSpec - Read beam weapon specification for VCR simulation
' -----------------------------------------------------------------------------
SUB LoadVcrBeamSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN
    EXIT SUB
  END IF
  TmpVal% = 36
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  TmpVal3% = ModInt22%
  GET #TmpVal3%, TmpVal2%, SimBeam
END SUB

' -----------------------------------------------------------------------------
' LoadVcrTorpSpec - Read torpedo specification for VCR simulation
' -----------------------------------------------------------------------------
SUB LoadVcrTorpSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN
    EXIT SUB
  END IF
  TmpVal% = 38
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  TmpVal3% = ModInt23%
  GET #TmpVal3%, TmpVal2%, SimTorp
END SUB

' -----------------------------------------------------------------------------
' UpdateVcrFighters - Move active fighters and resolve fighter combat/intercepts
' -----------------------------------------------------------------------------
SUB UpdateVcrFighters
  FOR Idx% = 1 TO 20
    IF ModInt17%(Idx%) = 1 THEN
      IF ModInt12% + 10 < ModInt16%(Idx%) THEN
        ModInt17%(Idx%) = 2
      END IF
    END IF
    IF ModInt19%(Idx%) = 1 THEN
      IF ModInt11% - 10 > ModInt18%(Idx%) THEN
        ModInt19%(Idx%) = 2
      END IF
    END IF
    IF ModInt17%(Idx%) = 2 THEN
      IF ModInt16%(Idx%) < ModInt11% THEN
        ModInt17%(Idx%) = 0
        SimVcr.LeftTorpType = SimVcr.LeftTorpType + 1
      END IF
    END IF
    IF ModInt19%(Idx%) = 2 THEN
      IF ModInt18%(Idx%) > ModInt12% THEN
        ModInt19%(Idx%) = 0
        SimVcr.RightTorpType = SimVcr.RightTorpType + 1
      END IF
    END IF
    IF ModInt17%(Idx%) = 1 THEN
      ModInt16%(Idx%) = ModInt16%(Idx%) + 4
    END IF
    IF ModInt17%(Idx%) = 2 THEN
      ModInt16%(Idx%) = ModInt16%(Idx%) - 4
    END IF
    IF ModInt19%(Idx%) = 1 THEN
      ModInt18%(Idx%) = ModInt18%(Idx%) - 4
    END IF
    IF ModInt19%(Idx%) = 2 THEN
      ModInt18%(Idx%) = ModInt18%(Idx%) + 4
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 20
    IF ModInt17%(Idx%) = 1 AND ABS(ModInt16%(Idx%) - ModInt12%) < 20 THEN
      DamageRightShip 2, 2
    END IF
    IF ModInt19%(Idx%) = 1 AND ABS(ModInt18%(Idx%) - ModInt11%) < 20 THEN
      DamageLeftShip 2, 2
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 20
    IF ModInt17%(Idx%) > 0 THEN
      FOR Idx2% = 1 TO 20
        IF ModInt19%(Idx2%) > 0 AND ModInt16%(Idx%) = ModInt18%(Idx2%) THEN
          TmpVal% = VcrRandLookup%(1, 200)
          IF TmpVal% < 100 THEN
            ModInt17%(Idx%) = 0
          ELSE
            ModInt19%(Idx2%) = 0
          END IF
        END IF
      NEXT Idx2%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' LaunchLeftFighter - Launch a fighter from the left carrier bay
' -----------------------------------------------------------------------------
SUB LaunchLeftFighter (Arg%)
  TmpVal% = 0
  TmpVal2% = 600
  FOR Idx% = 1 TO 20
    IF ModInt19%(Idx%) > 0 THEN
      TmpVal3% = ABS(ModInt11% - ModInt18%(Idx%))
      IF TmpVal2% > TmpVal3% THEN
        TmpVal% = Idx%
        TmpVal2% = TmpVal3%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 0 THEN
    IF ModInt19%(TmpVal%) > 0 THEN
      TmpVal4% = TmpVal% * 8 + 20
      ModInt14%(Arg%) = 0
      ModInt19%(TmpVal%) = 0
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' LaunchRightFighter - Launch a fighter from the right carrier bay
' -----------------------------------------------------------------------------
SUB LaunchRightFighter (Arg%)
  TmpVal% = 0
  TmpVal2% = 600
  FOR Idx% = 1 TO 20
    IF ModInt17%(Idx%) > 0 THEN
      TmpVal3% = ABS(ModInt12% - ModInt16%(Idx%))
      IF TmpVal2% > TmpVal3% THEN
        TmpVal% = Idx%
        TmpVal2% = TmpVal3%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 0 THEN
    IF ModInt17%(TmpVal%) > 0 THEN
      TmpVal4% = TmpVal% * 8 + 20
      ModInt15%(Arg%) = 0
      ModInt17%(TmpVal%) = 0
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' VcrRandLookup% - Return deterministic pseudo-random table entry for VCR
' -----------------------------------------------------------------------------
FUNCTION VcrRandLookup% (Arg%, Arg2%)
  STATIC ModInt24%, ModLong5&()
  DIM RecPos&
  IF ModInt24% = 0 THEN
    ModInt24% = 1
    DIM ModLong5&(119)
    ModLong5&(1) = 411&
    ModLong5&(2) = 357&
    ModLong5&(3) = 534&
    ModLong5&(4) = 387&
    ModLong5&(5) = 227&
    ModLong5&(6) = 197&
    ModLong5&(7) = 406&
    ModLong5&(8) = 449&
    ModLong5&(9) = 728&
    ModLong5&(10) = 39&
    ModLong5&(11) = 467&
    ModLong5&(12) = 133&
    ModLong5&(13) = 708&
    ModLong5&(14) = 893&
    ModLong5&(15) = 7&
    ModLong5&(16) = 693&
    ModLong5&(17) = 760&
    ModLong5&(18) = 826&
    ModLong5&(19) = 43&
    ModLong5&(20) = 154&
    ModLong5&(21) = 495&
    ModLong5&(22) = 632&
    ModLong5&(23) = 776&
    ModLong5&(24) = 866&
    ModLong5&(25) = 523&
    ModLong5&(26) = 468&
    ModLong5&(27) = 660&
    ModLong5&(28) = 327&
    ModLong5&(29) = 40&
    ModLong5&(30) = 367&
    ModLong5&(31) = 625&
    ModLong5&(32) = 607&
    ModLong5&(33) = 879&
    ModLong5&(34) = 280&
    ModLong5&(35) = 616&
    ModLong5&(36) = 580&
    ModLong5&(37) = 252&
    ModLong5&(38) = 604&
    ModLong5&(39) = 288&
    ModLong5&(40) = 665&
    ModLong5&(41) = 152&
    ModLong5&(42) = 12&
    ModLong5&(43) = 984&
    ModLong5&(44) = 782&
    ModLong5&(45) = 809&
    ModLong5&(46) = 57&
    ModLong5&(47) = 361&
    ModLong5&(48) = 459&
    ModLong5&(49) = 882&
    ModLong5&(50) = 138&
    ModLong5&(51) = 985&
    ModLong5&(52) = 764&
    ModLong5&(53) = 817&
    ModLong5&(54) = 752&
    ModLong5&(55) = 239&
    ModLong5&(56) = 958&
    ModLong5&(57) = 789&
    ModLong5&(58) = 682&
    ModLong5&(59) = 43&
    ModLong5&(60) = 712&
    ModLong5&(61) = 539&
    ModLong5&(62) = 243&
    ModLong5&(63) = 427&
    ModLong5&(64) = 867&
    ModLong5&(65) = 751&
    ModLong5&(66) = 166&
    ModLong5&(67) = 122&
    ModLong5&(68) = 572&
    ModLong5&(69) = 779&
    ModLong5&(70) = 955&
    ModLong5&(71) = 562&
    ModLong5&(72) = 870&
    ModLong5&(73) = 513&
    ModLong5&(74) = 622&
    ModLong5&(75) = 638&
    ModLong5&(76) = 357&
    ModLong5&(77) = 128&
    ModLong5&(78) = 43&
    ModLong5&(79) = 730&
    ModLong5&(80) = 223&
    ModLong5&(81) = 575&
    ModLong5&(82) = 280&
    ModLong5&(83) = 471&
    ModLong5&(84) = 262&
    ModLong5&(85) = 426&
    ModLong5&(86) = 765&
    ModLong5&(87) = 989&
    ModLong5&(88) = 945&
    ModLong5&(89) = 878&
    ModLong5&(90) = 562&
    ModLong5&(91) = 439&
    ModLong5&(92) = 582&
    ModLong5&(93) = 707&
    ModLong5&(94) = 730&
    ModLong5&(95) = 269&
    ModLong5&(96) = 269&
    ModLong5&(97) = 350&
    ModLong5&(98) = 837&
    ModLong5&(99) = 900&
    ModLong5&(90) = 840&
    ModLong5&(91) = 550&
    ModLong5&(92) = 9&
    ModLong5&(93) = 139&
    ModLong5&(94) = 566&
    ModLong5&(95) = 323&
    ModLong5&(96) = 608&
    ModLong5&(97) = 760&
    ModLong5&(98) = 208&
    ModLong5&(99) = 306&
    ModLong5&(100) = 604&
    ModLong5&(101) = 100&
    ModLong5&(102) = 121&
    ModLong5&(103) = 303&
    ModLong5&(104) = 699&
    ModLong5&(105) = 448&
    ModLong5&(106) = 918&
    ModLong5&(107) = 609&
    ModLong5&(108) = 103&
    ModLong5&(109) = 803&
    ModLong5&(110) = 706&
    ModLong5&(111) = 132&
    ModLong5&(112) = 612&
    ModLong5&(113) = 439&
    ModLong5&(114) = 696&
    ModLong5&(115) = 33&
    ModLong5&(116) = 395&
    ModLong5&(117) = 312&
    ModLong5&(118) = 167&
    ModLong5&(119) = 741&
  END IF
  SimSeed& = SimSeed& + 1&
  IF SimSeed& > 119& THEN
    SimSeed& = 1&
  END IF
  RecPos2& = Arg%
  RecPos& = Arg2%
  VcrRandLookup% = INT((RecPos& - RecPos2&) * ModLong5&(SimSeed&) / 1000# + .5# + RecPos2&)
END FUNCTION

' -----------------------------------------------------------------------------
' LoadVcrDataPath - Read data directory path from PATH.DAT
' -----------------------------------------------------------------------------
SUB LoadVcrDataPath
  DIM FixedBuf AS STRING * 1
  FileNum% = FREEFILE
  OPEN "PATH.DAT" FOR BINARY AS #FileNum%
  IF LOF(FileNum%) > 0& THEN
    FOR Idx% = 1 TO LOF(FileNum%)
      GET #FileNum%,, FixedBuf
      VcrDataDir$ = VcrDataDir$ + FixedBuf
    NEXT Idx%
  END IF
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' VcrHitHook - Minimal hook called on weapon impact
' -----------------------------------------------------------------------------
SUB VcrHitHook
  ModInt13% = ABS(ModInt11% - ModInt12%)
END SUB

' -----------------------------------------------------------------------------
' VcrSyncHook - Empty hook in combat loop
' -----------------------------------------------------------------------------
SUB VcrSyncHook (Arg%)
END SUB

' -----------------------------------------------------------------------------
' VcrStatusHook - Minimal status update hook in headless VCR
' -----------------------------------------------------------------------------
SUB VcrStatusHook (Arg%, Arg2%)
  ModInt22% = Arg%
  ModInt23% = Arg2%
END SUB

' -----------------------------------------------------------------------------
' FireLeftTorpedo - Fire a torpedo from the left ship and resolve hit/miss
' -----------------------------------------------------------------------------
SUB FireLeftTorpedo
  TmpVal% = VcrRandLookup%(1, 100)
  IF TmpVal% >= 35 THEN
    LoadVcrTorpSpec SimVcr.LeftBays
    DamageRightShip SimTorp.DamagePower * 2, SimTorp.KillPower * 2
  END IF
  VcrHitHook
END SUB

' -----------------------------------------------------------------------------
' FireRightTorpedo - Fire a torpedo from the right ship and resolve hit/miss
' -----------------------------------------------------------------------------
SUB FireRightTorpedo
  TmpVal% = VcrRandLookup%(1, 100)
  IF TmpVal% >= 35 THEN
    LoadVcrTorpSpec SimVcr.RightBays
    DamageLeftShip SimTorp.DamagePower * 2, SimTorp.KillPower * 2
  END IF
  VcrHitHook
END SUB

' -----------------------------------------------------------------------------
' AppendVcrRecord - Append battle record to VCR.HST
' -----------------------------------------------------------------------------
SUB AppendVcrRecord (Arg%)
  DIM RecPos&, RecPos2&, RecPos3&
  IF Arg% < 1 THEN
    EXIT SUB
  END IF
  RecPos& = 100&
  RecPos2& = Arg%
  FileNum% = FREEFILE
  OPEN VcrDataDir$ + "VCR.HST" FOR BINARY AS #FileNum%
  RecPos3& = (RecPos2& - 1&) * RecPos& + 3&
  GET #FileNum%, RecPos3&, SimVcr
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' ResetVcrState - Reset weapon charge arrays and fighter slots before battle
' -----------------------------------------------------------------------------
SUB ResetVcrState
  SimSeed& = SimVcr.Seed
  ModInt11% = 30
  IF SimVcr.RightTemp = 0 THEN
    ModInt12% = 610
  ELSE
    ModInt12% = 570
  END IF
  TmpVal% = 100 - SimVcr.LeftDamage
  TmpVal2% = 100 - SimVcr.RightDamage
  IF SimVcr.LeftShields > TmpVal% THEN
    SimVcr.LeftShields = TmpVal%
  END IF
  IF SimVcr.RightShields > TmpVal2% THEN
    SimVcr.RightShields = TmpVal2%
  END IF
  IF SimVcr.LeftBeamType = 0 AND SimVcr.LeftAmmo = 0 AND SimVcr.LeftBeamCount = 0 THEN
    SimVcr.LeftShields = 0
  END IF
  IF SimVcr.RightTemp = 0 AND SimVcr.RightBeamType = 0 AND SimVcr.RightAmmo = 0 AND SimVcr.RightBeamCount = 0 THEN
    SimVcr.RightShields = 0
  END IF
  IF SimVcr.RightTemp = 1 AND SimVcr.RightCrew < 1 THEN
    SimVcr.RightShields = 0
  END IF
END SUB
