"""Apply the release identity to the temporary apktool tree only."""
import re,sys
from pathlib import Path
src=Path(sys.argv[1])
if src.resolve() != (Path(__file__).resolve().parents[1]/'work/build/src').resolve():
    sys.exit('Only work/build/src can be branded')
p=src/'apktool.yml'
s=p.read_text()
assert 'versionCode: 3864' in s and 'versionName: JMGO Settings+ L13' in s
p.write_text(s.replace('versionCode: 3864','versionCode: 3893').replace('versionName: JMGO Settings+ L13','versionName: JMGO Setting Pro 1.3.6'))
names=0
for f in (src/'res').glob('values*/strings.xml'):
    s=f.read_text()
    if not any('name="'+k+'"' in s for k in ('app_name','dash_app_name')): continue
    for key in ('app_name','dash_app_name'):
        s=re.sub(r'(<string name="'+key+r'">)[^<]*(</string>)',r'\1'+('All Settings' if key=='dash_app_name' else 'JMGO Setting Pro')+r'\2',s)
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
print('JMGO Setting Pro 1.3.6,',names,'resource sets')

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

# Center the existing focusable column within the measured space. Its parent
# already has CENTER gravity. Keep the original fallback without a button.
telemetry=src/'smali_classes3/com/jmgo/setting/recovery/DashboardTelemetry.smali'
def scoped(path,method,before,after):
    body=path.read_text().split(method,1)[1].split('.end method',1)[0]
    assert body.count(before)==1
    once(path,method+body,method+body.replace(before,after))
scoped(telemetry,'.method private compactHeaderContent()V',
       'const/high16 v1, 0x41700000    # 15.0f','const/high16 v1, 0x41200000    # 10.0f')
scoped(telemetry,'.method private setupIndicators()V',
       'iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I',
       '''const/4 v6, 0x0
    iput v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
    iget-object v6, p0, Lcom/jmgo/setting/recovery/DashboardTelemetry;->outsideTemp:Landroid/widget/TextView;
    invoke-virtual {v6}, Landroid/widget/TextView;->getId()I
    move-result v6
    const/4 v7, 0x1
    invoke-virtual {v4, v7, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V''')

# Observe completed samples only. Never acquire Monitor or start another reader.
monitor=src/'smali_classes3/io/github/jmgotemp/Monitor.smali'
publish='    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->latest:Lorg/json/JSONObject;\n\n    .line 171\n    monitor-enter p0'
once(monitor,publish,publish.replace('    monitor-enter p0',
    '    invoke-static {v0}, Lcom/jmgo/setting/diagnostics/Dlp;->observe(Lorg/json/JSONObject;)V\n\n    monitor-enter p0'))
diag=row.replace('$UpdateOpen','$DlpOpen').replace('Check for app updates','DLP diagnostics').replace(
    'Lcom/jmgo/setting/update/Updates;->manual','Lcom/jmgo/setting/diagnostics/Dlp;->show')
(system/'SystemPage$DlpOpen.smali').write_text(diag)
entry=hook.replace('$MqttOpen','$UpdateOpen')
once(system/'SystemPage.smali',entry,entry+'\n\n'+entry.replace('$UpdateOpen','$DlpOpen'))

# Distinguish an unavailable Binder from the valid brightness mode -1.
client=base/'recovery/OemDlpBinderClient.smali'
getter=client.read_text().split('.method public static get(I)I',1)[1].split('.end method',1)[0]
assert getter.count('const/4 v0, -0x1')==2
client.write_text(client.read_text()+'\n.method public static getChecked(I)I'+
    getter.replace('const/4 v0, -0x1','const v0, -0x80000000')+'.end method\n')
auto=src/'smali_classes3/com/jmgo/setting/recovery/AutoRestore.smali'
handler='    sput-object v3, Lcom/jmgo/setting/recovery/AutoRestore;->handler:Landroid/os/Handler;'
once(auto,handler,handler+'\n\n    invoke-static {p0, v3}, Lcom/jmgo/setting/diagnostics/DblWake;->init(Landroid/content/Context;Landroid/os/Handler;)V')
# The second cond() call precedes the automatic restore. Hold it while hot or dimmed.
text=auto.read_text()
call='    invoke-static {}, Lcom/jmgo/setting/recovery/AutoRestore;->cond()I\n\n    move-result v4\n'
assert text.count(call)==2
head,tail=text.rsplit(call,1)
auto.write_text(head+call+'\n    invoke-static {v4}, Lcom/jmgo/setting/diagnostics/DblThermal;->conditions(I)I\n\n    move-result v4\n'+tail)
# Chip state next to the stock switch.
once(base/'module/video/VideoPage.smali','''    :cond_l3on
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V
''','''    :cond_l3on
    invoke-virtual {v0, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    invoke-static {v0}, Lcom/jmgo/setting/diagnostics/DblRow;->show(Landroid/view/View;)V
''')
setter='.method public final setDynamicBlack(I)V\n    .locals 1'
once(base/'data/video/brightness/BrightnessData.smali',setter,setter+
     '\n\n    invoke-static {}, Lcom/jmgo/setting/diagnostics/DblWake;->adjustment()V')
once(src/'AndroidManifest.xml','    </application>','''        <receiver android:name="com.jmgo.setting.diagnostics.DblWake" android:exported="false">
            <intent-filter>
                <action android:name="android.intent.action.BOOT_COMPLETED"/>
                <action android:name="com.jmgo.action.STR_SCREEN_ON"/>
                <action android:name="com.jmgo.action.STR_SCREEN_OFF"/>
            </intent-filter>
        </receiver>
    </application>''')
