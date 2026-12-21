import sys
import pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / 'scripts'))
import hcfr

class Stub:
    chunks = iter([b'CMD:GET_RESOLUTION\x02', b'\rCMD:GET_GPU_MEMORY\x02\rRGB=RECT',
                   b'ANGLE;1920,1080;100;255,17,0;4,5,6;-1,-1,0,0\x02\r', b''])
    output = b''
    def recv(self, n):
        return next(self.chunks)
    def sendall(self, b):
        self.output += b

s = Stub()
frames = []
hcfr.session(s, frames.append)
assert frames == ['1920.1080.255.17.0.4.5.6']
assert s.output == b'OK:3840x2160\x00OK:192\x00'
for bad in (b'0,1080;100;1,2,3', b'3841,2160;100;1,2,3', b'1920,1080;100;0,0,256'):
    try:
        hcfr.dispatch(b'RGB=RECTANGLE;' + bad + b';0,0,0', frames.append)
    except ValueError:
        continue
    raise AssertionError('unsupported patch')
hcfr.dispatch(b'CMD:UNKNOWN', frames.append)
assert len(frames) == 1
print('HCFR stream framing, SDR patches and validation passed')
