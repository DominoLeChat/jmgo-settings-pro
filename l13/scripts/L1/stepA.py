# L1 step A: removals (keyboard IME, donation tab, OTA guard, protection menu, GitHub updater), manifest, credits row.
import os,re,glob,shutil,sys
SRC=sys.argv[1]; K6='/workspace/work/K6/src'; K1='/workspace/work/K/src'
def smali_dirs(): return sorted(d for d in os.listdir(SRC) if d.startswith('smali'))
def find(rel):
    for d in smali_dirs():
        p=f'{SRC}/{d}/{rel}'
        if os.path.exists(p): return p
def rm_class_group(rel_noext):
    n=0
    for d in smali_dirs():
        base=f'{SRC}/{d}/{rel_noext}'
        for p in glob.glob(base+'.smali')+glob.glob(base+'$*.smali'):
            os.remove(p); n+=1
    return n
removed={}
for c in ['SettingsPlusKeyboardIme','SettingsPlusKeyboardActivation','SettingsPlusImePackageReceiver','SettingsPlusVoicePermissionActivity',
          'SupportDetailScreen','SupportModule','SupportNavBridge',
          'OtaGuardUi','OtaGuardController','OtaGuardBootReceiver','OtaGuardPolicy',
          'ProtectionMenuEntry','ProtectionSettingsActivity','N3GithubUpdater']:
    removed[c]=rm_class_group('com/jmgo/setting/recovery/'+c)
print('removed class files:',removed)
# stubs / replacements from my validated trees
def put(rel,srcfile,dirname):
    dst=f'{SRC}/{dirname}/{rel}'; os.makedirs(os.path.dirname(dst),exist_ok=True); shutil.copy(srcfile,dst)
d3=[d for d in smali_dirs() if os.path.exists(f'{SRC}/{d}/com/jmgo/setting/recovery/CustomGeneralItems.smali')][0]
put('com/jmgo/setting/recovery/N3GithubUpdater.smali',K6+'/smali_classes3/com/jmgo/setting/recovery/N3GithubUpdater.smali',d3)
put('com/jmgo/setting/recovery/NavOrderBridge.smali',K6+'/smali_classes3/com/jmgo/setting/recovery/NavOrderBridge.smali',d3)
# App: drop IME activation
p=find('com/jmgo/setting/App.smali'); t=open(p).read()
t2=t.replace('    invoke-static {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardActivation;->schedule(Landroid/content/Context;)V\n','')
assert t!=t2; open(p,'w').write(t2)
# LifecycleDialog: SupportNavBridge -> NavOrderBridge
p=find('com/jmgo/setting/LifecycleDialog.smali'); t=open(p).read()
n=t.count('Lcom/jmgo/setting/recovery/SupportNavBridge;->insert'); t=t.replace('Lcom/jmgo/setting/recovery/SupportNavBridge;->insert','Lcom/jmgo/setting/recovery/NavOrderBridge;->insert'); open(p,'w').write(t); print('LifecycleDialog replaced',n)
# manifest
p=SRC+'/AndroidManifest.xml'; m=open(p).read()
def drop_block(m,name_attr):
    # remove <tag ... android:name="X" ...> ... </tag> or self-closing
    pat=re.compile(r'\n[ \t]*<(service|activity|receiver|provider)\b[^>]*android:name="'+re.escape(name_attr)+r'"[^>]*?(/>|>.*?</\1>)',re.S)
    m2,c=pat.subn('',m,count=1); assert c==1,name_attr; return m2
for comp in ['com.jmgo.setting.recovery.SettingsPlusKeyboardIme','com.jmgo.setting.recovery.SettingsPlusVoicePermissionActivity','com.jmgo.setting.recovery.SettingsPlusImePackageReceiver',
             'com.jmgo.setting.recovery.OtaGuardBootReceiver','com.jmgo.setting.recovery.ProtectionSettingsActivity','androidx.core.content.FileProvider']:
    m=drop_block(m,comp)
m,c=re.subn(r'\n[ \t]*<uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES"/>','',m); assert c==1
open(p,'w').write(m)
# credits row in About page layout (from K1 layout) + strings
lay=f'{SRC}/res/layout/system_info_cfg.xml'; t=open(lay).read()
k1=open(K1+'/res/layout/system_info_cfg.xml').read()
row=[l for l in k1.split('\n') if 'credits_title' in l][0]
if 'credits_title' not in t:
    # insert after the last ConfigItem row before closing of the content container: place after first </...> row of same indentation as row
    lines=t.split('\n'); idx=[i for i,l in enumerate(lines) if 'com.jmgo.setting.widget.ConfigItem' in l and 'third_item_style' in l]
    assert idx,'no anchor row'; lines.insert(idx[-1]+1,row); open(lay,'w').write('\n'.join(lines))
print('layout rows now:',open(lay).read().count('credits_title'))