intent_check='    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V'
once(base/'SettingBroadcast.smali',intent_check,intent_check+
     '\n\n    invoke-static {p1, p2}, Lcom/jmgo/setting/diagnostics/DblWake;->observed(Landroid/content/Context;Landroid/content/Intent;)V')
# Reuse both edges of Monitor's sleep state, without changing its sampling cadence.
for reg in ('v0','v4'):
    edge=f'    iput-boolean {reg}, p0, Lio/github/jmgotemp/Monitor;->sleeping:Z'
    once(monitor,edge,edge+f'\n\n    invoke-static {{{reg}}}, Lcom/jmgo/setting/diagnostics/DblWake;->monitorSleep(Z)V')
# Copy already parsed sysfs brightness before rounding. Keep it out of MQTT.
sample_call='    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->snapshot()Lorg/json/JSONObject;'
once(monitor,sample_call,'    invoke-static {}, Lcom/jmgo/setting/diagnostics/Dlp;->beginSample()V\n\n'+sample_call)
rgb='    filled-new-array {v3, v15, v12}, [I\n\n    move-result-object v12'
once(monitor,rgb,rgb+'\n\n    invoke-static {v12}, Lcom/jmgo/setting/diagnostics/Dlp;->raw([I)V')

# Preserve the stock editor, including Reset and Undo.
color=src/'smali_classes6/com/jmgo/setting/data/video/brightness/ColorBean.smali'
for method,field in [('setCct(I)V','iput p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->cct:I'),
                     ('setDuv(Ljava/lang/String;)V','iput-object p1, p0, Lcom/jmgo/setting/data/video/brightness/ColorBean;->duv:Ljava/lang/String;')]:
    scoped(color,'.method public final '+method,field,field+'\n\n    invoke-static {}, Lcom/jmgo/setting/mqtt/WhiteBalance;->edited()V')

# Reuse native ConfigItem styling and hand off to the existing MQTT callback.
manage=row.replace('$UpdateOpen','$ManagementOpen').replace('Check for app updates','Management')
manage=manage.replace('    invoke-static {p1}, Lcom/jmgo/setting/update/Updates;->manual(Landroid/view/View;)V','''    iget-object v0, p0, Lcom/jmgo/setting/module/system/SystemPage$ManagementOpen;->page:Lcom/jmgo/setting/module/system/SystemPage;
    new-instance v1, Lcom/jmgo/setting/module/system/SystemPage$MqttOpen;
    invoke-direct {v1, v0}, Lcom/jmgo/setting/module/system/SystemPage$MqttOpen;-><init>(Lcom/jmgo/setting/module/system/SystemPage;)V
    invoke-static {p1, v1}, Lcom/jmgo/setting/mqtt/Management;->show(Landroid/view/View;Ljava/lang/Object;)V''')
(system/'SystemPage$ManagementOpen.smali').write_text(manage)
page=system/'SystemPage.smali'
once(page,hook+'\n\n'+entry+'\n\n'+entry.replace('$UpdateOpen','$DlpOpen'),'')
first='    iget-boolean v0, p0, Lcom/jmgo/setting/module/system/SystemPage;->hasDeviceName:Z'
scoped(page,'.method public onViewCreated(Landroid/view/View;)V',first,entry+'\n\n'+hook.replace('$MqttOpen','$ManagementOpen')+'\n\n'+first)
video=base/'module/video'
pattern=row.replace('module/system/SystemPage','module/video/VideoPage').replace('$UpdateOpen','$CalibrationOpen').replace(
    'Check for app updates','Guided calibration').replace('Lcom/jmgo/setting/update/Updates;->manual','Lcom/jmgo/setting/mqtt/Calibration;->show')
(video/'VideoPage$CalibrationOpen.smali').write_text(pattern)
before='    sget-boolean v2, Lcom/jmgo/setting/module/video/VideoPage;->hasLBL:Z'
scoped(video/'VideoPage.smali','.method public onViewCreated(Landroid/view/View;)V',before,
       hook.replace('module/system/SystemPage','module/video/VideoPage').replace('$MqttOpen','$CalibrationOpen').replace('{p0, p1}','{v0, v1}')+'\n\n'+before)
(src/'assets/jmgo-console.html').write_bytes(Path(__file__).with_name('console.html').read_bytes())

# 1.1.7 · reuse the original view models and existing motor key handlers.
recovery=telemetry.parent
plus=src/'smali_classes4/com/jmgo/setting/plus'
mqtt='Lcom/jmgo/setting/mqtt/'
method='.method public onViewCreated(Landroid/view/View;)V'
once(src/'AndroidManifest.xml','    <application ','''    <uses-permission android:name="android.permission.QUERY_ALL_PACKAGES"/>
    <uses-permission android:name="android.permission.REQUEST_DELETE_PACKAGES"/>
    <uses-permission android:name="android.permission.DUMP"/>
    <application ''')
for f in (src/'res').glob('values*/strings.xml'):
    text=f.read_text()
    for key,label in dict(dynamic_aperture_title="Dynamic",
        dynamic_aperture_summary="Beta · Moves the iris automatically and changes AI DBL. No motor end stops. Incompatible with Auto contrast.",
        picture_mode_setting_title="Advanced").items():
        text=re.sub(r'(<string name="'+key+r'">)[^<]*(</string>)',r'\g<1>'+label+r'\g<2>',text)
    f.write_text(text)
