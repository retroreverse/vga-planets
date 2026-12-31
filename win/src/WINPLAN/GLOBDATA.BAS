' --------------------------------------------------------------------------
' GLOBDATA.BAS - Global constants, record types, and shared state for WinPlan 3.5
' --------------------------------------------------------------------------
DefInt A-Z
' Windows constants
Global Const MB_OK = 0
Global Const MB_OKCANCEL = 1
Global Const MB_ABORTRETRYIGNORE = 2
Global Const MB_YESNOCANCEL = 3
Global Const MB_YESNO = 4
Global Const MB_RETRYCANCEL = 5
Global Const MB_ICONSTOP = 16
Global Const MB_ICONQUESTION = 32
Global Const MB_ICONEXCLAMATION = 48
Global Const MB_ICONINFORMATION = 64
Global Const MB_APPLMODAL = 0
Global Const MB_DEFBUTTON1 = 0
Global Const MB_DEFBUTTON2 = 256
Global Const MB_DEFBUTTON3 = 512
Global Const MB_SYSTEMMODAL = 4096
Global Const SND_SYNC = &H0
Global Const SND_ASYNC = &H1
Global Const SND_NODEFAULT = &H2
Global Const SND_LOOP = &H8
Global Const SND_NOSTOP = 16
Global Const IDOK = 1
Global Const IDCANCEL = 2
Global Const IDABORT = 3
Global Const IDRETRY = 4
Global Const IDIGNORE = 5
Global Const IDYES = 6
Global Const IDNO = 7
Global Const SWP_NOMOVE = 2
Global Const SWP_NOSIZE = 1
Global Const FLAGS = SWP_NOMOVE Or SWP_NOSIZE
Global Const HWND_TOPMOST = -1
Global Const HWND_NOTOPMOST = -2
Global Const GWW_HWNDPARENT = (-8)
Global Const KEY_PAGEUP = 33
Global Const KEY_PAGEDOWN = 34
Type ObjType
    ObjTyp As Integer
    Nm As String * 20
    RName As String * 20
    HName As String * 20
    X As Integer
    Y As Integer
    Warp As Integer
    Heading As Integer
    ShipID As Integer
    PlanID As Integer
    Mark As Integer
    Status As Integer
End Type
Type ShipPosit
    ID As Integer
    Race As Integer
    Warp As Integer
    XPosn As Integer
    YPosn As Integer
    Hull As Integer
    Heading As Integer
    Nm As String * 20
End Type
Type ShipData
    ID As Integer
    Race As Integer
    FCode As String * 3
    Warp As Integer
    XDis As Integer
    YDis As Integer
    XPosn As Integer
    YPosn As Integer
    Eng As Integer
    Hull As Integer
    BeamTy As Integer
    BeamNo As Integer
    Bays As Integer
    Torp As Integer
    Tube As Integer
    TorpNo As Integer
    Mission As Integer
    Enemy As Integer
    Tow As Integer
    Damage As Integer
    Crew As Integer
    Col As Integer
    Nm As String * 20
    Neut As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Supp As Integer
    UNe As Integer
    UTr As Integer
    UDu As Integer
    UMo As Integer
    UClan As Integer
    USu As Integer
    UnloadID As Integer
    XferNe As Integer
    XferTr As Integer
    XferDu As Integer
    XferMo As Integer
    XferCo As Integer
    XferSu As Integer
    TransShipID As Integer
    Intercp As Integer
    Cash As Integer
End Type
Type HullSpec
    Nm As String * 30
    Pic As Integer
    Dam As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Neut As Integer
    Crew As Integer
    Engines As Integer
    Mass As Integer
    Tech As Integer
    Cargo As Integer
    Bays As Integer
    Tube As Integer
    BeamTy As Integer
    Cost As Integer
End Type
Type EngSpec
    Nm As String * 20
    Cost As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Tech As Integer
    Fl(1 To 9) As Long
End Type
Type TorpSpec
    Nm As String * 20
    Cost As Integer
    TorpCost As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Mass As Integer
    Tech As Integer
    Kill As Integer
    Destr As Integer
