import os,re,sys,shutil,json,collections
W='/workspace/work'
SUBS=['smali','smali_classes2','smali_classes3','smali_classes4']
def index(root):
    d={}
    for s in SUBS:
        b=os.path.join(root,s)
        if not os.path.isdir(b): continue
        for dp,dn,fn in os.walk(b):
            for f in fn:
                if not f.endswith('.smali'): continue
                p=os.path.join(dp,f); t=open(p,encoding='utf-8',errors='ignore').read()
                m=re.search(r'^\.class[^\n]*? (L[^;\s]+;)',t,re.M)
                if m: d[m.group(1)]=(s,os.path.relpath(p,b),t)
    return d
def nz(t): return re.sub(r'^[ \t]*\.line \d+\n','',t,flags=re.M)
K1=index(W+'/K/src'); K2=index(W+'/K2/src'); K3=index(W+'/K3/src'); NEWC=index(W+'/NEW')
top=lambda c: c[:-1].split('$')[0]               # 'Lpkg/X;' -> 'Lpkg/X'
def short(c):
    n=top(c).split('/')[-1]; return re.fullmatch(r'[a-z]{1,2}\d?',n) is not None
def synth(c):
    n=c[:-1].split('/')[-1]
    return short(c) or any(re.fullmatch(r'\d+',seg) or 'Lambda' in seg for seg in n.split('$')[1:])
# NEW-lineage version of each class
V2={}
for c,(s,rel,t) in K2.items(): V2[c]=(s,rel,t)
for c,(s,rel,t) in K3.items():
    if c in K2 and nz(t)!=nz(K2[c][2]) and (c not in K1 or nz(t)!=nz(K1[c][2])): V2[c]=(s,rel,t)
# base (K1 lineage) = K1 classes still present in K3 (text from K1 if the class exists in NEW, else K3's edited text) + author-new classes
base={}
for c,(s,rel,t) in K3.items():
    if c in NEWC:
        if c in K1: base[c]=('K1',)+K1[c]
        # NEW-only classes handled by closure
    else:
        base[c]=('K1+edit' if c in K1 else 'AUTHOR-NEW',s,rel,t)
SEEDS=[l.strip() for l in open(W+'/K4/seeds.txt') if l.strip() and not l.startswith('#')]
seed=set()
for sd in SEEDS:
    for c in V2:
        if top(c)=='Lcom/jmgo/setting/'+sd: seed.add(c)
print("seed classes:",len(seed))
refs=lambda t: set(re.findall(r'(L[^;\s()\[\]]+;)',t))
def same(c): return c in K1 and c in V2 and nz(K1[c][2])==nz(V2[c][2])
# group helpers
def members(tree,T): return [c for c in tree if top(c)==T]
def eq(c): return c in K1 and c in V2 and nz(K1[c][2])==nz(V2[c][2])
# groups kept in K1 by K2/K3 (JMGO changed them, K3 main == K1 main): never replaced
CONFLICT={top(c) for c in K3 if c in NEWC and c in K1 and not short(c) and '$' not in c and nz(K3[c][2])==nz(K1[c][2]) and nz(NEWC[c][2])!=nz(K1[c][2])}
FORCE_INPLACE={'Lcom/jmgo/setting/x/R'}
def classify(T):
    main=T+';'
    if T in CONFLICT: return 'KEEP'
    if main not in K1: return 'NEWNEW' if main in V2 else 'NONE'
    if main not in V2: return 'KEEP'
    if T in FORCE_INPLACE: return 'INPLACE'
    allsame=all(eq(c) for c in members(V2,T))
    if short(main): return 'KEEP' if allsame else 'RENAME'
    return 'KEEP' if allsame else 'INPLACE'
cls={}
def closure():
    need=set(seed); work=list(seed); seen_tops=set()
    while work:
        c=work.pop(); T=top(c)
        if T not in cls: cls[T]=classify(T)
        if cls[T]=='KEEP': continue          # K1 group kept: not traversed
        for r in refs(V2[c][2]):
            if r==c or r not in V2 or r in need: continue
            if r not in NEWC and r not in K2: continue
            Tr=top(r)
            if Tr not in cls: cls[Tr]=classify(Tr)
            if cls[Tr]=='KEEP': continue
            need.add(r); work.append(r)
    return need
