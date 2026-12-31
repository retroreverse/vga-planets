' =============================================================================
' MMOUSE.BAS - DOS INT 33h Mouse Driver Interface for MASTER
'
' Thin BASIC PDS 7.1 wrapper around INTERRUPT &H33 for map cursor control.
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
  BuildBase AS INTEGER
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
  Pad75 AS STRING * 32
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
TYPE HullSpecRec
  HullName AS STRING * 40
  MaxFuel AS INTEGER
  MaxCrew AS INTEGER
  Pad44 AS STRING * 6
  MaxCargo AS INTEGER
  MaxBays AS INTEGER
  MaxTorps AS INTEGER
  MaxBeams AS INTEGER
  Pad58 AS STRING * 2
END TYPE
TYPE RefDataRec
  ScenarioActive AS INTEGER
  MasterOption AS INTEGER
  HomeworldId(0 TO 11) AS INTEGER
  TantalusCount(0 TO 11) AS INTEGER
  Pad52 AS STRING * 4
  OldEmpireRace AS INTEGER
  Pad58 AS STRING * 108
END TYPE
DEFINT A-Z
DECLARE SUB MouseInt (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE SUB INTERRUPT (N%, I AS RegType, O AS RegType)
COMMON SHARED MousePresent%

' -----------------------------------------------------------------------------
' MouseInt - Invoke DOS INT 33h mouse driver with AX/BX/CX/DX registers
' -----------------------------------------------------------------------------
SUB MouseInt (Arg%, Arg2%, Arg3%, Arg4%) STATIC
  DIM ModVar AS RegType
  IF ModInt29% = 0 THEN
    DEF SEG = 0
    ModLong8& = PEEK(207) * 256& + PEEK(206)
    ModLong9& = PEEK(205) * 256& + PEEK(204)
    DEF SEG = ModLong8&
    IF ModLong8& = 0& AND ModLong9& = 0& OR PEEK(ModLong9&) = 207 THEN
      MousePresent% = 0
      ModInt29% = -1
      DEF SEG
    END IF
  END IF
  IF MousePresent% = 0 AND ModInt29% = -1 THEN
    EXIT SUB
  END IF
  ModVar.ax = Arg%
  ModVar.bx = Arg2%
  ModVar.cx = Arg3%
  ModVar.dx = Arg4%
  INTERRUPT 51, ModVar, ModVar
  Arg% = ModVar.ax
  Arg2% = ModVar.bx
  Arg3% = ModVar.cx
  Arg4% = ModVar.dx
  IF ModInt29% THEN EXIT SUB
  IF Arg% AND NOT ModInt29% THEN
    MousePresent% = -1
    DEF SEG
  END IF
  ModInt29% = -1
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' MouseHide - Hide the mouse cursor (INT 33h AX=2)
' -----------------------------------------------------------------------------
SUB MouseHide
  MouseInt 2, 0, 0, 0
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseInit - Reset mouse driver and return presence and button count (AX=0)
' -----------------------------------------------------------------------------
SUB MouseInit (Arg%, Arg2%) STATIC
  IF Arg% > 100 THEN
    Arg% = 100
  END IF
  IF Arg2% > 100 THEN
    Arg2% = 100
  END IF
  ModInt30% = Arg% * 5 \ 2
  ModInt31% = Arg2% * 8
  MouseInt 15, 0, ModInt30%, ModInt31%
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' MouseShow - Show the mouse cursor (INT 33h AX=1)
' -----------------------------------------------------------------------------
SUB MouseShow
  MouseInt 0, 0, 0, 0
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetPage - Set mouse cursor display page (INT 33h AX=1Dh)
' -----------------------------------------------------------------------------
SUB MouseSetPage (Arg%) STATIC
  Arg% = 0
  MouseInt Arg%, 0, 0, 0
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseGetPress - Query button press count and position (INT 33h AX=5)
' -----------------------------------------------------------------------------
SUB MouseGetPress (Arg%, Arg2%, Arg3%) STATIC
  ModInt32% = 6
  Arg% = 0
  MouseInt ModInt32%, Arg%, Arg2%, Arg3%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetPos - Move mouse cursor to (X,Y) coordinates (INT 33h AX=4)
' -----------------------------------------------------------------------------
SUB MouseSetPos (Arg%, Arg2%) STATIC
  MouseInt 11, 0, Arg%, Arg2%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetBounds - Set horizontal and vertical cursor limits (AX=7, AX=8)
' -----------------------------------------------------------------------------
SUB MouseSetBounds (Arg%, Arg2%, Arg3%, Arg4%) STATIC
  MouseInt 3, ModInt33%, Arg3%, Arg4%
  Arg% = (ModInt33% AND 1) <> 0
  Arg2% = (ModInt33% AND 2) <> 0
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseGetStatus - Read current mouse button state and (X,Y) position (AX=3)
' -----------------------------------------------------------------------------
SUB MouseGetStatus (Arg%, Arg2%, Arg3%) STATIC
  ModInt34% = 5
  ModLong10& = 0&
  MouseInt ModInt34%, Arg%, Arg2%, Arg3%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseGetRelease - Query button release count and position (INT 33h AX=6)
' -----------------------------------------------------------------------------
SUB MouseGetRelease (Arg%, Arg2%, Arg3%) STATIC
  ModInt35% = 5
  Arg% = 1
  MouseInt ModInt35%, Arg%, Arg2%, Arg3%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseGetMotion - Read relative mouse mickey deltas (INT 33h AX=0Bh)
' -----------------------------------------------------------------------------
SUB MouseGetMotion (Arg%, Arg2%) STATIC
  MouseInt 4, 0, Arg%, Arg2%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetSpeed - Set horizontal and vertical mickey-to-pixel ratios (AX=0Fh)
' -----------------------------------------------------------------------------
SUB MouseSetSpeed (Arg%, Arg2%, Arg3%, Arg4%) STATIC
  MouseInt 7, 0, Arg%, Arg3%
  MouseInt 8, 0, Arg2%, Arg4%
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetThreshold - Set double-speed threshold and sensitivity (AX=13h)
' -----------------------------------------------------------------------------
SUB MouseSetThreshold (Arg%, Arg2%, Arg3%) STATIC
  ModInt36% = 6
  Arg% = 1
  MouseInt ModInt36%, Arg%, Arg2%, Arg3%
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' MouseShowAlt - Show mouse cursor wrapper (INT 33h AX=1)
' -----------------------------------------------------------------------------
SUB MouseShowAlt
  MouseInt 1, 0, 0, 0
END SUB

DEFINT A-Z
' -----------------------------------------------------------------------------
' MouseSetCursor - Configure mouse cursor visibility/mode
' -----------------------------------------------------------------------------
SUB MouseSetCursor (Arg%) STATIC
  MouseInt 19, 0, 0, Arg%
END SUB
