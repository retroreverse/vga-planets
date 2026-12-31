#!/usr/bin/env python3
"""vbform.py : decode the compiled form resources of a VB3 EXE (RCDATA 4,6,8.. = form data, 5,7,9.. = control names)."""
import struct,sys,os; H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[H,H+'/../../../../wg-cs-client/tools']
import vbmodel; from hx import res
W=lambda d,o:struct.unpack_from('<H',d,o)[0]; D=lambda d,o:struct.unpack_from('<I',d,o)[0]
KIT=vbmodel.KIT
BM=vbmodel.models(KIT+'vb.exe',(75,))
# class number -> name, order fixed by the runtime's class table
class Err(Exception): pass
def project(R):
    """resource 1 -> (exename,title,vbx list,forms,custom classes{num:name})"""
    x=R[(10,1)]; o=6; e=x.index(b'\0',o); exe=x[o:e].decode('latin1'); 
    o=e+1; forms=[]; vbx=[]; cls=[]; i=o
    # walk: 'C' len = VBX, 'F' len = form, 'X' = control class
    t=None; q=x.index(b'\x01\0\0',0) if 0 else o
    return x
def names(R,k):
    x=R[(10,k)]; o=0; L=[]
    while o<len(x) and (x[o] or not L or any(x[o:o+4])):
        n=x[o]; L.append(x[o+1:o+1+n].decode('latin1')); o+=1+n
        if n==0: L.pop(); break
    return L
class F:
    def __init__(s,d,cmap): s.d=d; s.o=0; s.cmap=cmap
    def b(s): v=s.d[s.o]; s.o+=1; return v
    def w(s): v=W(s.d,s.o); s.o+=2; return v
    def l(s): v=D(s.d,s.o); s.o+=4; return v
    def raw(s,n): v=s.d[s.o:s.o+n]; s.o+=n; return v
    def props(s,m,isform):
        L=[]; P=m['props']
        while True:
            i=s.b()
            if i==0xff: return L
            if i>=len(P): raise Err(f'prop {i:x} of {m["cls"]} at {s.o-1:x}')
            nm,fl,dv,_=P[i]; ty=(fl&0x7f) if fl is not None else None
            if nm=='ConvInfo': v=s.raw(11)
            elif m['cls'][:2]=='si' and m['cls']!='sivbLB' and fl is not None:
                if nm=='Justification' or (nm=='Alignment'): n=W(s.d,s.o); v=s.raw(n)
                elif nm in('CharacterTable','Mask'): n=s.w(); v=s.raw(n).decode('latin1')
                else: v=None
            elif fl is None:
                if nm in('Caption','Text','Tag','LinkTopic','LinkItem','DataField','DataSource'): n=s.b(); v=s.raw(n).decode('latin1')
                elif nm in('BackColor','ForeColor'): v=s.l()
                elif nm=='Left': v=tuple(struct.unpack('<4i',s.raw(16)) if isform else struct.unpack('<4h',s.raw(8)))
                elif nm=='FontName': n=s.b(); v=(s.raw(n).decode('latin1'),struct.unpack('<f',s.raw(4))[0],s.b())
                elif nm in('TabIndex','Index','LinkTimeout'): v=s.w()
                elif nm in('HelpContextID',): v=s.l()
                elif nm in('DragIcon',): n=s.l(); v=s.raw(n) if n!=0xffffffff else None
                elif nm in('Enabled','Visible','TabStop','MousePointer','DragMode','BorderStyle','LinkMode','ClipControls','Align'): v=s.b()
                elif nm in('Left ','Top '): v=s.l()
                elif nm in('Top','Width','Height'): v=s.w()
                else: raise Err(f'std {nm} of {m["cls"]} at {s.o-1:x}')
            elif nm=='ScaleMode': v=s.raw(1); v=(v[0],s.raw(3))
            elif ty in(1,13): n=s.b(); v=s.raw(n).decode('latin1')
            elif ty==2: v=s.w()
            elif ty in(3,5): v=s.l()
            elif ty in(8,9,10,11): v=struct.unpack('<i',s.raw(4))[0] if isform or m['cls']=='Line' else struct.unpack('<h',s.raw(2))[0]
            elif ty in(4,6): v=s.b()
            elif ty==7: v=struct.unpack('<f',s.raw(4))[0]
            elif ty==12: n=s.l(); v=s.raw(n) if n!=0xffffffff else None
            else: raise Err(f'type {ty} {nm} at {s.o-1:x}')
            L.append((i,nm,v))
    def parse(s,nm):
        s.hdr=s.raw(4); s.n=s.b(); s.size=s.l(); s.x=s.l(); s.y=s.w()   # to be refined
        root=s.ctl(True,nm); s.root=root; st=[root]; 
        while True:
            f=s.b(); s.last=f
            if f==1: pass
            elif f==3: st.pop()
            elif f==2:
                st.pop()
                while s.d[s.o]==2 : s.o+=1; st.pop()
                f=s.b()
                if f==3: st.pop()
                elif f in(4,0,5): break
                else: raise Err(f'nest {f} at {s.o-1:x}')
            else: break
            a=s.o; sz=s.l(); ix=None
            if sz>>31: i=s.b(); ix=s.w(); z=s.b(); assert z==0,z
            else: i=s.w()
            c=s.ctl(False,nm,i); c['index']=ix; c['size']=sz&0x7fffffff; c['span']=(a,s.o); st[-1]['kids'].append(c); st.append(c)
        return root
    def ctl(s,isform,nm,i=0):
        cn=s.b(); idx=None
        if cn==0xff and not isform: n=s.b(); cn=s.raw(n).decode('latin1')
        m=s.cmap.get(cn)
        if not m: raise Err(f'class {cn} at {s.o-1:x}')
        c=dict(cls=m['cls'],m=m,id=i,name=nm[i] if i<len(nm) else f'?{i}',kids=[])
        c['pre']=s.props(m,isform); c['p']=s.props(m,isform)
        n=s.b(); c['ev']=[s.w() for _ in range(n)]; return c
