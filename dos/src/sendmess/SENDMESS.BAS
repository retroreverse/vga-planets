' =============================================================================
' SENDMESS.BAS - VGA Planets Host Subspace Message Utility
'
' Allows the host to compose and queue subspace messages to one or more races
' via MESSPNT.EXT and MESS.EXT in one or more game directories.
' =============================================================================

DECLARE SUB ReadGenHst ()
DECLARE SUB WriteExtMessage (RaceNum%, MsgBody$)
DECLARE FUNCTION DefaultRaceName$ (RaceNum%)
DECLARE FUNCTION RaceAdjName$ (RaceNum%)
DECLARE SUB ComposeAndSend ()
DIM SHARED PlayerActive%(11), GameDirs$(10), DataDir$
  CmdLine$ = COMMAND$
  IF LEN(CmdLine$) > 0 THEN
    CmdLine$ = RTRIM$(LTRIM$(CmdLine$))
    IF LEN(CmdLine$) > 0 THEN
      CmdLen% = LEN(CmdLine$)
      DirCount% = 1
      CharIdx% = 1
      DO WHILE CharIdx% <= CmdLen%
        Ch$ = MID$(CmdLine$, CharIdx%, 1)
        IF Ch$ <> " " THEN
          Token$ = Token$ + Ch$
        ELSE
          Token$ = LTRIM$(RTRIM$(Token$))
          IF LEN(Token$) > 0 THEN
            GameDirs$(DirCount%) = Token$
            Token$ = ""
            DirCount% = DirCount% + 1
          END IF
        END IF
        CharIdx% = CharIdx% + 1
      LOOP
      IF LEN(Token$) > 0 THEN
        GameDirs$(DirCount%) = Token$
      END IF
      FOR Idx% = 1 TO 10
        IF LEN(GameDirs$(Idx%)) > 0 THEN
          IF RIGHT$(GameDirs$(Idx%), 1) <> "\" THEN
            GameDirs$(Idx%) = GameDirs$(Idx%) + "\"
          END IF
        END IF
      NEXT Idx%
    END IF
  END IF
  CLS
  ComposeAndSend
  COLOR 15
  CLS
  END

' -----------------------------------------------------------------------------
' ReadGenHst - Read active player flags from GEN.HST
' -----------------------------------------------------------------------------
SUB ReadGenHst
  FileNum% = FREEFILE
  OPEN DataDir$ + "GEN.HST" FOR BINARY AS #FileNum%
  FOR RaceIdx% = 1 TO 11
    RecPos% = RaceIdx% * 2 + 45
    GET #FileNum%, RecPos%, PlayerActive%(RaceIdx%)
  NEXT RaceIdx%
  CLOSE #FileNum%
END SUB

' -----------------------------------------------------------------------------
' WriteExtMessage - Append an encoded message to MESSPNT.EXT and MESS.EXT
' -----------------------------------------------------------------------------
SUB WriteExtMessage (RaceNum%, MsgBody$)
  DIM StartPos&, PrevPos&, EncByte AS STRING * 1
  FOR Idx% = 1 TO 10
    IF LEN(GameDirs$(Idx%)) > 0 THEN
      DirTotal% = DirTotal% + 1
    END IF
  NEXT Idx%
  IF MsgBody$ <> "" THEN
    IF DirTotal% = 0 THEN
      TargetDir$ = ""
      GOSUB AppendMessageFile
    ELSE
      FOR DirIdx% = 1 TO 10
        IF LEN(GameDirs$(DirIdx%)) > 0 THEN
          TargetDir$ = GameDirs$(DirIdx%)
          GOSUB AppendMessageFile
        END IF
      NEXT DirIdx%
    END IF
    EXIT SUB