stock='    invoke-static {p1}, Lcom/jmgo/setting/plus/Plus;->attachSystemPage(Landroid/view/View;)V'
once(page,stock,'')
once(page,stock.replace('plus/Plus','recovery/PhoneTransferBridge'),'')
temp=recovery/'JmgoTempModule.smali'
scoped(temp,method,'    return-void',stock+'\n    return-void')
for target,action in [(temp,'temp'),(page,'system'),(base/'module/projection24/ProjectionPage24.smali','projection'),
                      (video/'VideoPage.smali','picture'),(base/'module/audio/AudioPage.smali','audio')]:
    scoped(target,method,'    return-void','    invoke-static/range {p1 .. p1}, '+mqtt+'Menu112;->'+action+'(Landroid/view/View;)V\n    return-void')

scoped(base/'widget/ConfigItem.smali','.method public performClick()Z','    .locals 6','''    .locals 6
    invoke-static {p0}, Lcom/jmgo/setting/mqtt/Menu112;->guard(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :pro_click
    return v0
    :pro_click''')

memc='    invoke-static {v1}, Lcom/jmgo/setting/recovery/MemcSpeedItem;->add(Landroid/view/View;)V'
once(video/'VideoPage.smali',memc,'')
scoped(video/'VideoMfcCfg.smali','.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;',
       '    return-object p1','''    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
'''+memc+'\n    return-object p1')
manual=base/'module/projection/ManFocusCfg.smali'
scoped(manual,'.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;','    return-object p1',
       '    invoke-static {p1}, '+mqtt+'FocusChart;->attach(Landroid/view/View;)V\n    return-object p1')
scoped(manual.with_name('ManFocusCfg$onViewCreated$1.smali'),'.method public final invoke(Landroid/view/KeyEvent;)V',
       '    .line 2\n','''    invoke-static {p1}, Lcom/jmgo/setting/mqtt/FocusChart;->key(Landroid/view/KeyEvent;)Z
    move-result v0
    if-eqz v0, :focus_stock
    return-void
    :focus_stock
    .line 2
''')

# Refocus when the lens temperature changes: switch at the end of the Focus page.
check='    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V'
scoped(base/'module/projection24/focus/FocusSettings.smali','.method public onViewCreated(Landroid/view/View;)V',check,
       check+'\n\n    invoke-static {p1}, '+mqtt+'FocusPage;->row(Landroid/view/View;)V')

# Use the English dictionary independently of the bundled bilingual keyboard.
labels={}
for value,n in re.findall(r'const-string v0, "(.*?)"\s+sput-object v0, Lcom/jmgo/setting/plus/Tr;->s(\d+):',(plus/'Tr.smali').read_text()):
    labels.setdefault(int(n),value)
labels.update({489:"Select City to edit the search",832:"Use the arrows to select a key and OK to type",
               834:"Choose Search to see results",835:"Choose Search to see results"})
for f in [recovery/'OutdoorWeather.smali',recovery/'WeatherCityKeyboard.smali']:
    s=re.sub(r'sget-object (\w+), Lcom/jmgo/setting/plus/Tr;->s(\d+):Ljava/lang/String;',
             lambda m:'const-string '+m[1]+', "'+labels[int(m[2])]+'"',f.read_text())
    for old,new in [('-0xd6d9d1','-0xefe1d5'),('-0x889687','-0xdfc9b5'),('-0x9da899','-0x6b1328')]:
        s=s.replace(old,new)
    f.write_text(s)
once(f,'const-string v1, "EN"','const-string v1, ","')
switch='    sparse-switch v0, :sswitch_data_0'
dispatch=''
for name,i in [('Search',0),('Space',1),('Clear',2)]:
    dispatch+=f'''    const-string v0, "{name}"
    invoke-virtual {{p1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :pswitch_{i}
'''
scoped(f,'.method private key(Ljava/lang/String;)V',switch,dispatch+'''    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I
    move-result v0
'''+switch)

# Quick panel actions are GridViews, not ConfigItems. Remember the enum before
# the firmware converts it to a build-specific switch index.
scoped(base/'DashboardDialog.smali','.method private final setGridViewClickAction(',
       '    .locals 3','''    .locals 3
    invoke-static {p1, p2}, Lcom/jmgo/setting/mqtt/Menu112;->tile(Landroid/view/View;Ljava/lang/Enum;)V''')
scoped(base/'module/dashboard/GridView.smali','.method private static final innerOnClickListener$lambda-0(',
       '    .locals 0','''    .locals 1
    invoke-static {p0}, Lcom/jmgo/setting/mqtt/Menu112;->guard(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :tile_click
    return-void
    :tile_click''')

# Native secondary pages. Give each a distinct return focus ID.
cfg=(recovery/'MqttCfg.smali').read_text()
opener=(system/'SystemPage$MqttOpen.smali').read_text()
rows=[]
for slug,label,num in [('Web','Web control',1),('Management','Management',3)]:
    (recovery/(slug+'ProCfg.smali')).write_text(cfg.replace('MqttCfg',slug+'ProCfg').replace('->populate(','->populate'+slug+'('))
    action=opener.replace('$MqttOpen','$'+slug+'Open').replace('MqttCfg',slug+'ProCfg').replace('"MQTT"','"'+label+'"')
    (system/('SystemPage$'+slug+'Open.smali')).write_text(action.replace('0x7f0a093e',hex(0x00fe1100+num)))
    rows.append(hook.replace('$MqttOpen','$'+slug+'Open'))
once(page,hook.replace('$MqttOpen','$ManagementOpen'),'\n\n'.join(rows))
for name in ['DashboardDialog','LifecycleDialog']:
    opened='    invoke-static {p0}, Lcom/jmgo/setting/update/Updates;->opened(Landroid/app/Dialog;)V'
    once(base/(name+'.smali'),opened,opened+'\n    invoke-static {p0}, Lcom/jmgo/setting/mqtt/PhoneMenu;->track(Landroid/app/Dialog;)V')

