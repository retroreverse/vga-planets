' =============================================================================
' RCONFIG.BAS - VGA Planets Referee Scenario Configuration Utility
'
' Configures victory scenarios and parameters in REFDATA.HST for REF.EXE.
' =============================================================================

TYPE RefDataRec
  ScenarioActive AS INTEGER
  MasterOption AS INTEGER
  HomeworldId(0 TO 11) AS INTEGER
  Pad28 AS STRING * 24
  TantalusPlanet AS INTEGER
  TantalusTurns AS INTEGER
  OldEmpireRace AS INTEGER
  ScenarioType AS INTEGER
  Pad60 AS STRING * 96
  WinPoints AS LONG
  Pad160 AS STRING * 4
  WinnerRace AS INTEGER
END TYPE
TYPE PlanetRec
  Owner AS INTEGER
  RawRest AS STRING * 83
END TYPE
DEFINT A-Z
DECLARE SUB InputIntRange (OutVal%, MaxVal%, MinVal%)
DECLARE SUB InputLongRange (OutVal&, MaxVal&, MinVal&)
DECLARE SUB PromptYesNo (Result%)
DECLARE FUNCTION GetRaceName$ (RaceNum%, NameForm%)
DECLARE SUB GetMasterOptionName (Desc$)
DECLARE SUB SelectScenario ()
DECLARE SUB AskYesNo (Choice%)
DECLARE SUB ConfigElectionPoints ()
DECLARE SUB ConfigTantalus ()
DECLARE SUB ScenarioHook ()
DECLARE SUB ConfigOldEmpire ()
DECLARE SUB ConfigInvasion ()
DECLARE SUB ConfigMolyPoints ()
DECLARE SUB LoadPlanetRec (PlanetId%)
DIM SHARED RefData AS RefDataRec, GameDir$, CurPlanet AS PlanetRec
  FOR Idx% = 1 TO 10
    InitFlags%(Idx%) = 1
  NEXT Idx%
  GameDir$ = COMMAND$
  IF LEN(GameDir$) > 0 THEN GameDir$ = LTRIM$(RTRIM$(GameDir$))
  IF LEN(GameDir$) > 0 THEN
    IF RIGHT$(GameDir$, 1) <> "\" THEN
      GameDir$ = GameDir$ + "\"
    END IF
  END IF
  CLS
  PRINT " VGA Planets(tm)"
  PRINT " REF Config Program  Version 3.00b"
  PRINT " Copyright (c) 1994 by Tim Wisseman"
  PRINT " All rights reserved"
  PRINT
  PRINT " RCONFIG.EXE is a Freeware program "
  PRINT
  PRINT
  IF LEN(DIR$(GameDir$ + "bdata.hst")) = 0 THEN
    PRINT "Error: There is not universe data at the path given"
    PRINT "       Please use correct path or run master first"
    PRINT
    PRINT "Usage: RCONFIG path"
    PRINT "       where path the the path to where the game universe data"
    PRINT "       files are ( the *.HST files )"
  END IF
  IF LEN(DIR$(GameDir$ + "refdata.hst")) = 0 THEN
    PRINT "REFDATA.HST was not found at path: "; GameDir$
    PRINT "Create REFDATA.HST file (y/n)"
    AskYesNo Choice%
    IF Choice% = 2 THEN
      PRINT "Nothing done"
      END
    END IF
  ELSE
    OPEN GameDir$ + "refdata.hst" FOR BINARY AS #1
    GET #1, 1&, RefData
    CLOSE #1
  END IF
  PRINT
  GetMasterOptionName MasterOptDesc$
  PRINT "You have choosen the MASTER option : "; ' (sic)
  PRINT MasterOptDesc$
  PRINT
  IF RefData.ScenarioActive = 1 THEN
    PRINT "The REFDATA.HST file shows an active scenario"
    PRINT "Do you wish to reconfigure the current scenario (y/n)"
    AskYesNo Choice%
    IF Choice% = 2 THEN
      PRINT "Nothing done"
      END
    END IF
  ELSE
    PRINT "The REFDATA.HST file shows no active scenarios"
    PRINT " "
    KeyIn$ = ""
    DO WHILE KeyIn$ = ""
      KeyIn$ = INKEY$
    LOOP
  END IF
  IF RefData.WinnerRace > 0 THEN
    PRINT "This game already has a winner!"
    PRINT "Should this be reset to no winner yet? (y/n)"
    AskYesNo Choice%
    IF Choice% = 1 THEN RefData.WinnerRace = 0
  END IF
  SelectScenario
  SELECT CASE RefData.ScenarioType
  CASE 1
    ConfigElectionPoints
  CASE 2
    ConfigElectionPoints
  CASE 3
    ConfigElectionPoints
  CASE 4
    ConfigTantalus
  CASE 5
    ConfigMolyPoints
  CASE 6
    ScenarioHook
    ConfigOldEmpire
  CASE 7
    ScenarioHook
    ConfigInvasion
  END SELECT
  RefData.ScenarioActive = 1
  OPEN GameDir$ + "refdata.hst" FOR BINARY AS #1
  PUT #1, 1&, RefData
  CLOSE #1
  PRINT "Data has been saved to the hard drive"
  COLOR 7
  KeyIn$ = ""
  DO WHILE KeyIn$ = ""
    KeyIn$ = INKEY$
  LOOP

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' InputIntRange - Read a clamped integer (0..32000) from the keyboard
' -----------------------------------------------------------------------------
SUB InputIntRange (OutVal%, MaxVal%, MinVal%)
  DIM ParsedVal&
  CurRow% = CSRLIN
  CurCol% = POS(0)
  COLOR 12
  DO WHILE Done% = 0
    KeyIn$ = INKEY$
    IF INSTR("0123456789", KeyIn$) THEN
      NumBuf$ = NumBuf$ + KeyIn$
      LOCATE CurRow%, CurCol%
      PRINT NumBuf$; "   ";
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ THEN
      IF LEN(NumBuf$) > 1 THEN
        NumBuf$ = LEFT$(NumBuf$, LEN(NumBuf$) - 1)
      ELSE
        NumBuf$ = ""
      END IF
      LOCATE CurRow%, CurCol%
      PRINT NumBuf$; "   ";
    END IF
    ParsedVal& = VAL(NumBuf$)
    IF ParsedVal& > 32000& THEN
      BEEP
      NumBuf$ = ""
      LOCATE CurRow%, CurCol%
      PRINT "        ";
    END IF
    IF CHR$(13) = KeyIn$ THEN
      OutVal% = ParsedVal&
      Done% = 1
    END IF
  LOOP
  IF OutVal% > MaxVal% THEN OutVal% = MaxVal%
  IF OutVal% < MinVal% THEN OutVal% = MinVal%
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' InputLongRange - Read a clamped long integer (0..32000) from the keyboard
' -----------------------------------------------------------------------------
SUB InputLongRange (OutVal&, MaxVal&, MinVal&)
  DIM ParsedVal&
  CurRow& = CSRLIN
  CurCol& = POS(0)
  COLOR 12
  DO WHILE Done& = 0&
    KeyIn$ = INKEY$
    IF INSTR("0123456789", KeyIn$) THEN
      NumBuf$ = NumBuf$ + KeyIn$
      LOCATE CurRow&, CurCol&
      PRINT NumBuf$; "   ";
    END IF
    IF CHR$(8) = KeyIn$ OR CHR$(0) + CHR$(83) = KeyIn$ OR CHR$(0) + CHR$(75) = KeyIn$ THEN
      IF LEN(NumBuf$) > 1 THEN
        NumBuf$ = LEFT$(NumBuf$, LEN(NumBuf$) - 1)
      ELSE
        NumBuf$ = ""
      END IF
      LOCATE CurRow&, CurCol&
      PRINT NumBuf$; "   ";
    END IF
    ParsedVal& = VAL(NumBuf$)
    IF ParsedVal& > 32000& THEN
      BEEP
      NumBuf$ = ""
      LOCATE CurRow&, CurCol&
      PRINT "        ";
    END IF
    IF CHR$(13) = KeyIn$ THEN
      OutVal& = ParsedVal&
      Done& = 1&
    END IF
  LOOP
  IF OutVal& > MaxVal& THEN OutVal& = MaxVal&
  IF OutVal& < MinVal& THEN OutVal& = MinVal&
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' PromptYesNo - Prompt '(Yes or No)?' and return 1 for Yes or 0 for No
' -----------------------------------------------------------------------------
SUB PromptYesNo (Result%)
  COLOR 12
  PRINT " (Yes or No)?";
  DO WHILE Done% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "Y" OR KeyIn$ = "y" THEN
      Result% = 1
      Done% = 1
    END IF
    IF KeyIn$ = "n" OR KeyIn$ = "N" THEN
      Result% = 0
      Done% = 1
    END IF
  LOOP
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' GetRaceName$ - Read race name (1=long, 2=plural, 3=adjective) from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION GetRaceName$ (RaceNum%, NameForm%)
  IF RaceNum% < 1 OR RaceNum% > 11 THEN EXIT FUNCTION
  SELECT CASE NameForm%
  CASE 1
    FieldLen% = 30
    RecPos% = (RaceNum% - 1) * 30 + 1
  CASE 2
    FieldLen% = 20
    RecPos% = (RaceNum% - 1) * 20 + 331
  CASE 3
    FieldLen% = 12
    RecPos% = (RaceNum% - 1) * 12 + 551
  CASE ELSE
    EXIT FUNCTION
  END SELECT
  NameBuf$ = STRING$(FieldLen%, 32)
  FileNum% = FREEFILE
  OPEN GameDir$ + "RACE.NM" FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos%, NameBuf$
  CLOSE #FileNum%
  FOR CharIdx% = 1 TO LEN(NameBuf$)
    IF ASC(MID$(NameBuf$, CharIdx%, 1)) > 127 OR ASC(MID$(NameBuf$, CharIdx%, 1)) < 12 THEN
      MID$(NameBuf$, CharIdx%, 1) = " "
    END IF
  NEXT CharIdx%
  GetRaceName$ = RTRIM$(LTRIM$(NameBuf$))
