"""seldbg.py PROG PROCADDR OFFSET: why was a SELECT CASE on local OFFSET not recognised"""
import re,sys
s=open('qbgen.py').read()
a=s.index("    def select(s,i,j,E,r):"); b=s.index("def longst(q)")
f=s[a:b]; n=[0]
def r(m): n[0]+=1; print(n[0],m.string[m.string.rfind('\n',0,m.start())+1:m.end()].strip()[:150]); return "return (s.dbg(%d,i) or None)"%n[0]
f=re.sub(r"return None",r,f)
s=s[:a]+"    def dbg(s,n,i):\n        import inspect; L=inspect.currentframe().f_back.f_locals\n        if s.ir[i][1]==('v',('l',%s,%s)): print('sel fail',n,{k:repr(v)[:300] for k,v in L.items() if k in ('c','N','n','end','tot','std')})\n"%('0x'+sys.argv[2],'0x'+sys.argv[3])+f+s[b:]
import types; m=types.ModuleType('qbgen'); m.__file__='qbgen.py'; sys.modules['qbgen']=m; exec(compile(s,'qbgen_dbg','exec'),m.__dict__)
import qbout; qbout.make(sys.argv[1])