End Type
Type BeamSpec
    Nm As String * 20
    Cost As Integer
    Trit As Integer
    Dura As Integer
    Moly As Integer
    Mass As Integer
    Tech As Integer
    Kill As Integer
    Destr As Integer
End Type
Type PlanData
    Race As Integer
    ID As Integer
    FCode As String * 3
    Mines As Integer
    Factories As Integer
    Def As Integer
    Neut As Long
    Trit As Long
    Dura As Long
    Moly As Long
    Clan As Long
    Supp As Long
    Money As Long
    GNeu As Long
    GTri As Long
    GDur As Long
    GMol As Long
    DNeut As Integer
    DTrit As Integer
    DDura As Integer
    DMoly As Integer
    CTax As Integer
    NTax As Integer
    HappinessC As Integer
    HappinessN As Integer
    Gov As Integer
    Native As Long
    NatRace As Integer
    Climate As Integer
    BuildBase As Integer
End Type
Type BaseData
    ID As Integer
    Race As Integer
    Defense As Integer
    Damage As Integer
    ETech As Integer
    HTech As Integer
    BTech As Integer
    TTech As Integer
    Engine(1 To 9) As Integer
    HullNo(1 To 20) As Integer
    BeamSt(1 To 10) As Integer
    TubeSt(1 To 10) As Integer
    TorpStored(1 To 10) As Integer
    Fightr As Integer
    RecycleShpID As Integer
    RecycleOperation As Integer
    Mission As Integer
    BuildHull As Integer
    BuildEngn As Integer
    BuildBeam As Integer
    BuildBeamN As Integer
    BuildTube As Integer
    BuildTubeN As Integer
    BuildFight As Integer
End Type
Type DefenseStats
    Auto As Integer
    Mine As Integer
    Factory As Integer
    Defense As Integer
End Type
Type AutoTaskType
    Used(1 To 6) As Integer
    XPos(1 To 6) As Integer
    YPos(1 To 6) As Integer
    Mission(1 To 6) As Integer
    AuxMission(1 To 6) As Integer
    FCode(1 To 6) As String * 3
    Warp(1 To 6) As Integer
    Repeat(1 To 6) As Integer
End Type
Type RaceData
    Nm As String * 30
    CTaxFlag As Integer
    CTaxMode As Integer
    CTaxVal1 As Integer
    CTaxVal2 As Integer
    NTaxFlag As Integer
    NTaxMode As Integer
    NTaxVal1A As Integer
    NTaxVal2 As Integer
End Type
Type StorePool
    E(1 To 9) As Integer
    H(1 To 20) As Integer
    B(1 To 10) As Integer
    T(1 To 10) As Integer
    Dura As Long
    Trit As Long
    Moly As Long
    Mc As Long
End Type
Type VCRType
    RndSeed As Long
    MagicNum As Integer
    Alt As Integer
    Mass1 As Integer
    Mass2 As Integer
    Nm1 As String * 20
    Damage1 As Integer
    Crew1 As Integer
    ID1 As Integer
    Race1 As Integer
    Pic1 As Integer
    BeamTy1 As Integer
    BeamNo1 As Integer
    Bays1 As Integer
    Torp1 As Integer
    Tube1 As Integer
    TorpNo1 As Integer
    Nm2 As String * 20
    Damage2 As Integer
    Crew2 As Integer
    ID2 As Integer
    Race2 As Integer
    Pic2 As Integer
    BeamTy2 As Integer
    BeamNo2 As Integer
    Bays2 As Integer
    Torp2 As Integer
    Tube2 As Integer
    TorpNo2 As Integer
    Shield1 As Integer
    Shield2 As Integer
End Type
Type PathData
    Active As Integer
    UPRace(1 To 11) As Integer
    TRNPath As String * 80
    RSTPath As String * 80
    Password As String * 20
    UsePassed As Integer
End Type
Type POINTAPI
    X As Integer
    Y As Integer