need=closure()
# expand each non-KEEP group to all its V2 members (group homogeneity)
G={T for T,k in cls.items() if k!='KEEP'}
G&={top(c) for c in need}
take=set()
for T in G: take|=set(members(V2,T))
ren_top={T:T+'_n4' for T in G if cls[T]=='RENAME'}
def rewrite(t):
    for tp,newp in ren_top.items():
        t=re.sub('L'+re.escape(tp[1:])+r'(?=[;$])','L'+newp[1:],t)
    return t
inplace_tops={T for T in G if cls[T]=='INPLACE'}
print("closure classes:",len(need),"| groups to take:",len(G),dict(collections.Counter(cls[T] for T in G)),"| classes taken:",len(take))
OUT=W+'/K4/src'
if os.path.exists(OUT): shutil.rmtree(OUT)
shutil.copytree(W+'/K3/src',OUT,ignore=shutil.ignore_patterns('build','.git'))
for s_ in SUBS: shutil.rmtree(os.path.join(OUT,s_),ignore_errors=True)
origin={}
def put(c,sub,rel,text,tag):
    p=os.path.join(OUT,sub,rel); os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'w',encoding='utf-8').write(text); origin[c]=tag
for c,(tag,s_,rel,t) in base.items():
    if top(c) in inplace_tops and tag=='K1': continue      # K1 group replaced by the NEW group
    put(c,s_,rel,t,tag)
for c in take:
    s_,rel,t=V2[c]; T=top(c); k=cls[T]
    if k=='RENAME':
        nt=ren_top[T]; base_name=os.path.basename(rel); nb=base_name.replace(T.split('/')[-1],nt.split('/')[-1],1)
        put(nt+c[len(T):],'smali_classes4',os.path.join(os.path.dirname(rel),nb),rewrite(t),'NEW-renamed')
    elif k=='INPLACE': put(c,s_,rel,rewrite(t),'NEW-inplace')
    elif k=='NEWNEW': put(c,'smali_classes4',rel,rewrite(t),'NEW-new')
json.dump({'groups':{T:cls[T] for T in sorted(G)}},open(W+'/K4/closure.json','w'),indent=0)
# patch: LightCfg70 synthetic default-args constructor (K1 callers use it)
for c,(tag,) in []: pass
import glob
for p in glob.glob(OUT+'/smali*/com/jmgo/setting/module/light/LightCfg70.smali'):
    t=open(p,encoding='utf-8').read()
    if 'ILkotlin/jvm/internal/DefaultConstructorMarker;)V' not in t.split('# virtual methods')[0] or True:
        k='.method public constructor <init>(Landroid/content/Context;Ljava/lang/Integer;)V'
        if k in t and 'synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V' not in t:
            comp="""# K4 compat: Kotlin default-args constructor used by K1 callers
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_k4

    const/4 p2, 0x0

    :cond_k4
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/jmgo/setting/module/light/LightCfg70;-><init>(Landroid/content/Context;Ljava/lang/Integer;Lcom/jmgo/setting/event/value/Entrance;)V

    return-void
.end method

"""
            t=t.replace(k,comp+k,1); open(p,'w',encoding='utf-8').write(t); print("LightCfg70 synthetic ctor added")
# orphan removal: short-named K1-lineage classes nobody references any more
tree={}
for s_ in SUBS:
    b_=os.path.join(OUT,s_)
    if not os.path.isdir(b_): continue
    for dp,dn,fn in os.walk(b_):
        for f in fn:
            if f.endswith('.smali'):
                p=os.path.join(dp,f); t=open(p,encoding='utf-8',errors='ignore').read(); m=re.search(r'^\.class[^\n]*? (L[^;\s]+;)',t,re.M)
                if m: tree[m.group(1)]=(p,t)
rf={c:refs(t) for c,(p,t) in tree.items()}
ipl_desc={T+';' for T in inplace_tops}
cand={c for c in tree if short(c) and origin.get(c) in ('K1','K1+edit') and any((top(r)+';') in ipl_desc or top(r) in inplace_tops for r in rf[c])}
inb=collections.defaultdict(set)
for c,rs in rf.items():
    for r in rs:
        if r!=c: inb[r].add(c)
removed=set()
changed=True
while changed:
    changed=False
    for c in list(cand-removed):
        if all((x==c or x in removed or top(x)==top(c)) for x in inb.get(c,())):
            removed.add(c); changed=True
for c in removed:
    os.remove(tree[c][0]); origin.pop(c,None)
print("orphan short K1 classes removed:",len(removed))
csv=open(W+'/K4/origins.csv','w'); csv.write('class,origin\n')
for c,o in sorted(origin.items()): csv.write(f'{c},{o}\n')
print("written classes:",len(origin),dict(collections.Counter(origin.values())))
