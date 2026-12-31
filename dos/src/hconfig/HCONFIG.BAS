' =============================================================================
' HCONFIG.BAS - VGA Planets Host Configuration Utility (HCONFIG.HST)
'
' Edits host game rules in HCONFIG.HST and exports CONFIG.TXT summaries.
' =============================================================================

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
  SmallMaxNeut AS LONG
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
DECLARE SUB EditConfigPage (Arg%)
DECLARE SUB InputIntRange (Arg%, Arg2%, Arg3%)
DECLARE SUB InputLongRange (LongArg&, LongArg2&, LongArg3&)
DECLARE SUB PromptYesNo (Arg%)
DECLARE SUB DrawPageLeft (Arg%)
DECLARE FUNCTION GetRaceName$ (Arg%, Arg2%)
DECLARE SUB WriteConfigLine (TextArg$)
DECLARE SUB DisplayConfigPage (Arg%)
DECLARE SUB ExportConfigTxt ()
DECLARE SUB InitDefaultConfig ()
DECLARE SUB DrawPageRight (Arg%)
DECLARE SUB RunConfigMenu ()
DECLARE SUB ShowLegacyScreen ()
DECLARE FUNCTION YesNoStr$ (Arg%)
DIM SHARED HostCfg AS HostConfigRec, GameDir$, CurPage%, CfgChanged%, MenuFlags%(11), CfgFileNum%, TxtFileNum%
  FOR ModInt% = 1 TO 11
    MenuFlags%(ModInt%) = 1
  NEXT ModInt%
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN
    GameDir$ = LTRIM$(RTRIM$(GameDir$))
  END IF
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  COLOR 1, 1
  CLS
  IF LEN(DIR$(GameDir$ + "hconfig.hst")) > 0 THEN
    OPEN GameDir$ + "hconfig.hst" FOR BINARY AS #1
    GET #1, 1&, HostCfg
    CLOSE #1
  END IF
  CurPage% = 1
  CfgChanged% = 1
  RunConfigMenu
  DrawPageRight CfgChanged%
  LOCATE 25, 1
  COLOR 14, 2
  PRINT " <D>efaults  <Arrow keys> <Enter> <Page Up> <Page Down> <S>ave <C>ancel         ";
  DO
    ModStr$ = INKEY$
    IF ModStr$ <> "" THEN
      ModStr2$ = ModStr$
      IF CHR$(0) + CHR$(73) = ModStr2$ THEN
        IF CurPage% > 1 THEN
          CurPage% = CurPage% - 1
          CfgChanged% = MenuFlags%(CurPage%)
          RunConfigMenu
        ELSE
          CurPage% = 11
          CfgChanged% = MenuFlags%(CurPage%)
          RunConfigMenu
        END IF
      ELSEIF CHR$(0) + CHR$(81) = ModStr2$ THEN
        IF CurPage% < 11 THEN
          CurPage% = CurPage% + 1
          CfgChanged% = MenuFlags%(CurPage%)
          RunConfigMenu
        ELSE
          CurPage% = 1
          CfgChanged% = MenuFlags%(CurPage%)
          RunConfigMenu
        END IF
      ELSEIF CHR$(0) + CHR$(72) = ModStr2$ THEN
        IF CfgChanged% > 1 THEN
          DrawPageLeft CfgChanged%
          CfgChanged% = CfgChanged% - 1
          MenuFlags%(CurPage%) = CfgChanged%
          DrawPageRight CfgChanged%
        END IF
      ELSEIF CHR$(0) + CHR$(80) = ModStr2$ THEN
        IF CfgChanged% < CfgFileNum% THEN
          DrawPageLeft CfgChanged%
          CfgChanged% = CfgChanged% + 1
          MenuFlags%(CurPage%) = CfgChanged%
          DrawPageRight CfgChanged%
        END IF
      ELSEIF CHR$(13) = ModStr2$ THEN
        EditConfigPage CfgChanged%
      ELSEIF ModStr2$ = "S" OR ModStr2$ = "s" THEN
        OPEN GameDir$ + "hconfig.hst" FOR BINARY AS #1
        PUT #1, 1&, HostCfg
        CLOSE #1
        LOCATE 22, 10
        COLOR 15, 12
        ExportConfigTxt
        PRINT "Data saved to disk as:  HCONFIG.HST"
        LOCATE 23, 10
        PRINT GameDir$ + "CONFIG.TXT file has been made"
        SLEEP 6&
        COLOR 7, 0
        CLS
        END
      ELSE
        IF ModStr2$ <> "C" AND ModStr2$ <> "c" THEN GOTO MainLbl
        LOCATE 23, 10
        COLOR 14, 12
        PRINT " Changes NOT saved Exiting program"
        SLEEP 3&
        COLOR 7, 0
        CLS
        END
        GOTO MainLbl2
MainLbl:
        IF ModStr2$ = "D" OR ModStr2$ = "d" THEN
          InitDefaultConfig
          RunConfigMenu
          GOTO MainLbl2
        END IF
      END IF
    END IF
MainLbl2:
  LOOP