# Settings+ drew its own popup, in colours no JMGO theme uses. Send it to the stock dialog.
popup=recovery/'SettingsPlusVisualPopup.smali'
signature='(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Z'
scoped(popup,'.method public static show'+signature,'    .locals 16','''    .locals 16
    invoke-static/range {p0 .. p6}, '''+mqtt+'''Skin;->popup'''+signature+'''
    move-result v0
    return v0''')

# Restore the original native switch, after the last System row.
once(temp,stock,'')
once(temp,'    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/mqtt/Menu112;->temp(Landroid/view/View;)V','')
scoped(page,method,'    return-void',stock.replace('invoke-static {p1}', 'invoke-static/range {p1 .. p1}')+'\n    return-void')
once(plus/'Plus.smali','.method private static setStockLayout(','.method public static setStockLayout(')

# Extend the firmware's General > App permissions entry and its per-app page.
perm=base/'permissions/PermissionsPage.smali'
s=perm.read_text()
for reg,out,ctx in [('v2','v2','v0'),('v3','v1','v1')]:
    start=s.index('    const-string '+reg+', "app_permissions_title"')
    end=s.index('    move-result-object '+out,start)+len('    move-result-object '+out)
    s=s[:start]+'    const-string '+out+', "Applications"'+s[end:]
perm.write_text(s)
for name,extra in [('Apps',''),('Permissions',', v0')]:
    call='    invoke-direct {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->build'+name+'(Landroid/widget/LinearLayout;)V'
    once(perm,call,'    invoke-static {p0, p1'+extra+'}, '+mqtt+'MqttUi;->manage'+name+'(Ljava/lang/Object;Landroid/widget/LinearLayout;'+('Ljava/lang/String;' if extra else '')+')V\n'+call)
for slug in ['Weather','SystemApps','AudioAI','Health','Choice']:
    (recovery/(slug+'ProCfg.smali')).write_text(cfg.replace('MqttCfg',slug+'ProCfg').replace('->populate(','->populate'+slug+'('))
once(base/'module/general/GeneralPage.smali','    invoke-static {v1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->attachGeneral(Landroid/view/View;)V',
     '    invoke-static {v0, v1}, '+mqtt+'MqttUi;->weatherEntry(Ljava/lang/Object;Landroid/view/View;)V')
once(base/'module/audio/AudioPage.smali','    invoke-static/range {p1 .. p1}, '+mqtt+'Menu112;->audio(Landroid/view/View;)V',
     '    invoke-static/range {p0 .. p1}, '+mqtt+'MqttUi;->soundEntry(Ljava/lang/Object;Landroid/view/View;)V')

general=base/'module/general/GeneralPage.smali'
anchor='    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseSettings;->attachGeneral(Ljava/lang/Object;Landroid/view/View;)V'
once(general,anchor,anchor+'\n    invoke-static {v1}, '+mqtt+'MqttUi;->firstApplicationRow(Landroid/view/View;)V')

# Only replace the first section title. The light control shares its resource.
scoped(video/'VideoPage.smali',method,
       '    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V',
       '    const-string v6, "Calibration"\n    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V')

# Start the existing temperature monitor with the app, not with the first opened panel.
prot='Lcom/jmgo/setting/diagnostics/Protection;->'
start='    invoke-static {p0}, Lcom/jmgo/setting/recovery/AutoRestore;->start(Landroid/content/Context;)V'
once(base/'App.smali',start,start+
     '\n\n    invoke-static {p0}, Lcom/jmgo/setting/recovery/JmgoTempTelemetryKeeper;->ensure(Landroid/content/Context;)V')
# Watch the tachometer line for a stopped fan. Its values are already RPM.
tach='''    const-string v0, "/sys/class/jmgo_fan/tachometer"

    invoke-static {v0}, Lio/github/jmgotemp/Monitor;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0'''
once(monitor,tach,tach+'\n\n    invoke-static {v0}, '+prot+'tach(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0')
# One lens reading makes the service measure five times. Every 30 s is enough.
once(monitor,'''    const/16 v0, 0x138

    :try_start_0
    invoke-direct {v1, v0}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;''','''    :try_start_0
    invoke-direct {v1}, Lio/github/jmgotemp/Monitor;->lens()Ljava/lang/String;''')
monitor.write_text(monitor.read_text()+'''
.field private lensAt:J

.field private lensRaw:Ljava/lang/String;

.method private lens()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iget-wide v2, p0, Lio/github/jmgotemp/Monitor;->lensAt:J
    cmp-long v4, v0, v2
    if-gez v4, :read
    iget-object v0, p0, Lio/github/jmgotemp/Monitor;->lensRaw:Ljava/lang/String;
    if-eqz v0, :missing
    return-object v0
    :missing
    const-string v0, ""
    return-object v0
    :read
    const-wide/16 v2, 0x7530
    add-long/2addr v0, v2
    iput-wide v0, p0, Lio/github/jmgotemp/Monitor;->lensAt:J
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->lensRaw:Ljava/lang/String;
    const/16 v0, 0x138
    invoke-direct {p0, v0}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lio/github/jmgotemp/Monitor;->lensRaw:Ljava/lang/String;
    return-object v0
.end method
''')
# Earlier laser alert and fan stop alert. An alert already due at the first sample is kept.
events=recovery/'JmgoTempEventStore.smali'
once(events,'    const/4 v0, 0x4\n\n    new-array v0, v0, [Z','    const/4 v0, 0x7\n\n    new-array v0, v0, [Z')
once(events,'    .array-data 1\n        0x0t\n        0x0t\n        0x0t\n        0x0t\n',
     '    .array-data 1\n'+'        0x0t\n'*7)
