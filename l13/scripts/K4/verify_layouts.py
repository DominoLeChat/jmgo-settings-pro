import os,re,sys,glob
root=sys.argv[1]
cls={}
for sub in sorted(d for d in os.listdir(root) if d.startswith('smali')):
    for dp,dn,fn in os.walk(os.path.join(root,sub)):
        for f in fn:
            if f.endswith('.smali'):
                t=open(os.path.join(dp,f),encoding='utf-8',errors='ignore').read()
                m=re.search(r'^\.class[^\n]*? (L[^;\s]+;)',t,re.M)
                if m: cls[m.group(1)[1:-1].replace('/','.')]=set(re.findall(r'^\.method [^\n]*?(<init>\([^\n]*)$',t,re.M))
bad=[]; n=0
for p in glob.glob(root+'/res/layout*/*.xml')+glob.glob(root+'/res/menu*/*.xml')+glob.glob(root+'/res/xml*/*.xml')+glob.glob(root+'/res/drawable*/*.xml'):
    t=open(p,encoding='utf-8',errors='ignore').read()
    for tag in set(re.findall(r'<([A-Za-z][\w.]*\.[A-Za-z][\w$.]*)[\s>/]',t)):
        if tag.startswith(('android.','androidx.constraintlayout.','com.google.android.material.','androidx.appcompat.','androidx.recyclerview.','androidx.core.','androidx.viewpager','androidx.cardview','androidx.coordinatorlayout','androidx.swiperefresh','androidx.drawerlayout','androidx.fragment','androidx.')): 
            # still check if class exists in tree for androidx (they are bundled)
            pass
        n+=1
        if tag in cls:
            ctors=cls[tag]
            if p.endswith('.xml') and '/layout' in p and not any('Landroid/content/Context;Landroid/util/AttributeSet;' in c or c.startswith('<init>(Landroid/content/Context;)') for c in ctors):
                bad.append((os.path.basename(p),tag,'no (Context,AttributeSet) ctor'))
        elif not tag.startswith(('android.','org.','java.')) and '$' not in tag:
            bad.append((os.path.basename(os.path.dirname(p))+'/'+os.path.basename(p),tag,'class missing'))
print("custom view tags checked:",n,"| problems:",len(bad))
for b in bad[:30]: print(b)