' -----------------------------------------------------------------------------
' EditConfigPage - Edit configuration parameters for the selected menu page
' -----------------------------------------------------------------------------
SUB EditConfigPage (Arg%)
  COLOR 10, 0
  LOCATE 23, 1
  PRINT STRING$(80, " ");
  LOCATE 23, 1
  SELECT CASE CurPage%
  CASE 1
    SELECT CASE Arg%
    CASE 1
      PRINT " Recycle rate of colonizing ships ";
      InputIntRange TmpVal%, 100, 0
      HostCfg.RecycleRate = TmpVal%
    CASE 2
      PRINT " Odds of a large meteor impact    ";
      InputIntRange TmpVal%, 100, 0
      HostCfg.LargeMeteorOdds = TmpVal%
    CASE 3
      PRINT " Mine fields                      ";
      PromptYesNo HostCfg.AllowMines
    CASE 4
      PRINT " Web Mine Fields                  ";
      PromptYesNo HostCfg.AllowWebMines
    CASE 5
      PRINT " Alchemy Ships                    ";
      PromptYesNo HostCfg.AllowAlchemy
    CASE 6
      PRINT " Delete old messages              ";
      PromptYesNo HostCfg.DeleteOldMsgs
    CASE 7
      PRINT " Disable all passwords            ";
      PromptYesNo HostCfg.DisablePasswords
    CASE ELSE
      BEEP
    END SELECT
  CASE 2
    TmpStr$ = " " + GetRaceName$(Arg%, 1) + " ground combat ratio "
    PRINT TmpStr$;
    InputIntRange HostCfg.GroundKillRatio(Arg%), 40, 1
  CASE 3
    TmpStr$ = " " + GetRaceName$(Arg%, 1) + " ground defense ratio "
    PRINT TmpStr$;
    InputIntRange HostCfg.GroundDefRatio(Arg%), 40, 1
  CASE 4
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " free starbase fighters "
    PRINT TmpStr$;
    InputIntRange HostCfg.FreeBaseFighters(Arg%), 50, 0
  CASE 5
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " mineral mining rate "
    PRINT TmpStr$;
    InputIntRange HostCfg.RaceMiningRate(Arg%), 500, 50
  CASE 6
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " taxes collected "
    PRINT TmpStr$;
    InputIntRange HostCfg.RaceTaxRate(Arg%), 500, 50
  CASE 7
    SELECT CASE Arg%
    CASE 1
      PRINT " Rebels build fighters in space   ";
      PromptYesNo HostCfg.RebelsBuildFighters
    CASE 2
      PRINT " Colonies build fighters in space ";
      PromptYesNo HostCfg.ColoniesBuildFighters
    CASE 3
      PRINT " Robots build fighters in space   ";
      PromptYesNo HostCfg.RobotsBuildFighters
    CASE 4
      PRINT " Cloaked ships may be Robbed      ";
      PromptYesNo HostCfg.RobCloakedShips
    CASE 5
      PRINT " Empire's Dark Sense range        ";
      InputIntRange HostCfg.DarkSenseRange, 3000, 50
    CASE 6
      PRINT " Lizards can use hiss mission     ";
      PromptYesNo HostCfg.AllowHiss
    CASE 7
      PRINT " Rebels can use ground attack     ";
      PromptYesNo HostCfg.AllowRebelGround
    CASE 8
      PRINT " The Feds can super refit         ";
      PromptYesNo HostCfg.AllowSuperRefit
    CASE 9
      PRINT " Cyborg assimulation rate         ";
      InputIntRange HostCfg.BorgAssimRate, 100, 0
    CASE 10
      PRINT " Colonial fighter mine sweep rate ";
      InputIntRange HostCfg.ColFighterSweepRate, 50, 0
    CASE 11
      PRINT " Colonial fighter can sweep webs  ";
      PromptYesNo HostCfg.ColFighterSweepWeb
    CASE 12
      PRINT " Effect of HISSS mission (1-10)   ";
      InputIntRange HostCfg.HissEffectRate, 10, 0
    CASE 13
      PRINT " Rob mission failure rate         ";
      InputIntRange HostCfg.RobFailOdds, 50, 0
    CASE 14
      PRINT " Planets can attack Rebel ships   ";
      PromptYesNo HostCfg.PlanetsAttackRebels
    CASE 15
      PRINT " Planets can attack Fascist ships ";
      PromptYesNo HostCfg.PlanetsAttackKlingons
    CASE 16
      PRINT " Science ship bonus               ";
      PromptYesNo HostCfg.AllowScienceMissions
    CASE 17
      PRINT " Fed crew bonus                   ";
      PromptYesNo HostCfg.AllowFedCrewBonus
    END SELECT
  CASE 8
    SELECT CASE Arg%
    CASE 1
      PRINT " Odds that a cloak will fail          ";
      InputIntRange HostCfg.CloakFailRate, 50, 0
    CASE 2
      PRINT " Fuel used to cloak                   ";
      InputIntRange HostCfg.CloakFuelBurn, 50, 0
    CASE 3
      PRINT " Ships without fuel can move          ";
      PromptYesNo HostCfg.AllowNoFuelMove
    CASE 4
      PRINT " Ship visible range (StarCharts)      ";
      InputIntRange HostCfg.ScanRange, 3000, 0
    CASE 5
      PRINT " Sensor mission range                 ";
      InputIntRange HostCfg.SensorRange, 3000, 0
    CASE 6
      PRINT " New natives will appear              ";
      PromptYesNo HostCfg.AllowNewNatives
    CASE 7
      PRINT " Planetary 'NUK' friendly codes       ";
      PromptYesNo HostCfg.AllowPlanetsAttack
    CASE 8
      PRINT " Overpopulations eat supplies         ";
      PromptYesNo HostCfg.ClimateLimitsPop
    CASE 9
      PRINT " Isotope Trans-uranium Mutation rate  ";
      InputIntRange HostCfg.TransuraniumRate, 3000, 0
    CASE 10
      PRINT " Planetary structures decay rate      ";
      InputIntRange HostCfg.StructDecayRate, 30, 0
    CASE 11
      PRINT " Web mine decay rate                  ";
      InputIntRange HostCfg.WebDecayRate, 30, 0
    CASE 12
      PRINT " Mine field decay rate                ";
      InputIntRange HostCfg.MineDecayRate, 30, 0
    CASE 13
      PRINT " Odds of hitting a mine per L/Y       ";
      InputIntRange HostCfg.MineHitOdds, 100, 1
    CASE 14
      PRINT " Odds of hitting a web per  L/Y       ";
      InputIntRange HostCfg.WebHitOdds, 100, 1
    CASE 15
      PRINT " Maximum mine field radius  L/Ys      ";
      InputIntRange HostCfg.MaxMineRadius, 3000, 10
    CASE 16
      PRINT " Mine detect range          L/Ys      ";
      InputIntRange HostCfg.MineScanRange, 3000, 25
    CASE 17
      PRINT " Mines destroy enemy mines            ";
      PromptYesNo HostCfg.MinesDestroyMines
    END SELECT
  CASE 9
    SELECT CASE Arg%
    CASE 1
      PRINT " Engine tech boosts shield power      ";
      PromptYesNo HostCfg.AllowEngineShield
    CASE 2
      PRINT " Engine tech boosts shield power %    ";
      InputIntRange HostCfg.EngineShieldPct, 100, 0
    CASE 3
      PRINT " Mine field sweep rate                ";
      InputIntRange HostCfg.MineSweepRate, 40, 0
    CASE 4
      PRINT " Web mine field sweep rate            ";
      InputIntRange HostCfg.WebSweepRate, 40, 0
    CASE 5
      PRINT " Mine field sweep range  (LY's)       ";
      InputIntRange HostCfg.MineSweepRange, 25, 0
    CASE 6
      PRINT " Web mine field sweep range (LY's)    ";
      InputIntRange HostCfg.WebSweepRange, 25, 0
    CASE 7
      PRINT " Cloaked ship will hit mine odds      ";
      InputIntRange HostCfg.CloakedMineHitOdds, 1000, 0
    CASE 8
      PRINT " Amount of damage that prevents cloak ";
      InputIntRange HostCfg.DamageForCloakFail, 150, 1
    CASE 9
      PRINT " Ships with one engine can tow        ";
      PromptYesNo HostCfg.AllowOneEngineTow
    CASE 10
      PRINT " Hyperdrive ships                     ";
      PromptYesNo HostCfg.AllowHyperjump
    CASE 11
      PRINT " Climate death rate                   ";
      InputIntRange HostCfg.ClimateDeathRate, 100, 0
    CASE 12
      PRINT " Planets have gravity wells           ";
      PromptYesNo HostCfg.AllowGravityWells
    CASE 13
      PRINT " Crystal people like desert worlds    ";
      PromptYesNo HostCfg.CrystalsPreferDesert
    CASE 14
      PRINT " Normal mines destroy web mines       ";
      PromptYesNo HostCfg.MinesDestroyWebs
    CASE 15
      PRINT " Climate limits population            ";
      PromptYesNo HostCfg.ClimateLimitsPop2
    END SELECT
  CASE 10
    SELECT CASE Arg%
    CASE 1
      PRINT " Odds of small meteor impact on all   ";
      InputIntRange HostCfg.SmallMeteorOdds, 100, 0
    CASE 2
      PRINT "    Minimum Neutronium                ";
      InputLongRange HostCfg.SmallMinNeut, 1000&, 0&
    CASE 3
      PRINT "    Minimum Duranium                  ";
      InputLongRange HostCfg.SmallMinDur, 1000&, 0&
    CASE 4
      PRINT "    Minimum Tritanium                 ";
      InputLongRange HostCfg.SmallMinTrit, 1000&, 0&
    CASE 5
      PRINT "    Minimum Molybdenum                ";
      InputLongRange HostCfg.SmallMinMoly, 1000&, 0&
    CASE 6
      PRINT "    Maximum Neutronium                ";
      InputLongRange HostCfg.SmallMaxNeut, 2000&, 0&
    CASE 7
      PRINT "    Maximum Duranium                  ";
      InputLongRange HostCfg.SmallMaxDur, 2000&, 0&
    CASE 8
      PRINT "    Maximum Tritanium                 ";
      InputLongRange HostCfg.SmallMaxTrit, 2000&, 0&
    CASE 9
      PRINT "    Maximum Molybdenum                ";
      InputLongRange HostCfg.SmallMaxMoly, 2000&, 0&
    CASE 10
      PRINT " Number of LARGE meteors impacting    ";
      InputIntRange HostCfg.LargeMeteorCount, 100, 0
    CASE 11
      PRINT "    Minimum Neutronium                ";
      InputLongRange HostCfg.LargeMinNeut, 32000&, 0&
    CASE 12
      PRINT "    Minimum Duranium                  ";
      InputLongRange HostCfg.LargeMinDur, 32000&, 0&
    CASE 13
      PRINT "    Minimum Tritanium                 ";
      InputLongRange HostCfg.LargeMinTrit, 32000&, 0&
    CASE 14
      PRINT "    Minimum Molybdenum                ";
      InputLongRange HostCfg.LargeMinMoly, 32000&, 0&
    CASE 15
      PRINT "    Maximum Neutronium                ";
      InputLongRange HostCfg.LargeMaxNeut, 32000&, 0&
    CASE 16
      PRINT "    Maximum Duranium                  ";
      InputLongRange HostCfg.LargeMaxDur, 32000&, 0&
    CASE 17
      PRINT "    Maximum Tritanium                 ";
      InputLongRange HostCfg.LargeMaxTrit, 32000&, 0&
    CASE 18
      PRINT "    Maximum Molybdenum                ";
      InputLongRange HostCfg.LargeMaxMoly, 32000&, 0&
    CASE 19
      PRINT "    Send Meteor Messages              ";
      PromptYesNo HostCfg.SendMeteorMsgs
    END SELECT
  CASE 11
    SELECT CASE Arg%
    CASE 1
      PRINT "   Maximum income per planet          ";
      InputLongRange HostCfg.MaxPlanetIncome, 30000&, 1000&
    CASE 2
      PRINT "   Ion Storm activity                 ";
      InputIntRange HostCfg.IonStormActivity, 50, 0
    CASE 3
      PRINT "   Firecloud Warp Chunnel             ";
      PromptYesNo HostCfg.AllowChunneling
    CASE 4
      PRINT "   Advanced Birdmen Super Spi        ";
      PromptYesNo HostCfg.AllowDeluxeSuperSpy
    CASE 5
      PRINT "   Ion storms hide minefields        ";
      PromptYesNo HostCfg.IonStormsHideMines
    CASE 6
      PRINT "   Glory device (D19, Saber)         ";
      PromptYesNo HostCfg.AllowGloryDevice
    CASE 7
      PRINT "   Loki Class Anti-cloaker function  ";
      PromptYesNo HostCfg.AllowAntiCloak
    CASE 8
      PRINT "   Lady Royale Gambling Ship         ";
      PromptYesNo HostCfg.AllowGamblingShips
    CASE 9
      PRINT "   Cloaked ships can attack          ";
      PromptYesNo HostCfg.AllowCloakedAttack
    CASE 10
      PRINT "   Ship Cloning                      ";
      PromptYesNo HostCfg.AllowShipCloning
    CASE 11
      PRINT "   Crystal/Privateer Boarding Party  ";
      PromptYesNo HostCfg.AllowBoardingParties
    CASE 12
      PRINT "   Star Destroyer Imperial Assult    ";
      PromptYesNo HostCfg.AllowImperialAssault
    CASE 13
      PRINT "   Cobol class free fuel per LY       ";
      InputIntRange HostCfg.RamScoopFuelPerLY, 4, 0
    CASE 14
      PRINT "   Aries can convert minerals to fuel ";
      PromptYesNo HostCfg.AllowBuildFighters
    CASE 15
      PRINT "   Bioscanners                        ";
      PromptYesNo HostCfg.AllowBioscanners
    CASE 16
      PRINT "   Hull Tech not slowed by mine hits  ";
      InputIntRange HostCfg.HullTechNotSlowed, 10, 1
    END SELECT
  CASE ELSE
    BEEP
  END SELECT
  COLOR 7, 1
  LOCATE 23, 1
  PRINT STRING$(80, " ");
  DrawPageRight CfgChanged%