AppendMessageFile:
    FileNum% = FREEFILE
    OPEN TargetDir$ + "MESSPNT.EXT" FOR BINARY AS #FileNum%
    GET #FileNum%, 1&, MsgCount%
    MsgCount% = MsgCount% + 1
    PUT #FileNum%, 1&, MsgCount%
    RacePos% = (MsgCount% - 1) * 8 + 3
    OffsetPos% = RacePos% + 2
    LenPos% = OffsetPos% + 4
    MsgLen% = LEN(MsgBody$)
    IF MsgCount% > 1 THEN
      PrevRacePos% = (MsgCount% - 2) * 8 + 3
      PrevOffPos% = PrevRacePos% + 2
      PrevLenPos% = PrevOffPos% + 4
      GET #FileNum%, PrevOffPos%, PrevPos&
      GET #FileNum%, PrevLenPos%, PrevLen%
      StartPos& = PrevLen% + PrevPos&
    ELSE
      StartPos& = 1&
    END IF
    PUT #FileNum%, RacePos%, RaceNum%
    PUT #FileNum%, OffsetPos%, StartPos&
    PUT #FileNum%, LenPos%, MsgLen%
    CLOSE #FileNum%
    OPEN TargetDir$ + "MESS.EXT" FOR BINARY AS #FileNum%
    FOR Idx% = 1 TO MsgLen%
      EncByte = CHR$(ASC(MID$(MsgBody$, Idx%, 1)) + 13)
      PUT #FileNum%, StartPos&, EncByte
      StartPos& = StartPos& + 1&
    NEXT Idx%
    CLOSE #FileNum%
    RETURN
  END IF
END SUB

' -----------------------------------------------------------------------------
' DefaultRaceName$ - Return built-in race name for player number 0..11
' -----------------------------------------------------------------------------
FUNCTION DefaultRaceName$ (RaceNum%)
  SELECT CASE RaceNum%
  CASE 0
    RaceStr$ = "NONE"
  CASE 1
    RaceStr$ = "The Feds"
  CASE 2
    RaceStr$ = "The Gorns"
  CASE 3
    RaceStr$ = "The Romulans"
  CASE 4
    RaceStr$ = "The Klingons"
  CASE 5
    RaceStr$ = "The Orions"
  CASE 6
    RaceStr$ = "The Borg"
  CASE 7
    RaceStr$ = "The Tholians"
  CASE 8
    RaceStr$ = "The Empire"
  CASE 9
    RaceStr$ = "The Cylons"
  CASE 10
    RaceStr$ = "The Rebels"
  CASE 11
    RaceStr$ = "The Colonies"
  END SELECT
  DefaultRaceName$ = RaceStr$
END FUNCTION

' -----------------------------------------------------------------------------
' RaceAdjName$ - Read 12-character race adjective name from RACE.NM
' -----------------------------------------------------------------------------
FUNCTION RaceAdjName$ (RaceNum%)
  IF RaceNum% < 1 OR RaceNum% > 11 THEN EXIT FUNCTION
  FieldLen% = 12
  RecPos% = (RaceNum% - 1) * 12 + 551
  NameBuf$ = STRING$(FieldLen%, 32)
  FileNum% = FREEFILE
  OPEN "RACE.NM" FOR BINARY AS #FileNum%
  GET #FileNum%, RecPos%, NameBuf$
  CLOSE #FileNum%
  RaceAdjName$ = RTRIM$(LTRIM$(NameBuf$))
END FUNCTION

