import serial
import time


def upload():
    cnx = serial.Serial('/dev/ttyUSB0', baudrate=115200, timeout=0)
    cnx.read_all()

    cnx.write(b"ID?\n")
    while True:
        if cnx.readline().startswith(b"EPROM EMULATOR"):
            break
        time.sleep(0.1)
    cnx.read_all()

    cnx.write(b"MODEL 27C512\n")
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)

    cnx.write(b"QTY 1\n")
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)

    cnx.write(b"CLR\n")
    while True:
        if cnx.readline().strip() == b"OK":
            break
        time.sleep(0.1)
    print("DONE")
    cnx.write(b"RUN\n")


if __name__ == "__main__":
    upload()