END SUB

' -----------------------------------------------------------------------------
' InputIntRange - Read a clamped integer (0..32000) from the keyboard
' -----------------------------------------------------------------------------
SUB InputIntRange (Arg%, Arg2%, Arg3%)
  DIM RecPos&
  CurRow% = CSRLIN
  CurCol% = POS(0)
  COLOR 12
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF INSTR("0123456789", KeyIn$) THEN
      TmpStr$ = TmpStr$ + KeyIn$
      LOCATE CurRow%, CurCol%
      PRINT TmpStr$; "   ";
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ THEN
      IF LEN(TmpStr$) > 1 THEN
        TmpStr$ = LEFT$(TmpStr$, LEN(TmpStr$) - 1)
      ELSE
        TmpStr$ = ""
      END IF
      LOCATE CurRow%, CurCol%
      PRINT TmpStr$; "   ";
    END IF
    RecPos& = VAL(TmpStr$)
    IF RecPos& > 32000& THEN
      BEEP
      TmpStr$ = ""
      LOCATE CurRow%, CurCol%
      PRINT "        ";
    END IF
    IF CHR$(13) = KeyIn$ THEN
      Arg% = RecPos&
      TmpVal% = 1
    END IF
  LOOP
  IF Arg% > Arg2% THEN
    Arg% = Arg2%
  END IF
  IF Arg% < Arg3% THEN
    Arg% = Arg3%
  END IF
END SUB

' -----------------------------------------------------------------------------
' InputLongRange - Read a clamped long integer from the keyboard
' -----------------------------------------------------------------------------
SUB InputLongRange (LongArg&, LongArg2&, LongArg3&)
  DIM RecPos&
  CurRow& = CSRLIN
  CurCol& = POS(0)
  COLOR 12
  DO WHILE RecPos2& = 0&
    KeyIn$ = INKEY$
    IF INSTR("0123456789", KeyIn$) THEN
      TmpStr$ = TmpStr$ + KeyIn$
      LOCATE CurRow&, CurCol&
      PRINT TmpStr$; "   ";
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ THEN
      IF LEN(TmpStr$) > 1 THEN
        TmpStr$ = LEFT$(TmpStr$, LEN(TmpStr$) - 1)
      ELSE
        TmpStr$ = ""
      END IF
      LOCATE CurRow&, CurCol&
      PRINT TmpStr$; "   ";
    END IF
    RecPos& = VAL(TmpStr$)
    IF RecPos& > 32000& THEN
      BEEP
      TmpStr$ = ""
      LOCATE CurRow&, CurCol&
      PRINT "        ";
    END IF
    IF CHR$(13) = KeyIn$ THEN
      LongArg& = RecPos&
      RecPos2& = 1&
    END IF
  LOOP
  IF LongArg& > LongArg2& THEN
    LongArg& = LongArg2&
  END IF
  IF LongArg& < LongArg3& THEN
    LongArg& = LongArg3&
  END IF