seen='    iput-wide v9, v8, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->lastTs:J'
once(events,seen,seen+'\n\n    invoke-static {v8, v0}, '+prot+'sample(Ljava/lang/Object;Lorg/json/JSONObject;)V')
scoped(events,'.method private check(ILjava/lang/String;ZJLjava/lang/String;)V','    aget-boolean v0, v0, p1\n',
       '''    aget-boolean v0, v0, p1

    invoke-static {p1, p3, v0, p4, p5}, '''+prot+'''hold(IZZJ)Z

    move-result p3
''')
once(events,'''    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->initialized:Z

    if-eqz p1, :cond_4

''','')
# Heat and fan banners are on unless the owner turned them off.
overlay=recovery/'JmgoTempAlertOverlay.smali'
scoped(overlay,'.method public static enabled(Landroid/content/Context;)Z',
       '    const-string v0, "movie_warning_overlay"\n','    const-string v0, "movie_warning_overlay"\n\n    const/4 v1, 0x1\n')
show='.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V'
scoped(overlay,show,'    invoke-static {p0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->enabled(Landroid/content/Context;)Z',
       '    invoke-static {p0, p1}, '+prot+'banner(Landroid/content/Context;Ljava/lang/String;)Z')
missing='    const-string p0, "Overlay permission missing; warning saved in journal only"'
scoped(overlay,show,missing,'    invoke-static {p0, p2}, '+prot+'fallback(Landroid/content/Context;Ljava/lang/String;)V\n\n'+missing)
# Restore the fan speeds stored by 1.1.8 to 1.2.0. Keep the database version, so an older app can still open it.
store=recovery/'JmgoTempHistoryStore.smali'
store.write_text(store.read_text()+'''
.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    invoke-static {p1}, '''+prot+'''history(Landroid/database/sqlite/SQLiteDatabase;)V
    return-void
.end method
''')
# Count iris movements from the position that the service stores.
once(base/'App.smali',start,start+
     '\n\n    invoke-static {p0}, Lcom/jmgo/setting/diagnostics/IrisWear;->start(Landroid/content/Context;)V')
# Laser hours and dust detection, from the samples that the monitor already takes.
once(base/'App.smali',start,start+
     '\n\n    invoke-static {p0}, Lcom/jmgo/setting/diagnostics/LaserWear;->start(Landroid/content/Context;)V')
# Use the temperatures that the service sends. Ask for them only when no recent message arrived.
feed='Lcom/jmgo/setting/diagnostics/TempFeed;->'
once(monitor,'''    const/16 v6, 0x105

    invoke-direct {v1, v6}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;''',
     '    invoke-direct {v1}, Lio/github/jmgotemp/Monitor;->temperatures()Ljava/lang/String;')
once(monitor,'''    const-string v6, "age"

    const/4 v9, 0x0

    invoke-virtual {v7, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;''',
     '''    const-string v6, "age"

    invoke-static {}, '''+feed+'''age()I

    move-result v9

    invoke-virtual {v7, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v9, 0x0''')
monitor.write_text(monitor.read_text()+'''
.method private temperatures()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
    invoke-direct {p0}, Lio/github/jmgotemp/Monitor;->dlp()Landroid/os/IBinder;
    move-result-object v0
    invoke-static {v0}, '''+feed+'''latest(Landroid/os/IBinder;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :clean
    const/16 v0, 0x105
    invoke-direct {p0, v0}, Lio/github/jmgotemp/Monitor;->getString(I)Ljava/lang/String;
    move-result-object v0
    :clean
    invoke-static {v0}, '''+feed+'''clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
''')

# Measured VRR rate: caption in the JMGO gaming bar, and a switch for JMGO's own overlay under the VRR row.
a11y=base/'recovery/SettingsButtonAccessibilityService.smali'
observe='    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RecentAppHistory;->observe(Landroid/content/Context;Landroid/view/accessibility/AccessibilityEvent;)V'
once(a11y,observe,observe+'\n\n    invoke-static {p0, p1}, '+mqtt+'VrrRate;->event(Landroid/accessibilityservice/AccessibilityService;Landroid/view/accessibility/AccessibilityEvent;)V')
vrr='''    check-cast v1, Landroid/widget/LinearLayout;

    invoke-static {v1, v2}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    :cond_2a
'''
once(video/'VideoPage.smali',vrr,vrr.replace('    :cond_2a','    invoke-static {v1}, '+mqtt+'VrrRate;->row(Landroid/widget/LinearLayout;)V\n\n    :cond_2a'))

# Settings+ screens drawn in their own colours follow the JMGO theme. Look maps each old colour to its role.
# The heat alert banner stays red on purpose.
look='Lcom/jmgo/setting/mqtt/Look;->'
glass=recovery/'GlassDashboardTheme.smali'
def result(path,method,call):
    s=path.read_text()
    a=s.index(method); b=s.index('.end method',a)
    path.write_text(s[:a]+method+'\n    .locals 1\n'+call+'\n    move-result-object v0\n    return-object v0\n'+s[b:])
result(glass,'.method public static overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;',
       '    invoke-static {p0}, '+look+'page(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;')
result(glass,'.method public static panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;',
       '    invoke-static {p0}, '+look+'dash(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;')