' -----------------------------------------------------------------------------
' ComposeAndSend - Interactive recipient picker and 15x40 message editor
' -----------------------------------------------------------------------------
SUB ComposeAndSend
  DIM MsgLines$(15)
  DIM Spare1%, Spare2%, Spare3% ' unused
  DIM SelectedRace%(11)
  FOR Idx% = 1 TO 15
    MsgLines$(Idx%) = STRING$(40, 32)
  NEXT Idx%
  LOCATE 3, 30
  COLOR 12
  PRINT "Select race(s) to send message to";
  COLOR 7
  FOR RaceIdx% = 1 TO 11
    ScreenRow% = RaceIdx% + 5
    LineStr$ = LTRIM$(STR$(RaceIdx%))
    IF RaceIdx% = 10 THEN
      LineStr$ = "A"
    END IF
    IF RaceIdx% = 11 THEN
      LineStr$ = "B"
    END IF
    LineStr$ = LineStr$ + " : " + RaceAdjName$(RaceIdx%)
    LOCATE ScreenRow%, 30
    PRINT LineStr$;
  NEXT RaceIdx%
  LOCATE 18, 30
  PRINT "<enter> to continue ";
  LOCATE 19, 30
  PRINT "<Esc>   to cancel ";
  PickedRace% = 0
  DonePicking% = 0
  DO WHILE PickedRace% = 0 OR DonePicking% = 0
    LineStr$ = ""
    DO WHILE LineStr$ = ""
      LineStr$ = INKEY$
    LOOP
    SELECT CASE LineStr$
    CASE "1", "2", "3", "4", "5", "6", "7", "8", "9"
      PickedRace% = VAL(LineStr$)
    CASE "A", "a"
      PickedRace% = 10
    CASE "B", "b"
      PickedRace% = 11
    CASE CHR$(27)
      CLS
      COLOR 7
      END
    CASE CHR$(13)
      DonePicking% = 1
    END SELECT
    IF PickedRace% > 0 AND DonePicking% = 0 THEN
      SelectedRace%(PickedRace%) = SelectedRace%(PickedRace%) + 1
      IF SelectedRace%(PickedRace%) > 1 THEN
        SelectedRace%(PickedRace%) = 0
      END IF
      RaceIdx% = PickedRace%
      ScreenRow% = RaceIdx% + 5
      LineStr$ = LTRIM$(STR$(RaceIdx%))
      IF RaceIdx% = 10 THEN
        LineStr$ = "A"
      END IF
      IF RaceIdx% = 11 THEN
        LineStr$ = "B"
      END IF
      LineStr$ = LineStr$ + " : " + RaceAdjName$(RaceIdx%)
      LOCATE ScreenRow%, 30
      COLOR 7
      IF SelectedRace%(RaceIdx%) = 1 THEN
        COLOR 10
      END IF
      PRINT LineStr$;
    END IF
  LOOP
  CLS
  COLOR 8
  FOR Idx% = 1 TO 25
    LOCATE Idx%, 1
    PRINT STRING$(79, 176);
  NEXT Idx%
  FOR Idx% = 3 TO 20
    LOCATE Idx%, 29
    PRINT STRING$(42, 32);
  NEXT Idx%
  COLOR 7
  LOCATE 10, 6
  PRINT "VGA Planets";
  LOCATE 11, 6
  PRINT "Version 3.2";
  LOCATE 12, 3
  PRINT "Host Message Utility";
  CurRow% = 1
  CurCol% = 1
  LOCATE 3, 30
  COLOR 14
  PRINT "**** Send Subspace Message ****";
  LOCATE 4, 30
  PRINT "FROM: Host";
  LOCATE 5, 30
  PRINT "TO: ";
  FOR Idx% = 1 TO 11
    IF SelectedRace%(Idx%) > 0 THEN
      PRINT STR$(Idx%);
    END IF
  NEXT Idx%
  COLOR 8
  LOCATE 21, 30
  PRINT " < F10 > when you are finished";
  LOCATE 22, 30
  PRINT " < Esc > to abort (no message)";
  DO
    LineStr$ = INKEY$
    LOCATE CurRow% + 5, CurCol% + 29
    COLOR CursorColor%
    PRINT CHR$(177);
    CursorColor% = CursorColor% + 1
    IF CursorColor% > 15 THEN
      CursorColor% = 6
    END IF
    IF LineStr$ <> "" THEN
      IF ASC(LineStr$) > 31 AND CurCol% <= 40 THEN
        MID$(MsgLines$(CurRow%), CurCol%, 1) = LineStr$
        LOCATE CurRow% + 5, CurCol% + 29
        COLOR 10
        PRINT LineStr$;
        IF CurCol% = 40 THEN
          IF CurRow% < 15 THEN
            CurCol% = 0
            CurRow% = CurRow% + 1
          END IF
        END IF
        IF CurCol% < 40 THEN
          CurCol% = CurCol% + 1
        END IF
      END IF
      IF CHR$(13) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurRow% < 15 THEN
          CurRow% = CurRow% + 1
        END IF
        CurCol% = 1
        IF CurCol% > 40 THEN
          CurCol% = 40
        END IF
      END IF
      IF CHR$(0) + CHR$(72) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurRow% > 1 THEN
          CurRow% = CurRow% - 1
        END IF
      END IF
      IF CHR$(0) + CHR$(80) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurRow% < 15 THEN
          CurRow% = CurRow% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(75) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurCol% > 1 THEN
          CurCol% = CurCol% - 1
        END IF
      END IF
      IF CHR$(8) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurCol% > 1 THEN
          CurCol% = CurCol% - 1
        END IF
        COLOR 10
        FOR Idx% = CurCol% TO 39
          MID$(MsgLines$(CurRow%), Idx%, 1) = MID$(MsgLines$(CurRow%), Idx% + 1, 1)
          LOCATE CurRow% + 5, Idx% + 29
          PRINT MID$(MsgLines$(CurRow%), Idx%, 1);
        NEXT Idx%
        MID$(MsgLines$(CurRow%), 40, 1) = " "
        LOCATE CurRow% + 5, 69
        PRINT " ";
      END IF
      IF CHR$(0) + CHR$(77) = LineStr$ THEN
        GOSUB RedrawCursorCell
        IF CurCol% < 40 THEN
          CurCol% = CurCol% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(71) = LineStr$ THEN
        GOSUB RedrawCursorCell
        CurCol% = 1
      END IF
      IF CHR$(0) + CHR$(79) = LineStr$ THEN
        GOSUB RedrawCursorCell
        FOR Idx% = 1 TO 40
          IF MID$(MsgLines$(CurRow%), Idx%, 1) <> CHR$(32) THEN
            CurCol% = Idx%
          END IF
        NEXT Idx%
        IF CurCol% < 40 THEN
          CurCol% = CurCol% + 1
        END IF
      END IF
      IF CHR$(0) + CHR$(68) = LineStr$ THEN GOTO SendMessage
      IF CHR$(27) = LineStr$ THEN
        CLS
        COLOR 7
        END
      END IF
      IF CHR$(0) + CHR$(83) = LineStr$ THEN
        COLOR 10
        FOR Idx% = CurCol% TO 39
          MID$(MsgLines$(CurRow%), Idx%, 1) = MID$(MsgLines$(CurRow%), Idx% + 1, 1)
          LOCATE CurRow% + 5, Idx% + 29
          PRINT MID$(MsgLines$(CurRow%), Idx%, 1);
        NEXT Idx%
        MID$(MsgLines$(CurRow%), 40, 1) = " "
        LOCATE CurRow% + 5, 69
        PRINT " ";
      END IF
      IF CHR$(0) + CHR$(82) = LineStr$ AND CurCol% < 39 THEN
        COLOR 10
        FOR Idx% = 40 TO CurCol% + 1 STEP -1
          MID$(MsgLines$(CurRow%), Idx%, 1) = MID$(MsgLines$(CurRow%), Idx% - 1, 1)
          LOCATE CurRow% + 5, Idx% + 29
          PRINT MID$(MsgLines$(CurRow%), Idx%, 1);
        NEXT Idx%
        MID$(MsgLines$(CurRow%), CurCol%, 1) = " "
        GOSUB RedrawCursorCell
      END IF
    END IF
  LOOP