END SUB

' -----------------------------------------------------------------------------
' PromptYesNo - Prompt '(Yes or No)?' and return 1 for Yes or 0 for No
' -----------------------------------------------------------------------------
SUB PromptYesNo (Arg%)
  COLOR 12
  PRINT " (Yes or No)?";
  DO WHILE TmpVal% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "Y" OR KeyIn$ = "y" THEN
      Arg% = 1
      TmpVal% = 1
    END IF
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN
      Arg% = 0
      TmpVal% = 1
    END IF
  LOOP
END SUB

' -----------------------------------------------------------------------------
' DrawPageLeft - Display the left-hand page of host configuration settings
' -----------------------------------------------------------------------------
SUB DrawPageLeft (Arg%)
  COLOR 7, 1
  LOCATE Arg% + 3, 1
  DisplayConfigPage Arg%
END SUB

' -----------------------------------------------------------------------------
' GetRaceName$ - Read race name (1=long, 2=plural, 3=adjective) from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION GetRaceName$ (Arg%, Arg2%)
  IF Arg% < 1 OR Arg% > 11 THEN EXIT FUNCTION
  SELECT CASE Arg2%
  CASE 1
    TmpVal% = 30
    TmpVal2% = (Arg% - 1) * 30 + 1
  CASE 2
    TmpVal% = 20
    TmpVal2% = (Arg% - 1) * 20 + 331
  CASE 3
    TmpVal% = 12
    TmpVal2% = (Arg% - 1) * 12 + 551
  CASE ELSE
    EXIT FUNCTION
  END SELECT
  StrBuf$ = STRING$(TmpVal%, 32)
  FileNum% = FREEFILE
  OPEN GameDir$ + "RACE.NM" FOR BINARY AS #FileNum%
  GET #FileNum%, TmpVal2%, StrBuf$
  CLOSE #FileNum%
  FOR Idx% = 1 TO LEN(StrBuf$)
    IF ASC(MID$(StrBuf$, Idx%, 1)) > 127 OR ASC(MID$(StrBuf$, Idx%, 1)) < 12 THEN
      MID$(StrBuf$, Idx%, 1) = " "
    END IF
  NEXT Idx%
  GetRaceName$ = RTRIM$(LTRIM$(StrBuf$))
END FUNCTION

' -----------------------------------------------------------------------------
' WriteConfigLine - Write a single formatted line to CONFIG.TXT
' -----------------------------------------------------------------------------
SUB WriteConfigLine (TextArg$)
  TextArg$ = TextArg$ + CHR$(10) + CHR$(13)
  PUT #TxtFileNum%,, TextArg$
END SUB

