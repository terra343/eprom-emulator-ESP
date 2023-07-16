import serial
import time


def upload():
    cnx = serial.Serial('/dev/ttyACM0', baudrate=115200, timeout=0)
    cnx.read_all()

    cnx.write(b"ID?\n")
    while True:
        data = cnx.readline().strip()
        if data.startswith(b"EPROM EMULATOR"):
            break
        if data == b"INVALID CMD":
            cnx.write(b"ID?\n")
        elif data:
            print("DUH?", data)
        time.sleep(0.01)
    cnx.read_all()
    if False:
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
