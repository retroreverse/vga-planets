' =============================================================================
' VCR.BAS - VGA Planets Visual Combat Recorder (VCR) Playback Engine
'
' Replays deterministic ship-to-ship and ship-to-planet battles from VCR*.DAT
' in 640x480 16-color VGA graphics (SCREEN 12).
' =============================================================================

TYPE TorpSpecRec
  TorpName AS STRING * 20
  TorpCost AS INTEGER
  Pad22 AS STRING * 12
  KillPower AS INTEGER
  DamagePower AS INTEGER
END TYPE
TYPE BeamSpecRec
  BeamName AS STRING * 20
  Pad20 AS STRING * 12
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
TYPE PicRec
  PicId AS INTEGER
  PicData AS STRING * 5328
END TYPE
DECLARE SUB DestroyShipAnim (Arg%)
DECLARE SUB ChargeLeftWeapons ()
DECLARE SUB ChargeRightWeapons ()
DECLARE SUB DamageLeftShip (Arg%, Arg2%)
DECLARE SUB DamageRightShip (Arg%, Arg2%)
DECLARE SUB FireLeftBeam (Arg%)
DECLARE SUB FireRightBeam (Arg%)
DECLARE SUB DelayLoop ()
DECLARE SUB EraseShipSprites ()
DECLARE SUB DrawVectorText (TextArg$, Arg%, Arg2%)
DECLARE SUB DrawLeftFighters ()
DECLARE SUB DrawRightFighters ()
DECLARE SUB DrawHudMessage (TextArg$)
DECLARE SUB UpdateStatusBars (Arg%, Arg2%)
DECLARE SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
DECLARE SUB LoadBeamSpec (Arg%)
DECLARE SUB LoadTorpSpec (Arg%)
DECLARE SUB UpdateFighters ()
DECLARE SUB SelectBattleMenu ()
DECLARE FUNCTION NextVcrRand% ()
DECLARE SUB LaunchLeftFighter (Arg%)
DECLARE SUB LaunchRightFighter (Arg%)
DECLARE SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
DECLARE FUNCTION ScaleDistX% (Arg%, Arg2%)
DECLARE FUNCTION VcrRandLookup% (Arg%, Arg2%)
DECLARE SUB ShowHelpScreen (Arg%, Arg2%)
DECLARE SUB InitVcrDisplay ()
DECLARE SUB SetupDemoBattle ()
DECLARE SUB PlayCombatSim ()
DECLARE SUB DrawStarfield ()
DECLARE SUB DrawExplosion ()
DECLARE SUB SyncHook (Arg%)
DECLARE SUB FireLeftTorpedo ()
DECLARE SUB FireRightTorpedo ()
DECLARE SUB DrawBattleHud ()
DECLARE SUB ResetBattleState ()
COMMON SHARED CurTorp AS TorpSpecRec, CurBeam AS BeamSpecRec, RandSeed&, SharedLong&(), SharedInt%(), SharedInt2%(), SharedInt3%(), SharedInt4%()
COMMON SHARED CurVcr AS VcrRec, SharedInt5%, SharedInt6%, SharedInt7%, SharedInt8%, SharedInt9%, SharedInt10%, SharedInt11%
COMMON SHARED SharedInt12%(), SharedInt13%(), SharedInt14%(), SharedInt15%(), SharedInt16%(), SharedInt17%(), SharedInt18%(), SharedInt19%()
COMMON SHARED SharedInt20%, GameDir$
  DIM ModVar AS STRING * 1
  DIM SharedInt16%(10)
  DIM SharedInt17%(10)
  DIM SharedInt18%(10)
  DIM SharedInt19%(10)
  DIM SharedInt12%(20)
  DIM SharedInt13%(20)
  DIM SharedInt14%(20)
  DIM SharedInt15%(20)
  DIM SharedLong&(16)
  DIM SharedInt%(96, 3)
  DIM SharedInt2%(96, 16)
  DIM SharedInt3%(15, 3)
  DIM SharedInt4%(5, 3)
  STACK 8000&
  ModInt% = FREEFILE
  OPEN "PATH.DAT" FOR BINARY AS #ModInt%
  IF LOF(ModInt%) > 0& THEN
    FOR ModInt2% = 1 TO LOF(ModInt%)
      GET #ModInt%,, ModVar
      GameDir$ = GameDir$ + ModVar
    NEXT ModInt2%
  END IF
  CLOSE #ModInt%
  OPEN GameDir$ + "VCRINIT.TMP" FOR BINARY AS #ModInt%
  GET #ModInt%, 1&, SharedInt20%
  GET #ModInt%, 3&, ModInt3%
  CLOSE #ModInt%
  IF ModInt3% <> 667 THEN
    RUN "planets"
  END IF
  SCREEN 12
  FOR ModInt2% = 1 TO 15
    FOR ModInt4% = 1 TO 3
      READ SharedInt3%(ModInt2%, ModInt4%)
    NEXT ModInt4%
    ModLong& = SharedInt3%(ModInt2%, 1)
    ModLong2& = SharedInt3%(ModInt2%, 2)
    ModLong3& = SharedInt3%(ModInt2%, 3)
    ModLong4& = ModLong2& * 65536 + ModLong3& * 256& + ModLong&
    PALETTE ModInt2%, ModLong4&
  NEXT ModInt2%
  ModLong& = SharedInt3%(10, 1)
  ModLong2& = SharedInt3%(10, 2)
  ModLong3& = SharedInt3%(10, 3)
  ModLong4& = ModLong2& * 65536 + ModLong3& * 256& + ModLong&
  PALETTE 11, ModLong4&
  ModStr$ = "TECH.MOF"
  DrawHudMessage ModStr$
  DO
    SelectBattleMenu
    PlayCombatSim
  LOOP
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 0,0,0
  DATA 37,3,18
  DATA 42,42,42
  DATA 20,22,19
  DATA 0,62,0
  DATA 12,12,55
  DATA 17,17,17
  DATA 58,0,0
  DATA 11,11,11
  DATA 60,0,59
  DATA 57,57,57

' -----------------------------------------------------------------------------
' DestroyShipAnim - Animate ship explosion and sound effect when a combatant dies
' -----------------------------------------------------------------------------
SUB DestroyShipAnim (Arg%)
  DIM ArrA%(80)
  DIM BufB%(80)
  DIM ArrA2%(80)
  DIM ArrA3%(80)
  DelayLoop
  IF Arg% = 2 THEN
    UpdateStatusBars SharedInt10%, 95
    UpdateStatusBars SharedInt10%, 85
  ELSE
    UpdateStatusBars SharedInt9%, 95
    UpdateStatusBars SharedInt9%, 85
  END IF
  FOR Idx% = 1 TO 80
    IF Arg% = 2 THEN
      ArrA%(Idx%) = SharedInt10%
    ELSE
      ArrA%(Idx%) = SharedInt9%
    END IF
    BufB%(Idx%) = 90
    ArrA2%(Idx%) = VcrRandLookup%(2, 6)
    ArrA3%(Idx%) = VcrRandLookup%(2, 6)
  NEXT Idx%
  PLAY "t255l64fgfgfbfgfbfgfbabcbgcbfcgbcgcbgcb"
  FOR Idx2% = 1 TO 500
    FOR Idx% = 1 TO 80
      IF ArrA%(Idx%) <> 1000 THEN
        PSET (ArrA%(Idx%), BufB%(Idx%)), 0
        ArrA%(Idx%) = ArrA%(Idx%) + ArrA2%(Idx%)
        BufB%(Idx%) = BufB%(Idx%) + ArrA3%(Idx%)
        IF BufB%(Idx%) < 2 OR BufB%(Idx%) > 198 THEN
          ArrA%(Idx%) = 1000
        END IF
        IF ArrA%(Idx%) < 2 OR ArrA%(Idx%) > 638 THEN
          ArrA%(Idx%) = 1000
        END IF
        TmpVal% = 15
        IF ArrA%(Idx%) <> 1000 THEN
          PSET (ArrA%(Idx%), BufB%(Idx%)), TmpVal%
        END IF
        IF VcrRandLookup%(1, 100) > 80 THEN
          ArrA2%(Idx%) = ArrA2%(Idx%) + 1
        END IF
        IF VcrRandLookup%(1, 100) < 30 THEN
          ArrA2%(Idx%) = ArrA2%(Idx%) - 1
        END IF
        IF VcrRandLookup%(1, 100) > 80 THEN
          ArrA3%(Idx%) = ArrA3%(Idx%) + 1
        END IF
        IF VcrRandLookup%(1, 100) < 30 THEN
          ArrA3%(Idx%) = ArrA3%(Idx%) - 1
        END IF
      END IF
    NEXT Idx%
  NEXT Idx2%
  IF Arg% = 2 THEN
    LINE (SharedInt10% - 10, 80)-(SharedInt10% + 10, 100), 0, BF
  ELSE
    LINE (SharedInt9% - 10, 80)-(SharedInt9% + 10, 100), 0, BF
  END IF
END SUB

' -----------------------------------------------------------------------------
' ChargeLeftWeapons - Advance beam, torpedo, and bay charge timers for left ship
' -----------------------------------------------------------------------------
SUB ChargeLeftWeapons
  IF CurVcr.LeftBeamType > 0 THEN
    FOR Idx% = 1 TO CurVcr.LeftBeamType
      SharedInt16%(Idx%) = VcrRandLookup%(0, 1) + SharedInt16%(Idx%)
      IF SharedInt16%(Idx%) > 100 THEN
        SharedInt16%(Idx%) = 100
      END IF
      LINE (100, 3 * Idx% + 369)-(201, 3 * Idx% + 370), 12, BF
      LINE (100, 3 * Idx% + 369)-(SharedInt16%(Idx%) + 100, 3 * Idx% + 370), 11, BF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' ChargeRightWeapons - Advance beam, torpedo, and bay charge timers for right ship
' -----------------------------------------------------------------------------
SUB ChargeRightWeapons
  IF CurVcr.RightBeamType > 0 THEN
    FOR Idx% = 1 TO CurVcr.RightBeamType
      SharedInt17%(Idx%) = VcrRandLookup%(0, 1) + SharedInt17%(Idx%)
      IF SharedInt17%(Idx%) > 100 THEN
        SharedInt17%(Idx%) = 100
      END IF
      LINE (420, 3 * Idx% + 369)-(521, 3 * Idx% + 370), 12, BF
      LINE (420, 3 * Idx% + 369)-(SharedInt17%(Idx%) + 420, 3 * Idx% + 370), 11, BF
    NEXT Idx%
  END IF
END SUB