' -----------------------------------------------------------------------------
' DisplayConfigPage - Render all settings for the specified configuration page
' -----------------------------------------------------------------------------
SUB DisplayConfigPage (Arg%)
  SELECT CASE CurPage%
  CASE 1
    SELECT CASE Arg%
    CASE 1
      PRINT " Recycle rate of colonizing ships "; HostCfg.RecycleRate; " %";
    CASE 2
      PRINT " Odds of a large meteor impact    "; HostCfg.LargeMeteorOdds; " %";
    CASE 3
      PRINT " Mine fields                      "; YesNoStr$(HostCfg.AllowMines);
    CASE 4
      PRINT " Web Mine Fields                  "; YesNoStr$(HostCfg.AllowWebMines);
    CASE 5
      PRINT " Alchemy Ships                    "; YesNoStr$(HostCfg.AllowAlchemy);
    CASE 6
      PRINT " Delete old messages              "; YesNoStr$(HostCfg.DeleteOldMsgs);
    CASE 7
      PRINT " Disable all passwords            "; YesNoStr$(HostCfg.DisablePasswords);
    CASE ELSE
      BEEP
    END SELECT
  CASE 2
    TmpStr$ = " " + GetRaceName$(Arg%, 1) + " ground combat ratio "
    PRINT TmpStr$;
    TmpVal% = 60 - LEN(TmpStr$)
    PRINT STRING$(TmpVal%, " ");
    IF HostCfg.GroundKillRatio(Arg%) > 9 THEN
      PRINT HostCfg.GroundKillRatio(Arg%); " : 1";
    ELSE
      PRINT HostCfg.GroundKillRatio(Arg%); "  : 1";
    END IF
  CASE 3
    TmpStr$ = " " + GetRaceName$(Arg%, 1) + " ground defense ratio "
    PRINT TmpStr$;
    TmpVal% = 60 - LEN(TmpStr$)
    PRINT STRING$(TmpVal%, " ");
    IF HostCfg.GroundDefRatio(Arg%) > 9 THEN
      PRINT HostCfg.GroundDefRatio(Arg%); " : 1";
    ELSE
      PRINT HostCfg.GroundDefRatio(Arg%); "  : 1";
    END IF
  CASE 4
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " free starbase fighters "
    PRINT TmpStr$;
    TmpVal% = 60 - LEN(TmpStr$)
    PRINT STRING$(TmpVal%, " "); HostCfg.FreeBaseFighters(Arg%);
  CASE 5
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " mineral mining rate "
    PRINT TmpStr$;
    TmpVal% = 60 - LEN(TmpStr$)
    PRINT STRING$(TmpVal%, " "); HostCfg.RaceMiningRate(Arg%); " %";
  CASE 6
    TmpStr$ = " " + GetRaceName$(Arg%, 2) + " taxes collected "
    PRINT TmpStr$;
    TmpVal% = 60 - LEN(TmpStr$)
    PRINT STRING$(TmpVal%, " "); HostCfg.RaceTaxRate(Arg%); " %";
  CASE 7
    SELECT CASE Arg%
    CASE 1
      PRINT " Rebels build fighters in space   "; YesNoStr$(HostCfg.RebelsBuildFighters);
    CASE 2
      PRINT " Colonies build fighters in space "; YesNoStr$(HostCfg.ColoniesBuildFighters);
    CASE 3
      PRINT " Robots build fighters in space   "; YesNoStr$(HostCfg.RobotsBuildFighters);
    CASE 4
      PRINT " Cloaked ships may be Robbed      "; YesNoStr$(HostCfg.RobCloakedShips);
    CASE 5
      PRINT " Empire's Dark Sense range        "; HostCfg.DarkSenseRange;
    CASE 6
      PRINT " Lizards can use hiss mission     "; YesNoStr$(HostCfg.AllowHiss);
    CASE 7
      PRINT " Rebels can use ground attack     "; YesNoStr$(HostCfg.AllowRebelGround);
    CASE 8
      PRINT " The Feds can super refit         "; YesNoStr$(HostCfg.AllowSuperRefit);
    CASE 9
      PRINT " Cyborg assimulation rate         "; HostCfg.BorgAssimRate; " %";
    CASE 10
      PRINT " Colonial fighter mine sweep rate "; HostCfg.ColFighterSweepRate;
    CASE 11
      PRINT " Colonial fighter can sweep webs  "; YesNoStr$(HostCfg.ColFighterSweepWeb);
    CASE 12
      PRINT " Effect of HISSS mission          "; HostCfg.HissEffectRate;
    CASE 13
      PRINT " Rob mission failure rate         "; HostCfg.RobFailOdds; " %";
    CASE 14
      PRINT " Planets can attack Rebel ships   "; YesNoStr$(HostCfg.PlanetsAttackRebels);
    CASE 15
      PRINT " Planets can attack Fascist ships "; YesNoStr$(HostCfg.PlanetsAttackKlingons);
    CASE 16
      PRINT " Science ship bonus               "; YesNoStr$(HostCfg.AllowScienceMissions);
    CASE 17
      PRINT " Fed crew bonus                   "; YesNoStr$(HostCfg.AllowFedCrewBonus);
    END SELECT
  CASE 8
    SELECT CASE Arg%
    CASE 1
      PRINT " Odds that a cloak will fail          "; HostCfg.CloakFailRate; " %";
    CASE 2
      PRINT " Fuel used to cloak                   "; HostCfg.CloakFuelBurn;
    CASE 3
      PRINT " Ships without fuel can move          "; YesNoStr$(HostCfg.AllowNoFuelMove);
    CASE 4
      PRINT " Ship visible range (StarCharts)      "; HostCfg.ScanRange;
    CASE 5
      PRINT " Sensor mission range                 "; HostCfg.SensorRange;
    CASE 6
      PRINT " New natives will appear              "; YesNoStr$(HostCfg.AllowNewNatives);
    CASE 7
      PRINT " Planetary 'NUK' friendly codes       "; YesNoStr$(HostCfg.AllowPlanetsAttack);
    CASE 8
      PRINT " Overpopulations eat supplies         "; YesNoStr$(HostCfg.ClimateLimitsPop);
    CASE 9
      PRINT " Isotope Trans-uranium Mutation rate  "; HostCfg.TransuraniumRate;
    CASE 10
      PRINT " Planetary structures decay rate      "; HostCfg.StructDecayRate;
    CASE 11
      PRINT " Web mine decay rate                  "; HostCfg.WebDecayRate; " %";
    CASE 12
      PRINT " Mine field decay rate                "; HostCfg.MineDecayRate; " %";
    CASE 13
      PRINT " Odds of hitting a mine per L/Y       "; HostCfg.MineHitOdds; " %";
    CASE 14
      PRINT " Odds of hitting a web per L/Y        "; HostCfg.WebHitOdds; " %";
    CASE 15
      PRINT " Maximum mine field radius            "; HostCfg.MaxMineRadius;
    CASE 16
      PRINT " Mine detect range                    "; HostCfg.MineScanRange;
    CASE 17
      PRINT " Mines destroy enemy mines            "; YesNoStr$(HostCfg.MinesDestroyMines);
    END SELECT
  CASE 9
    SELECT CASE Arg%
    CASE 1
      PRINT " Engine tech boosts shield power      "; YesNoStr$(HostCfg.AllowEngineShield);
    CASE 2
      PRINT " Engine tech boosts shield power %    "; HostCfg.EngineShieldPct;
    CASE 3
      PRINT " Mine field sweep rate                "; HostCfg.MineSweepRate;
    CASE 4
      PRINT " Web mine field sweep rate            "; HostCfg.WebSweepRate;
    CASE 5
      PRINT " Mine field sweep range  (LY's)       "; HostCfg.MineSweepRange;
    CASE 6
      PRINT " Web mine field sweep range (LY's)    "; HostCfg.WebSweepRange;
    CASE 7
      PRINT " Cloaked ship will hit mine odds      ";
      IF HostCfg.CloakedMineHitOdds < 10 THEN
        PRINT " 0" + LTRIM$(STR$(HostCfg.CloakedMineHitOdds / 10!)); " %";
      ELSE
        PRINT HostCfg.CloakedMineHitOdds / 10!; " %";
      END IF
    CASE 8
      PRINT " Amount of damage that prevents cloak "; HostCfg.DamageForCloakFail;
    CASE 9
      PRINT " Ships with one engine can tow        "; YesNoStr$(HostCfg.AllowOneEngineTow);
    CASE 10
      PRINT " Hyperdrive ships                     "; YesNoStr$(HostCfg.AllowHyperjump);
    CASE 11
      PRINT " Climate death rate                   "; HostCfg.ClimateDeathRate; " %";
    CASE 12
      PRINT " Planets have gravity wells           "; YesNoStr$(HostCfg.AllowGravityWells);
    CASE 13
      PRINT " Crystal people like desert worlds    "; YesNoStr$(HostCfg.CrystalsPreferDesert);
    CASE 14
      PRINT " Normal mines destroy web mines       "; YesNoStr$(HostCfg.MinesDestroyWebs);
    CASE 15
      PRINT " Climate limits population            "; YesNoStr$(HostCfg.ClimateLimitsPop2);
    END SELECT
  CASE 10
    SELECT CASE Arg%
    CASE 1
      PRINT " Odds of small meteor impact on all   "; HostCfg.SmallMeteorOdds; " %";
    CASE 2
      PRINT "    Minimum Neutronium                "; HostCfg.SmallMinNeut;
    CASE 3
      PRINT "    Minimum Duranium                  "; HostCfg.SmallMinDur;
    CASE 4
      PRINT "    Minimum Tritanium                 "; HostCfg.SmallMinTrit;
    CASE 5
      PRINT "    Minimum Molybdenum                "; HostCfg.SmallMinMoly;
    CASE 6
      PRINT "    Maximum Neutronium                "; HostCfg.SmallMaxNeut;
    CASE 7
      PRINT "    Maximum Duranium                  "; HostCfg.SmallMaxDur;
    CASE 8
      PRINT "    Maximum Tritanium                 "; HostCfg.SmallMaxTrit;
    CASE 9
      PRINT "    Maximum Molybdenum                "; HostCfg.SmallMaxMoly;
    CASE 10
      PRINT " Number of LARGE meteors impacting    "; HostCfg.LargeMeteorCount;
    CASE 11
      PRINT "    Minimum Neutronium                "; HostCfg.LargeMinNeut;
    CASE 12
      PRINT "    Minimum Duranium                  "; HostCfg.LargeMinDur;
    CASE 13
      PRINT "    Minimum Tritanium                 "; HostCfg.LargeMinTrit;
    CASE 14
      PRINT "    Minimum Molybdenum                "; HostCfg.LargeMinMoly;
    CASE 15
      PRINT "    Maximum Neutronium                "; HostCfg.LargeMaxNeut;
    CASE 16
      PRINT "    Maximum Duranium                  "; HostCfg.LargeMaxDur;
    CASE 17
      PRINT "    Maximum Tritanium                 "; HostCfg.LargeMaxTrit;
    CASE 18
      PRINT "    Maximum Molybdenum                "; HostCfg.LargeMaxMoly;
    CASE 19
      PRINT "    Send Meteor Messages              "; YesNoStr$(HostCfg.SendMeteorMsgs);
    END SELECT
  CASE 11
    SELECT CASE Arg%
    CASE 1
      PRINT "   Maximum income per planet          "; HostCfg.MaxPlanetIncome; "MC";
    CASE 2
      PRINT "   Ion Storm activity                 "; HostCfg.IonStormActivity; " Storms";
    CASE 3
      PRINT "   Firecloud Warp Chunnel             "; YesNoStr$(HostCfg.AllowChunneling);
    CASE 4
      PRINT "   Advanced Birdmen Super Spi         "; YesNoStr$(HostCfg.AllowDeluxeSuperSpy);
    CASE 5
      PRINT "   Ion storms hide minefields         "; YesNoStr$(HostCfg.IonStormsHideMines);
    CASE 6
      PRINT "   Glory device (D19, Saber)          "; YesNoStr$(HostCfg.AllowGloryDevice);
    CASE 7
      PRINT "   Loki Class Anti-cloaker function   "; YesNoStr$(HostCfg.AllowAntiCloak);
    CASE 8
      PRINT "   Lady Royale Gambling Ship          "; YesNoStr$(HostCfg.AllowGamblingShips);
    CASE 9
      PRINT "   Cloaked ships can attack           "; YesNoStr$(HostCfg.AllowCloakedAttack);
    CASE 10
      PRINT "   Ship Cloning                       "; YesNoStr$(HostCfg.AllowShipCloning);
    CASE 11
      PRINT "   Crystal/Privateer Boarding Party   "; YesNoStr$(HostCfg.AllowBoardingParties);
    CASE 12
      PRINT "   Star Destroyer Imperial Assult     "; YesNoStr$(HostCfg.AllowImperialAssault);
    CASE 13
      PRINT "   Cobol class free fuel per LY       "; HostCfg.RamScoopFuelPerLY; " KT";
    CASE 14
      PRINT "   Aries can convert minerals to fuel "; YesNoStr$(HostCfg.AllowBuildFighters);
    CASE 15
      PRINT "   Bioscanners                        "; YesNoStr$(HostCfg.AllowBioscanners);
    CASE 16
      PRINT "   Hull Tech not slowed by mine hits  "; HostCfg.HullTechNotSlowed;
    END SELECT
  CASE ELSE
    BEEP
  END SELECT
  CurCol% = POS(0)
  TmpVal% = 80 - CurCol%
  PRINT STRING$(TmpVal%, " ")
