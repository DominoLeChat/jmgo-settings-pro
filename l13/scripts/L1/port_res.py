# Generic helper: after copying smali classes from K6 into L, (1) map 0x7f ids K6->L by (type,name), (2) add missing resources
# (files + values + public ids), recursively through layouts/drawables, (3) rewrite ids in the copied smali.
import re,os,sys,shutil,glob,collections
K6='/workspace/work/K6/src'; L='/workspace/work/L/src'
PUB=re.compile(r'<public type="(\w+)" name="([^"]+)" id="(0x7f[0-9a-f]+)"\s*/>')
def pubmap(root):
    n2i={};i2n={}
    for m in PUB.finditer(open(root+'/res/values/public.xml',encoding='utf-8').read()):
        n2i[(m.group(1),m.group(2))]=m.group(3); i2n[m.group(3)]=(m.group(1),m.group(2))
    return n2i,i2n
FILETYPES={'layout','drawable','anim','animator','raw','xml','menu','mipmap','color','interpolator','font','transition'}
def res_files(root,typ,name):
    out=[]
    for d in glob.glob(f'{root}/res/{typ}*'):
        if os.path.basename(d).split('-')[0]!=typ: continue
        for f in glob.glob(f'{d}/{name}.*'): out.append(f)
    return out
def value_block(root,typ,name):
    tag={'string':'string','dimen':'dimen','color':'color','integer':'integer','bool':'bool','style':'style','array':'(?:string-array|integer-array|array)','plurals':'plurals','attr':'attr','fraction':'fraction'}.get(typ)
    if typ=='id': return ('ids.xml','    <item type="id" name="%s"/>\n'%name)
    for f in sorted(glob.glob(f'{root}/res/values/*.xml')):
        if f.endswith('public.xml'): continue
        t=open(f,encoding='utf-8').read()
        m=re.search(r'[ \t]*<'+tag+r'\b[^>]*\bname="'+re.escape(name)+r'"[^>]*?(?:/>|>.*?</'+tag+'>)[ \t]*\n',t,re.S)
        if m: return (os.path.basename(f),m.group(0))
    return None
def add_pub(typ,name):
    n2i,_=pubmap(L)
    if (typ,name) in n2i: return n2i[(typ,name)]
    tid=None;mx=0
    for (t,n),i in n2i.items():
        if t==typ: tid=int(i,16)>>16; mx=max(mx,int(i,16)&0xffff)
    if tid is None: raise SystemExit('type absent in L public.xml: '+typ)
    nid='0x%08x'%((tid<<16)|(mx+1))
    p=L+'/res/values/public.xml'; t=open(p,encoding='utf-8').read()
    t=t.replace('</resources>','    <public type="%s" name="%s" id="%s" />\n</resources>'%(typ,name,nid)); open(p,'w',encoding='utf-8').write(t); return nid
REF=re.compile(r'@(?:\+)?(?:android:)?(\w+)/([\w.$]+)')
def ensure(typ,name,log,depth=0):
    n2i,_=pubmap(L)
    if (typ,name) in n2i and (typ not in FILETYPES or res_files(L,typ,name)): return
    if typ in FILETYPES:
        fs=res_files(K6,typ,name)
        if not fs: log.append(('MISSING-SRC',typ,name)); return
        for f in fs:
            dst=L+'/res/'+os.path.relpath(f,K6+'/res'); os.makedirs(os.path.dirname(dst),exist_ok=True)
            if not os.path.exists(dst): shutil.copy(f,dst)
            if f.endswith('.xml'):
                for t2,n2 in REF.findall(open(f,encoding='utf-8',errors='ignore').read()):
                    if t2 in ('android',): continue
                    ensure(t2,n2,log,depth+1)
    else:
        vb=value_block(K6,typ,name)
        if vb is None and typ!='id': log.append(('MISSING-SRC',typ,name)); return
        if vb:
            fname,block=vb; p=L+'/res/values/'+fname
            if not os.path.exists(p): open(p,'w',encoding='utf-8').write('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n')
            t=open(p,encoding='utf-8').read()
            if not re.search(r'\bname="'+re.escape(name)+r'"',t): t=t.replace('</resources>',block+'</resources>'); open(p,'w',encoding='utf-8').write(t)
            for t2,n2 in REF.findall(block): 
                if t2!='android': ensure(t2,n2,log,depth+1)
    add_pub(typ,name); log.append(('ADDED',typ,name))
def process(smali_files):
    k_n2i,k_i2n=pubmap(K6); log=[]
    for f in smali_files:
        t=open(f,encoding='utf-8',errors='ignore').read()
        for h in set(re.findall(r'0x7f[0-9a-f]{6}\b',t)):
            if h in k_i2n: ensure(k_i2n[h][0],k_i2n[h][1],log)
    l_n2i,_=pubmap(L)
    for f in smali_files:
        t=open(f,encoding='utf-8',errors='ignore').read()
        def sub(m):
            h=m.group(0)
            if h in k_i2n and k_i2n[h] in l_n2i: return l_n2i[k_i2n[h]]
            return h
        t2=re.sub(r'0x7f[0-9a-f]{6}\b',sub,t)
        if t2!=t: open(f,'w',encoding='utf-8').write(t2)
    return log
if __name__=='__main__':
    files=[l.strip() for l in sys.stdin if l.strip()]
    lg=process(files); c=collections.Counter(x[0] for x in lg); print(dict(c))
    for x in lg:
        if x[0]=='MISSING-SRC': print('  MISSING-SRC',x[1],x[2])
    print('added:',[f'{t}/{n}' for a,t,n in lg if a=='ADDED'][:60])