' -----------------------------------------------------------------------------
' DamageLeftShip - Apply shield/hull/crew damage to the left ship
' -----------------------------------------------------------------------------
SUB DamageLeftShip (Arg%, Arg2%)
  FOR Idx% = 6 TO 10
    RecPos& = ScaleDistX%(1, 60)
    RecPos2& = ScaleDistX%(1, 60)
    RecPos3& = ScaleDistX%(1, 60)
    RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
    PALETTE Idx%, RecPos4&
  NEXT Idx%
  TmpVal% = CurVcr.LeftShields
  TmpVal% = TmpVal% - Arg% / (CurVcr.BattleType + 1) * 80 - 1
  IF TmpVal% < 0 THEN
    CurVcr.LeftShields = 0
    TmpVal% = ABS(TmpVal%)
    CurVcr.LeftDamage = CurVcr.LeftDamage + TmpVal% / (CurVcr.BattleType + 1) * 80 + 1
    TmpVal% = 0
  END IF
  IF CurVcr.LeftShields = 0 THEN
    CurVcr.LeftCrew = CurVcr.LeftCrew - Arg2% / (CurVcr.BattleType + 1) * 80
    IF CurVcr.LeftCrew < 0 THEN
      CurVcr.LeftCrew = 0
    END IF
    PLAY "l64t255o0ababgfgfgfabgabbabcgbagcb"
  END IF
  CurVcr.LeftShields = TmpVal%
  FOR Idx% = 6 TO 10
    RecPos& = SharedInt4%(Idx% - 5, 1)
    RecPos2& = SharedInt4%(Idx% - 5, 2)
    RecPos3& = SharedInt4%(Idx% - 5, 3)
    RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
    PALETTE Idx%, RecPos4&
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' DamageRightShip - Apply shield/hull/crew damage to the right ship
' -----------------------------------------------------------------------------
SUB DamageRightShip (Arg%, Arg2%)
  FOR Idx% = 1 TO 5
    RecPos& = ScaleDistX%(1, 60)
    RecPos2& = ScaleDistX%(1, 60)
    RecPos3& = ScaleDistX%(1, 60)
    RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
    PALETTE Idx%, RecPos4&
  NEXT Idx%
  TmpVal% = CurVcr.RightShields
  TmpVal% = TmpVal% - Arg% / (CurVcr.LeftMass + 1) * 80 - 1
  IF TmpVal% < 0 THEN
    CurVcr.RightShields = 0
    TmpVal% = ABS(TmpVal%)
    CurVcr.RightDamage = CurVcr.RightDamage + TmpVal% / (CurVcr.LeftMass + 1) * 80 + 1
    IF CurVcr.RightTemp = 1 AND CurVcr.RightHull > 0 AND Arg% > 1 THEN
      TmpVal2% = 10 - CurVcr.RightDamage \ 10
      IF CurVcr.RightHull > TmpVal2% THEN
        CurVcr.RightHull = TmpVal2%
      END IF
    END IF
    TmpVal% = 0
  END IF
  IF CurVcr.RightShields = 0 THEN
    IF CurVcr.RightTemp = 0 THEN
      CurVcr.RightCrew = CurVcr.RightCrew - Arg2% / (CurVcr.LeftMass + 1) * 80
    END IF
    IF CurVcr.RightCrew < 0 THEN
      CurVcr.RightCrew = 0
    END IF
    PLAY "l64t255o0ababgfgfgfabgabbabcgbagcb"
  END IF
  CurVcr.RightShields = TmpVal%
  FOR Idx% = 1 TO 5
    RecPos& = SharedInt3%(Idx%, 1)
    RecPos2& = SharedInt3%(Idx%, 2)
    RecPos3& = SharedInt3%(Idx%, 3)
    RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
    PALETTE Idx%, RecPos4&
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' FireLeftBeam - Fire a charged beam weapon from the left ship
' -----------------------------------------------------------------------------
SUB FireLeftBeam (Arg%)
  LINE (SharedInt9%, 100)-(SharedInt10% - 17, 90), 15
  LINE (SharedInt9%, 80)-(SharedInt10% - 17, 90), 15
  IF CurVcr.RightShields > 0 AND CurVcr.RightTemp = 0 THEN
    CIRCLE (SharedInt10% - 3, 90), 14!, 15
  END IF
  IF CurVcr.RightShields > 0 AND CurVcr.RightTemp = 1 THEN
    CIRCLE (SharedInt10%, 90), 32!, 15
  END IF
  PLAY "l64t255o4ab"
  FOR Idx% = 1 TO 10
    FOR Idx2% = 1 TO 5
      RecPos& = ScaleDistX%(1, 60)
      RecPos2& = ScaleDistX%(1, 60)
      RecPos3& = ScaleDistX%(1, 60)
      RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
      PALETTE Idx2%, RecPos4&
    NEXT Idx2%
  NEXT Idx%
  LINE (SharedInt9%, 100)-(SharedInt10% - 17, 90), 0
  LINE (SharedInt9%, 80)-(SharedInt10% - 17, 90), 0
  LoadBeamSpec CurVcr.LeftHull
  TmpVal% = CurBeam.DamagePower * (SharedInt16%(Arg%) / 100!)
  TmpVal2% = CurBeam.KillPower * (SharedInt16%(Arg%) / 100!)
  IF CurVcr.LeftRace = 5 THEN
    TmpVal2% = 3 * TmpVal2%
  END IF
  DamageRightShip TmpVal%, TmpVal2%
  SharedInt16%(Arg%) = 0
  FOR Idx2% = 1 TO CurVcr.LeftBeamType
    LINE (100, Idx2% * 3 + 369)-(201, Idx2% * 3 + 370), 12, BF
    LINE (100, Idx2% * 3 + 369)-(SharedInt16%(Idx2%) + 100, Idx2% * 3 + 370), 11, BF
  NEXT Idx2%
  DrawExplosion
END SUB

' -----------------------------------------------------------------------------
' FireRightBeam - Fire a charged beam weapon from the right ship
' -----------------------------------------------------------------------------
SUB FireRightBeam (Arg%)
  LINE (SharedInt10%, 100)-(SharedInt9% + 17, 90), 15
  LINE (SharedInt10%, 80)-(SharedInt9% + 17, 90), 15
  IF CurVcr.LeftShields > 0 THEN
    CIRCLE (SharedInt9% + 3, 90), 14!, 15
  END IF
  PLAY "l64t255o4ab"
  FOR Idx% = 1 TO 10
    FOR Idx2% = 6 TO 10
      RecPos& = ScaleDistX%(1, 60)
      RecPos2& = ScaleDistX%(1, 60)
      RecPos3& = ScaleDistX%(1, 60)
      RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
      PALETTE Idx2%, RecPos4&
    NEXT Idx2%
  NEXT Idx%
  LINE (SharedInt10%, 100)-(SharedInt9% + 17, 90), 0
  LINE (SharedInt10%, 80)-(SharedInt9% + 17, 90), 0
  LoadBeamSpec CurVcr.RightHull
  TmpVal% = CurBeam.DamagePower * (SharedInt17%(Arg%) / 100!)
  TmpVal2% = CurBeam.KillPower * (SharedInt17%(Arg%) / 100!)
  IF CurVcr.RightRace = 5 THEN
    TmpVal2% = 3 * TmpVal2%
  END IF
  DamageLeftShip TmpVal%, TmpVal2%
  SharedInt17%(Arg%) = 0
  FOR Idx2% = 1 TO CurVcr.RightBeamType
    LINE (420, Idx2% * 3 + 369)-(521, Idx2% * 3 + 370), 12, BF
    LINE (420, Idx2% * 3 + 369)-(SharedInt17%(Idx2%) + 420, Idx2% * 3 + 370), 11, BF
  NEXT Idx2%
  DrawExplosion
END SUB

' -----------------------------------------------------------------------------
' DelayLoop - Short timing delay loop for combat animation pacing
' -----------------------------------------------------------------------------
SUB DelayLoop
  IF CurVcr.RightTemp = 0 THEN
    CIRCLE (SharedInt10% - 3, 90), 14!, 0
  ELSE
    CIRCLE (SharedInt10%, 90), 32!, 0
  END IF
  CIRCLE (SharedInt9% + 3, 90), 14!, 0
END SUB

' -----------------------------------------------------------------------------
' EraseShipSprites - Clear both combatant ship icons from the battlefield
' -----------------------------------------------------------------------------
SUB EraseShipSprites
  IF CurVcr.RightTemp = 0 THEN
    PSET (SharedInt10%, 100), 0
    DRAW "c0u20g10f10"
  END IF
  PSET (SharedInt9%, 100), 0
  DRAW "c0u20f10g10"
END SUB