END SUB

' -----------------------------------------------------------------------------
' ExportConfigTxt - Export current HCONFIG.HST settings to human-readable CONFIG.TXT
' -----------------------------------------------------------------------------
SUB ExportConfigTxt
  TxtFileNum% = FREEFILE
  OPEN GameDir$ + "config.txt" FOR OUTPUT AS #TxtFileNum%
  CLOSE #TxtFileNum%
  OPEN GameDir$ + "config.txt" FOR BINARY AS #TxtFileNum%
  WriteConfigLine "     GENERAL SETUP"
  WriteConfigLine " Recycle rate of colonizing ships " + STR$(HostCfg.RecycleRate) + " %"
  WriteConfigLine " Odds of a large meteor impact    " + STR$(HostCfg.LargeMeteorOdds) + " %"
  WriteConfigLine " Mine fields                      " + YesNoStr$(HostCfg.AllowMines)
  WriteConfigLine " Web Mine Fields                  " + YesNoStr$(HostCfg.AllowWebMines)
  WriteConfigLine " Alchemy Ships                    " + YesNoStr$(HostCfg.AllowAlchemy)
  WriteConfigLine " Delete old messages              " + YesNoStr$(HostCfg.DeleteOldMsgs)
  WriteConfigLine " Disable all passwords            " + YesNoStr$(HostCfg.DisablePasswords)
  WriteConfigLine " "
  WriteConfigLine "     Ground Combat Attack Ratios"
  FOR Idx% = 1 TO 11
    TmpStr$ = " " + GetRaceName$(Idx%, 1) + "  "
    TmpVal% = 60 - LEN(TmpStr$)
    TmpStr$ = TmpStr$ + STRING$(TmpVal%, " ")
    IF HostCfg.GroundKillRatio(Idx%) > 9 THEN
      TmpStr$ = TmpStr$ + STR$(HostCfg.GroundKillRatio(Idx%)) + " : 1"
    ELSE
      TmpStr$ = TmpStr$ + STR$(HostCfg.GroundKillRatio(Idx%)) + "  : 1"
    END IF
    WriteConfigLine TmpStr$
  NEXT Idx%
  WriteConfigLine " "
  WriteConfigLine "    Ground Combat Defense Ratios"
  FOR Idx% = 1 TO 11
    TmpStr$ = " " + GetRaceName$(Idx%, 1) + "  "
    TmpVal% = 60 - LEN(TmpStr$)
    TmpStr$ = TmpStr$ + STRING$(TmpVal%, " ")
    IF HostCfg.GroundDefRatio(Idx%) > 9 THEN
      TmpStr$ = TmpStr$ + STR$(HostCfg.GroundDefRatio(Idx%)) + " : 1"
    ELSE
      TmpStr$ = TmpStr$ + STR$(HostCfg.GroundDefRatio(Idx%)) + "  : 1"
    END IF
    WriteConfigLine TmpStr$
  NEXT Idx%
  WriteConfigLine " "
  WriteConfigLine "    Free Starbase Fighters"
  FOR Idx% = 1 TO 11
    TmpStr$ = " " + GetRaceName$(Idx%, 2) + "  "
    TmpVal% = 60 - LEN(TmpStr$)
    TmpStr$ = TmpStr$ + STRING$(TmpVal%, " ") + STR$(HostCfg.FreeBaseFighters(Idx%))
    WriteConfigLine TmpStr$
  NEXT Idx%
  WriteConfigLine " "
  WriteConfigLine "    Mineral Mining Rates"
  FOR Idx% = 1 TO 11
    TmpStr$ = " " + GetRaceName$(Idx%, 2) + "  "
    TmpVal% = 60 - LEN(TmpStr$)
    TmpStr$ = TmpStr$ + STRING$(TmpVal%, " ") + STR$(HostCfg.RaceMiningRate(Idx%)) + " %"
    WriteConfigLine TmpStr$
  NEXT Idx%
  WriteConfigLine " "
  WriteConfigLine "    Tax Collection Rates"
  FOR Idx% = 1 TO 11
    TmpStr$ = " " + GetRaceName$(Idx%, 2) + "  "
    TmpVal% = 60 - LEN(TmpStr$)
    TmpStr$ = TmpStr$ + STRING$(TmpVal%, " ") + STR$(HostCfg.RaceTaxRate(Idx%)) + " %"
    WriteConfigLine TmpStr$
  NEXT Idx%
  WriteConfigLine " "
  WriteConfigLine "    Race Advantages"
  WriteConfigLine " Rebels build fighters in space    " + YesNoStr$(HostCfg.RebelsBuildFighters)
  WriteConfigLine " Colonies build fighters in space  " + YesNoStr$(HostCfg.ColoniesBuildFighters)
  WriteConfigLine " Robots build fighters in space    " + YesNoStr$(HostCfg.RobotsBuildFighters)
  WriteConfigLine " Cloaked ships may be Robbed       " + YesNoStr$(HostCfg.RobCloakedShips)
  WriteConfigLine " Empire's Dark Sense range         " + STR$(HostCfg.DarkSenseRange) + " LY"
  WriteConfigLine " Lizards can use hiss mission      " + YesNoStr$(HostCfg.AllowHiss)
  WriteConfigLine " Rebels can use ground attack      " + YesNoStr$(HostCfg.AllowRebelGround)
  WriteConfigLine " The Feds can super refit          " + YesNoStr$(HostCfg.AllowSuperRefit)
  WriteConfigLine " Cyborg assimulation rate          " + STR$(HostCfg.BorgAssimRate) + " %"
  WriteConfigLine " Colonial fighter mine sweep rate  " + STR$(HostCfg.ColFighterSweepRate)
  WriteConfigLine " Colonial fighter can sweep webs   " + YesNoStr$(HostCfg.ColFighterSweepWeb)
  WriteConfigLine " Effect of HISSS mission           " + STR$(HostCfg.HissEffectRate)
  WriteConfigLine " Rob mission failure rate          " + STR$(HostCfg.RobFailOdds) + " %"
  WriteConfigLine " Planets can attack Rebel ships    " + YesNoStr$(HostCfg.PlanetsAttackRebels)
  WriteConfigLine " Planets can attack Fascist ships  " + YesNoStr$(HostCfg.PlanetsAttackKlingons)
  WriteConfigLine " Science ship bonus                " + YesNoStr$(HostCfg.AllowScienceMissions)
  WriteConfigLine " Fed crew bonus                    " + YesNoStr$(HostCfg.AllowFedCrewBonus)
  WriteConfigLine " "
  WriteConfigLine "    Ranges and Rates I"
  WriteConfigLine " Odds that a cloak will fail       " + STR$(HostCfg.CloakFailRate) + " %"
  WriteConfigLine " Fuel used to cloak                " + STR$(HostCfg.CloakFuelBurn)
  WriteConfigLine " Ships without fuel can move       " + YesNoStr$(HostCfg.AllowNoFuelMove)
  WriteConfigLine " Ship visible range (StarCharts)   " + STR$(HostCfg.ScanRange) + " LY"
  WriteConfigLine " Sensor mission range              " + STR$(HostCfg.SensorRange) + " LY"
  WriteConfigLine " New natives will appear           " + YesNoStr$(HostCfg.AllowNewNatives)
  WriteConfigLine " Planetary 'NUK' friendly codes    " + YesNoStr$(HostCfg.AllowPlanetsAttack)
  WriteConfigLine " Overpopulations eat supplies      " + YesNoStr$(HostCfg.ClimateLimitsPop)
  WriteConfigLine " Isotope Trans-uranium Mutation rate  " + STR$(HostCfg.TransuraniumRate)
  WriteConfigLine " Planetary structures decay rate    " + STR$(HostCfg.StructDecayRate)
  WriteConfigLine " Web mine decay rate                " + STR$(HostCfg.WebDecayRate) + " %"
  WriteConfigLine " Mine field decay rate              " + STR$(HostCfg.MineDecayRate) + " %"
  WriteConfigLine " Odds of hitting a mine per L/Y     " + STR$(HostCfg.MineHitOdds) + " %"
  WriteConfigLine " Odds of hitting a web per L/Y      " + STR$(HostCfg.WebHitOdds) + " %"
  WriteConfigLine " Maximum mine field radius          " + STR$(HostCfg.MaxMineRadius) + " LY"
  WriteConfigLine " Mine detect range                  " + STR$(HostCfg.MineScanRange) + " LY"
  WriteConfigLine " Mines destroy enemy mines          " + YesNoStr$(HostCfg.MinesDestroyMines)
  WriteConfigLine " "
  WriteConfigLine "    Ranges and Rate II"
  WriteConfigLine " Engine tech boosts shield power    " + YesNoStr$(HostCfg.AllowEngineShield)
  WriteConfigLine " Engine tech boosts shield power %  " + STR$(HostCfg.EngineShieldPct)
  WriteConfigLine " Mine field sweep rate                " + STR$(HostCfg.MineSweepRate)
  WriteConfigLine " Web mine field sweep rate            " + STR$(HostCfg.WebSweepRate)
  WriteConfigLine " Mine field sweep range  (LY's)       " + STR$(HostCfg.MineSweepRange)
  WriteConfigLine " Web mine field sweep range (LY's)    " + STR$(HostCfg.WebSweepRange)
  TmpStr$ = " Cloaked ship will hit mine odds      "
  IF HostCfg.CloakedMineHitOdds < 10 THEN
    TmpStr$ = TmpStr$ + " 0" + LTRIM$(STR$(HostCfg.CloakedMineHitOdds / 10!)) + " %"
  ELSE
    TmpStr$ = TmpStr$ + STR$(HostCfg.CloakedMineHitOdds / 10!) + " %"
  END IF
  WriteConfigLine TmpStr$
  WriteConfigLine " Amount of damage that prevents cloak " + STR$(HostCfg.DamageForCloakFail)
  WriteConfigLine " Ships with one engine can tow        " + YesNoStr$(HostCfg.AllowOneEngineTow)
  WriteConfigLine " Hyperdrive ships                     " + YesNoStr$(HostCfg.AllowHyperjump)
  WriteConfigLine " Climate death rate                   " + STR$(HostCfg.ClimateDeathRate) + " %"
  WriteConfigLine " Planets have gravity wells           " + YesNoStr$(HostCfg.AllowGravityWells)
  WriteConfigLine " Crystal people like desert worlds    " + YesNoStr$(HostCfg.CrystalsPreferDesert)
  WriteConfigLine " Normal mines destroy web mines       " + YesNoStr$(HostCfg.MinesDestroyWebs)
  WriteConfigLine " Climate limits population            " + YesNoStr$(HostCfg.ClimateLimitsPop2)
  WriteConfigLine " "
  WriteConfigLine "   Meteor Impacts"
  WriteConfigLine " Odds of small meteor impact on all   " + STR$(HostCfg.SmallMeteorOdds) + " %"
  WriteConfigLine "    Minimum Neutronium                " + STR$(HostCfg.SmallMinNeut) + " KT"
  WriteConfigLine "    Minimum Duranium                  " + STR$(HostCfg.SmallMinDur)
  WriteConfigLine "    Minimum Tritanium                 " + STR$(HostCfg.SmallMinTrit)
  WriteConfigLine "    Minimum Molybdenum                " + STR$(HostCfg.SmallMinMoly)
  WriteConfigLine "    Maximum Neutronium                " + STR$(HostCfg.SmallMaxNeut)
  WriteConfigLine "    Maximum Duranium                  " + STR$(HostCfg.SmallMaxDur)
  WriteConfigLine "    Maximum Tritanium                 " + STR$(HostCfg.SmallMaxTrit)
  WriteConfigLine "    Maximum Molybdenum                " + STR$(HostCfg.SmallMaxMoly)
  WriteConfigLine " Number of LARGE meteors impacting    " + STR$(HostCfg.LargeMeteorCount)
  WriteConfigLine "    Minimum Neutronium                " + STR$(HostCfg.LargeMinNeut)
  WriteConfigLine "    Minimum Duranium                  " + STR$(HostCfg.LargeMinDur)
  WriteConfigLine "    Minimum Tritanium                 " + STR$(HostCfg.LargeMinTrit)
  WriteConfigLine "    Minimum Molybdenum                " + STR$(HostCfg.LargeMinMoly)
  WriteConfigLine "    Maximum Neutronium                " + STR$(HostCfg.LargeMaxNeut)
  WriteConfigLine "    Maximum Duranium                  " + STR$(HostCfg.LargeMaxDur)
  WriteConfigLine "    Maximum Tritanium                 " + STR$(HostCfg.LargeMaxTrit)
  WriteConfigLine "    Maximum Molybdenum                " + STR$(HostCfg.LargeMaxMoly)
  WriteConfigLine "    Send Meteor Messages              " + YesNoStr$(HostCfg.SendMeteorMsgs)
  WriteConfigLine " "
  WriteConfigLine "     Cloning and Other"
  WriteConfigLine "   Maximum income per planet          " + STR$(HostCfg.MaxPlanetIncome) + "MC"
  WriteConfigLine "   Ion Storm activity                 " + STR$(HostCfg.IonStormActivity) + " Storms"
  WriteConfigLine "   Firecloud Warp Chunnel             " + YesNoStr$(HostCfg.AllowChunneling)
  WriteConfigLine "   Advanced Birdmen Super Spi         " + YesNoStr$(HostCfg.AllowDeluxeSuperSpy)
  WriteConfigLine "   Ion storms hide minefields         " + YesNoStr$(HostCfg.IonStormsHideMines)
  WriteConfigLine "   Glory device (D19, Saber)          " + YesNoStr$(HostCfg.AllowGloryDevice)
  WriteConfigLine "   Loki Class Anti-cloaker function   " + YesNoStr$(HostCfg.AllowAntiCloak)
  WriteConfigLine "   Lady Royale Gambling Ship          " + YesNoStr$(HostCfg.AllowGamblingShips)
  WriteConfigLine "   Cloaked ships can attack           " + YesNoStr$(HostCfg.AllowCloakedAttack)
  WriteConfigLine "   Ship Cloning                       " + YesNoStr$(HostCfg.AllowShipCloning)
  WriteConfigLine "   Crystal/Privateer Boarding Party   " + YesNoStr$(HostCfg.AllowBoardingParties)
  WriteConfigLine "   Star Destroyer Imperial Assult     " + YesNoStr$(HostCfg.AllowImperialAssault)
  WriteConfigLine "   Cobol class free fuel per LY       " + STR$(HostCfg.RamScoopFuelPerLY) + " KT"
  WriteConfigLine "   Aries can convert minerals to fuel " + YesNoStr$(HostCfg.AllowBuildFighters)
  WriteConfigLine "   Bioscanners                        " + YesNoStr$(HostCfg.AllowBioscanners)
  WriteConfigLine "   Hull Tech not slowed by mine hits  " + STR$(HostCfg.HullTechNotSlowed)
  CLOSE #TxtFileNum%