G='Landroid/graphics/drawable/GradientDrawable;'
D='Landroid/graphics/drawable/Drawable;'
T='Landroid/content/res/ColorStateList;'
swaps=[(re.compile(r'invoke-virtual(/range)? (\{[^}]*\}), '+a),r'invoke-static\1 \2, '+look.replace('\\','')+b) for a,b in [
    (re.escape(G)+r'->setColor\(I\)V','fill('+G+'I)V'),
    (re.escape(G)+r'->setStroke\(II\)V','stroke('+G+'II)V'),
    (re.escape(G)+r'->setCornerRadius\(F\)V','corner('+G+'F)V'),
    (r'Landroid/widget/(?:TextView|Button|EditText);->setTextColor\(I\)V','text(Landroid/widget/TextView;I)V'),
    (r'Landroid/widget/EditText;->setHintTextColor\(I\)V','hint(Landroid/widget/TextView;I)V'),
    (r'Landroid/widget/ImageView;->setColorFilter\(I\)V','icon(Landroid/widget/ImageView;I)V'),
    (r'Landroid/graphics/Paint;->setColor\(I\)V','paint(Landroid/graphics/Paint;I)V'),
    (r'L[\w/$]+;->setBackground\('+re.escape(D)+r'\)V','background(Landroid/view/View;'+D+')V'),
]]
swaps.append((re.compile(r'invoke-static (\{[^}]*\}), '+re.escape(T)+r'->valueOf\(I\)'+re.escape(T)),r'invoke-static \1, '+look+'tint(I)'+T))
count=0
for name in ['DashboardCustomizer','DashboardTelemetry','DashboardUnifiedController','GlassDashboardTheme','JmgoTempChartView',
             'JmgoTempDiagnostics','LaserIdleController','RecentAppsOverlay','WeatherCityKeyboard','OutdoorWeather','PhoneTransferBridge',
             'FirstRunNativeOverlay','QuickFeedback','QuickCenterFeedback','RemoteCompactPicker','SoundSettingsBridge','SoundEqVerticalBand',
             'FineVolumeOverlay','SmartBrightnessOverlay3796','VideoDimmerBridge','WeatherGlyph']:
    files=[recovery/(name+'.smali'),*recovery.glob(name+'$*.smali')]
    for path in files:
        s=path.read_text()
        for pattern,new in swaps:
            s,n=pattern.subn(new,s)
            count+=n
        path.write_text(s)
if count<150: sys.exit('Settings+ colour calls changed: '+str(count))
s=glass.read_text()
s,n=re.subn(r'invoke-virtual \{(\w+), (\w+), \w+\}, Landroid/widget/ImageView;->setColorFilter\(ILandroid/graphics/PorterDuff\$Mode;\)V',
            r'invoke-static {\1, \2}, '+look+'icon(Landroid/widget/ImageView;I)V',s)
assert n==2
s,n=re.subn(r'invoke-virtual \{(\w+), (\w+), \w+\}, Landroid/graphics/drawable/Drawable;->setColorFilter\(ILandroid/graphics/PorterDuff\$Mode;\)V',
            r'invoke-static {\1, \2}, '+look+'glyph(Landroid/graphics/drawable/Drawable;I)V',s)
assert n==1
glass.write_text(s)
for name,wanted in [('OEMExpandedBridge',1),('RemoteInputDiagnostics',1),('ScreensaverDialogs',2)]:
    path=next(src.glob('smali*/com/jmgo/setting/recovery/'+name+'.smali'))
    s=path.read_text()
    s,n=re.subn(r'invoke-virtual (\{\w+\}), Landroid/app/(?:Alert)?Dialog;->show\(\)V',r'invoke-static \1, '+look+'show(Landroid/app/AlertDialog;)V',s)
    assert n==wanted,(name,n)
    path.write_text(s)
s=(recovery/'DashboardUnifiedController.smali').read_text()
a=s.index('.method private showMenu(I)V'); b=s.index('.end method',a)
body,n=re.subn(r'invoke-virtual \{(\w+), \w+\}, Landroid/widget/TextView;->setFocusable\(Z\)V',r'invoke-static {\1}, '+look+'heading(Landroid/widget/TextView;)V',s[a:b])
assert n==1
(recovery/'DashboardUnifiedController.smali').write_text(s[:a]+body+s[b:])
picker=recovery/'RemoteCompactPicker.smali'
s,n=re.subn(r'invoke-virtual (\{\w+, \w+\}), Landroid/graphics/drawable/Drawable;->setTint\(I\)V',
            r'invoke-static \1, '+look+'glyph(Landroid/graphics/drawable/Drawable;I)V',picker.read_text())
assert n==2
picker.write_text(s)
# One line, so that it fits under the event list.
for path in [recovery/'SettingsPlusLocaleText.smali',src/'smali_classes4/com/jmgo/setting/plus/Tr.smali']:
    s=path.read_text()
    assert 'Log: up to 100 events, stored locally' in s
    path.write_text(re.sub(r'Log: up to 100 events, stored locally[^"]*','Up to 100 events, stored locally',s))
scoped(glass,'.method public static overlayTab(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;',
       'Lcom/jmgo/setting/recovery/GlassDashboardTheme;->headerAction(',look+'chosen(')
track=recovery/'SoundEqVerticalBand$Track.smali'
s=track.read_text()
assert s.count(look+'paint(')==4
track.write_text(s.replace(look+'paint(',look+'scale('))
scoped(track,'.method protected onDraw(Landroid/graphics/Canvas;)V','    .locals 21\n',
       '    .locals 21\n\n    invoke-static/range {p0 .. p0}, '+look+'drawing(Landroid/view/View;)V\n')
# Room for the whole explanation under a sound title.
scoped(recovery/'SoundSettingsBridge.smali','.method private static root(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;',
       '    const/4 p2, 0x2\n','    const/4 p2, 0x4\n')