' -----------------------------------------------------------------------------
' DrawVectorText - Render a string using the built-in vector font at (X,Y)
' -----------------------------------------------------------------------------
SUB DrawVectorText (TextArg$, Arg%, Arg2%)
  TmpVal% = LEN(TextArg$)
  IF TmpVal% = 0 THEN EXIT SUB
  TmpVal2% = Arg%
  TmpVal3% = TmpVal2%
  FOR Idx% = 1 TO TmpVal%
    TmpVal4% = ASC(MID$(TextArg$, Idx%, 1)) - 32
    IF TmpVal4% = 0 THEN
      TmpVal3% = TmpVal3% + 13
    ELSE
      IF TmpVal4% > 0 AND TmpVal4% < 96 THEN
        TmpVal3% = SharedInt%(TmpVal4%, 1) + TmpVal3% + 1
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% = 1 THEN
    TmpVal3% = Arg% + 16
  END IF
  IF SharedInt6% = 1 THEN
    LINE (Arg%, Arg2%)-(TmpVal3%, Arg2% + 15), SharedInt7%, BF
  END IF
  IF SharedInt6% = 2 THEN
    LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 5, Arg2% + 19), SharedInt7%, BF
  END IF
  FOR Idx% = 1 TO TmpVal%
    TmpVal5% = ASC(MID$(TextArg$, Idx%, 1))
    TmpVal6% = 0
    DrawVectorChar TmpVal2%, Arg2%, TmpVal5%, TmpVal6%
    TmpVal2% = TmpVal2% + TmpVal6% + 1
  NEXT Idx%
  IF TmpVal% = 1 THEN
    TmpVal2% = Arg% + 16
  END IF
  IF SharedInt8% = 1 THEN
    LINE (Arg% - 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% - 1), 15
    LINE (Arg% - 2, Arg2% - 1)-(Arg% - 2, Arg2% + 17), 7
    LINE (Arg% - 2, Arg2% + 17)-(TmpVal3% + 2, Arg2% + 17), 0
    LINE (TmpVal3% + 2, Arg2% - 1)-(TmpVal3% + 2, Arg2% + 17), 0
  END IF
  IF SharedInt8% = 2 THEN
    LINE (Arg% - 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% - 5), 15
    LINE (Arg% - 4, Arg2% - 5)-(Arg% - 4, Arg2% + 19), 7
    LINE (Arg% - 4, Arg2% + 19)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (TmpVal3% + 4, Arg2% - 5)-(TmpVal3% + 4, Arg2% + 19), 0
    LINE (Arg% - 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% - 6), 7
    LINE (Arg% - 5, Arg2% - 6)-(Arg% - 5, Arg2% + 20), 7
    LINE (Arg% - 5, Arg2% + 20)-(TmpVal3% + 5, Arg2% + 20), 0
    LINE (TmpVal3% + 5, Arg2% - 6)-(TmpVal3% + 5, Arg2% + 20), 0
    IF SharedInt6% = 1 THEN
      LINE (Arg% - 6, Arg2% - 7)-(TmpVal3% + 6, Arg2% + 21), SharedInt7%, B
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawLeftFighters - Draw active fighter icons launched by the left carrier
' -----------------------------------------------------------------------------
SUB DrawLeftFighters
  DO WHILE TmpVal% < 20 AND TmpVal2% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% = 9 THEN
      TmpVal% = 10
    END IF
    IF SharedInt13%(TmpVal%) = 0 THEN
      CurVcr.LeftTorpType = CurVcr.LeftTorpType - 1
      SharedInt13%(TmpVal%) = 1
      SharedInt12%(TmpVal%) = SharedInt9%
      TmpVal2% = 1
      TmpVal3% = TmpVal% * 8 + 20
      TmpVal4% = 90
      FOR Idx% = SharedInt9% TO SharedInt9% - 10 STEP -1
        PSET (Idx%, TmpVal4%), 0
        DRAW "c11u6g3f3"
        DRAW "c0u6g3f3"
      NEXT Idx%
      DO WHILE TmpVal4% <> TmpVal3%
        PSET (SharedInt9% - 10, TmpVal4%)
        DRAW "c11u6g3f3"
        DRAW "c0u6g3f3"
        IF TmpVal4% < TmpVal3% THEN
          TmpVal4% = TmpVal4% + 1
        ELSE
          TmpVal4% = TmpVal4% - 1
        END IF
      LOOP
      FOR Idx% = SharedInt9% - 10 TO SharedInt9%
        PSET (Idx%, TmpVal4%), 0
        DRAW "c11u6g3f3"
        DRAW "c0u6g3f3"
      NEXT Idx%
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DrawRightFighters - Draw active fighter icons launched by the right carrier
' -----------------------------------------------------------------------------
SUB DrawRightFighters
  DO WHILE TmpVal% < 20 AND TmpVal2% = 0
    TmpVal% = TmpVal% + 1
    IF TmpVal% = 9 THEN
      TmpVal% = 10
    END IF
    IF SharedInt15%(TmpVal%) = 0 THEN
      CurVcr.RightTorpType = CurVcr.RightTorpType - 1
      SharedInt15%(TmpVal%) = 1
      SharedInt14%(TmpVal%) = SharedInt10%
      TmpVal2% = 1
      TmpVal3% = TmpVal% * 8 + 20
      TmpVal4% = 90
      FOR Idx% = SharedInt10% TO SharedInt10% + 10
        PSET (Idx%, TmpVal4%), 0
        DRAW "c14u6g3f3"
        DRAW "c0u6g3f3"
      NEXT Idx%
      DO WHILE TmpVal4% <> TmpVal3%
        PSET (SharedInt10% + 10, TmpVal4%)
        DRAW "c14u6g3f3"
        DRAW "c0u6g3f3"
        IF TmpVal4% < TmpVal3% THEN
          TmpVal4% = TmpVal4% + 1
        ELSE
          TmpVal4% = TmpVal4% - 1
        END IF
      LOOP
      FOR Idx% = SharedInt10% + 10 TO SharedInt10% STEP -1
        PSET (Idx%, TmpVal4%), 0
        DRAW "c14u6g3f3"
        DRAW "c0u6g3f3"
      NEXT Idx%
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DrawHudMessage - Display a status message in the combat viewer header
' -----------------------------------------------------------------------------
SUB DrawHudMessage (TextArg$)
  FOR Idx& = 1 TO 16&
    SharedLong&(Idx&) = 2# ^ (Idx& - 1&)
  NEXT Idx&
  FileNum& = FREEFILE
  OPEN TextArg$ FOR BINARY AS #FileNum&
  FOR Idx& = 1 TO 96&
    FOR Idx2& = 1 TO 16&
      GET #FileNum&,, SharedInt2%(Idx&, Idx2&)
    NEXT Idx2&
  NEXT Idx&
  CLOSE #FileNum&
  FOR Idx& = 1 TO 96&
    RecPos& = 0&
    RecPos2& = 1&
    RecPos3& = 1&
    RecPos4& = 1&
    FOR Idx3& = 1 TO 16&
      FOR Idx4& = 1 TO 16&
        IF SharedInt2%(Idx&, Idx3&) AND SharedLong&(Idx4&) THEN
          IF Idx4& > RecPos4& THEN
            RecPos4& = Idx4&
          END IF
        END IF
      NEXT Idx4&
      IF SharedInt2%(Idx&, Idx3&) <> 0 THEN
        RecPos3& = Idx3&
        RecPos& = 1&
      END IF
      IF RecPos& = 0& AND SharedInt2%(Idx&, Idx3&) = 0 THEN
        RecPos2& = Idx3&
      END IF
    NEXT Idx3&
    TmpVal% = RecPos4&
    SharedInt%(Idx&, 1) = TmpVal%
    TmpVal2% = Idx&
    SharedInt%(TmpVal2%, 2) = RecPos2&
    SharedInt%(TmpVal2%, 3) = RecPos3&
  NEXT Idx&
END SUB

' -----------------------------------------------------------------------------
' UpdateStatusBars - Redraw shield, damage, and crew status meters for both sides
' -----------------------------------------------------------------------------
SUB UpdateStatusBars (Arg%, Arg2%)
  DIM ArrA%(20)
  DIM BufB%(20)
  DIM ArrA2%(20)
  DIM ArrA3%(20)
  CIRCLE (Arg%, Arg2% - 4), 4!, 15
  FOR Idx% = 1 TO 20
    ArrA%(Idx%) = Arg%
    BufB%(Idx%) = Arg2%
    ArrA2%(Idx%) = ScaleDistX%(2, 11)
    ArrA3%(Idx%) = ScaleDistX%(2, 11)
    IF ScaleDistX%(1, 100) < 50 THEN
      ArrA2%(Idx%) = -ArrA2%(Idx%)
    END IF
    IF ScaleDistX%(1, 100) < 50 THEN
      ArrA3%(Idx%) = -ArrA3%(Idx%)
    END IF
  NEXT Idx%
  LINE (Arg% - 4, Arg2%)-(Arg% + 4, Arg2% - 8), 0, BF
  FOR Idx2% = 1 TO 200
    FOR Idx% = 1 TO 20
      IF ArrA%(Idx%) <> 1000 THEN
        PSET (ArrA%(Idx%), BufB%(Idx%)), 0
        ArrA%(Idx%) = ArrA%(Idx%) + ArrA2%(Idx%)
        BufB%(Idx%) = BufB%(Idx%) + ArrA3%(Idx%)
        IF BufB%(Idx%) < 2 OR BufB%(Idx%) > 198 THEN
          ArrA%(Idx%) = 1000
        END IF
        IF ArrA%(Idx%) < 2 OR ArrA%(Idx%) > 638 THEN
          ArrA%(Idx%) = 1000
        END IF
        IF ArrA%(Idx%) <> 1000 AND Idx2% < 200 THEN
          PSET (ArrA%(Idx%), BufB%(Idx%)), 15
        END IF
      END IF
    NEXT Idx%
  NEXT Idx2%
END SUB

' -----------------------------------------------------------------------------
' LoadResourcePic - Extract and display a VGA ship/planet picture from RESOURCE.PLN
' -----------------------------------------------------------------------------
SUB LoadResourcePic (Arg%, Arg2%, Arg3%, Arg4%, Arg5%, Arg6%)
  DIM RecPos&, RecPos2&, RecPos3&, TmpRec AS PicRec
  DIM ArrA%(2665)
  RecPos& = Arg3%
  LINE (Arg%, Arg2%)-(Arg% + 104, Arg2% + 92), 0, BF
  FileNum% = FREEFILE
  OPEN "RESOURCE.PLN" FOR BINARY AS #FileNum%
  RecPos2& = (RecPos& - 1&) * 5537& + 1&
  GET #FileNum%, RecPos2&, TmpRec
  CLOSE #FileNum%
  DEF SEG = VARSEG(TmpRec.PicId)
  BSAVE "temp.pln", VARPTR(TmpRec.PicId), 5330
  DEF SEG = VARSEG(ArrA%(1))
  BLOAD "temp.pln", VARPTR(ArrA%(1))
  DEF SEG
  TmpVal% = 2651
  FOR Idx% = 1 TO 5
    FOR Idx2% = 1 TO 3
      SharedInt3%(Idx%, Idx2%) = ArrA%(TmpVal%)
      TmpVal% = TmpVal% + 1
    NEXT Idx2%
    IF Arg6% = 1 THEN
      RecPos3& = SharedInt3%(Idx%, 1) + SharedInt3%(Idx%, 2) * 65536 + SharedInt3%(Idx%, 3) * 256
    END IF
    IF Arg5% = 1 THEN
      PALETTE Idx%, RecPos3&
    END IF
  NEXT Idx%
  PUT (Arg%, Arg2%), ArrA%(1), PSET
  IF Arg4% = 0 THEN EXIT SUB
  PSET (Arg%, Arg2%), 15
  DRAW "c7r105c15d93l105c7u93"
  DRAW "bu4c15r109c7d101l113c15u101r5"
END SUB