END SUB

' -----------------------------------------------------------------------------
' InitDefaultConfig - Populate HostCfg with standard VGA Planets 3.20 defaults
' -----------------------------------------------------------------------------
SUB InitDefaultConfig
  HostCfg.RecycleRate = 75
  HostCfg.LargeMeteorOdds = 2
  HostCfg.AllowMines = 1
  HostCfg.AllowAlchemy = 1
  HostCfg.DeleteOldMsgs = 0
  HostCfg.DisablePasswords = 0
  FOR Idx% = 1 TO 11
    HostCfg.GroundKillRatio(Idx%) = 1
    HostCfg.GroundDefRatio(Idx%) = 1
    HostCfg.FreeBaseFighters(Idx%) = 0
    HostCfg.RaceMiningRate(Idx%) = 100
    HostCfg.RaceTaxRate(Idx%) = 100
  NEXT Idx%
  HostCfg.GroundKillRatio(2) = 30
  HostCfg.GroundKillRatio(4) = 15
  HostCfg.GroundDefRatio(2) = 10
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
  HostCfg.SmallMaxNeut = 200&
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
END SUB

' -----------------------------------------------------------------------------
' DrawPageRight - Display the right-hand page of host configuration settings
' -----------------------------------------------------------------------------
SUB DrawPageRight (Arg%)
  COLOR 7, 12
  LOCATE Arg% + 3, 1
  DisplayConfigPage Arg%
