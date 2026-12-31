import re,sys
# give probe variables type-distinct names
s=open(sys.argv[1]).read(); m={'%':'i','&':'l','!':'f','#':'d','@':'c','$':'s'}
out=[]
for l in s.split('\n'):
    if re.match(r'\s*(sub|function)\b',l,re.I): out.append(l); continue
    p=re.split(r'("[^"]*")',l)
    for i in range(0,len(p),2): 
        p[i]=re.sub(r'(?<![\w&.])([a-dij])([%&!#@$])',lambda k:m[k[2]]+k[1]+k[2],p[i]); p[i]=re.sub(r"(?<![\w&'.!])([a-dij])(?![\w%&!#@$(.])",r'v\1',p[i])
    out.append(''.join(p))
open(sys.argv[1],'w').write('\n'.join(out))