' -----------------------------------------------------------------------------
' LoadBeamSpec - Read beam weapon specification from BEAMSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadBeamSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN EXIT SUB
  TmpVal% = 36
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "BEAMSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurBeam
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' LoadTorpSpec - Read torpedo specification from TORPSPEC.DAT
' -----------------------------------------------------------------------------
SUB LoadTorpSpec (Arg%)
  IF Arg% < 1 OR Arg% > 10 THEN EXIT SUB
  TmpVal% = 38
  TmpVal2% = (Arg% - 1) * TmpVal% + 1
  FileNum% = FREEFILE
  OPEN "TORPSPEC.DAT" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, CurTorp
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' UpdateFighters - Move launched fighters, resolve fighter combat and intercepts
' -----------------------------------------------------------------------------
SUB UpdateFighters
  FOR Idx% = 1 TO 20
    IF SharedInt15%(Idx%) = 1 THEN
      PSET (SharedInt14%(Idx%), Idx% * 8 + 20), 0
      DRAW "c0u6g3f3"
    END IF
    IF SharedInt13%(Idx%) = 1 THEN
      PSET (SharedInt12%(Idx%), Idx% * 8 + 20), 0
      DRAW "c0u6f3g3"
    END IF
    IF SharedInt15%(Idx%) = 2 THEN
      PSET (SharedInt14%(Idx%), Idx% * 8 + 20), 0
      DRAW "c0u6f3g3"
    END IF
    IF SharedInt13%(Idx%) = 2 THEN
      PSET (SharedInt12%(Idx%), Idx% * 8 + 20), 0
      DRAW "c0u6g3f3"
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 20
    IF SharedInt13%(Idx%) = 1 THEN
      IF SharedInt12%(Idx%) > SharedInt10% + 10 THEN
        SharedInt13%(Idx%) = 2
      END IF
    END IF
    IF SharedInt15%(Idx%) = 1 THEN
      IF SharedInt14%(Idx%) < SharedInt9% - 10 THEN
        SharedInt15%(Idx%) = 2
      END IF
    END IF
    IF SharedInt13%(Idx%) = 2 AND SharedInt12%(Idx%) < SharedInt9% THEN
      SharedInt13%(Idx%) = 0
      CurVcr.LeftTorpType = CurVcr.LeftTorpType + 1
      LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt9%, 90), 11
      LINE (SharedInt12%(Idx%) + 1, Idx% * 8 + 20)-(SharedInt9% + 1, 90), 11
      LINE (SharedInt12%(Idx%) + 2, Idx% * 8 + 20)-(SharedInt9% + 2, 90), 11
      FOR Idx2% = 1 TO 3000
      NEXT Idx2%
      LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt9%, 90), 0
      LINE (SharedInt12%(Idx%) + 1, Idx% * 8 + 20)-(SharedInt9% + 1, 90), 0
      LINE (SharedInt12%(Idx%) + 2, Idx% * 8 + 20)-(SharedInt9% + 2, 90), 0
    END IF
    IF SharedInt15%(Idx%) = 2 AND SharedInt14%(Idx%) > SharedInt10% THEN
      SharedInt15%(Idx%) = 0
      CurVcr.RightTorpType = CurVcr.RightTorpType + 1
      LINE (SharedInt14%(Idx%), Idx% * 8 + 20)-(SharedInt10%, 90), 11
      LINE (SharedInt14%(Idx%) + 1, Idx% * 8 + 20)-(SharedInt10% + 1, 90), 11
      LINE (SharedInt14%(Idx%) + 2, Idx% * 8 + 20)-(SharedInt10% + 2, 90), 11
      FOR Idx2% = 1 TO 3000
      NEXT Idx2%
      LINE (SharedInt14%(Idx%), Idx% * 8 + 20)-(SharedInt10%, 90), 0
      LINE (SharedInt14%(Idx%) + 1, Idx% * 8 + 20)-(SharedInt10% + 1, 90), 0
      LINE (SharedInt14%(Idx%) + 2, Idx% * 8 + 20)-(SharedInt10% + 2, 90), 0
    END IF
    IF SharedInt13%(Idx%) = 1 THEN
      SharedInt12%(Idx%) = SharedInt12%(Idx%) + 4
    END IF
    IF SharedInt13%(Idx%) = 2 THEN
      SharedInt12%(Idx%) = SharedInt12%(Idx%) - 4
    END IF
    IF SharedInt15%(Idx%) = 1 THEN
      SharedInt14%(Idx%) = SharedInt14%(Idx%) - 4
    END IF
    IF SharedInt15%(Idx%) = 2 THEN
      SharedInt14%(Idx%) = SharedInt14%(Idx%) + 4
    END IF
    IF SharedInt15%(Idx%) = 1 THEN
      PSET (SharedInt14%(Idx%), Idx% * 8 + 20), 0
      DRAW "c14u6g3f3"
    END IF
    IF SharedInt13%(Idx%) = 1 THEN
      PSET (SharedInt12%(Idx%), Idx% * 8 + 20), 0
      DRAW "c11u6f3g3"
    END IF
    IF SharedInt15%(Idx%) = 2 THEN
      PSET (SharedInt14%(Idx%), Idx% * 8 + 20), 0
      DRAW "c14u6f3g3"
    END IF
    IF SharedInt13%(Idx%) = 2 THEN
      PSET (SharedInt12%(Idx%), Idx% * 8 + 20), 0
      DRAW "c11u6g3f3"
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 20
    IF SharedInt13%(Idx%) = 1 AND ABS(SharedInt12%(Idx%) - SharedInt10%) < 20 THEN
      LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt10%, 90), 12
      PLAY "l64t255o5cg"
      FOR Idx2% = 1 TO 800
      NEXT Idx2%
      DamageRightShip 2, 2
      LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt10%, 90), 0
    END IF
    IF SharedInt15%(Idx%) = 1 AND ABS(SharedInt14%(Idx%) - SharedInt9%) < 20 THEN
      LINE (SharedInt14%(Idx%), Idx% * 8 + 20)-(SharedInt9%, 90), 12
      PLAY "l64t255o5cg"
      DamageLeftShip 2, 2
      FOR Idx2% = 1 TO 800
      NEXT Idx2%
      LINE (SharedInt14%(Idx%), Idx% * 8 + 20)-(SharedInt9%, 90), 0
    END IF
  NEXT Idx%
  FOR Idx% = 1 TO 20
    IF SharedInt13%(Idx%) > 0 THEN
      FOR Idx3% = 1 TO 20
        IF SharedInt15%(Idx3%) > 0 AND SharedInt12%(Idx%) = SharedInt14%(Idx3%) THEN
          TmpVal% = VcrRandLookup%(1, 200)
          LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt14%(Idx3%), Idx3% * 8 + 20), 12
          IF TmpVal% < 100 THEN
            UpdateStatusBars SharedInt12%(Idx%), Idx% * 8 + 20
            SharedInt13%(Idx%) = 0
          ELSE
            UpdateStatusBars SharedInt14%(Idx3%), Idx3% * 8 + 20
            SharedInt15%(Idx3%) = 0
          END IF
          LINE (SharedInt12%(Idx%), Idx% * 8 + 20)-(SharedInt14%(Idx3%), Idx3% * 8 + 20), 0
        END IF
      NEXT Idx3%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SelectBattleMenu - Load VCR*.DAT and let the player choose a battle to replay
' -----------------------------------------------------------------------------
SUB SelectBattleMenu
  DIM RecPos&, RecPos2&
  RESTORE
  FOR Idx% = 1 TO 15
    FOR Idx2% = 1 TO 3
      READ SharedInt3%(Idx%, Idx2%)
    NEXT Idx2%
    RecPos3& = SharedInt3%(Idx%, 1)
    RecPos4& = SharedInt3%(Idx%, 2)
    RecPos5& = SharedInt3%(Idx%, 3)
    RecPos6& = RecPos4& * 65536 + RecPos5& * 256& + RecPos3&
    PALETTE Idx%, RecPos6&
  NEXT Idx%
  RecPos5& = 15360&
  PALETTE 10, RecPos5&
  TmpStr$ = "VCR" + LTRIM$(STR$(SharedInt20%)) + ".DAT"
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  GET #FileNum%, 1&, TmpVal%
  CLOSE #FileNum%
  TmpVal2% = 1
  CLS
  LINE (1, 1)-(639, 479), 8, BF
  LINE (100, 100)-(539, 379), 0, BF
  LINE (100, 100)-(539, 379), 7, B
  SharedInt5% = 0
  SharedInt8% = 0
  SharedInt6% = 0
  DrawVectorText "VCR ( Visual Combat Recorder )", 184, 14
  DrawVectorText "Version 3.00", 214, 34
  SharedInt5% = 14
  DrawVectorText "VCR ( Visual Combat Recorder )", 180, 10
  DrawVectorText "Version 3.00", 210, 30
  SharedInt8% = 2
  SharedInt5% = 12
  DrawVectorText "< P = Play >", 10, 450
  IF TmpVal% > 1 THEN
    DrawVectorText "< | = Previous >", 152, 450
    DrawVectorText "< ~ = Next >", 332, 450
  END IF
  DrawVectorText "< ESC = Quit >", 484, 450
  SELECT CASE SharedInt20%
  CASE 1
    TmpVal3% = 21
  CASE 2
    TmpVal3% = 48
  CASE 3
    TmpVal3% = 52
  CASE 4
    TmpVal3% = 71
  CASE 5
    TmpVal3% = 83
  CASE 6
    TmpVal3% = 93
  CASE 7
    TmpVal3% = 94
  CASE 8
    TmpVal3% = 115
  CASE 9
    TmpVal3% = 126
  CASE 10
    TmpVal3% = 138
  CASE 11
    TmpVal3% = 151
  END SELECT
  LoadResourcePic 10, 5, TmpVal3%, 0, 0, 0
  GOSUB Lbl1
  DO
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
    IF CHR$(27) = KeyIn$ THEN
      RUN "PLANETS"
    END IF
    IF CHR$(0) + CHR$(72) = KeyIn$ AND TmpVal2% > 1 THEN
      TmpVal2% = TmpVal2% - 1
      GOSUB Lbl1
    END IF
    IF CHR$(0) + CHR$(80) = KeyIn$ AND TmpVal2% < TmpVal% THEN
      TmpVal2% = TmpVal2% + 1
      GOSUB Lbl1
    END IF
    IF KeyIn$ = "p" OR KeyIn$ = "P" OR CHR$(13) = KeyIn$ THEN EXIT SUB
  LOOP
Lbl1:
  RecPos& = 100&
  FileNum% = FREEFILE
  OPEN GameDir$ + TmpStr$ FOR BINARY AS #FileNum%
  RecPos7& = TmpVal2%
  RecPos2& = (RecPos7& - 1&) * RecPos& + 3&
  GET #FileNum%, RecPos2&, CurVcr
  CLOSE #FileNum%
  COLOR 10
  LOCATE 10, 20
  PRINT "Battle #"; TmpVal2%; "  ";
  LOCATE 11, 20
  PRINT CurVcr.LeftName;
  LOCATE 12, 23
  PRINT "versus";
  LOCATE 13, 20
  IF CurVcr.RightTemp = 1 THEN
    PRINT "The planet ";
  END IF
  PRINT CurVcr.RightName; "      ";
  TmpVal4% = 0
  IF CurVcr.LeftRace = SharedInt20% THEN
    TmpVal3% = CurVcr.LeftPic
  ELSEIF CurVcr.RightRace = SharedInt20% THEN
    TmpVal3% = CurVcr.RightPic
    IF CurVcr.RightTemp = 1 THEN
      TmpVal3% = NextVcrRand%
      TmpVal4% = 1
    END IF
  END IF
  IF TmpVal3% > 0 THEN
    LoadResourcePic 250, 250, TmpVal3%, 0, 1, 1
  END IF
  IF TmpVal4% = 1 THEN
    InitVcrDisplay
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' NextVcrRand% - Advance the deterministic VCR combat PRNG and return next value
' -----------------------------------------------------------------------------
FUNCTION NextVcrRand%
  TmpVal% = (CurVcr.Signature + CurVcr.RightId) MOD 13
  SELECT CASE TmpVal%
  CASE 0
    TmpVal2% = 1
  CASE 1
    TmpVal2% = 39
  CASE 2
    TmpVal2% = 40
  CASE 3
    TmpVal2% = 41
  CASE 4
    TmpVal2% = 42
  CASE 5
    TmpVal2% = 2
  CASE 6
    TmpVal2% = 3
  CASE 7
    TmpVal2% = 4
  CASE 8
    TmpVal2% = 24
  CASE 9
    TmpVal2% = 25
  CASE 10
    TmpVal2% = 26
  CASE 11
    TmpVal2% = 27
  CASE ELSE
    TmpVal2% = 28
  END SELECT
  NextVcrRand% = TmpVal2%