END SUB

' -----------------------------------------------------------------------------
' RunConfigMenu - Interactive top-level menu for viewing and editing HCONFIG.HST
' -----------------------------------------------------------------------------
SUB RunConfigMenu
  COLOR 14, 1
  LOCATE 1, 20
  PRINT "     Host 3.20b Configure Program "
  LOCATE 3, 20
  SELECT CASE CurPage%
  CASE 1
    PRINT "General Setup                       ";
    CfgFileNum% = 7
  CASE 2
    PRINT "Ground Combat Attack Ratios         ";
    CfgFileNum% = 11
  CASE 3
    CfgFileNum% = 11
    PRINT "Ground Combat Defense Ratios        ";
  CASE 4
    CfgFileNum% = 11
    PRINT "Free fighters made on starbases     ";
  CASE 5
    PRINT "Mineral mining rates                ";
    CfgFileNum% = 11
  CASE 6
    PRINT "Tax collection rates                ";
    CfgFileNum% = 11
  CASE 7
    PRINT " Race Advantages                    ";
    CfgFileNum% = 17
  CASE 8
    PRINT " Ranges and rates I                 ";
    CfgFileNum% = 17
  CASE 9
    PRINT " Ranges and rates II                "
    CfgFileNum% = 15
  CASE 10
    PRINT " Meteor impacts                     "
    CfgFileNum% = 19
  CASE 11
    PRINT " Cloning and other                  "
    CfgFileNum% = 16
  END SELECT
  COLOR 7, 1
  FOR Idx% = 4 TO 22
    LOCATE Idx%, 1
    PRINT STRING$(80, " ");
  NEXT Idx%
  FOR Idx% = 1 TO CfgFileNum%
    IF CfgChanged% <> Idx% THEN
      DrawPageLeft Idx%
    ELSE
      DrawPageRight Idx%
    END IF
  NEXT Idx%
END SUB

' -----------------------------------------------------------------------------
' ShowLegacyScreen - Legacy single-page configuration display
' -----------------------------------------------------------------------------
SUB ShowLegacyScreen
  CLS
  COLOR 14
  LOCATE 2, 20
  PRINT "HOST configure program version 3.20"
  COLOR 7
  LOCATE 5, 10
  PRINT "<1>  Recycle rate of colonizing ships ";
  LOCATE 6, 10
  PRINT "<2>  Odds of a large meteor impact";
  LOCATE 7, 10
  PRINT "<3>  Mine fields? ";
  LOCATE 8, 10
  PRINT "<4>  Alchemy Ships? ";
  LOCATE 9, 10
  PRINT "<5>  Delete old messages? "
  LOCATE 16, 10
  PRINT "<Esc> save to disk and exit";
  COLOR 10
  LOCATE 5, 60
  PRINT HostCfg.RecycleRate; " %   ";
  LOCATE 6, 60
  PRINT HostCfg.LargeMeteorOdds; " %   ";
  LOCATE 7, 61
  IF HostCfg.AllowMines = 0 THEN
    PRINT "NO ";
  ELSE
    PRINT "YES";
  END IF
  LOCATE 8, 61
  IF HostCfg.AllowAlchemy = 0 THEN
    PRINT "NO ";
  ELSE
    PRINT "YES";
  END IF
  LOCATE 9, 61
  IF HostCfg.DeleteOldMsgs = 0 THEN
    PRINT "NO ";
  ELSE
    PRINT "YES";
  END IF
END SUB

' -----------------------------------------------------------------------------
' YesNoStr$ - Convert boolean flag (1/0) to ' YES' or ' NO'
' -----------------------------------------------------------------------------
FUNCTION YesNoStr$ (Arg%)
  IF Arg% = 1 THEN
    YesNoStr$ = " YES"
  ELSE
    IF Arg% = 0 THEN
      YesNoStr$ = " NO"
    ELSE
      YesNoStr$ = " Error!"
    END IF
  END IF
END FUNCTION