RedrawCursorCell:
  LOCATE CurRow% + 5, CurCol% + 29
  COLOR 10
  PRINT MID$(MsgLines$(CurRow%), CurCol%, 1);
  RETURN
SendMessage:
  CLS
  COLOR 10
  LOCATE 3, 1
  FullMsg$ = "<<< Sub Space Message >>>" + CHR$(13)
  FullMsg$ = FullMsg$ + "FROM : Host" + CHR$(13)
  FullMsg$ = FullMsg$ + "TO : "
  FOR Idx% = 1 TO 11
    IF SelectedRace%(Idx%) = 1 THEN
      FullMsg$ = FullMsg$ + STR$(Idx%)
    END IF
  NEXT Idx%
  FullMsg$ = FullMsg$ + CHR$(13)
  FOR Idx% = 1 TO 15
    MsgLines$(Idx%) = RTRIM$(MsgLines$(Idx%)) + CHR$(13)
    FullMsg$ = FullMsg$ + MsgLines$(Idx%)
  NEXT Idx%
  FOR RaceIdx% = 1 TO 11
    IF SelectedRace%(RaceIdx%) <= 0 THEN GOTO NextRecipient
    WriteExtMessage RaceIdx%, FullMsg$
    PRINT "Message sent to : "; RaceAdjName$(RaceIdx%)
NextRecipient:
  NEXT RaceIdx%
  COLOR 7
END SUB
