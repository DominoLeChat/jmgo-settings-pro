#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/env.sh"
python3 -I - "$ROOT/baselines/L13.sha256" "${1:-$WORK/JMGO-Setting-Pro.apk}" <<'PY'
import hashlib,sys,zipfile
expected={n:h for h,n in (s.rstrip('\n').split('  ',1) for s in open(sys.argv[1]))}
with zipfile.ZipFile(sys.argv[2]) as z:
 names=[n for n in z.namelist() if not n.startswith('META-INF/')]
 if len(names)!=len(set(names)): sys.exit("Duplicate ZIP entries")
 actual={n:hashlib.sha256(z.read(n)).hexdigest() for n in names}
diff=[n for n in sorted(expected.keys()|actual.keys()) if expected.get(n)!=actual.get(n)]
print('L13 reference',len(expected),'rebuilt',len(actual),'differences',len(diff))
print(*diff[:20],sep='\n')
allowed={'AndroidManifest.xml','resources.arsc','assets/jmgo-console.html','classes.dex','classes2.dex','classes3.dex','classes4.dex','classes6.dex','classes7.dex'}
# Tencent Bugly is removed on purpose, see the privacy block of brand.py.
removed={'lib/armeabi-v7a/libBugly.so','lib/armeabi-v7a/libBugly_Native.so'}
if set(diff)!=allowed|removed or len(expected)!=3728 or set(actual)!=(set(expected)-removed)|{'assets/jmgo-console.html'}:
    sys.exit('Unexpected difference from Settings+ L13')
print('Only the expected entries changed.')
PY
