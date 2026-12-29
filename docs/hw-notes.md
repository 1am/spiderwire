# Hardware Notes

Raw observations of the OEM SpiderFarmer GSS hub, kept separate from
the protocol reference.

## Required hardware

- USB to RS-485 converter — I used the [Waveshare USB-to-RS485-B](https://www.waveshare.com/usb-to-rs485-b.htm).
- 12V DC power adapter - I used 1A and it seemed enough, a more powerful one likely won't hurt

## Wiring

The cable is a 6-conductor RJ12 lead carrying both the RS-485 differential pair
and the +12 V supply for the peripheral. The diagram below shows where each
wire lands on the controller side.

![./assets/usb-rs485-power.jpg](./assets/usb-rs485-power.jpg)

### RJ12 pinout (peripheral-side)

| Pin colour | Signal         |
| ---------- | -------------- |
| green      | GND            |
| blue       | +12 V          |
| white      | +12 V          |
| black      | RS-485 (B)     |
| yellow     | RS-485 (A)     |
| red        | (unused / TBD) |

![./assets/rj12.jpg](./assets/rj12.jpg)

## GSS OEM hub board

Checked on board `S-KZ-PCB-V2.6_20240923` with OEM firmware 3.14.

- MCU: **ESP32-S3-WROOM-1-N8R2** (8 MB flash, 2 MB PSRAM)
- Ethernet: [Davicom DM9051](https://www.davicom.com.tw/production-item.php?lang_id=en),
  confirmed by the chip marking (SPI, 25 MHz crystal)
- RS-485: two separate ports, both 115200 8N1 with a direction pin
- LCD: 320x240 **ST7789 over SPI**
- RTC: DS1302 with CR2032 backup
- SD card slot, buzzer, rotary encoder with push button, two keys

| Function | GPIO |
| -------- | ---- |
| RS-485 port 1 TX, RX, DE | 17, 18, 20 |
| RS-485 port 2 TX, RX, DE | 48, 47, 21 |
| LCD CS, MOSI, SCLK, DC, RST, backlight | 10, 11, 12, 19, 14, 2 |
| SPI bus for Ethernet and SD: MOSI, MISO, SCLK | 7, 5, 6 |
| Ethernet CS | 8 |
| SD card CS, card detect | 9, 40 |
| DS1302 CE, CLK, DAT | 41, 15, 16 |
| Rotary encoder A, B, push | 36, 35, 37 |
| Keys | 3, 13 |
| Buzzer (PWM) | 42 |

### Reading the flash over UART

The board has an unpopulated, labelled programming header: VCC, RX, TX, GND
and RESET, GND, BOOT.

1. Connect a **3.3 V** USB-UART adapter to RX, TX and GND. Leave VCC open and
   power the hub from its own supply.
2. Pull BOOT to GND while powering up.
3. Dump the flash with `esptool`.

On the unit checked here, secure boot and flash encryption are both disabled.
Without the BOOT bridge the same UART prints a boot log at 115200 baud.

## Other interesting resources

- [PCB preview video](https://www.youtube.com/watch?v=0Yn37gflFO0) — author was kind enough to record it so you don't have to open your GSS controller.
