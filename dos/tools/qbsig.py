"""Runtime entry points of BCOM45.LIB: argument kinds in push order, result, how to write them.
kinds: s string  i integer  l long  f single  d double  p far pointer  q far fixed string (ptr,len)
       r integer pointer in ES:BX pushes  a array descriptor  n near address  c code address"""
# name: (args, result type or None, format)
F={}
def fn(n,a,r,f): F[n]=(a,r,f)
fn('B$SCAT','ss','$',None); fn('B$FMID','sii','$','MID$'); fn('B$LEFT','si','$','LEFT$({0}, {1})'); fn('B$RGHT','si','$','RIGHT$({0}, {1})')
fn('B$FCHR','i','$','CHR$({0})'); fn('B$FLEN','s','%','LEN({0})'); fn('B$INS2','ss','%','INSTR({0}, {1})'); fn('B$INS3','iss','%','INSTR({0}, {1}, {2})')
fn('B$LTRM','s','$','LTRIM$({0})'); fn('B$RTRM','s','$','RTRIM$({0})'); fn('B$UCAS','s','$','UCASE$({0})'); fn('B$LCAS','s','$','LCASE$({0})')
fn('B$FVAL','s','@#','VAL({0})'); fn('B$STI2','i','$','STR$({0})'); fn('B$STI4','l','$','STR$({0})'); fn('B$STR4','f','$','STR$({0})'); fn('B$STR8','d','$','STR$({0})')
fn('B$FREF','','%','FREEFILE'); fn('B$FPOS','i','%','POS({0})'); fn('B$CSRL','','%','CSRLIN'); fn('B$FASC','s','%','ASC({0})')
fn('B$STRS','is','$','STRING$({0}, {1})'); fn('B$STRI','ii','$','STRING$({0}, {1})'); fn('B$SPAC','i','$','SPACE$({0})'); fn('B$FEOF','i','%','EOF({0})')
fn('B$INKY','','$','INKEY$'); fn('B$FDAT','','$','DATE$'); fn('B$FTIM','','$','TIME$'); fn('B$RND1','f','@!','RND({0})'); fn('B$RND0','','@!','RND')
fn('B$FLOF','i','&','LOF({0})'); fn('B$TIMR','','@!','TIMER'); fn('B$SADD','s','%','SADD({0})'); fn('B$FEVI','i','$','ENVIRON$({0})'); fn('B$FEVS','s','$','ENVIRON$({0})')
fn('B$SETM','l','&','SETMEM({0})'); fn('B$FRI2','i','&','FRE({0})'); fn('B$FRSD','s','&','FRE({0})'); fn('B$FSEK','i','&','SEEK({0})'); fn('B$FLOC','i','&','LOC({0})')
fn('B$PNTC','i','%',None); fn('B$PNI2','ii','%','POINT({0}, {1})'); fn('B$FCMD','','$','COMMAND$'); fn('B$FHEX','l','$','HEX$({0})')
fn('B$MUI4','ll','&','*'); fn('B$DVI4','ll','&','\\'); fn('B$RMI4','ll','&','MOD'); fn('B$FINP','ii','$',None); fn('B$FSCN','iii','%','SCREEN({0}, {1})')
fn('B$FCVI','s','%','CVI({0})'); fn('B$FCVL','s','&','CVL({0})'); fn('B$FCVS','s','@!','CVS({0})'); fn('B$FCVD','s','@#','CVD({0})'); fn('B$FMKI','i','$','MKI$({0})'); fn('B$FMKL','l','$','MKL$({0})'); fn('B$FMKS','f','$','MKS$({0})')
fn('B$LBND','ai','%','LBOUND({0}, {1})'); fn('B$UBND','ai','%','UBOUND({0}, {1})')
fn('B$FERR','','%','ERR'); fn('B$FDR1','s','$','DIR$({0})'); fn('B$FDR0','','$','DIR$')
# statements
fn('B$DRAW','s',None,'DRAW {0}'); fn('B$SPLY','s',None,'PLAY {0}'); fn('B$BEEP','',None,'BEEP'); fn('B$KILL','s',None,'KILL {0}'); fn('B$NAME','ss',None,'NAME {0} AS {1}')
fn('B$SSHL','s',None,'SHELL {0}'); fn('B$CDIR','s',None,'CHDIR {0}'); fn('B$MDIR','s',None,'MKDIR {0}'); fn('B$RDIR','s',None,'RMDIR {0}'); fn('B$PCPY','ii',None,'PCOPY {0}, {1}')
fn('B$WIDT','ii',None,'WIDTH {0}, {1}'); fn('B$SLEP','l',None,'SLEEP {0}'); fn('B$SOND','if',None,'SOUND {0}, {1}'); fn('B$DSEG','i',None,'DEF SEG = {0}'); fn('B$DSG0','',None,'DEF SEG')
fn('B$PAL2','il',None,'PALETTE {0}, {1}'); fn('B$PAL0','',None,'PALETTE'); fn('B$CEND','',None,'END'); fn('B$SWSD','',None,None); fn('B$SRUN','s',None,'RUN {0}'); fn('B$SCHN','s',None,'CHAIN {0}')
fn('B$SENV','s',None,'ENVIRON {0}'); fn('B$RSTA','',None,'RESTORE'); fn('B$RSTB','c',None,'RESTORE {0}'); fn('B$RNZP','d',None,'RANDOMIZE {0}'); fn('B$RNZ0','',None,'RANDOMIZE')
fn('B$BSAV','sii',None,'BSAVE {0}, {1}, {2}'); fn('B$SSEK','il',None,'SEEK #{0}, {1}'); fn('B$FILS','s',None,'FILES {0}'); fn('B$SDAT','s',None,'DATE$ = {0}'); fn('B$STIM','s',None,'TIME$ = {0}')
fn('B$KFUN','i',None,None)
SIG=F
PRINTS=set()
for sep,c in ((';','S'),(',','C'),('','E')):
    for t,k in (('SD','s'),('I2','i'),('I4','l'),('R4','f'),('R8','d')): PRINTS.add(('B$P%s%s'%(c,t),sep,k))
PRINTS={a:(b,c) for a,b,c in PRINTS}
