"""Per program facts the decompiler cannot see: external routines, names, hand decisions."""
END={'HCONFIG':0x4d23,'NAMERACE':0x7a0,'INSTALL':0xea7,'UNPACK':0x25a0,'MAKETURN':0x375c,'VCR':0x6df0,'PLANETS':0x2ea2e,'REF':0x5a00,'RCONFIG':0x2180,'MASTER':0xcac0,'CPLAYER':0x9250,'SENDMESS':0x1410,'HOST20':0x373a0,'HOST22':0x3d220}
REGX=[(n,2*i,'%') for i,n in enumerate('ax bx cx dx bp si di flags ds es'.split())]
IX={'INTERRUPTX':['N%','I AS RegTypeX','O AS RegTypeX']}
CFG={n:{} for n in END}
for c in CFG.values(): c.setdefault('recs',{})
CFG['SENDMESS']['arrays']={0x56:(2,[(0,11)]),0x6e:(4,[(0,10)])}
CFG['RCONFIG']['arrays']={0x5a:(2,[(0,11)]),0x156:(2,[(0,10)])}
CFG['MAKETURN']['arrays']={b+o:(2,[(1,n)]) for b in (0xb6,0x6a8) for o,n in ((0,9),(0x12,20),(0x3a,10),(0x4e,10),(0x62,10))}
CFG['MAKETURN']['fixed']={('g',0x642):85,('g',0x698):156,('g',0x734):107}
CFG['VCR']['fixed']={('g',0x184):100}
CFG['REF']['arrays']={0xa1e:(2,[(0,11)]),0xa36:(2,[(0,11)]),0xa56:(4,[(0,11)])}
CFG['HCONFIG']['arrays']={a:(2,[(0,11)]) for a in (0x62,0x7a,0x92,0xaa,0xc2,0x1ae)}
CFG['CPLAYER']['arrays']={0x68+o:(2,[(1,n)]) for o,n in ((0,9),(0x12,20),(0x3a,10),(0x4e,10),(0x62,10))}
CFG['MASTER']['arrays']={0x7f0+o:(2,[(1,n)]) for o,n in ((0,9),(0x12,20),(0x3a,10),(0x4e,10),(0x62,10))}|{a:(2,[(0,500)]) for a in (0xcae,0x186c,0x1c56,0x2040)}|{0x242a:(4,[(0,16)]),0x246e:(2,[(0,96),(0,3)]),0x2776:(2,[(0,96),(0,16)]),0x3470:(2,[(0,15),(0,3)]),0x3550:(2,[(0,20),(0,11)])}|{a:(2,[(0,11)]) for a in (0x3458,0x34f4,0x350c,0x3524,0x374c,0x3764)}
def intr(n,a):
    c=CFG[n]; c.setdefault('ext',{})[a]=('INTERRUPT','nnn',None); c.setdefault('anyargs',{})['INTERRUPT']=['N%','I AS RegType','O AS RegType']; c['recs']['RegType']=REGX[:8]
intr('MASTER',0x19f34); intr('PLANETS',0x3cb6c)
CFG['MASTER']['types']={('g',0x79):'&',('g',0x3856):'&'}
CFG['MASTER']['undecl']=['MMOUSE']
CFG['MASTER']['edit']={'MASTER':[('  DIM U14%, U16%, U18%, U1A%\n',''),('  L1E% = P8% - 32\n','  DIM U14%, U16%, U18%, U1A%\n  L1E% = P8% - 32\n')]}
CFG['PLANETS']['arrays']={0xb6+o:(2,[(1,n)]) for o,n in ((0,9),(0x12,20),(0x3a,10),(0x4e,10),(0x62,10))}
CFG['PLANETS']['arrays'][0x252]=(4,[(1,9)])
CFG['PLANETS']['rx']=[(r'(\w+)% = (\w+)% \\ 100\n( *\w+\$ = LTRIM\$\(STR\$\()\1%\)\)\n( *\w+\$ = "0" \+ LTRIM\$\(STR\$\(\2% - )\1% \* 100\)\)',r'\1% = \2% \\ 100\n\3\2% \\ 100))\n\4(\2% \\ 100) * 100))')]
def host(n,r,l,a,v):
    c=CFG[n]; c['arrays']={r+o:(2,[(1,k)]) for o,k in ((0,9),(0x12,20),(0x3a,10),(0x4e,10),(0x62,10))}|{l:(4,[(1,9)])}|{a+24*k:(2,[(0,11)]) for k in range(5)}
    for o,k in ((0,10),(22,10),(44,20),(86,20),(128,20),(170,20),(212,10),(234,10)): c['arrays'][v+o]=(2,[(0,k)])
host('HOST22',0x348,0x598,0xa16,0x13e6)
intr('HOST22',0x41d2e); intr('HOST20',0x3beac)
CFG['HOST22']['fixed']={('g',0x60a):100}
host('HOST20',0x348,0x598,0xa16,0x1262)
CFG['HOST20']['fixed']={('g',0x60a):100}
# per procedure corrections of the generated source: (regular expression, replacement)
CFG['HOST22']['pe']={
 'main HOST':[(r'V127E\$ = (.*)\n *P180A9 V127E\$\n',r'P180A9 \1\n'),(r'^  DIM U124A%\n  DIM V124C%\n  DIM V124E%\n  DIM V1250&\n  DIM V1254&\n  DIM U1258%\n  DIM V125A AS STRING \* 1\n',''),(r'^(    END 1\n  END IF\n)',r'\1  DIM V1250&, V1254&, U1258%, V125A AS STRING * 1\n')],
 'P112D2':[(r'  DIM L16&, L1A&\n','  DIM L16&, L1A&, L1E&, L20 AS STRING * 1, L24&, U26%, U28%, L2C&, L30&, L34&, L38&\n'),(r' *DIM L20 AS STRING .*\n','')],
 'P025C6':[(r'(  DIM L16&, L1A&, L1E&, L22&)\n',r'\1, L26&, L2A&, U2C%, U2E%, U30%, U32%, L34%\n'),(r' *DIM U2C%, U2E%, U30%, U32%, L34%\n','')],
 'P31BFE':[(r'^( *)(IF .*) AND (\(C89A%\(L1E%\) = C72A%\(L36%\) OR LCASE.*\n)((?:.*\n)*? *P0D0F5\n)',r'\1\2 THEN\n\1IF \3\4\1END IF\n'),(r'DIM U14%\n',r'DIM U14%, U16%\n')],
}
CFG['HOST20']['rx']=CFG['HOST22']['rx']=[(r'\* \.031400003!',r'* (3.14 / 100)')]
_do=[(r'  DO\n    IF L1A\$ = "" THEN EXIT SUB\n','  DO WHILE L1A$ <> ""\n')]
CFG['HOST20']['pe']={'P04790':_do,'P0482B':_do,
 'main HOST':[(r'V1122\$ = (.*)\n *P1884F V1122\$\n',r'P1884F \1\n'),(r'^  DIM U10FE%\n  DIM V1100%\n  DIM V1102%\n  DIM V1104&\n  DIM V1108&\n  DIM V110C AS STRING \* 1\n',''),(r'^(    END 1\n  END IF\n)',r'\1  DIM V1104&, V1108&, V110C AS STRING * 1\n')],
 'P12170':[(r'  DIM L16&, L1A&\n','  DIM L16&, L1A&, L1E&, L20 AS STRING * 1, L24&\n'),(r' *DIM L20 AS STRING \* 1, L24&\n','')]}