END FUNCTION

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' GetMasterOptionName - Return display description for the selected MASTER option
' -----------------------------------------------------------------------------
SUB GetMasterOptionName (Desc$)
  SELECT CASE RefData.MasterOption
  CASE 1
    Desc$ = "Classic homeworlds in a circle (The old way)"
  CASE 2
    Desc$ = "Custom homeworlds, your pick the spots"
  CASE 3
    Desc$ = "Wandering tribes all ship same spot"
  CASE 4
    Desc$ = "Wandering tribes you pick the spots"
  CASE 5
    Desc$ = "Wandering tribes mass confusion"
  CASE 6
    Desc$ = "Ashes of the Evil Empire"
  CASE 7
    Desc$ = "Crazy intermix"
  CASE 8
    Desc$ = "Disunited kingdoms"
  CASE ELSE
    Desc$ = "UNKNOW" ' (sic)
  END SELECT
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' SelectScenario - Display scenario menu and confirm the player's selection
' -----------------------------------------------------------------------------
SUB SelectScenario
ShowMenu:
  CLS
  PRINT
  COLOR 10
  PRINT "<1> Colonist/Native Elections"
  PRINT "<2> Ship Tonnage"
  PRINT "<3> Elections and Ship Tonnage"
  PRINT "<4> The Tantalus Machine"
  PRINT "<5> Moly the Spice of life"
  PRINT "<6> Ashes of the Old Empire"
  PRINT "<7> Invasion"
  PRINT
  COLOR 15
  PRINT "    Please choose a scenario"
  COLOR 10
  DO WHILE Pick% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ <> "" THEN
      Pick% = VAL(KeyIn$)
      IF Pick% > 7 THEN Pick% = 0
    END IF
    IF Pick% > 0 THEN
      COLOR 14
      SELECT CASE Pick%
      CASE 1
        PRINT "  Colonist/Native Elections"
        PRINT "Players score points by getting votes from happy natives"
        PRINT "and happy colonists. Each colonist clan gets to place one"
        PRINT "vote per turn. The game ends when enough votes are won."
        PRINT "Points are cumulative from turn to turn."
      CASE 2
        PRINT "  Ship Tonnage"
        PRINT "Players score points from the amount of tonnage"
        PRINT "that are in the player's fleet."
        PRINT "Players get 10 points per ton of ship hull."
        PRINT "Points are cumulative from turn to turn."
      CASE 3
        PRINT "  Elections and Ship Tonnage"
        PRINT "Players score points by getting votes from happy natives"
        PRINT "and happy colonists. Each colonist clan gets to place one"
        PRINT "vote per turn. Every 100 natives get one vote also."
        PRINT "Players also score points from the amount of tonnage"
        PRINT "that are in the player's fleet."
        PRINT "Players get 10 points per ton of ship hull."
        PRINT "The game ends when enough points are scored."
      CASE 4
        PRINT "  The Tantalus Machine"
        PRINT "Burried deep in the heart of a quit planet is a super" ' (sic)
        PRINT "weapon that is powerful enough to kill all life within"
        PRINT "10,000 light years."
        PRINT "It takes X turns to set up a computer system on the"
        PRINT "surface that is able to activate the weapon."
        PRINT "Players get one point for each turn that they control"
        PRINT "the planet. The first player with X points turns on the"
        PRINT "machine and is then able to kill enemy races at will."
      CASE 5
        PRINT "  Moly the Spice of Life"
        PRINT "He who controls the molybdenum controls the Echo Cluster."
        PRINT "The pan-galactic leadership has ruled that which ever race can"
        PRINT "mine and store the most molybdenum will be given control of"
        PRINT "the Echo Cluster."
        PRINT "One point is scored for every kiloton of molybdenum onboard"
        PRINT "any spacecraft."
        PRINT "Points are cumulative from turn to turn."
      CASE 6
        PRINT "  Ashes of the Old Empire"
        PRINT "The Old Empire is weak and it's colonies are low on fuel after a long,"
        PRINT "tyrannical rule of the universe. I rag-tag group of worlds have banded"
        PRINT "together in a last desperate move to overthrow the Old Empire."
        PRINT "They have made an agreement that the first race to capture the Old"
        PRINT "Empire's homeworld will become the leader of the New Republic."
        PRINT "The Old Empire is far from dead, they have just exploded a"
        PRINT "proto-matter bomb in a nearby dead planet that converted all the"
        PRINT "iron in the planet's core to neutronium! They now control a vast"
        PRINT "reserve of fuel."
        PRINT "The first race to overthrow the Old Empires homeworld wins."
        PRINT "The Old Empire wins if it takes control of all enemy homeworlds."
      CASE 7
        PRINT "  Invasion"
        PRINT "The goal is simple, capture and control enemy homeworlds."
        PRINT "One point is scored for every enemy homeworld under control."
        PRINT "Points are cumulative from turn to turn."
      END SELECT
      COLOR 14
      PRINT
      PRINT " Select this scenario? (y/n)"
      AskYesNo Confirm%
      IF Confirm% = 2 THEN
        Pick% = 0
        GOTO ShowMenu
      END IF
    END IF
  LOOP
  RefData.ScenarioType = Pick%
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' AskYesNo - Wait for Y/N keypress and return 1 for Yes or 2 for No
' -----------------------------------------------------------------------------
SUB AskYesNo (Choice%)
  Choice% = 0
  DO WHILE Choice% = 0
    KeyIn$ = INKEY$
    IF KeyIn$ = "N" OR KeyIn$ = "n" THEN Choice% = 2
    IF KeyIn$ = "Y" OR KeyIn$ = "y" THEN Choice% = 1
  LOOP
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ConfigElectionPoints - Configure victory point threshold for election/tonnage games
' -----------------------------------------------------------------------------
SUB ConfigElectionPoints
  CLS
  COLOR 10
  PRINT
  PRINT "<1>     1,000,000  ( very short game ) "
  PRINT "<2>     5,000,000   "
  PRINT "<3>    10,000,000   "
  PRINT "<4>    20,000,000   "
  PRINT "<5>    50,000,000   "
  PRINT "<6>   100,000,000  ( very long game  ) "
  PRINT "<7>   Enter your own number"
  PRINT
  COLOR 14
  PRINT " Choose one :"
  Pick% = 0
  DO WHILE Pick% = 0
    KeyIn$ = INKEY$
    Pick% = VAL(KeyIn$)
    IF Pick% > 7 THEN Pick% = 0
  LOOP
  SELECT CASE Pick%
  CASE 1
    RefData.WinPoints = 1000000
  CASE 2
    RefData.WinPoints = 5000000
  CASE 3
    RefData.WinPoints = 10000000
  CASE 4
    RefData.WinPoints = 20000000
  CASE 5
    RefData.WinPoints = 50000000
  CASE 6
    RefData.WinPoints = 100000000
  CASE 7
    RefData.WinPoints = 0&
    DO WHILE RefData.WinPoints < 100000 OR RefData.WinPoints > 1000000000
      PRINT
      PRINT "Enter the number of points needed to win the game."
      PRINT "This number must be greater then 999,999 but"
      PRINT "less then 1,000,000,001"
      INPUT RefData.WinPoints
    LOOP
  END SELECT
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ConfigTantalus - Configure planet ID and activation turns for Tantalus Machine
' -----------------------------------------------------------------------------
SUB ConfigTantalus
  DO WHILE Done% = 0
    CLS
    COLOR 10
    PRINT "Choose the planet that will contain the Tantalus Weapon"
    INPUT InputVal%
    IF InputVal% > 0 AND InputVal% < 501 THEN
      LoadPlanetRec InputVal%
      IF CurPlanet.Owner > 0 THEN
        PRINT "WARNING! Somebody owns that planet!"
        PRINT "Is this is the planet you want? (y/n)" ' (sic)
        AskYesNo Confirm%
        IF Confirm% = 2 THEN InputVal% = 0
      END IF
    END IF
    IF InputVal% > 0 AND InputVal% < 501 THEN
      PRINT "OK, that planet will contain the weapon"
      RefData.TantalusPlanet = InputVal%
      Done% = 1
    END IF
  LOOP
  Done% = 0
  DO WHILE Done% = 0
    PRINT
    PRINT "How many turns must a player own the planet before the"
    PRINT "Tantalus weapon becomes active?"
    PRINT "This number can range from 1 turn to 20 turns."
    PRINT "Enter an amount"
    INPUT InputVal%
    IF InputVal% > 0 AND InputVal% < 21 THEN
      RefData.TantalusTurns = InputVal%
      PRINT "OK, the weapon will become active in "; InputVal%; " turns"
      KeyIn$ = ""
      DO WHILE KeyIn$ = ""
        KeyIn$ = INKEY$
      LOOP
      Done% = 1
    END IF
  LOOP
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ScenarioHook - Reserved hook called before Old Empire / Invasion setup
' -----------------------------------------------------------------------------
SUB ScenarioHook
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ConfigOldEmpire - Confirm or select the race playing the Old Empire
' -----------------------------------------------------------------------------
SUB ConfigOldEmpire
  IF RefData.OldEmpireRace > 0 THEN
    PRINT "The Master program was set to have the " + GetRaceName$(RefData.OldEmpireRace, 1)
    PRINT "play the part of the old empire."
    PRINT "Is this correct?"
    PromptYesNo Confirm%
    IF Confirm% = 0 THEN RefData.OldEmpireRace = 0
  END IF
  IF RefData.OldEmpireRace = 0 THEN
    Done% = 0
    DO WHILE Done% = 0
      FOR RaceIdx% = 1 TO 11
        PRINT RaceIdx%; " : "; GetRaceName$(RaceIdx%, 1)
      NEXT RaceIdx%
      INPUT " Race to play old empire? "; RefData.OldEmpireRace
      PRINT
      IF RefData.OldEmpireRace > 0 AND RefData.OldEmpireRace < 12 THEN Done% = 1
    LOOP
  END IF
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ConfigInvasion - Configure victory point threshold and homeworlds for Invasion
' -----------------------------------------------------------------------------
SUB ConfigInvasion
  CLS
  COLOR 10
  PRINT
  PRINT "<1>     10  ( very short game ) "
  PRINT "<2>     20   "
  PRINT "<3>     30   "
  PRINT "<4>     50   "
  PRINT "<5>     70   "
  PRINT "<6>    100   "
  PRINT "<7>   Enter your own number"
  PRINT
  COLOR 14
  PRINT " Choose one :"
  Pick% = 0
  DO WHILE Pick% = 0
    KeyIn$ = INKEY$
    Pick% = VAL(KeyIn$)
    IF Pick% > 7 THEN Pick% = 0
  LOOP
  SELECT CASE Pick%
  CASE 1
    RefData.WinPoints = 10&
  CASE 2
    RefData.WinPoints = 20&
  CASE 3
    RefData.WinPoints = 30&
  CASE 4
    RefData.WinPoints = 50&
  CASE 5
    RefData.WinPoints = 70&
  CASE 6
    RefData.WinPoints = 100&
  CASE 7
    RefData.WinPoints = 0&
    DO WHILE RefData.WinPoints < 1& OR RefData.WinPoints > 1000&
      PRINT
      PRINT "Enter the number of points needed to win the game."
      PRINT "This number must be greater then 0 but"
      PRINT "less then 1,001"
      INPUT RefData.WinPoints
    LOOP
  END SELECT
  HasHomeworlds% = 0
  FOR RaceIdx% = 1 TO 11
    IF RefData.HomeworldId(RaceIdx%) > 0 THEN HasHomeworlds% = 1
  NEXT RaceIdx%
  IF HasHomeworlds% = 0 THEN
    PRINT
    PRINT " WARNING! This program can not find the homeworlds of the players!"
    PRINT " You must enter them manually "
    FOR RaceIdx% = 1 TO 11
      PRINT GetRaceName$(RaceIdx%, 1);
      INPUT " Planets ID # "; RefData.HomeworldId(RaceIdx%)
      IF RefData.HomeworldId(RaceIdx%) > 500 OR RefData.HomeworldId(RaceIdx%) < 1 THEN RefData.HomeworldId(RaceIdx%) = 0
    NEXT RaceIdx%
  END IF
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' ConfigMolyPoints - Configure victory point threshold for Molybdenum scenario
' -----------------------------------------------------------------------------
SUB ConfigMolyPoints
  CLS
  COLOR 10
  PRINT
  PRINT "<1>     10,000  ( very short game ) "
  PRINT "<2>     50,000   "
  PRINT "<3>    100,000   "
  PRINT "<4>    200,000   "
  PRINT "<5>    500,000   "
  PRINT "<6>   1000,000  ( very long game  ) "
  PRINT "<7>   Enter your own number"
  PRINT
  COLOR 14
  PRINT " Choose one :"
  Pick% = 0
  DO WHILE Pick% = 0
    KeyIn$ = INKEY$
    Pick% = VAL(KeyIn$)
    IF Pick% > 7 THEN Pick% = 0
  LOOP
  SELECT CASE Pick%
  CASE 1
    RefData.WinPoints = 10000&
  CASE 2
    RefData.WinPoints = 50000
  CASE 3
    RefData.WinPoints = 100000
  CASE 4
    RefData.WinPoints = 200000
  CASE 5
    RefData.WinPoints = 500000
  CASE 6
    RefData.WinPoints = 1000000
  CASE 7
    RefData.WinPoints = 0&
    DO WHILE RefData.WinPoints < 10000& OR RefData.WinPoints > 10000000
      PRINT
      PRINT "Enter the number of points needed to win the game."
      PRINT "This number must be greater then 9,999 but"
      PRINT "less then 10,000,001"
      INPUT RefData.WinPoints
    LOOP
  END SELECT
END SUB

DEFINT A-M
DEFINT N-Z
' -----------------------------------------------------------------------------
' LoadPlanetRec - Read planet record PlanetId% from PDATA.HST into CurPlanet
' -----------------------------------------------------------------------------
SUB LoadPlanetRec (PlanetId%)
  DIM RecSize&
  DIM PlanIdx&
  DIM FilePos&
  PlanIdx& = PlanetId%
  RecSize& = 85&
  FileNum% = FREEFILE
  OPEN GameDir$ + "PDATA.HST" FOR BINARY AS #FileNum%
  FilePos& = (PlanIdx& - 1&) * RecSize& + 3&
  GET #FileNum%, FilePos&, CurPlanet
  CLOSE #FileNum%
END SUB
