import time

import serial

if __name__ == '__main__':
    ser = serial.Serial('/dev/ttyUSB0', 115200, timeout=1)

    while True:
        ser.write(b'AT\r\n')
        print(ser.readline())
        print("-")
        time.sleep(0.1)
        # time.sleep(1)
    ser.close()
