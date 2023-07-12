import serial
import time
from zlib import crc32
import click


sizes = {  # in pages (of 1KB)
    "27C16": 2,
    "27C32": 4,
    "27C64": 8,
    "27C128": 16,
    "27C256": 32,
    "27C512": 64,
    }


def upload(eprom, qty):
    cnx = serial.Serial('/dev/ttyUSB0', baudrate=115200, timeout=0)
    cnx.read_all()

    cnx.write(b"ID?\n")
    while True:
        if cnx.readline().startswith(b"EPROM EMULATOR"):
            break
        time.sleep(0.1)
    cnx.read_all()

    cnx.write(f"MODEL {eprom}\n".encode())
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)

    cnx.write(f"QTY {qty}\n".encode())
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)

    cnx.write(b"MODEL?\n")
    while True:
        r = cnx.readline()
        if r:
            print("MODEL:", r.decode().strip())
            break
        time.sleep(0.1)

    cnx.write(b"QTY?\n")
    while True:
        r = cnx.readline()
        if r:
            print("QTY:", r.decode().strip())
            break
        time.sleep(0.1)
    print("UPLOADING:")
    cnx.write(b"DATA\n")
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)
    import random

    for i in range(sizes[eprom] * qty):
        buf = [random.randint(0, 255) for i in range(1024)]
        #buf[:6] = ("BANK%02d" % i).encode()
        #buf = ("BANK%02d  " % i) * (1024//8)

        #buf = [0x00, 0x55, 0x99, 0x66] * 256
        #buf = list(range(256)) + [0x11] * 256 + [0x22] * 256 + [0x33] * 256
        #buf = [0x00, 0x00, 0x00, 0x00] * 256
        buf[:6] = ("BANK%02d" % i).encode()
        buf[-6:] = ("bank%02d" % i).encode()
        buf = bytes(buf) #, "ascii")
        cnx.write(buf)
        crc = "%X" % crc32(buf)
        time.sleep(0.1)
        pagedesc = cnx.readline().decode().strip()
        pcrc = pagedesc.split()[-1].split(':')[1]
        print(pagedesc, "OK" if crc == pcrc else f"CRC ERROR {crc}")

    while True:
        if cnx.readline().strip() == b"DONE":
            break
        time.sleep(0.1)

    cnx.write(b"RUN\n")


@click.command()
@click.argument('eprom', type=click.Choice(sizes), default="27C512")
@click.argument('qty', type=click.Choice(["1", "2", "4"]), default="1")
def cli(eprom, qty):
    upload(eprom, int(qty))


if __name__ == "__main__":
    cli()
