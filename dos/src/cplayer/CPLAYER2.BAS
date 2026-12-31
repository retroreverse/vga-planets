' =============================================================================
' CPLAYER2.BAS - VGA Planets Computer Player Validation Helpers
'
' Range-checking and overflow logging helpers shared with CPLAYER.BAS.
' =============================================================================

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
  Pad136 AS STRING * 4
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
  Pad57 AS STRING * 8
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
  HullName AS STRING * 34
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
  Pad28 AS STRING * 38
END TYPE
TYPE BeamSpecRec
  BeamName AS STRING * 20
  CostCredits AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  Pad30 AS STRING * 6
END TYPE
TYPE TorpSpecRec
  TorpName AS STRING * 20
  TorpCost AS INTEGER
  TubeCost AS INTEGER
  CostTrit AS INTEGER
  CostDur AS INTEGER
  CostMoly AS INTEGER
  Mass AS INTEGER
  Pad32 AS STRING * 6
END TYPE
TYPE HostConfigRec
  RecycleRate AS INTEGER
  LargeMeteorOdds AS INTEGER
  AllowMines AS INTEGER
  AllowAlchemy AS INTEGER
  DeleteOldMsgs AS INTEGER
  Pad10 AS STRING * 326
END TYPE
DECLARE SUB WriteErrorLog (TextArg$)
DECLARE SUB ClampIntValue (Arg%)
DECLARE SUB ClampLongValue (LongArg&)
COMMON SHARED CurShipId%, UnusedSlot8%, UnusedSlot9%, UnusedSlot10%, CurBase AS BaseRec, CurShip AS ShipRec, OtherShip AS ShipRec, CurPlanet AS PlanetRec
COMMON SHARED CurHull AS HullSpecRec, CurEngine AS EngineSpecRec, CurBeam AS BeamSpecRec, CurTorp AS TorpSpecRec, UnusedSlot%, UnusedSlot2%, UnusedSlot3%, UnusedSlot4%
COMMON SHARED SharedInt%(), SharedInt2%(), SharedInt3%(), SharedInt4%(), SharedInt5%(), SharedInt6%(), UnusedSlot5 AS STRING * 92, SharedInt7%()
COMMON SHARED SharedInt8%(), SharedInt9%(), SharedInt10%(), SharedInt11%(), SharedInt12%(), SharedInt13%(), SharedInt14%(), SharedInt15%()
COMMON SHARED SharedInt16%(), HostCfg AS HostConfigRec, SharedInt17%(), SharedInt18%(), SharedInt19%(), SharedLong&(), SharedInt20%(), UnusedSlot11%
COMMON SHARED UnusedSlot12%, UnusedSlot13%, SharedLong2&(), SharedVar2() AS STRING * 25, SharedVar3() AS STRING * 25, SharedInt21%(), SharedInt22%(), SharedInt23%()
COMMON SHARED SharedInt24%(), SharedInt25%(), SharedInt26%(), UnusedSlot14%
  DIM SharedInt26%(105)
  DIM SharedInt25%(20, 11)
  DIM SharedInt22%(500)
  DIM SharedInt23%(500)
  DIM SharedInt24%(11)
  DIM SharedInt21%(11)
  DIM SharedInt%(20, 11)
  DIM SharedInt2%(500)
  DIM SharedInt3%(500)
  DIM SharedInt4%(500)
  DIM SharedInt5%(500)
  DIM SharedInt6%(500)
  DIM SharedInt7%(500)
  DIM SharedInt8%(500)
  DIM SharedInt9%(500)
  DIM SharedInt10%(500)
  DIM SharedInt11%(11)
  DIM SharedInt12%(11)
  DIM SharedInt13%(11)
  DIM SharedInt14%(11)
  DIM SharedInt15%(11)
  DIM SharedInt16%(11)
  DIM SharedInt17%(500)
  DIM SharedInt18%(500)
  DIM SharedLong&(500)
  DIM SharedInt19%(500)
  DIM SharedInt20%(500)
  DIM SharedLong2&(11, 11)
  DIM SharedVar2(11) AS STRING * 25
  DIM SharedVar3(11) AS STRING * 25

' -----------------------------------------------------------------------------
' ClampIntValue - Validate integer range and log overflow/underflow errors
' -----------------------------------------------------------------------------
SUB ClampIntValue (Arg%)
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
' ClampLongValue - Validate long integer range and log overflow/underflow errors
' -----------------------------------------------------------------------------
SUB ClampLongValue (LongArg&)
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