END FUNCTION

' -----------------------------------------------------------------------------
' LaunchLeftFighter - Launch a fighter from the left carrier bay
' -----------------------------------------------------------------------------
SUB LaunchLeftFighter (Arg%)
  TmpVal% = 0
  TmpVal2% = 600
  FOR Idx% = 1 TO 20
    IF SharedInt15%(Idx%) > 0 THEN
      TmpVal3% = ABS(SharedInt9% - SharedInt14%(Idx%))
      IF TmpVal2% > TmpVal3% THEN
        TmpVal% = Idx%
        TmpVal2% = TmpVal3%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 0 AND SharedInt15%(TmpVal%) > 0 THEN
    PLAY "l64t255o4ab"
    TmpVal4% = TmpVal% * 8 + 20
    LINE (SharedInt9%, 100)-(SharedInt14%(TmpVal%), TmpVal4%), 15
    LINE (SharedInt9%, 80)-(SharedInt14%(TmpVal%), TmpVal4%), 15
    UpdateStatusBars SharedInt14%(TmpVal%), TmpVal4%
    LINE (SharedInt9%, 100)-(SharedInt14%(TmpVal%), TmpVal4%), 0
    LINE (SharedInt9%, 80)-(SharedInt14%(TmpVal%), TmpVal4%), 0
    SharedInt16%(Arg%) = 0
    SharedInt15%(TmpVal%) = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' LaunchRightFighter - Launch a fighter from the right carrier bay
' -----------------------------------------------------------------------------
SUB LaunchRightFighter (Arg%)
  TmpVal% = 0
  TmpVal2% = 600
  FOR Idx% = 1 TO 20
    IF SharedInt13%(Idx%) > 0 THEN
      TmpVal3% = ABS(SharedInt10% - SharedInt12%(Idx%))
      IF TmpVal2% > TmpVal3% THEN
        TmpVal% = Idx%
        TmpVal2% = TmpVal3%
      END IF
    END IF
  NEXT Idx%
  IF TmpVal% > 0 AND SharedInt13%(TmpVal%) > 0 THEN
    PLAY "l64t255o4ab"
    TmpVal4% = TmpVal% * 8 + 20
    LINE (SharedInt10%, 100)-(SharedInt12%(TmpVal%), TmpVal4%), 15
    LINE (SharedInt10%, 80)-(SharedInt12%(TmpVal%), TmpVal4%), 15
    UpdateStatusBars SharedInt12%(TmpVal%), TmpVal4%
    LINE (SharedInt10%, 100)-(SharedInt12%(TmpVal%), TmpVal4%), 0
    LINE (SharedInt10%, 80)-(SharedInt12%(TmpVal%), TmpVal4%), 0
    SharedInt17%(Arg%) = 0
    SharedInt13%(TmpVal%) = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawVectorChar - Render a single character glyph using DRAW strokes
' -----------------------------------------------------------------------------
SUB DrawVectorChar (Arg%, Arg2%, Arg3%, Arg4%)
  DIM Spare%, Spare2%, Spare3%, Spare4%
  IF Arg3% = 32 THEN
    Arg4% = 12
  END IF
  IF Arg3% < 33 OR Arg3% > 128 THEN EXIT SUB
  TmpVal% = Arg3% - 32
  Arg4% = SharedInt%(TmpVal%, 1)
  FOR Idx% = SharedInt%(TmpVal%, 2) TO SharedInt%(TmpVal%, 3)
    FOR Idx2% = 1 TO Arg4%
      IF SharedInt2%(TmpVal%, Idx%) AND SharedLong&(Idx2%) THEN
        PSET (Arg% + Idx2%, Arg2% + Idx%), SharedInt5%
      END IF
    NEXT Idx2%
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ScaleDistX% - Convert combat distance coordinate to VGA screen X pixel
' -----------------------------------------------------------------------------
FUNCTION ScaleDistX% (Arg%, Arg2%)
  TmpVal% = ABS(INT(CDBL(ABS(Arg2% - Arg%) * RND))) + Arg%
  ScaleDistX% = TmpVal%
END FUNCTION

