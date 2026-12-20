#!/usr/bin/env python3
"""Read-only selection from the old Linux VM. Use a new or empty private destination."""
import argparse, hashlib, os, shutil, sys
from pathlib import Path
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('destination',type=Path,help='New folder on a private backup volume')
p.add_argument('--workspace',type=Path,default=Path('/workspace'))
p.add_argument('--inputs',type=Path,default=Path('/input'))
p.add_argument('--copy',action='store_true',help='Without this option, only list files')
args=p.parse_args()
os.umask(0o077)
dest=args.destination.resolve()
print('Destination:',dest)
if args.copy and (args.destination.is_symlink() or (dest.exists() and (not dest.is_dir() or any(dest.iterdir())))):
    sys.exit('Choose a new or empty directory. Existing data was not modified.')
files={}
def add(root,pattern,label):
    root=root.resolve()
    for f in root.glob(pattern):
        if not f.is_file() or f.is_symlink() or not f.resolve().is_relative_to(root): continue
        if '\n' in str(f) or '\\' in str(f): raise ValueError(f)
        name=label+'/'+str(f.relative_to(root))
        files[name]=f
w=args.workspace
for g in ['out/REPORT*.md','out/JMGO_SettingsPlus_L[0-9]*.apk','work/merge/port.py','work/merge/conflicts.json','work/K3/verify*.py','work/K4/build_k4.py','work/K3/fwsmali/**/*.smali','out/JMGO_SettingsPlus_L13_handoff.zip','firmware*/**/JmGOSetting*.apk','firmware*/**/verify_images.log','firmware*/**/payload_properties.txt','new-firmware/**/*.zip','new-firmware','new-firmware.zip']:
    add(w,g,'workspace')
add(args.inputs,'d4af8dca9b814e10954c54e698a25266.zip','input')
for name in sorted(files):
    if '/fwsmali/' not in name: print(name)
size=sum(f.stat().st_size for f in files.values())
print(len(files),'files,',size,'bytes. Missing paths are not copied.')
if not files: sys.exit('No inputs found. Check VM paths.')
if not args.copy:
    print('PREVIEW ONLY. No files copied. Add --copy to write the selection.')
    sys.exit(0)
if shutil.disk_usage(dest.parent).free < size+100000000: sys.exit('Insufficient free space')
dest.mkdir(mode=0o700,exist_ok=True)
if any(dest.iterdir()): sys.exit('Destination changed. Aborting.')
def digest(f):
    h=hashlib.sha256()
    with f.open('rb') as stream:
        for data in iter(lambda:stream.read(1024*1024),b''): h.update(data)
    return h.hexdigest()
with (dest/'SHA256SUMS.partial').open('x') as out:
    for name,f in sorted(files.items()):
        target=dest/name
        target.parent.mkdir(parents=True,exist_ok=True)
        before=digest(f)
        with f.open('rb') as src,target.open('xb') as dst: shutil.copyfileobj(src,dst,1024*1024)
        if digest(target)!=before: sys.exit('Mismatch: '+name)
        print(before+'  '+name,file=out)
(dest/'SHA256SUMS.partial').rename(dest/'SHA256SUMS')
print('Verified backup:',dest)
print('Copied selected files. Check completeness separately. Keys and extracted partition trees were excluded.')