# Privacy: nothing may leave the projector for a third party on its own.
# 1) Tencent Bugly, started by JMGO at every launch.
import shutil
crash=base/'App$init$1.smali'
s=crash.read_text()
s,n=re.subn(r'    iget-object p1, p0, Lcom/jmgo/setting/App\$init\$1;->this\$0:Lcom/jmgo/setting/App;\n\n'
            r'    invoke-virtual \{p1\}, Landroid/app/Application;->getApplicationContext\(\)Landroid/content/Context;\n\n'
            r'    move-result-object p1\n\n    const/4 v0, 0x0\n\n    const-string v1, "\w+"\n\n'
            r'    invoke-static \{p1, v1, v0\}, Lcom/tencent/bugly/crashreport/CrashReport;->initCrashReport\([^\n]*\n\n','',s)
assert n==1
crash.write_text(s)
shutil.rmtree(src/'smali_classes2/com/tencent/bugly')
for name in ['libBugly.so','libBugly_Native.so']:
    (src/'lib/armeabi-v7a'/name).unlink()
# 2) The Settings+ report sent to a private server. The local event log stays.
report=recovery/'SettingsPlusDiagnostics.smali'
s=report.read_text()
for name in ['createZip','lambda$sendOneTap$3','lambda$showMessage$2','lambda$upload$1','saveDownloads','sendOneTap',
             'showMessage','upload','writeFile','writeSummary']:
    s,n=re.subn(r'\.method [^\n]*\b'+re.escape(name)+r'\(.*?\n\.end method\n\n?','',s,flags=re.S)
    assert n==1,(name,n)
for name in ['CERTIFICATE_HOST','ENDPOINT','MAIN','UPLOADING']:
    s,n=re.subn(r'\.field private static final '+name+r':[^\n]*\n\n?','',s)
    assert n==1,name
a=s.index('    .line 236\n'); b=s.index('    return-void',a)
assert s[a:b].count('sput-object')==2
report.write_text(s[:a]+s[b:])
for i in (1,2,3): (recovery/f'SettingsPlusDiagnostics$$ExternalSyntheticLambda{i}.smali').unlink()
# Its row in System, which was only hidden.
extras=recovery/'SettingsPlusSystemExtras.smali'
s=extras.read_text()
a=s.index('    .line 83\n'); b=s.index('    .line 105\n',a)
assert 'settingsplus_3830_diagnostics' in s[a:b] and ':cond' not in s[a:b] and ':try' not in s[a:b]
s=s[:a]+s[b:]
s,n=re.subn(r'\.method [^\n]*lambda\$attachSystemPage\$3\(.*?\n\.end method\n?','',s,flags=re.S)
assert n==1
extras.write_text(s)
(recovery/'SettingsPlusSystemExtras$$ExternalSyntheticLambda1.smali').unlink()

# 3) JMGO's name request, which carried the serial number and MAC addresses. The local default name and renaming stay.
http=base/'http'
once(base/'LifecycleDialog$registerObserve$3$needSyncRemoteHostName$1.smali',
     '    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseRemoteHostNameEnable()Z\n\n    move-result p1\n','    const/4 p1, 0x0\n')
def cut(s,start,end):
    assert s.count(start)==1 and s.count(end)==1,(start,end)
    a=s.index(start); b=s.index(end); assert a<b
    return s[:a]+s[b:]
client=http/'RetrofitClient.smali'
s=cut(client.read_text(),'    .line 4\n','    .line 8\n')
s=cut(s,'    .line 13\n','    .line 18\n')
for name in ['CONTENT_URL','contentOkClient','contentRetrofit']:
    s,n=re.subn(r'\.field private static final '+name+r':.*?\n\.end field\n\n','',s,flags=re.S)
    assert n==1,name
s,n=re.subn(r'\.method public final getContentRetrofit\(.*?\n\.end method\n?','',s,flags=re.S)
assert n==1
client.write_text(s)
repository=http/'repository/DeviceRepository.smali'
s=cut(repository.read_text(),'    sget-object v0, Lcom/jmgo/setting/http/RetrofitClient;->INSTANCE:','    return-void\n.end method\n\n.method private constructor')
s=cut(s,'.field private static final apiService:','\n# direct methods\n')
s,n=re.subn(r'\.method [^\n]*access\$getApiService\$p\(.*?\n\.end method\n\n?','',s,flags=re.S)
assert n==1
s=cut(s,'    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()','    sget-object p1, Lkotlin/Unit;->INSTANCE:')
repository.write_text(s)
for name in ['repository/DeviceRepository$syncMachineInfo$2','interceptor/HeadersInterceptor','api/DeviceApiService','entity/MachineInfo','resp/Response']:
    (http/(name+'.smali')).unlink()

# Freeze picture, Black screen and Shutdown timer as actions for the remote buttons. Existing assignments are not touched.
remote=mqtt+'RemoteActions;->'
S='Ljava/lang/String;'
executor=base/'recovery/QuickActionExecutor.smali'
quick=base/'recovery/QuickActionPicker.smali'
def early(path,method,call,kind):
    """Answer before the original code when the action is one of ours."""
    s=path.read_text()
    assert s.count(method+'\n')==1,(path,method)
    a=s.index(method+'\n'); at=re.compile(r'    \.locals [1-9]\d*\n').search(s,a).end()
    assert at<s.index('.end method',a)
    back='return-object' if kind=='-object' else 'return'
    path.write_text(s[:at]+f'''
    invoke-static {call}
    move-result{kind} v0
    if-eqz v0, :remote_stock
    {back} v0
    :remote_stock
'''+s[at:])
early(executor,'.method public static executeAction(Landroid/content/Context;'+S+')Z','{p0, p1}, '+remote+'dispatch(Landroid/content/Context;'+S+')Z','')
early(executor,'.method public static isInterceptAction('+S+')Z','{p0}, '+remote+'isAction('+S+')Z','')
early(quick,'.method public static resolveActionLabel(Landroid/content/Context;'+S+')'+S,'{p1}, '+remote+'label('+S+')'+S,'-object')
early(quick,'.method private static actionToPseudoPackage('+S+')'+S,'{p0}, '+remote+'pseudo('+S+')'+S,'-object')
early(quick,'.method private static pseudoToAction('+S+')'+S,'{p0}, '+remote+'action('+S+')'+S,'-object')
shortcuts=[('PICTURE_FREEZE_TOGGLE','__quick.picture_freeze__','Freeze picture','0x1080023','Any key except volume resumes.'),
           ('BLACK_SCREEN_TOGGLE','__quick.black_screen__','Black screen','0x1080057','Sound continues. Any key except volume restores it.'),
           ('SHUTDOWN_TIMER_CYCLE','__quick.shutdown_timer__','Shutdown timer','0x108002e','30 min, 1 h, 2 h, 3 h or off. Press again to change.')]
