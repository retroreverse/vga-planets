DECLARE SUB Intro ()
DECLARE SUB EditRace (R%)
DECLARE SUB LoadNames ()
DECLARE SUB SaveNames ()
DECLARE SUB ShowNames ()
DIM SHARED LongName(11) AS STRING * 30
DIM SHARED ShortName(11) AS STRING * 20
DIM SHARED AdjName(11) AS STRING * 12
DIM SHARED Key1(11) AS STRING * 1
FOR I% = 1 TO 11
READ Key1(I%)
NEXT I%
DATA 1,2,3,4,5,6,7,8,9,a,b
LoadNames
Intro
ShowNames
DO
A$ = INKEY$
IF A$ <> "" THEN
R% = 0
IF A$ = "Q" THEN
COLOR 7
CLS
END
END IF
IF A$ = "S" OR A$ = "s" THEN SaveNames
FOR I% = 1 TO 11
IF Key1(I%) = A$ OR LCASE$(Key1(I%)) = A$ THEN R% = I%
NEXT I%
IF R% > 0 THEN
EditRace R%
ShowNames
END IF
END IF
LOOP

SUB Intro
CLS
COLOR 14
PRINT " Welcome to VGA Planets Name your own race screen"
PRINT "     Version 3.0"
COLOR 10
PRINT "    This program is to be used to change the race names"
PRINT "    of any or all the players in the game. The host or"
PRINT "    players can use this program. See RACENAME.DOC for"
PRINT "    more details. The Race Name Data is stored in the "
PRINT "    file RACE.NM"
PRINT ""
PRINT "    Please press your favorite key..."
WHILE INKEY$ = "": WEND
END SUB

SUB EditRace (R%)
LOCATE 21, 3
COLOR 15
PRINT "Enter New Long form of Race Name ";
COLOR 10
INPUT A$
IF LEN(A$) >= 2 THEN
IF LEN(A$) > 30 THEN A$ = LEFT$(A$, 30)
LongName(R%) = STRING$(30, 32)
LongName(R%) = A$
END IF
ShowNames
LOCATE 21, 3
COLOR 15
PRINT "Enter Plural form of Race Name ";
COLOR 14
INPUT A$
IF LEN(A$) >= 2 THEN
IF LEN(A$) > 20 THEN A$ = LEFT$(A$, 20)
ShortName(R%) = STRING$(20, 32)
ShortName(R%) = A$
END IF
ShowNames
LOCATE 21, 3
COLOR 15
PRINT "Enter Adjective form of Race Name ";
COLOR 12
INPUT A$
IF LEN(A$) >= 2 THEN
IF LEN(A$) > 12 THEN A$ = LEFT$(A$, 12)
AdjName(R%) = STRING$(12, 32)
AdjName(R%) = A$
END IF
ShowNames
END SUB

SUB LoadNames
OPEN "RACE.NM" FOR BINARY AS #1
FOR I% = 1 TO 11
P% = (I% - 1) * 30 + 1
GET #1, P%, LongName(I%)
NEXT I%
FOR I% = 1 TO 11
P% = (I% - 1) * 20 + 331
GET #1, P%, ShortName(I%)
NEXT I%
FOR I% = 1 TO 11
P% = (I% - 1) * 12 + 551
GET #1, P%, AdjName(I%)
NEXT I%
CLOSE #1
END SUB

SUB SaveNames
OPEN "RACE.NM" FOR BINARY AS #1
FOR I% = 1 TO 11
P% = (I% - 1) * 30 + 1
PUT #1, P%, LongName(I%)
NEXT I%
FOR I% = 1 TO 11
P% = (I% - 1) * 20 + 331
PUT #1, P%, ShortName(I%)
NEXT I%
FOR I% = 1 TO 11
P% = (I% - 1) * 12 + 551
PUT #1, P%, AdjName(I%)
NEXT I%
CLOSE #1
COLOR 7
CLS
END
END SUB

SUB ShowNames
CLS
FOR I = 1 TO 11
COLOR 15
LOCATE I + 3, 1
PRINT Key1(I);
PRINT " : ";
COLOR 10
PRINT " ";
PRINT LongName(I);
COLOR 14
PRINT " ";
PRINT ShortName(I);
COLOR 12
PRINT " ";
PRINT AdjName(I);
NEXT I
COLOR 10
LOCATE 18, 1
PRINT "S : Save Data and Quit"
LOCATE 19, 1
PRINT "Q : Quit ( don't save )"
LOCATE 21, 3
COLOR 23
PRINT "Choose race to change: "
END SUB
