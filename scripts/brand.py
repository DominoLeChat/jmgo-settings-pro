"""Apply the release identity to the temporary apktool tree only."""
import re,sys
from pathlib import Path
src=Path(sys.argv[1])
if src.resolve() != (Path(__file__).resolve().parents[1]/'work/build/src').resolve():
    sys.exit('Only work/build/src can be branded')
p=src/'apktool.yml'
s=p.read_text()
assert 'versionCode: 3864' in s and 'versionName: JMGO Settings+ L13' in s
p.write_text(s.replace('versionCode: 3864','versionCode: 3865').replace('versionName: JMGO Settings+ L13','versionName: JMGO Setting Pro 1.0.0'))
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
print('JMGO Setting Pro 1.0.0,',names,'resource sets')