' -----------------------------------------------------------------------------
' VcrRandLookup% - Return deterministic pseudo-random table entry for VCR playback
' -----------------------------------------------------------------------------
FUNCTION VcrRandLookup% (Arg%, Arg2%)
  DIM ArrA&(119)
  ArrA&(1) = 411&
  ArrA&(2) = 357&
  ArrA&(3) = 534&
  ArrA&(4) = 387&
  ArrA&(5) = 227&
  ArrA&(6) = 197&
  ArrA&(7) = 406&
  ArrA&(8) = 449&
  ArrA&(9) = 728&
  ArrA&(10) = 39&
  ArrA&(11) = 467&
  ArrA&(12) = 133&
  ArrA&(13) = 708&
  ArrA&(14) = 893&
  ArrA&(15) = 7&
  ArrA&(16) = 693&
  ArrA&(17) = 760&
  ArrA&(18) = 826&
  ArrA&(19) = 43&
  ArrA&(20) = 154&
  ArrA&(21) = 495&
  ArrA&(22) = 632&
  ArrA&(23) = 776&
  ArrA&(24) = 866&
  ArrA&(25) = 523&
  ArrA&(26) = 468&
  ArrA&(27) = 660&
  ArrA&(28) = 327&
  ArrA&(29) = 40&
  ArrA&(30) = 367&
  ArrA&(31) = 625&
  ArrA&(32) = 607&
  ArrA&(33) = 879&
  ArrA&(34) = 280&
  ArrA&(35) = 616&
  ArrA&(36) = 580&
  ArrA&(37) = 252&
  ArrA&(38) = 604&
  ArrA&(39) = 288&
  ArrA&(40) = 665&
  ArrA&(41) = 152&
  ArrA&(42) = 12&
  ArrA&(43) = 984&
  ArrA&(44) = 782&
  ArrA&(45) = 809&
  ArrA&(46) = 57&
  ArrA&(47) = 361&
  ArrA&(48) = 459&
  ArrA&(49) = 882&
  ArrA&(50) = 138&
  ArrA&(51) = 985&
  ArrA&(52) = 764&
  ArrA&(53) = 817&
  ArrA&(54) = 752&
  ArrA&(55) = 239&
  ArrA&(56) = 958&
  ArrA&(57) = 789&
  ArrA&(58) = 682&
  ArrA&(59) = 43&
  ArrA&(60) = 712&
  ArrA&(61) = 539&
  ArrA&(62) = 243&
  ArrA&(63) = 427&
  ArrA&(64) = 867&
  ArrA&(65) = 751&
  ArrA&(66) = 166&
  ArrA&(67) = 122&
  ArrA&(68) = 572&
  ArrA&(69) = 779&
  ArrA&(70) = 955&
  ArrA&(71) = 562&
  ArrA&(72) = 870&
  ArrA&(73) = 513&
  ArrA&(74) = 622&
  ArrA&(75) = 638&
  ArrA&(76) = 357&
  ArrA&(77) = 128&
  ArrA&(78) = 43&
  ArrA&(79) = 730&
  ArrA&(80) = 223&
  ArrA&(81) = 575&
  ArrA&(82) = 280&
  ArrA&(83) = 471&
  ArrA&(84) = 262&
  ArrA&(85) = 426&
  ArrA&(86) = 765&
  ArrA&(87) = 989&
  ArrA&(88) = 945&
  ArrA&(89) = 878&
  ArrA&(90) = 562&
  ArrA&(91) = 439&
  ArrA&(92) = 582&
  ArrA&(93) = 707&
  ArrA&(94) = 730&
  ArrA&(95) = 269&
  ArrA&(96) = 269&
  ArrA&(97) = 350&
  ArrA&(98) = 837&
  ArrA&(99) = 900&
  ArrA&(90) = 840&
  ArrA&(91) = 550&
  ArrA&(92) = 9&
  ArrA&(93) = 139&
  ArrA&(94) = 566&
  ArrA&(95) = 323&
  ArrA&(96) = 608&
  ArrA&(97) = 760&
  ArrA&(98) = 208&
  ArrA&(99) = 306&
  ArrA&(100) = 604&
  ArrA&(101) = 100&
  ArrA&(102) = 121&
  ArrA&(103) = 303&
  ArrA&(104) = 699&
  ArrA&(105) = 448&
  ArrA&(106) = 918&
  ArrA&(107) = 609&
  ArrA&(108) = 103&
  ArrA&(109) = 803&
  ArrA&(110) = 706&
  ArrA&(111) = 132&
  ArrA&(112) = 612&
  ArrA&(113) = 439&
  ArrA&(114) = 696&
  ArrA&(115) = 33&
  ArrA&(116) = 395&
  ArrA&(117) = 312&
  ArrA&(118) = 167&
  ArrA&(119) = 741&
  RandSeed& = RandSeed& + 1&
  IF RandSeed& > 119& THEN
    RandSeed& = 1&
    DIM RecPos&
  END IF
  RecPos2& = Arg%
  RecPos& = Arg2%
  VcrRandLookup% = INT((RecPos& - RecPos2&) * ArrA&(RandSeed&) / 1000# + .5# + RecPos2&)
END FUNCTION

' -----------------------------------------------------------------------------
' ShowHelpScreen - Display paged help text from PLNHELP.DAT
' -----------------------------------------------------------------------------
SUB ShowHelpScreen (Arg%, Arg2%)
  DIM RecPos&, FixedBuf AS STRING * 1
  SharedInt8% = 2
  SharedInt6% = 2
  SharedInt5% = 0
  SharedInt7% = 8
  TmpVal% = Arg%
  CLS
  LINE (575, 1)-(639, 479), 13, BF
  LINE (575, 1)-(639, 479), 8, B
  LINE (579, 4)-(636, 476), 0, B
  IF Arg% < Arg2% THEN
    DrawVectorText "~", 590, 65
  END IF
  DrawVectorText "Esc", 590, 150
  SharedInt5% = 7
  SharedInt6% = 0
  SharedInt8% = 0
  DrawVectorText "Help", 590, 200
  SharedInt5% = 0
  DrawVectorText "Page", 590, 280
  DrawVectorText " of", 590, 320
  SharedInt6% = 2
  SharedInt8% = 2
  GOSUB Lbl4
  DO
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      IF CHR$(0) + CHR$(72) = KeyIn$ THEN
        GOSUB Lbl3
      END IF
      IF CHR$(0) + CHR$(80) = KeyIn$ THEN
        GOSUB Lbl2
      END IF
      IF CHR$(27) = KeyIn$ THEN
        FOR Idx% = 0 TO 15
          PALETTE Idx%, 0&
        NEXT Idx%
        CLS
        TmpVal2% = 1
        EXIT SUB
      END IF
    END IF
  LOOP
Lbl2:
  IF Arg2% = TmpVal% THEN
    RETURN
  END IF
  SharedInt5% = 8
  DrawVectorText "*", 590, 65
  SharedInt5% = 0
  DrawVectorText "|", 590, 15
  TmpVal% = TmpVal% + 1
  GOSUB Lbl4
  IF Arg2% > TmpVal% THEN
    DrawVectorText "~", 590, 65
  END IF
  RETURN
Lbl3:
  IF Arg% = TmpVal% THEN
    RETURN
  END IF
  SharedInt5% = 8
  DrawVectorText "*", 590, 15
  SharedInt5% = 0
  DrawVectorText "~", 590, 65
  TmpVal% = TmpVal% - 1
  GOSUB Lbl4
  IF Arg% < TmpVal% THEN
    DrawVectorText "|", 590, 15
  END IF
  RETURN
Lbl4:
  TmpVal3% = 1
  LINE (0, 0)-(570, 480), 0, BF
  COLOR 10
  FileNum% = FREEFILE
  OPEN "plnhelp.dat" FOR BINARY AS #FileNum%
  TmpVal4% = 6 * TmpVal% - 5
  TmpVal5% = 6 * TmpVal% - 1
  GET #FileNum%, TmpVal4%, RecPos&
  GET #FileNum%, TmpVal5%, TmpVal6%
  StrBuf$ = STRING$(TmpVal6%, 32)
  GET #FileNum%, RecPos&, StrBuf$
  CLOSE #FileNum%
  IF TmpVal6% > 1 THEN
    LOCATE 1, 2
    TmpVal3% = 2
    FOR Idx% = 1 TO TmpVal6%
      FixedBuf = CHR$(ASC(MID$(StrBuf$, Idx%, 1)) - 13)
      IF FixedBuf <> CHR$(13) THEN
        IF FixedBuf <> CHR$(10) THEN
          PRINT FixedBuf;
        END IF
      ELSE
        LOCATE TmpVal3%, 2
        TmpVal3% = TmpVal3% + 1
      END IF
    NEXT Idx%
    TmpVal7% = TmpVal% - Arg% + 1
    TmpVal8% = Arg2% - Arg% + 1
    IF TmpVal8% < 1 THEN
      TmpVal8% = 1
    END IF
    LOCATE 30, 30
    COLOR 7
    SharedInt5% = 0
    SharedInt8% = 0
    SharedInt6% = 0
    LINE (600, 300)-(630, 319), 13, BF
    LINE (600, 340)-(630, 359), 13, BF
    DrawVectorText LTRIM$(STR$(TmpVal7%)), 600, 300
    DrawVectorText LTRIM$(STR$(TmpVal8%)), 600, 340
    SharedInt8% = 2
    SharedInt6% = 2
  END IF
  RETURN
END SUB

' -----------------------------------------------------------------------------
' InitVcrDisplay - Initialize VGA Screen 12 and draw the VCR frame layout
' -----------------------------------------------------------------------------
SUB InitVcrDisplay
  TmpVal% = CurVcr.Signature
  FOR Idx% = 1 TO 5
    SELECT CASE TmpVal%
    CASE IS > 80
      SharedInt3%(Idx%, 1) = Idx% * 5 + 35
      SharedInt3%(Idx%, 2) = SharedInt3%(Idx%, 1)
      SharedInt3%(Idx%, 3) = SharedInt3%(Idx%, 1)
    CASE IS > 40
      SharedInt3%(Idx%, 1) = 5 * Idx% + 10
      SharedInt3%(Idx%, 2) = 5 * Idx% + SharedInt3%(Idx%, 1)
      SharedInt3%(Idx%, 3) = SharedInt3%(Idx%, 1) + 3 * Idx%
      IF Idx% = 3 OR Idx% = 5 THEN
        SharedInt3%(Idx%, 2) = SharedInt3%(Idx%, 2) \ 3
        SharedInt3%(Idx%, 1) = SharedInt3%(Idx%, 1) \ 4
      END IF
      IF Idx% = 4 AND TmpVal% MOD 3 = 1 THEN
        SharedInt3%(Idx%, 1) = 0
        SharedInt3%(Idx%, 2) = 55
        SharedInt3%(Idx%, 3) = 0
      END IF
      IF Idx% = 2 THEN
        SharedInt3%(Idx%, 1) = 60
        SharedInt3%(Idx%, 2) = 60
        SharedInt3%(Idx%, 3) = 60
      END IF
    CASE ELSE
      SharedInt3%(Idx%, 1) = 3 * Idx% + 40
      SharedInt3%(Idx%, 2) = SharedInt3%(Idx%, 1) - 5 * Idx%
      SharedInt3%(Idx%, 3) = SharedInt3%(Idx%, 1) - 3 * Idx%
    END SELECT
    IF SharedInt3%(Idx%, 1) < 50 THEN
      SharedInt3%(Idx%, 1) = SharedInt3%(Idx%, 1) + TmpVal% MOD 10
    END IF
    IF SharedInt3%(Idx%, 2) > 80 AND Idx% <> 2 THEN
      SharedInt3%(Idx%, 2) = SharedInt3%(Idx%, 2) - TmpVal% MOD 7
    END IF
    IF SharedInt3%(Idx%, 1) < 50 THEN
      SharedInt3%(Idx%, 1) = SharedInt3%(Idx%, 1) + TmpVal% MOD 13
    END IF
    RecPos& = SharedInt3%(Idx%, 1) + SharedInt3%(Idx%, 2) * 65536 + SharedInt3%(Idx%, 3) * 256
    PALETTE Idx%, RecPos&
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' SetupDemoBattle - Load built-in USS NorthStar vs Venus demonstration battle
' -----------------------------------------------------------------------------
SUB SetupDemoBattle
  CurVcr.Seed = 13&
  CurVcr.LeftName = "USS NorthStar"
  CurVcr.BattleType = 60
  CurVcr.LeftDamage = 0
  CurVcr.LeftCrew = 200
  CurVcr.LeftId = 1
  CurVcr.LeftRace = 1
  CurVcr.LeftPic = 18
  CurVcr.LeftHull = 3
  CurVcr.LeftBeamType = 8
  CurVcr.LeftBeamCount = 0
  CurVcr.LeftBays = 10
  CurVcr.LeftTorpType = 15
  CurVcr.LeftAmmo = 4
  CurVcr.RightTemp = 1
  IF CurVcr.RightTemp = 1 THEN
    TmpSng! = 100
    TmpSng2! = 0
    TmpSng3! = 0
    TmpSng4! = 1
    TmpSng5! = 0
    IF TmpSng4! < 1! THEN
      TmpSng4! = 1
    END IF
    CurVcr.RightBeamCount = SQR(TmpSng!)
    IF TmpSng2! > 0! THEN
      CurVcr.RightBeamCount = CurVcr.RightBeamCount + 5
    END IF
    CurVcr.RightTorpType = SQR(TmpSng!) + TmpSng2!
    TmpSng6! = TmpSng3! + TmpSng!
    CurVcr.RightBeamType = SQR(TmpSng6! / 3)
    IF CurVcr.RightBeamType > 10 THEN
      CurVcr.RightBeamType = 10
    END IF
    CurVcr.RightHull = TmpSng4!
    CurVcr.RightDamage = TmpSng5!
    CurVcr.Signature = 50
    CurVcr.RightName = "Venus"
    CurVcr.LeftMass = 100
    CurVcr.RightCrew = 170
    CurVcr.RightId = 2
    CurVcr.RightRace = 2
    CurVcr.RightPic = 2
  ELSE
    CurVcr.RightHull = 1
    CurVcr.RightBeamType = 3
    CurVcr.RightBeamCount = 10
    CurVcr.RightBays = 0
    CurVcr.RightTorpType = 100
    CurVcr.RightAmmo = 0
    CurVcr.RightDamage = 0
  END IF
END SUB

' -----------------------------------------------------------------------------
' PlayCombatSim - Execute tick-by-tick visual combat simulation loop
' -----------------------------------------------------------------------------
SUB PlayCombatSim
  DrawBattleHud
  ResetBattleState
  DrawExplosion
  TmpVal% = 0
  FOR Idx% = 1 TO 20
    SharedInt13%(Idx%) = 0
    SharedInt15%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 10
    SharedInt16%(Idx%) = 0
    SharedInt17%(Idx%) = 0
  NEXT Idx%
  FOR Idx% = 1 TO 10
    SharedInt18%(Idx%) = 0
    SharedInt19%(Idx%) = 0
  NEXT Idx%
  IF CurVcr.LeftShields = 100 THEN
    FOR Idx% = 1 TO 10
      SharedInt18%(Idx%) = 30
      SharedInt16%(Idx%) = 100
    NEXT Idx%
  END IF
  IF CurVcr.RightShields = 100 THEN
    FOR Idx% = 1 TO 10
      SharedInt19%(Idx%) = 30
      SharedInt17%(Idx%) = 100
    NEXT Idx%
  END IF
  TmpVal2% = 100
  TmpVal3% = 100
  IF CurVcr.LeftRace = 2 THEN
    TmpVal2% = 151
  END IF
  IF CurVcr.RightRace = 2 THEN
    TmpVal3% = 151
  END IF
  DO WHILE CurVcr.LeftDamage < TmpVal2% AND CurVcr.RightDamage < TmpVal3% AND (CurVcr.LeftCrew > 0 AND CurVcr.RightCrew > 0 OR CurVcr.RightTemp = 1) AND TmpVal% < 2000
    TmpVal% = TmpVal% + 1
    EraseShipSprites
    DelayLoop
    IF SharedInt11% > 30 THEN
      SharedInt9% = SharedInt9% + 1
      IF CurVcr.RightTemp = 0 THEN
        SharedInt10% = SharedInt10% - 1
      END IF
    END IF
    DrawStarfield
    DrawExplosion
    SharedInt11% = ABS(SharedInt9% - SharedInt10%)
    IF CurVcr.LeftBeamType > 0 AND SharedInt11% < 200 THEN
      FOR Idx% = 1 TO CurVcr.LeftBeamType
        Idx2% = VcrRandLookup%(1, 20)
        IF SharedInt16%(Idx%) > 50 AND Idx2% < 7 THEN
          FireLeftBeam Idx%
        END IF
      NEXT Idx%
    END IF
    IF CurVcr.LeftBeamType > 0 THEN
      FOR Idx% = 1 TO CurVcr.LeftBeamType
        Idx2% = VcrRandLookup%(1, 20)
        IF SharedInt16%(Idx%) > 40 AND Idx2% < 5 THEN
          LaunchLeftFighter Idx%
        END IF
      NEXT Idx%
    END IF
    IF CurVcr.RightBeamType > 0 THEN
      FOR Idx% = 1 TO CurVcr.RightBeamType
        Idx2% = VcrRandLookup%(1, 20)
        IF SharedInt17%(Idx%) > 40 AND Idx2% < 5 THEN
          LaunchRightFighter Idx%
        END IF
      NEXT Idx%
    END IF
    IF CurVcr.RightBeamType > 0 AND SharedInt11% < 200 THEN
      FOR Idx% = 1 TO CurVcr.RightBeamType
        Idx2% = VcrRandLookup%(1, 20)
        IF SharedInt17%(Idx%) > 50 AND Idx2% < 7 THEN
          FireRightBeam Idx%
        END IF
      NEXT Idx%
    END IF
    IF SharedInt11% < 300 AND CurVcr.LeftAmmo > 0 AND CurVcr.LeftTorpType > 0 THEN
      FOR Idx% = 1 TO CurVcr.LeftAmmo
        IF CurVcr.LeftTorpType > 0 THEN
          Idx2% = VcrRandLookup%(1, 17)
          IF SharedInt18%(Idx%) > 40 OR SharedInt18%(Idx%) > 30 AND CurVcr.LeftBays > Idx2% THEN
            CurVcr.LeftTorpType = CurVcr.LeftTorpType - 1
            SharedInt18%(Idx%) = 0
            FireLeftTorpedo
          END IF
          SharedInt18%(Idx%) = SharedInt18%(Idx%) + 1
          TmpVal4% = 0
          IF SharedInt18%(Idx%) = 1 THEN
            TmpVal4% = 12
          END IF
          IF SharedInt18%(Idx%) = 29 THEN
            TmpVal4% = 11
          END IF
          IF SharedInt18%(Idx%) = 15 THEN
            TmpVal4% = 14
          END IF
          IF TmpVal4% > 0 THEN
            FOR Idx2% = 1 TO 5
              CIRCLE (13 * Idx% + 100, 350), Idx2%, TmpVal4%
            NEXT Idx2%
          END IF
        END IF
      NEXT Idx%
    END IF
    IF SharedInt11% < 300 AND CurVcr.RightAmmo > 0 AND CurVcr.RightTorpType > 0 THEN
      FOR Idx% = 1 TO CurVcr.RightAmmo
        IF CurVcr.RightTorpType > 0 THEN
          Idx2% = VcrRandLookup%(1, 17)
          IF SharedInt19%(Idx%) > 40 OR SharedInt19%(Idx%) > 30 AND CurVcr.RightBays > Idx2% THEN
            CurVcr.RightTorpType = CurVcr.RightTorpType - 1
            SharedInt19%(Idx%) = 0
            FireRightTorpedo
          END IF
          SharedInt19%(Idx%) = SharedInt19%(Idx%) + 1
          TmpVal4% = 0
          IF SharedInt19%(Idx%) = 1 THEN
            TmpVal4% = 12
          END IF
          IF SharedInt19%(Idx%) = 29 THEN
            TmpVal4% = 11
          END IF
          IF SharedInt19%(Idx%) = 15 THEN
            TmpVal4% = 14
          END IF
          IF TmpVal4% > 0 THEN
            FOR Idx2% = 1 TO 5
              CIRCLE (13 * Idx% + 400, 350), Idx2%, TmpVal4%
            NEXT Idx2%
          END IF
        END IF
      NEXT Idx%
    END IF
    IF CurVcr.LeftBeamCount > 0 THEN
      Idx2% = VcrRandLookup%(1, 20)
      IF CurVcr.LeftBeamCount >= Idx2% AND CurVcr.LeftTorpType > 0 THEN
        DrawLeftFighters
      END IF
    END IF
    IF CurVcr.RightBeamCount > 0 THEN
      Idx2% = VcrRandLookup%(1, 20)
      IF CurVcr.RightBeamCount >= Idx2% AND CurVcr.RightTorpType > 0 THEN
        DrawRightFighters
      END IF
    END IF
    IF CurVcr.LeftBeamCount > 0 OR CurVcr.RightBeamCount > 0 THEN
      UpdateFighters
    END IF
    ChargeLeftWeapons
    ChargeRightWeapons
    KeyIn$ = INKEY$
    IF CHR$(27) = KeyIn$ THEN EXIT SUB
  LOOP
  IF CurVcr.LeftCrew < 1 OR CurVcr.RightCrew < 1 THEN
    FOR Idx% = 1 TO 40
      LINE (SharedInt9%, 90)-(SharedInt10%, 90), 15
      PLAY "t255l64o5c"
      LINE (SharedInt9%, 90)-(SharedInt10%, 90), 0
      PLAY "t255l64o4c"
    NEXT Idx%
  END IF
  FOR Idx% = 1 TO 20
    IF CurVcr.LeftBeamCount > 0 AND SharedInt13%(Idx%) > 0 THEN
      CurVcr.LeftTorpType = CurVcr.LeftTorpType + 1
    END IF
    IF CurVcr.RightBeamCount > 0 AND SharedInt15%(Idx%) > 0 THEN
      CurVcr.RightTorpType = CurVcr.RightTorpType + 1
    END IF
  NEXT Idx%
  DrawExplosion
  IF CurVcr.RightDamage > 99 THEN
    LINE (320, 202)-(639, 439), 0, BF
    LINE (320, 202)-(639, 439), 11, B
    IF CurVcr.RightTemp = 0 THEN
      LoadResourcePic 330, 250, 51, 0, 0, 0
    END IF
    DestroyShipAnim 2
  END IF
  IF CurVcr.LeftDamage > 99 THEN
    LINE (1, 202)-(320, 439), 0, BF
    LINE (1, 202)-(320, 439), 11, B
    LoadResourcePic 10, 250, 51, 0, 0, 0
    DestroyShipAnim 1
  END IF
  LINE (2, 2)-(638, 199), 0, BF
  PSET (SharedInt9%, 100), 0
  IF CurVcr.LeftDamage < 100 OR CurVcr.LeftDamage < 150 AND CurVcr.LeftRace = 2 THEN
    DRAW "c11u20f10g10"
  END IF
  PSET (SharedInt10%, 100), 0
  IF CurVcr.RightTemp = 0 THEN
    IF CurVcr.RightDamage < 100 OR CurVcr.RightDamage < 150 AND CurVcr.RightRace = 2 THEN
      DRAW "c14u20g10f10"
    END IF
  ELSE
    DrawVectorText CurVcr.RightName, 330, 210
    TmpVal5% = NextVcrRand%
    LoadResourcePic 330, 250, TmpVal5%, 0, 1, 1
    InitVcrDisplay
    CIRCLE (SharedInt10%, 90), 15!, 14
    CIRCLE (SharedInt10%, 90), 7!, 14
    PSET (SharedInt10%, 90), 0
    DRAW "c14nu15nd15nr15nl15ne10nf10ng10nh10"
  END IF
  IF CurVcr.LeftCrew < 1 THEN
    SharedInt5% = 14
    SharedInt8% = 0
    SharedInt6% = 0
    IF CurVcr.LeftRace = SharedInt20% THEN
      DrawVectorText "We have been captured!!!", 150, 20
    ELSE
      DrawVectorText "We have captured the enemy!!!", 150, 20
    END IF
  END IF
  IF CurVcr.RightCrew < 1 THEN
    SharedInt5% = 14
    SharedInt8% = 0
    SharedInt6% = 0
    IF CurVcr.RightRace = SharedInt20% THEN
      DrawVectorText "We have been captured!!!", 150, 20
    ELSE
      DrawVectorText "We have captured the enemy!!!", 150, 20
    END IF
  END IF
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DrawStarfield - Plot random background stars across the combat viewport
' -----------------------------------------------------------------------------
SUB DrawStarfield
  IF CurVcr.LeftShields > 0 THEN
    CIRCLE (SharedInt9% + 3, 90), 14!, 13
  END IF
  IF CurVcr.RightShields > 0 THEN
    IF CurVcr.RightTemp = 0 THEN
      CIRCLE (SharedInt10% - 3, 90), 14!, 13
    ELSE
      CIRCLE (SharedInt10%, 90), 32!, 13
    END IF
  END IF
END SUB

' -----------------------------------------------------------------------------
' DrawExplosion - Render animated impact explosion burst on screen
' -----------------------------------------------------------------------------
SUB DrawExplosion
  PSET (SharedInt9%, 100), 0
  IF CurVcr.LeftDamage < 100 OR CurVcr.LeftDamage < 150 AND CurVcr.LeftRace = 2 THEN
    DRAW "c11u20f10g10"
  END IF
  IF CurVcr.RightTemp = 0 THEN
    PSET (SharedInt10%, 100), 0
    IF CurVcr.RightDamage < 100 OR CurVcr.RightDamage < 150 AND CurVcr.RightRace = 2 THEN
      DRAW "c14u20g10f10"
    END IF
  ELSE
    CIRCLE (SharedInt10%, 90), 15!, 14
    CIRCLE (SharedInt10%, 90), 7!, 14
    PSET (SharedInt10%, 90), 0
    DRAW "c14nu15nd15nr15nl15ne10nf10ng10nh10"
  END IF
  LOCATE 12, 33
  SharedInt11% = ABS(SharedInt9% - SharedInt10%)
  TmpStr$ = "[" + STR$(SharedInt11%) + "00 meters ]     "
  COLOR 12
  PRINT TmpStr$
  COLOR 11
  LOCATE 17, 27
  PRINT CurVcr.LeftShields; "   ";
  LOCATE 17, 66
  PRINT CurVcr.RightShields; "   ";
  LOCATE 18, 27
  PRINT CurVcr.LeftDamage; "%   ";
  LOCATE 18, 66
  PRINT CurVcr.RightDamage; "%   ";
  LOCATE 19, 27
  PRINT CurVcr.LeftCrew; "   ";
  IF CurVcr.RightTemp = 0 THEN
    LOCATE 19, 66
    PRINT CurVcr.RightCrew; "   ";
  END IF
  IF CurVcr.LeftAmmo > 0 OR CurVcr.LeftBeamCount > 0 THEN
    LOCATE 20, 27
    PRINT CurVcr.LeftTorpType; "  ";
  END IF
  IF CurVcr.RightAmmo > 0 OR CurVcr.RightBeamCount > 0 THEN
    LOCATE 20, 66
    PRINT CurVcr.RightTorpType; "  ";
  END IF
END SUB

' -----------------------------------------------------------------------------
' SyncHook - Empty hook called during combat animation loop
' -----------------------------------------------------------------------------
SUB SyncHook (Arg%)
END SUB

' -----------------------------------------------------------------------------
' FireLeftTorpedo - Fire a torpedo from the left ship and resolve hit/miss
' -----------------------------------------------------------------------------
SUB FireLeftTorpedo
  STATIC ModInt5%
  TmpVal% = VcrRandLookup%(1, 100)
  TmpVal2% = SharedInt10%
  TmpVal3% = 0
  IF TmpVal% < 35 THEN
    TmpVal2% = 620
    TmpVal3% = SGN(TmpVal% - 20)
  END IF
  PLAY "l64t255mso3f"
  TmpVal4% = 90
  FOR Idx% = SharedInt9% + 16 TO TmpVal2% STEP 4
    IF ModInt5% = 0 THEN
      ModInt5% = 1
      PSET (Idx%, TmpVal4%), 12
      DRAW "c12nu7nd7nl7nr7c15ne3nf3ng3nh3"
      PSET (Idx%, TmpVal4%), 0
      DRAW "c0nu7nd7nl7nr7ne3nf3ng3nh3"
    ELSE
      ModInt5% = 0
      PSET (Idx%, TmpVal4%), 12
      DRAW "c12ne5nf5ng5nh5c15nu3nd3nl3nr3"
      PSET (Idx%, TmpVal4%), 0
      DRAW "c0ne5nf5ng5nh5nu3nd3nl3nr3"
    END IF
    TmpVal4% = TmpVal4% + TmpVal3%
    IF TmpVal4% < 3 THEN
      TmpVal4% = 3
    END IF
    IF TmpVal4% > 190 THEN
      TmpVal4% = 190
    END IF
  NEXT Idx%
  IF TmpVal% >= 35 THEN
    IF CurVcr.RightShields > 0 THEN
      IF CurVcr.RightTemp = 0 THEN
        CIRCLE (SharedInt10% - 3, 90), 14!, 15
      ELSE
        CIRCLE (SharedInt10%, 90), 32!, 15
      END IF
    END IF
    LoadTorpSpec CurVcr.LeftBays
    DamageRightShip CurTorp.DamagePower * 2, CurTorp.KillPower * 2
  END IF
  DrawExplosion
END SUB

' -----------------------------------------------------------------------------
' FireRightTorpedo - Fire a torpedo from the right ship and resolve hit/miss
' -----------------------------------------------------------------------------
SUB FireRightTorpedo
  STATIC ModInt6%
  TmpVal% = VcrRandLookup%(1, 100)
  TmpVal2% = SharedInt9%
  TmpVal3% = 0
  IF TmpVal% < 35 THEN
    TmpVal2% = 10
    TmpVal3% = SGN(TmpVal% - 20)
  END IF
  PLAY "l64t255mso3f"
  TmpVal4% = 90
  FOR Idx% = SharedInt10% - 16 TO TmpVal2% STEP -4
    IF ModInt6% = 0 THEN
      ModInt6% = 1
      PSET (Idx%, TmpVal4%), 12
      DRAW "c12nu7nd7nl7nr7c15ne3nf3ng3nh3"
      PSET (Idx%, TmpVal4%), 0
      DRAW "c0nu7nd7nl7nr7ne3nf3ng3nh3"
    ELSE
      ModInt6% = 0
      PSET (Idx%, TmpVal4%), 12
      DRAW "c12ne5nf5ng5nh5c15nu3nd3nl3nr3"
      PSET (Idx%, TmpVal4%), 0
      DRAW "c0ne5nf5ng5nh5nu3nd3nl3nr3"
    END IF
    TmpVal4% = TmpVal4% + TmpVal3%
    IF TmpVal4% < 3 THEN
      TmpVal4% = 3
    END IF
    IF TmpVal4% > 190 THEN
      TmpVal4% = 190
    END IF
  NEXT Idx%
  IF TmpVal% >= 35 THEN
    IF CurVcr.LeftShields > 0 THEN
      CIRCLE (SharedInt9% + 3, 90), 14!, 15
    END IF
    LoadTorpSpec CurVcr.RightBays
    DamageLeftShip CurTorp.DamagePower * 2, CurTorp.KillPower * 2
  END IF
  DrawExplosion
END SUB

' -----------------------------------------------------------------------------
' DrawBattleHud - Render ship portraits, names, weapons, and telemetry bars
' -----------------------------------------------------------------------------
SUB DrawBattleHud
  CLS
  LINE (1, 1)-(639, 200), 13, B
  LINE (1, 202)-(320, 439), 11, B
  LINE (320, 202)-(639, 439), 11, B
  SharedInt5% = 14
  SharedInt8% = 0
  SharedInt6% = 0
  SharedInt7% = 0
  DrawVectorText CurVcr.LeftName, 20, 210
  DrawVectorText CurVcr.RightName, 330, 210
  SharedInt5% = 11
  DrawVectorText "< ESC = Quit >", 10, 450
  FOR Idx% = 1 TO 10
    PALETTE Idx%, 0&
  NEXT Idx%
  RecPos& = SharedInt3%(10, 1)
  RecPos2& = SharedInt3%(10, 2)
  RecPos3& = SharedInt3%(10, 3)
  RecPos4& = RecPos2& * 65536 + RecPos3& * 256& + RecPos&
  PALETTE 11, RecPos4&
  LoadResourcePic 10, 250, CurVcr.LeftPic, 0, 0, 1
  FOR Idx% = 1 TO 5
    SharedInt4%(Idx%, 1) = SharedInt3%(Idx%, 1)
    SharedInt4%(Idx%, 2) = SharedInt3%(Idx%, 2)
    SharedInt4%(Idx%, 3) = SharedInt3%(Idx%, 3)
  NEXT Idx%
  IF CurVcr.RightTemp = 0 THEN
    LoadResourcePic 330, 250, CurVcr.RightPic, 0, 0, 1
  END IF
  IF CurVcr.RightTemp = 1 THEN
    TmpVal% = NextVcrRand%
    LoadResourcePic 330, 250, TmpVal%, 0, 0, 1
  END IF
  FOR Idx% = 330 TO 435
    FOR Idx2% = 250 TO 350
      TmpVal2% = POINT(Idx%, Idx2%)
      IF TmpVal2% > 5 AND TmpVal2% < 12 THEN
        PSET (Idx%, Idx2%), 0
      END IF
    NEXT Idx2%
  NEXT Idx%
  FOR Idx% = 10 TO 115
    FOR Idx2% = 250 TO 350
      TmpVal2% = POINT(Idx%, Idx2%)
      IF TmpVal2% < 6 THEN
        IF TmpVal2% > 0 THEN
          TmpVal2% = TmpVal2% + 5
          PSET (Idx%, Idx2%), TmpVal2%
        END IF
      ELSE
        IF TmpVal2% < 12 THEN
          PSET (Idx%, Idx2%), 0
        END IF
      END IF
    NEXT Idx2%
  NEXT Idx%
  IF CurVcr.RightTemp = 1 THEN
    InitVcrDisplay
  END IF
  FOR Idx% = 6 TO 10
    RecPos5& = SharedInt4%(Idx% - 5, 1)
    RecPos6& = SharedInt4%(Idx% - 5, 2)
    RecPos7& = SharedInt4%(Idx% - 5, 3)
    RecPos8& = RecPos6& * 65536 + RecPos7& * 256& + RecPos5&
    PALETTE Idx%, RecPos8&
  NEXT Idx%
  FOR Idx% = 1 TO 5
    RecPos5& = SharedInt3%(Idx%, 1)
    RecPos6& = SharedInt3%(Idx%, 2)
    RecPos7& = SharedInt3%(Idx%, 3)
    RecPos8& = RecPos6& * 65536 + RecPos7& * 256& + RecPos5&
    PALETTE Idx%, RecPos8&
  NEXT Idx%
  COLOR 11
  LOCATE 17, 17
  PRINT "Shields:";
  LOCATE 18, 17
  PRINT "Damage:";
  LOCATE 19, 17
  PRINT "Crew:";
  LOCATE 20, 17
  IF CurVcr.LeftBays > 0 THEN
    PRINT "Torpedoes:";
    LoadTorpSpec CurVcr.LeftBays
    LOCATE 21, 17
    PRINT CurTorp.TorpName
  END IF
  IF CurVcr.LeftBeamCount > 0 THEN
    PRINT "Fighters:";
  END IF
  LOCATE 17, 56
  PRINT "Shields:";
  LOCATE 18, 56
  PRINT "Damage:";
  LOCATE 19, 56
  IF CurVcr.RightTemp = 0 THEN
    PRINT "Crew:";
    LOCATE 20, 56
    IF CurVcr.RightBays > 0 THEN
      PRINT "Torpedoes:";
      LoadTorpSpec CurVcr.RightBays
      LOCATE 21, 56
      PRINT CurTorp.TorpName
    END IF
  END IF
  LOCATE 20, 56
  IF CurVcr.RightBeamCount > 0 THEN
    PRINT "Fighters:";
  END IF
  IF CurVcr.LeftBeamType > 0 THEN
    LOCATE 24, 2
    PRINT "Beam";
    LOCATE 25, 2
    PRINT "Weapons";
    LoadBeamSpec CurVcr.LeftHull
    LOCATE 26, 2
    PRINT CurBeam.BeamName
  END IF
  IF CurVcr.RightBeamType > 0 THEN
    LOCATE 24, 42
    PRINT "Beam";
    LOCATE 25, 42
    PRINT "Weapons";
    LoadBeamSpec CurVcr.RightHull
    LOCATE 26, 42
    PRINT CurBeam.BeamName
  END IF
END SUB

' -----------------------------------------------------------------------------
' ResetBattleState - Reset weapon charge arrays and fighter slots before replay
' -----------------------------------------------------------------------------
SUB ResetBattleState
  RandSeed& = CurVcr.Seed
  SharedInt9% = 30
  IF CurVcr.RightTemp = 0 THEN
    SharedInt10% = 610
  ELSE
    SharedInt10% = 570
  END IF
  TmpVal% = 100 - CurVcr.LeftDamage
  TmpVal2% = 100 - CurVcr.RightDamage
  IF CurVcr.LeftShields > TmpVal% THEN
    CurVcr.LeftShields = TmpVal%
  END IF
  IF CurVcr.RightShields > TmpVal2% THEN
    CurVcr.RightShields = TmpVal2%
  END IF
  IF CurVcr.LeftBeamType = 0 AND CurVcr.LeftAmmo = 0 AND CurVcr.LeftBeamCount = 0 THEN
    CurVcr.LeftShields = 0
  END IF
  IF CurVcr.RightTemp = 0 AND CurVcr.RightBeamType = 0 AND CurVcr.RightAmmo = 0 AND CurVcr.RightBeamCount = 0 THEN
    CurVcr.RightShields = 0
  END IF
  IF CurVcr.RightTemp = 1 AND CurVcr.RightCrew < 1 THEN
    CurVcr.RightShields = 0
  END IF
END SUB
