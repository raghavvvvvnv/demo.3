from machine import Pin
from time import sleep_ms
gLED = Pin("LED",Pin.OUT)
while True:
        gLED.toggle()
        sleep_ms(180)
        