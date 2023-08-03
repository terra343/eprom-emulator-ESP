import os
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

eproms = {p*1024: eprom for (eprom, p) in sizes.items()}


def upload(eprom, qty, pages, port='/dev/ttyACM0'):
    assert len(pages) == (sizes[eprom] * qty)
    cnx = serial.Serial(port, baudrate=115200, timeout=0)
    cnx.read_all()

    cnx.write(b"\n")
    time.sleep(0.1)
    cnx.read_all()
    cnx.write(b"ID?\n")
    fwversion = wait_for(cnx).strip().decode()
    if not fwversion.startswith("EPROM EMULATOR"):
        print(f"Unsupported firmware {fwversion}; exiting")
        return
    print(f"Found {fwversion} on {port}")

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
    args = [iter(iterable)] * n
    stop_value = object()
    for _data in itertools.zip_longest(*args, fillvalue=stop_value):
        yield (d for d in _data if d is not stop_value)



@click.command()
@click.option('-d', '--device', default=None, 
              help="Serial device to connect to; if unset, use the first device found on the machine.")
@click.option('-E', '--eprom', type=click.Choice(sizes), default=None,
              help="the EPROM type")
@click.option('-n', '--qty', type=click.Choice(["1", "2", "4"]), default=None,
              help="number of EPROMs to upload")
@click.argument('binfiles', default=None, nargs=-1, metavar="BINFILE...")

def cli(device, eprom, qty, binfiles):
    """Upload EPROM content to the EPROM Emulator from the given files and start
    the Emulation Mode.

    If --eprom is not given, the EPROM type will be guessed from the size of a
    given BINFILE.

    If --qty is not given, it will be estimated from the number of BINFILE
    given as argument.

    If no BINFILE is given, random content is generated and uploaded (for
    testing purpose); in this case, --eprom and --qty are mandatory.

    """

    if device is None:
        import serial.tools.list_ports
        for dev in serial.tools.list_ports.grep('(USB|ACM).*'):
            device = dev.device
            break
        else:
            raise click.Excpetion("Cannot find a serial port; please specify the serial device (e.g. /dev/ttyUSB1)")
    if not device:
        raise click.Excpetion("Please specify the serial device (e.g. /dev/ttyUSB1)")

    if qty is None:
        n = len(binfiles)
    else:
        n = int(qty)
    if binfiles:
        if eprom is None:
            binsize = os.stat(binfiles[0]).st_size
            eprom = eproms.get(binsize)

        eprom_size = sizes[eprom] * 1024

        if n not in (1, 2, 4) or eprom is None:
            raise click.Exception("Invalid parameters")

        if len(binfiles) != n:
            raise click.ClickException(
                f"You must provide as many binary files as the quantity you selected ({n})"
            )
        buffers = [open(bf, "rb").read() for bf in binfiles]
        if any(len(buf) != eprom_size for buf in buffers):
            breakpoint()
            raise click.ClickException(
                f"At least one of the binary files has not the correct size ({eprom_size})"
            )
        #
        pages = []
        for buf in buffers:
            pages.extend([bytes(p) for p in grouper(buf, 1024)])
    else:
        if n not in (1, 2, 4) or eprom is None:
            raise click.Exception("Invalid parameters")
        # generate random pages
        pages = [random_page(i) for i in range(sizes[eprom] * n)]

    upload(eprom, n, pages, port=device)


if __name__ == "__main__":
    cli()
