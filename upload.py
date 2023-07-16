import serial
import time
from zlib import crc32
import click
import random
import itertools


sizes = {  # in pages (of 1KB)
    "27C16": 2,
    "27C32": 4,
    "27C64": 8,
    "27C128": 16,
    "27C256": 32,
    "27C512": 64,
    }


def upload(eprom, qty, pages, port='/dev/ttyACM0'):
    assert len(pages) == (sizes[eprom] * qty)
    cnx = serial.Serial(port, baudrate=115200, timeout=0)
    cnx.read_all()

    cnx.write(b"\n")
    time.sleep(0.1)
    cnx.read_all()
    cnx.write(b"ID?\n")
    fwversion = wait_for(cnx).strip().decode()
    if fwversion != "EPROM EMULATOR 1.0":
        print(f"Unsupported firmware {fwversion}; exiting")

    send_cmd(cnx, f"MODEL {eprom}\n".encode())
    send_cmd(cnx, f"QTY {qty}\n".encode())

    cnx.write(b"MODEL?\n")
    print("MODEL:", wait_for(cnx).decode())

    cnx.write(b"QTY?\n")
    print("QTY:", wait_for(cnx).decode())

    print("UPLOADING:")
    send_cmd(cnx, b"DATA")
    for page in pages:
        cnx.write(page)
        crc = "%X" % crc32(page)
        time.sleep(0.1)
        pagedesc = ""
        while not pagedesc.endswith("\n"):
            pagedesc += cnx.readline().decode()
        pagedesc = pagedesc.strip()
        pcrc = pagedesc.split()[-1].split(':')[1]
        print(pagedesc.replace(" ", "\t"), "\t", "OK" if crc == pcrc else f"CRC ERROR {crc}")

    wait_for(cnx, b"DONE")
    cnx.write(b"RUN\n")


def send_cmd(cnx, cmd):
    cnx.write(cmd + b"\n")
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)


def wait_for(cnx, value=None):
    while True:
        data = cnx.readline().strip()
        if data:
            if value and data != value:
                print(f"Unpexcted answer: {data}")
            return data
        time.sleep(0.1)


def random_page(i):
    buf = [random.randint(0, 255) for j in range(1024)]
    buf[:6] = ("PAGE%02d" % i).encode()
    buf[-6:] = ("EGAP%02d" % i).encode()
    buf = bytes(buf)
    return buf

def grouper(iterable, n):
    """
    Collect data into fixed-length size iterables. The last block might
    contain less elements as it will hold only the remaining number
    of elements.

    The invariant here is that the number of elements in the input
    iterable and the sum of the number of elements of all iterables
    generated from this function should be equal.

    If ``iterable`` is an iterable of bytes or strings that you need to join
    later, then :func:`iter_chunks`` is preferable, as it avoids this join
    by slicing directly.

    Args:
        iterable (Iterable): an iterable
        n (int): size of block to slice the iterable into

    Yields:
        fixed-length blocks as iterables. As mentioned, the last
        iterable might be less populated.

    """
    args = [iter(iterable)] * n
    stop_value = object()
    for _data in itertools.zip_longest(*args, fillvalue=stop_value):
        yield (d for d in _data if d is not stop_value)



@click.command()
@click.argument('eprom', type=click.Choice(sizes), default="27C512", required=True)
@click.argument('qty', type=click.Choice(["1", "2", "4"]), default="1", required=True)
@click.argument('binfiles', metavar='binfiles', default=None, nargs=-1)
def cli(eprom, qty, binfiles):
    n = int(qty)
    eprom_size = sizes[eprom] * 1024

    if binfiles:
        if len(binfiles) != n:
            raise click.ClickException(
                f"You must provide as many binary files as the quantity you selected ({n})"
            )
        buffers = [open(bf, "rb").read() for bf in binfiles]
        if any(len(buf) != eprom_size for buf in buffers):
            raise click.ClickException(
                f"At least on the binary files has not the correct size ({eprom_size})"
            )
        #
        pages = []
        for buf in buffers:
            pages.extend([bytes(p) for p in grouper(buf, 1024)])
    else:
        # generate random pages
        pages = [random_page(i) for i in range(sizes[eprom] * n)]

    upload(eprom, int(qty), pages)


if __name__ == "__main__":
    cli()
