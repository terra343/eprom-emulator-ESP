import sys

fn = "out"
if len(sys.argv) > 1:
    fn = sys.argv[1]

d = open(fn, 'rb').read()

while d:
    print(d[:6].decode())
    d = d[1024:]