java_names=(Path(__file__).resolve().parents[1]/'java/com/jmgo/setting/mqtt/RemoteActions.java').read_text()
assert all('"'+x+'"' in java_names for row_ in shortcuts for x in row_[:3])
# Remote buttons page: two parallel lists, one entry per register.
bridge=recovery/'RemoteKeyBridge.smali'
s=bridge.read_text()
a=s.index('.method static constructor <clinit>()V'); b=s.index('.end method',a)
body=s[a:b]
assert body.count('    .locals 27\n')==1 and body.count('{v1 .. v26}')==2
body=body.replace('    .locals 27\n','    .locals 30\n')
parts=body.split('    filled-new-array/range {v1 .. v26}')
for i,column in [(0,1),(1,0)]:
    parts[i]+=''.join(f'    const-string v{27+n}, "{x[column]}"\n\n' for n,x in enumerate(shortcuts))
bridge.write_text(s[:a]+'    filled-new-array/range {v1 .. v29}'.join(parts)+s[b:])
tiles='''    const-string v3, "Gaming mode ON/OFF"

    invoke-direct {v6, v7, v2, v3, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V
'''
once(picker,tiles,tiles+''.join(f'''
    move-object/from16 v0, p0
    move-object v1, v7
    const-string v2, "{pseudo}"
    const-string v3, "{label}"
    const v4, {icon}
    const-string v5, "{text}"
    invoke-direct/range {{v0 .. v5}}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
''' for _,pseudo,label,icon,text in shortcuts))
# Colour and app buttons page.
s=quick.read_text()
at=s.index('    const-string v4, "quick_action_unassigned"')
at=s.rindex('    const-string v8, "com.jmgo.setting.clone"',0,at)
quick.write_text(s[:at]+''.join(f'''    const v8, {icon}
    invoke-virtual {{v0, v8}}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v8
    const-string v4, "quick_{action.lower()}"
    const-string v5, "{label}"
    const-string v6, "{pseudo}"
    invoke-static {{v0, v8, v4, v5, v6}}, Lcom/jmgo/setting/recovery/QuickActionPicker;->makeEntry(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/jmgo/setting/module/general/AppButton/ButtonApp;
    move-result-object v7
    invoke-virtual {{v2, v7}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

''' for action,pseudo,label,icon,_ in shortcuts)+s[at:])
# Before every other key handler: menus cannot be seen while the picture is held.
keys='    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/LaserIdleController;->key(Landroid/content/Context;Landroid/view/KeyEvent;)V'
once(a11y,keys,keys+'\n\n    invoke-static {p0, p1}, '+remote+'''key(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :remote_visible

    return v0

    :remote_visible''')

# Lighter background work, and a trace of what happened before a freeze.
diagnostics='Lcom/jmgo/setting/diagnostics/'
once(base/'App.smali',start,start+
     '\n\n    invoke-static {p0}, '+diagnostics+'Stability;->start(Landroid/content/Context;)V')
service='Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->'
gate='    invoke-static {p1}, Lcom/jmgo/setting/recovery/StockSettingsInterceptionGate;->observe(Landroid/view/KeyEvent;)V'
once(a11y,gate,gate+'''

    iget-object v0, p0, '''+service+'''pollHandler:Landroid/os/Handler;

    iget-object v1, p0, '''+service+'''poller:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, '''+diagnostics+'StockPoll;->key(Landroid/view/KeyEvent;Landroid/os/Handler;Ljava/lang/Runnable;)V')
scoped(a11y,'.method public final pollStockSettingsWindow()V','    const-wide/16 v2, 0x32\n','''    sget-boolean v2, '''+service+'''stockBypassLatched:Z

    sget-boolean v3, '''+service+'''stockWindowLatched:Z

    sget-wide v4, '''+service+'''stockFirstSeenAt:J

    invoke-static {v2, v3, v4, v5}, '''+diagnostics+'''StockPoll;->delay(ZZJ)J

    move-result-wide v2
''')
batch=diagnostics+'HistoryBatch;->'
scoped(store,'.method synthetic lambda$record$1$com-jmgo-setting-recovery-JmgoTempHistoryStore(Landroid/content/ContentValues;)V',
       '    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J',
       '    invoke-static {v0, p1}, '+batch+'add(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)V')
prune='    invoke-direct {v4, v0, v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->prune(Landroid/database/sqlite/SQLiteDatabase;J)V'
scoped(store,'.method synthetic lambda$readRecent$3$com-jmgo-setting-recovery-JmgoTempHistoryStore(JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V',
       prune,'    invoke-static {v0}, '+batch+'flush(Landroid/database/sqlite/SQLiteDatabase;)V\n\n'+prune)
once(base/'module/net/hotspot/HotspotCfg.smali',
     '    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;',
     '    invoke-static {v0, v1, p1}, '+diagnostics+'HotspotWatch;->register(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V')
