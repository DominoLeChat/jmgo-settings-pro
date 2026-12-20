import os,re,json,sys,subprocess,tempfile,hashlib
W='/workspace/work'
TREES={'OLD':W+'/OLDd','NEW':W+'/NEW','F':W+'/F','I1':W+'/I1'}
SUBS=['smali','smali_classes2','smali_classes3','smali_classes4']
def pubmap(root):
    p=root+'/res/values/public.xml'; s=open(p,encoding='utf-8').read()
    n2i={};i2n={}
    for m in re.finditer(r'<public type="(\w+)" name="([^"]+)" id="(0x[0-9a-f]+)"',s):
        t,n,i=m.groups(); n2i[(t,n)]=i; i2n[i]=(t,n)
    return n2i,i2n
RID=re.compile(r'0x7f[0-9a-f]{6}\b')
def norm(text,i2n):
    return RID.sub(lambda m: '@@%s/%s@@'%i2n[m.group(0)] if m.group(0) in i2n else m.group(0),text)
def denorm(text,n2i):
    def f(m):
        k=(m.group(1),m.group(2))
        if k not in n2i: raise KeyError(k)
        return n2i[k]
    return re.sub(r'@@(\w+)/([^@]+)@@',f,text)
def index(root):
    d={}
    for sub in SUBS:
        b=os.path.join(root,sub)
        if os.path.isdir(b):
            for dp,dn,fn in os.walk(b):
                for f in fn:
                    if f.endswith('.smali'):
                        p=os.path.join(dp,f); d[os.path.relpath(p,b)]=(sub,p)
    return d
def merge3(base,cur,oth):
    with tempfile.TemporaryDirectory() as t:
        for n,x in (('b',base),('c',cur),('o',oth)): open(f'{t}/{n}','w',encoding='utf-8').write(x)
        r=subprocess.run(['git','merge-file','-p','-L','F1','-L','OLD','-L','NEW',f'{t}/c',f'{t}/b',f'{t}/o'],capture_output=True,text=True)
        return r.stdout,r.returncode
