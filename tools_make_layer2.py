#!/usr/bin/env python3
"""Maintainer-only: derive layer 2 (stock -> community mod 'hotfix-en9') as an exact tree delta.
usage: tools_make_layer2.py STOCK_TREE MOD_TREE OUT_DIR   (trees = apktool decodes, build/ and original/ ignored)"""
import os,sys,hashlib,subprocess,shutil,gzip
S,H,O=sys.argv[1:4]
SKIP=('build','original')
def tree(root):
    d={}
    for dp,dn,fn in os.walk(root):
        if dp==root: dn[:]=[x for x in dn if x not in SKIP]   # top-level only
        for f in fn: p=os.path.join(dp,f); d[os.path.relpath(p,root)]=p
    return d
def h(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
TS,TH=tree(S),tree(H)
def istext(p):
    b=open(p,'rb').read()
    if b'\0' in b: return False
    try: b.decode('utf-8')
    except: return False
    return True
dele=sorted(k for k in TS if k not in TH)
add=sorted(k for k in TH if k not in TS)
mod=sorted(k for k in TS if k in TH and h(TS[k])!=h(TH[k]))
patch=[]; over=[]
for k in mod:
    if istext(TS[k]) and istext(TH[k]):
        o=subprocess.run(['diff','-U0','--label','a/'+k,'--label','b/'+k,TS[k],TH[k]],capture_output=True).stdout
        patch.append(o)
    else: over.append(k)
os.makedirs(O,exist_ok=True)
open(O+'/delete.txt','w').write('\n'.join(dele)+'\n')
with open(O+'/modify.patch','wb') as f: f.write(b''.join(patch))
for k in add+over:
    d=os.path.join(O,'files',k); os.makedirs(os.path.dirname(d),exist_ok=True); shutil.copy2(TH[k],d)
print('delete',len(dele),'patch files',len(patch),'copied files',len(add)+len(over),'(added',len(add),'binary-modified',len(over),')')
