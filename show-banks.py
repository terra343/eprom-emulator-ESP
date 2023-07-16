import sys
from zlib import crc32

fn = "out"
if len(sys.argv) > 1:
    fn = sys.argv[1]

d = open(fn, 'rb').read()

while d:
    buf = d[:1024]
    crc = "%X" % crc32(buf)
    print(d[:6].decode(), f"CRC:{crc}")
    d = d[1024:]
