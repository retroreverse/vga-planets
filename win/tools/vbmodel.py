#!/usr/bin/env python3
"""vbmodel.py : read VB3 control MODEL / PROPINFO / EVENTINFO tables (layout: VBAPI.H) out of VB.EXE and the custom controls."""
import struct,sys,os,re; H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[H,H+'/../../../../wg-cs-client/tools']
from vbcmp import load
KIT=H+'/../../../../wg-cs-client/toolchain/vb3/'
hdr=open(KIT+'vbapi.h',encoding='latin1').read()
STD={int(n,16):s for s,n in re.findall(r"#define\s+IPROP_STD_(\w+)\s+(0x\w+)",hdr)}
STDE={int(n,16):s for s,n in re.findall(r"#define\s+IEVENT_STD_(\w+)\s+(0x\w+)",hdr)}
NM=dict(NAME='Name',INDEX='Index',HWND='hWnd',BACKCOLOR='BackColor',FORECOLOR='ForeColor',LEFT='Left',TOP='Top',WIDTH='Width',HEIGHT='Height',ENABLED='Enabled',VISIBLE='Visible',MOUSEPOINTER='MousePointer',CAPTION='Caption',FONTNAME='FontName',FONTBOLD='FontBold',FONTITALIC='FontItalic',FONTSTRIKE='FontStrikethru',FONTUNDER='FontUnderline',FONTSIZE='FontSize',TABINDEX='TabIndex',PARENT='Parent',DRAGMODE='DragMode',DRAGICON='DragIcon',BORDERSTYLEOFF='BorderStyle',TABSTOP='TabStop',TAG='Tag',TEXT='Text',BORDERSTYLEON='BorderStyle',CLIPCONTROLS='ClipControls',NONE='(none)',HELPCONTEXTID='HelpContextID',LINKMODE='LinkMode',LINKITEM='LinkItem',LINKTOPIC='LinkTopic',LINKTIMEOUT='LinkTimeout',LEFTNORUN='Left ',TOPNORUN='Top ',ALIGN='Align',IMEMODE='ImeMode',DATASOURCE='DataSource',DATAFIELD='DataField',DATACHANGED='DataChanged')
EN=dict(CLICK='Click',DBLCLICK='DblClick',DRAGDROP='DragDrop',DRAGOVER='DragOver',GOTFOCUS='GotFocus',KEYDOWN='KeyDown',KEYPRESS='KeyPress',KEYUP='KeyUp',LOSTFOCUS='LostFocus',MOUSEDOWN='MouseDown',MOUSEMOVE='MouseMove',MOUSEUP='MouseUp',LINKERROR='LinkError',LINKOPEN='LinkOpen',LINKCLOSE='LinkClose',LINKNOTIFY='LinkNotify',LINKCHANGE='LinkChange',NONE='(none)')
def sz(x,o):
    if not 0<o<len(x): return None
    e=x.find(b'\0',o); s=x[o:e]
    return s.decode('latin1') if e>=0 and all(32<=c<127 or c>160 for c in s) else None
def models(path,segs=None):
    out={}
    for n,b,x,r in load(path)[1]:
        if segs and n not in segs or len(x)<0x40: continue
        w=lambda o:struct.unpack_from('<H',x,o)[0]; d=lambda o:struct.unpack_from('<I',x,o)[0]
        for o in range(0,len(x)-0x24):
            if w(o) not in(0x100,0x200,0x300,0x30a,0x301) : continue
            dn,cn,pl,el=w(o+0x14),w(o+0x16),w(o+0x1a),w(o+0x1c); D,N=sz(x,dn),sz(x,cn)
            if not D or not N or len(N)<3 or not re.match(r'^[A-Za-z]\w*$',N) or not re.match(r'^[A-Za-z]\w*$',D): continue
            if not(0<pl<len(x)-2): continue
            P=[]; q=pl; ok=True
            while w(q):
                v=w(q)
                if v>=0xff80: s=STD.get(0xffff-v); P.append((NM.get(s,s),None,0,None))
                else:
                    nm=sz(x,v and w(v)) if v<len(x)-15 else None
                    if nm is None: ok=False; break
                    P.append((nm,d(v+2),d(v+8),(x[v+7],w(v+12))))
                q+=2
                if len(P)>250 or q>=len(x)-2: ok=False; break
            if not ok or not P: continue
            E=[]; q=el
            while 0<q<len(x)-2 and w(q):
                v=w(q)
                if v>=0xff80: s=STDE.get(0xffff-v); E.append((EN.get(s,s),None))
                else: E.append((sz(x,w(v)) if v<len(x)-2 else None,sz(x,w(v+8)) if v<len(x)-10 else None))
                q+=2
            out[N]=dict(ver=w(o),fl=d(o+2),defname=D,cls=N,props=P,events=E,defprop=x[o+0x1e],defevent=x[o+0x1f],valprop=x[o+0x20],o=o)
    return out
if __name__=='__main__':
    for p in sys.argv[1:] or [KIT+'vb.exe']:
        for N,m in models(p,(75,) if p.endswith('vb.exe') else None).items():
            print(f"{N} ver={m['ver']:x} def={m['defname']} fl={m['fl']:x} defprop={m['defprop']}")
            print('   P:',' '.join(f"{i:x}:{p[0]}"+(f"({p[1]&255:x},{p[2]:x})" if p[1] is not None else '') for i,p in enumerate(m['props'])))
            print('   E:',' '.join(f"{i:x}:{e[0]}" for i,e in enumerate(m['events'])))
