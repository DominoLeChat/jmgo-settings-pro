#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/env.sh"
python3 -I - "$ROOT/baselines/L13.sha256" "${1:-$WORK/L13_aligned.apk}" <<'PY'
import hashlib,sys,zipfile
expected={n:h for h,n in (s.rstrip('\n').split('  ',1) for s in open(sys.argv[1]))}
with zipfile.ZipFile(sys.argv[2]) as z:
 names=[n for n in z.namelist() if not n.startswith('META-INF/')]
 if len(names)!=len(set(names)): sys.exit("Duplicate ZIP entries")
 actual={n:hashlib.sha256(z.read(n)).hexdigest() for n in names}
diff=[n for n in sorted(expected.keys()|actual.keys()) if expected.get(n)!=actual.get(n)]
print('L13 reference',len(expected),'rebuilt',len(actual),'differences',len(diff))
print(*diff[:20],sep='\n')
sys.exit(bool(diff) or len(expected)!=3728)
PY
