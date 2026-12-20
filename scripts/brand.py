"""Apply the release identity to the temporary apktool tree only."""
import re,sys
from pathlib import Path
src=Path(sys.argv[1])
if src.resolve() != (Path(__file__).resolve().parents[1]/'work/build/src').resolve():
    sys.exit('Only work/build/src can be branded')
p=src/'apktool.yml'
s=p.read_text()
assert 'versionCode: 3864' in s and 'versionName: JMGO Settings+ L13' in s
p.write_text(s.replace('versionCode: 3864','versionCode: 3866').replace('versionName: JMGO Settings+ L13','versionName: JMGO Setting Pro 1.0.1'))
names=0
for f in (src/'res').glob('values*/strings.xml'):
    s=f.read_text()
    if 'name="app_name"' not in s: continue
    for key in ('app_name','dash_app_name'):
        s=re.sub(r'(<string name="'+key+r'">)[^<]*(</string>)',r'\1JMGO Setting Pro\2',s)
    f.write_text(s)
    names+=1
if not names: sys.exit('No application labels found')
for folder in src.glob('smali*/com/jmgo'):
    for path in folder.rglob('*.smali'):
        text=path.read_text()
        if 'Settings+' not in text: continue
        lines=text.splitlines(keepends=True)
        for i,line in enumerate(lines):
            if line.lstrip().startswith('const-string'):
                lines[i]=line.replace('JMGO Settings+', 'JMGO Setting Pro').replace('Settings+', 'JMGO Setting Pro')
        path.write_text(''.join(lines))
print('JMGO Setting Pro 1.0.1,',names,'resource sets')

# Add the update entry using the firmware's remote-friendly System row.
base=src/'smali/com/jmgo/setting'
system=base/'module/system'
def once(path,old,new):
    s=path.read_text()
    assert s.count(old)==1, (path, old)
    path.write_text(s.replace(old,new))
for name in ['LifecycleDialog','DashboardDialog']:
    hook='    invoke-super {p0}, Landroid/app/Dialog;->onStart()V'
    once(base/(name+'.smali'),hook,hook+'\n\n    invoke-static {p0}, Lcom/jmgo/setting/update/Updates;->opened(Landroid/app/Dialog;)V')
row=(system/'SystemPage$MqttOpen.smali').read_text()
row=row[:row.index('    check-cast p1,')]+'''    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/jmgo/setting/update/Updates;->manual(Landroid/view/View;)V

'''+row[row.index('    sget-object v0, Lkotlin/Unit;'):]
row=row.replace('$MqttOpen','$UpdateOpen').replace('"MQTT"','"Check for app updates"')
(system/'SystemPage$UpdateOpen.smali').write_text(row)
hook='    invoke-static {p0, p1}, Lcom/jmgo/setting/module/system/SystemPage$MqttOpen;->addTo(Lcom/jmgo/setting/module/system/SystemPage;Landroid/view/View;)V'
once(system/'SystemPage.smali',hook,hook+'\n\n'+hook.replace('$MqttOpen','$UpdateOpen'))
once(src/'AndroidManifest.xml','    <application ','''    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES"/>
    <application ''')
once(src/'AndroidManifest.xml','    </application>','''        <provider android:name="com.jmgo.setting.update.ApkProvider" android:authorities="com.jmgo.setting.clone.updates" android:exported="false" android:grantUriPermissions="true"/>
    </application>''')