CN={0x0d:'Form',4:'CommandButton',1:'Label',0:'PictureBox',2:'TextBox',3:'Frame',5:'CheckBox',6:'OptionButton',7:'ComboBox',8:'ListBox',9:'HScrollBar',10:'VScrollBar',11:'Timer',0x10:'DriveListBox',0x11:'DirListBox',0x12:'FileListBox',0x13:'Menu',0x14:'MDIForm',0x16:'Shape',0x17:'Line',0x18:'Image'}
def CM():
    c={k:BM[v] for k,v in CN.items()}
    c.update({k:BM[k] for k in('App','Screen','Printer','Clipboard')})
    for v in('GAUGE','SPIN','THREED','CSTEXT','MCI','VSVBX','TIPS1'): c.update(vbmodel.models(H+f'/../ref/{v}.VBX'))
    for m in c.values():   # the string is shared with a longer one in VB.EXE
        m['events']=[('Change',e[1]) if e[0]=='LinkChange' else e for e in m['events']]
    return c
def show(c,ind=0):
    ev={ (c['m']['events'][i][0] if i<len(c['m']['events']) else i):hex(v) for i,v in enumerate(c['ev']) if v}
    print('  '*ind+c['cls'],c['name'],[(n,(v if not isinstance(v,bytes) else f'<{len(v)}>')) for _,n,v in c['pre']+c['p']+c.get('post',[])],ev)
    for k in c['kids']: show(k,ind+1)
if __name__=='__main__':
    R=res(sys.argv[1]); x=R[(10,1)]
    from collections import OrderedDict
    order={}
    cm=CM()
    f=F(R[(10,int(sys.argv[2]))],cm)
    try: r=f.parse(names(R,int(sys.argv[2])+1)); show(r); print('end',hex(f.o),f.last,hex(f.size),hex(f.x),f.n)
    except Err as e:
        if hasattr(f,'root'): show(f.root)
        print('ERR',e,'o',hex(f.o),f.d[max(0,f.o-24):f.o].hex(),'|',f.d[f.o:f.o+24].hex())