End Type
Declare Sub GetCursorPos Lib "User" (lpPoint As POINTAPI)
Global guGaA74 As PathData
Global guGaB44 As StorePool
Global Plan1 As PlanData
Global guGaC10 As PlanData
Global Base1 As BaseData
Global guGaD06 As BaseData
Global guDA4 As ShipData
Global guGaE12 As ShipData
Global guGaE80 As HullSpec
Global guGaEBE As BeamSpec
Global guGaEE4 As TorpSpec
Global guGaF0C As EngSpec
Global guGaF50(500) As ShipPosit
Global guGaF68 As DefenseStats
Global guF72 As AutoTaskType
Global guFDA As RaceData
Global Objs(1000) As ObjType
Global giGa1020(1000) As Integer
Global giGa1036(1000) As Integer
Global giGa104C(500) As Integer
Global giGa1062(500) As Integer
Global giGa1078(500) As Integer
Global giGa108E As Integer
Global giGa1090 As Integer
Global giGa1092(500) As Integer
Global giGa10A8(500) As Integer
Global giGa10BE(500) As Integer
Global giGa10D4(500) As Integer
Global gi10EA As Integer
Global giGa10EC(500) As Integer
Global giGa1102(500) As Integer
Global giGa1118 As Integer
Global giGa111A As Integer
Global glGa111C As Long
Global glGa1120 As Long
Global giGa1124 As Integer
Global giGa1126 As Integer
Global glGa1128 As Long
Global glGa112C As Long
Global giGa1130(500) As Integer
Global giGa1146(500) As Integer
Global giGa115C(20) As Integer
Global giGa1172 As Integer
Global gu1176(9) As EngSpec
Global gu118E(10) As TorpSpec
Global gu11A6(105) As HullSpec
Global gu11BE(10) As BeamSpec
Global glGa11D4 As Long
Global giGa11D8 As Integer
Global glGa11DA As Long
Global giGa11DE As Integer
Global giGa11E0 As Integer
Global giGa11E2 As Integer
Global giGa11E4 As Integer
Global giGa11E6 As Integer
Global giGa11E8 As Integer
Global giGa11EA As Integer
Global giGa11EC As Integer
Global giGa11EE As Integer
Global giGa11F0 As Integer
Global gsGa11F2 As String
Global gs11F6 As String
Global gsGa11FA As String
Global giGa11FE As Integer
Global giGa1200 As Integer
Global Obj As Integer
Global PickB As Integer
Global Stat(26) As Integer
Global Px(23) As Long
Global Py(23) As Long
Global glGa1248(23) As Long
Global glGa125E(23) As Long
Global giGa1274(23) As Integer
Global giG128A(20) As Integer
Global Ans As Integer
Global NumV As Integer
Global W2 As Integer
Global MsgTxt As String
Global DefText As String
Global glG12AE As Long
Global glG12B2 As Long
Global glG12B6 As Long
Global glG12BA As Long
Global Cx As Long
Global Cy As Long
Global SelP As Long
Global SelE As Long
Global SelS As Long
Global SelM As Long
Global SelX As Long
Global SelU As Long
Global giG12DE(500) As Integer
Global giG12F4(500) As Integer
Global Cnt13A(500) As Integer
Global giG1320(500) As Integer
Global gqG1338(500) As String * 3
Global giG134E(500) As Integer
Global giG1364(500) As Integer
Global giG137A(50) As Integer
Global giG1390(50) As Integer
Global giG13A6(50) As Integer
Global giG13BC(50) As Integer
Global giG13D2(50) As Integer
Global giG13E8(50) As Integer
Global giG13FE(50) As Integer
Global giG1414(50) As Integer
Global giG142A(50) As Integer
Global giG1440(50) As Integer
Global giG1456(100) As Integer
Global gqG146E(100) As String * 60
Global giG1484(40) As Integer
Global gqG149C(40) As String * 60
Global glG14B2(500) As Long
Global glG14C8(7) As Long
Global giG14DE As Integer
Global giG14E0 As Integer
Global giG14E2 As Integer
Global giG14E4 As Integer
Global gqG14E8 As String * 18
Global giG14FA As Integer
Global gu14FE As VCRType
Global glG1562(1 To 11) As Long
Global giG1578 As Integer
Global glG157A As Long
Global glG157E As Long
Global gqG1584 As String * 25
Global gqG15A0 As String * 25
Global gqG15BC As String * 25
Global gqG15D8 As String * 25
Global gqG15F4 As String * 25
Global gqG1610 As String * 25
Global gqG162C As String * 50
Global gqG1660 As String * 50
Global giG1692 As Integer
Global glG1694 As Long
Global glG1698 As Long
Global glG169C As Long
Global glG16A0 As Long
Global giG16A4 As Integer
Global glG16A6 As Long
Global glG16AA As Long
Global giG16AE As Integer
Global glG16B0 As Long
Global glG16B4 As Long
Global glG16B8 As Long
Global giG16BC As Integer
Global giG16BE As Integer
Global giG16C0 As Integer
Global giG16C2 As Integer
Global giG16C4 As Integer
Global giG16C6 As Integer
Global giG16C8(6) As Integer
Global giG16DE As Integer
Global giG16E0(5) As Integer
Global giG16F6(5) As Integer
Global gqG170E As String * 500
Global gqG1904 As String * 500
Global giG1AF8 As Integer
Global giG1AFA As Integer
Global giG1AFC As Integer
Global giG1AFE As Integer
Global giG1B00 As Integer
Global gsG1B02 As String
Global giG1B06 As Integer
Global giG1B08 As Integer
Global giG1B0A As Integer
Global giG1B0C As Integer
Global giG1B0E As Integer
Global giG1B10 As Integer
Global giG1B12 As Integer
Global giG1B14(12) As Integer
Global gqG1B2C(15) As String * 40
Global giG1B42(500) As Integer
Global giG1B58 As Integer
Global gi1B5A(11) As Integer
Global gqG1B72 As String * 500
Global giG1D66 As Integer
Global giG1D68 As Integer
Global ObjN As Integer
Global giG1D6C As Integer
Global giG1D6E As Integer
Global giG1D70 As Integer
Global giG1D72 As Integer
Global giG1D74 As Integer
Global giG1D76 As Integer
Global giG1D78 As Integer
Global giG1D7A As Integer
Global glG1D7C(500) As Long
Global gi1D92 As Integer
Global FormActive As Integer
Global giG1D96 As Integer
Global giG1D98 As Integer
Global giG1D9A As Integer
Global giG1D9C As Integer
Declare Function sndPlaySound Lib "MMSYSTEM.DLL" (ByVal lpszSoundName As String, ByVal wFlags As Integer) As Integer
Declare Function SetWindowPos Lib "User" (ByVal h1 As Integer, ByVal h2 As Integer, ByVal X As Integer, ByVal Y As Integer, ByVal cx As Integer, ByVal cy As Integer, ByVal f As Integer) As Integer
Declare Function TextOut Lib "GDI" (ByVal hDC, ByVal X, ByVal Y, ByVal lpString$, ByVal nCount)
Declare Function FindWindow Lib "User" (ByVal lpClassName As Any, ByVal lpWindowName As Any) As Integer
Declare Function GetModuleUsage Lib "Kernel" (ByVal hModule As Integer) As Integer
Declare Function WindowFromPoint Lib "User" (ByVal ptY As Integer, ByVal ptX As Integer) As Integer
Declare Function SetWindowWord Lib "User" (ByVal hWnd As Integer, ByVal nIndex As Integer, ByVal wNewWord As Integer) As Integer
Declare Function SendMessage Lib "User" (ByVal hWnd As Integer, ByVal wMsg As Integer, ByVal wParam As Integer, ByVal lParam As Long) As Long
Declare Function GetFocus Lib "User" () As Integer
Declare Function ellipse Lib "GDI" (ByVal hDC, ByVal X1, ByVal Y1, ByVal X2, ByVal Y2)
Declare Function SetPixel& Lib "GDI" (ByVal hDC, ByVal X, ByVal Y, ByVal crColor&)












































































Declare Function GetVersion Lib "Kernel" () As Long
