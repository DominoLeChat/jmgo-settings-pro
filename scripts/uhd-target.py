"""Generate a lossless monochrome 1:1 HDMI focus test signal, no resampling."""
import struct
import zlib
from pathlib import Path

W,H=3840,2160
def chunk(kind, data):
    return struct.pack(">I",len(data))+kind+data+struct.pack(">I",zlib.crc32(kind+data))

def lines():
    # 5 by 3 repeated targets. Vertical and horizontal pairs have equal duty cycles.
    centers=[220,1070,1920,2770,3620]
    for y in range(H):
        row=bytearray([48 if y%120 else 96])*W
        row[::120]=bytes([96])*(W//120)
        dy=min((y-c for c in [220,1080,1940]),key=abs)
        if -192<=dy<192:
            for cx in centers:
                for side in range(2):
                    x=cx-192+side*200
                    pitch=1+side+2*(dy>=0)
                    local=dy+192 if dy<0 else dy-8
                    if 0<=local<80:
                        row[x:x+168]=(bytes([232])*pitch+bytes([16])*pitch)*(84//pitch)
                    elif 88<=local<168:
                        row[x:x+168]=bytes([16 if (local-88)//pitch%2 else 232])*168
                row[cx-5:cx+5]=bytes([232])*10
        if y in (0,H-1):row[:]=bytes([232])*W
        row[0]=row[-1]=232
        assert len(row)==W
        yield b'\0'+row

data=b''.join(lines())
assert len(data)==(W+1)*H
for n,x,y in [(1,28,28),(2,228,28),(3,28,228),(4,228,228)]:
    start=y*(W+1)+x+1
    assert data[start:start+2*n]==bytes([232])*n+bytes([16])*n
png=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',W,H,8,0,0,0,0))
Path('work/JMGO-Focus-UHD.png').write_bytes(png+chunk(b'IDAT',zlib.compress(data,9))+chunk(b'IEND',b''))
