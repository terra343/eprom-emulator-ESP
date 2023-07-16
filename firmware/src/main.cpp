#include <SPI.h>
#include <CRC32.h>

#if defined(ARDUINO_AVR_PROMICRO16)
const int LDDATA = 11;
const int LDADDRH = 10;
const int LDADDRL = 12;
const int LDDEVSEL = 8;
const int WRITE = 7;
const int RESET = 6;
#else
const int LDDATA = A1;
const int LDADDRH = A0;
const int LDADDRL = A2;
const int LDDEVSEL = 8;
const int WRITE = 7;
const int RESET = 6;
#endif

#define EUNDEF  0xFF
#define E27C16  0x01
#define E27C32  0x02
#define E27C64  0x04
#define E27C128 0x08
#define E27C256 0x10
#define E27C512 0x20
unsigned int eprom;
unsigned int qty;
unsigned int totalSize;
unsigned int received;
unsigned int page;
unsigned int page_received;
bool rambank;
unsigned int address;

/*
We have 2 banks of 32kB SRAM, each of witch is divided into 32 pages of 1kB (size of the
receive buffer, cannot do much more with the Nano).
  Pages  0->31 are part of the LOW bank (U11)
  Pages 32->63 are part of the HIGH bank (U6)


Depending on the configuration (EPROM type, qty), we will fill/use some of these pages:

           x1          x2             x4
27C16   00-01       00-01    00-01,16-17     LOW
                    32-33    32-33,48-49     HIGH
27C32   00-03       00-03    00-03,16-19     LOW
                    32-35    32-35,48-50     HIGH
27C64   00-07       00-07    00-07,16-23     LOW
                    32-39    32-39,48-54     HIGH
27C128  00-15       00-15          00-31     LOW
                    32-47          32-63     HIGH
27C256  00-31       00-31                    LOW
                    32-63                    HIGH
27C512  00-31                                LOW
        32-63                                HIGH

 */


#define MDATA true
#define MCMD false
bool rxmode;
bool cmd;
bool datapkt;
String inputBuffer = "";
byte buffer[1024];
byte testmode = 0;  // 0 = no, 1 = 575, 2 = write in RAM
int testreg;
byte test_val = 0x00;
byte step = 1;

#define PGM false
#define SIMU true
bool mode;

byte devsel;

void set_devsel();
void toggle(byte);
void next_page();

void setup() {
  Serial.begin(115200);
  delay(1000);
  Serial.println("EPROM EMULATOR 1.0");
  Serial.println("STARTING");

  SPI.begin();
  SPI.setDataMode(SPI_MODE0);
  SPI.setClockDivider(SPI_CLOCK_DIV4);  // 4MHz
  SPI.setBitOrder(MSBFIRST);

  pinMode(LDDATA, OUTPUT);
  pinMode(LDADDRL, OUTPUT);
  pinMode(LDADDRH, OUTPUT);
  pinMode(LDDEVSEL, OUTPUT);
  pinMode(WRITE, OUTPUT);
  pinMode(RESET, OUTPUT);

  // reserve some bytes for the inputString:
  inputBuffer.reserve(128);
  rxmode = MCMD;
  cmd = false;
  datapkt = false;
  page = 0;
  page_received = 0;
  received = 0;
  qty = 1;
  eprom = EUNDEF;

  mode = PGM;
  devsel = 0;
  rambank = LOW;
  address = 0x0000;

  for (int i=0; i<1024; i++) buffer[i] = 0;

  digitalWrite(LDDATA, LOW);
  digitalWrite(LDADDRL, LOW);
  digitalWrite(LDADDRH, LOW);
  digitalWrite(LDDEVSEL, LOW);
  digitalWrite(WRITE, LOW);
  set_devsel();

  Serial.println("EPROM EMULATOR 1.0");
  Serial.println("READY");
}


void next_page() {
  if ((page % 2) == 0)
    page++;
  else {
    if ((qty == 1) ||  // we don't care too much about the EP_CS1 -> CS2 bug
      ((qty == 2) && (eprom == E27C256)) ||
      ((qty == 4) && (eprom == E27C128)) )
      page++;
    else if (qty == 2) {
      if ( ((eprom == E27C128) && (page == 15)) ||
         ((eprom == E27C64) && (page == 7)) ||
         ((eprom == E27C32) && (page == 3)) ||
         ((eprom == E27C16) && (page == 1)) )
        page = 32;
      else if ( ((eprom == E27C128) && (page == 47)) ||
            ((eprom == E27C64) && (page == 39)) ||
            ((eprom == E27C32) && (page == 35)) ||
            ((eprom == E27C16) && (page == 33)) )
        page = 0;
      else
        page++;
    }
    else {  // qty == 4
      if ( ((eprom == E27C64) && (page == 7)) ||
         ((eprom == E27C32) && (page == 3)) ||
         ((eprom == E27C16) && (page == 1)) )
        // Bank 1L -> Bank 1H
        page = 16;
      else if ( ((eprom == E27C64) && (page == 23)) ||
            ((eprom == E27C32) && (page == 19)) ||
            ((eprom == E27C16) && (page == 17)) )
        // Bank 1H -> Bank 2L
        page = 32;
      else if ( ((eprom == E27C64) && (page == 39)) ||
            ((eprom == E27C32) && (page == 35)) ||
            ((eprom == E27C16) && (page == 33)) )
        // Bank 2L -> Bank 2H
        page = 48;
      else if ( ((eprom == E27C64) && (page == 55)) ||
            ((eprom == E27C32) && (page == 51)) ||
            ((eprom == E27C16) && (page == 49)) )
        // Bank 2H -> Bank 1L
        page = 0;
      else
        page++;
    }
  }
  page = page % 64;
  address = page * 1024;
}


void set_devsel() {
  /*
    control pins:
      bit0: A11
    bit1: A12
    bit2: A13

    bit3,4:
       0,0: A14 -> A14_SRAM                27C512x1, PGM
            A15 -> CS1 + !CS2
       1,0: A14 -> A14_SRAM                27C256x1, 27C256x2
            EP_CS1 -> !CS1 + CS2
       0 1: EP_CS1 ^ EP_CS3 -> A14_SRAM    27C128x4, 27C64x4, 27C32x4, 27C16x4
            EP_CS3 ^ EP_CS4 -> CS1 + !CS2
       1,1: 0 -> A14_SRAM                  27C128x2, 27C64x2, 27C32x2, 27C16x2
            EP_CS1 -> !CS1 + CS2           27C128x1, 27C64x1, 27C32x1, 27C16x1
   */
  if (mode == PGM) {
    // if we are in PGM mode, we need full control of A11->A14 + A15 to control SRAM CS1\CS2
    devsel = 0x07;
    digitalWrite(RESET, HIGH);
  }
  else {
    // set the A11, A12 & A13 activation pins
    switch (eprom) {
      case E27C16:
        devsel = 0x00;  // none
        break;
      case E27C32:
        devsel = 0x01;  // A11
        break;
      case E27C64:
        devsel = 0x03;  // A11 + A12
        break;
      case E27C128:
      case E27C256:
      case E27C512:
        devsel = 0x07;  // A11 + A12 + A13
        break;
      default:
        devsel = 0x00;
        break;
    }

    if (eprom <= E27C128) {
      if (qty == 4) {
        devsel |= 0x10;  // bit 4
      }
      else {
        devsel |= 0x18;  // bit 3
      }
    }
    else if (eprom == E27C256)
      devsel |= 0x08;      // bit 3
    // for E27C512, the 2 bits are 0
    digitalWrite(RESET, LOW);
  }

  SPI.transfer(devsel);
  toggle(LDDEVSEL);
 }


void toggle(byte pin) {
  digitalWrite(pin, HIGH);
  // tw being 18ns, no need for a wait here I suppose...
  digitalWrite(pin, LOW);
}


void upload_page() {
  byte addl, addh;
  address = page * 1024;
  addh = (byte)(address >> 8);
  for (byte i=0; i<4; i++) {
    SPI.transfer(addh + i);
    toggle(LDADDRH);

    for (unsigned int j=0; j<256; j++) {
      addl = (byte) j;
      SPI.transfer(addl);
      toggle(LDADDRL);

      SPI.transfer(buffer[i*256 + j]);
      toggle(LDDATA);
      toggle(WRITE);
    }
  }
  address += 1024;
}

static const
void clear_sram() {
	// TODO: find a way of using a De Bruijn sequence to fill the SRAM...

	SPI.transfer(0x00);
	toggle(LDDATA);
	for (unsigned int addh=0; addh<256; addh++) {
		SPI.transfer((byte)addh);
		toggle(LDADDRH);

		for (unsigned int addl=0; addl<256; addl++) {
			SPI.transfer((byte)addl);
			toggle(LDADDRL);

			toggle(WRITE);
		}
	}
}


//void serialEvent() {
void serial_loop() {

  while (Serial.available()) {
    //if (Serial.available()) {
    testmode = 0;

    if (rxmode == MCMD) {
      char inChar = (char)Serial.read();
    //Serial.print(inChar);
      inputBuffer += inChar;
      if (inChar == '\n') {
        cmd = true;
      }
    }
    else if (rxmode == MDATA) {
      buffer[received++] = (byte)Serial.read();
      if (received == 1024) {
        datapkt = true;
        break;
      }
    }
  }
}


void updateTotalSize() {
  if (eprom == EUNDEF)
    totalSize = 0;
  else
    totalSize = 2048 * eprom * qty;
}

static const char cmdHelp[] PROGMEM = {
  "== Command set ==\n"
  "HELP: This help message\n"
  "CLR: Clear the SRAM\n"
  "ID?: Show firmware version\n"
  "MODEL?: Get the EPROM model currently selected\n"
  "MODEL <model>: Set the current EPROM model (2732 to 27512)\n"
  "QTY?: Get the number of EPROMs (1 to 4, 27256: 1 or 2, 27512: 1)\n"
  "QTY <n>: Set number of EPROMs (1 to 4, 27256: 1 or 2, 27512: 1)\n"
  "DATA: Load the data block; expects a properly sized data block following\n"
  "RUN: Enter the EPROM emulation mode\n"
  "== Test Modes ==\n"
  "TST ADDH: ADDH Shift register (U5) test mode\n"
  "TST ADDL: ADDL Shift register (U4) test mode\n"
  "TST DATA: DATA Shift register (U3) test mode\n"
  "TST LDEV: DEVSEL Shift register (U7) test mode\n"
  "TST WRIT: Write to SRAM test mode\n"
};


/***** Show help message *****/
void help_h(char *params) {
  char c;
  char token[20];
  int i;

  i = 0;
  for (unsigned int k = 0; k < strlen_P(cmdHelp); k++) {
    c = pgm_read_byte_near(cmdHelp + k);

    if ((params == NULL) && (i==0) && (c == '='))
      // a "title" line, print it (if no params)
      i = 255;

    if (i < 20) {
      if(c == ':') {
        token[i] = 0;
        if((params == NULL) || (strcmp(token, params) == 0)) {
          Serial.print(token);
          Serial.print(c);
          Serial.print('\t');
          i = 255; // means we need to print until \n
        }
      } else {
        token[i] = c;
        i++;
      }
    }
    else if (i == 255) {
      Serial.print(c);
    }
    if (c == '\n') {
      i = 0;
    }
  }
}


void loop() {
	//Serial.println("loop");
	serial_loop();
	//delay(1);
	if (testmode == 1) {
		SPI.transfer(test_val);
		toggle(testreg);
		test_val+=step;
	}
	else if (testmode == 2) {
		Serial.print("WRITE PAGE:");
		Serial.println(page);
		upload_page();
		page++;
		if (page >= 64) page = 0;
	}
	else if (datapkt) {
		datapkt = false;
		uint32_t crc = CRC32::calculate(buffer, 1024);

		Serial.print("PAGE:");
		Serial.print(page);
		Serial.print(" ADDRESS:");
		Serial.print(address, HEX);
		Serial.print(" CRC:");
		Serial.println(crc, HEX);

		upload_page();
		next_page();

		page_received++;
		received = 0;

		if (page_received >= (2*eprom*qty)) {
			rxmode = MCMD;
			Serial.println("DONE");
		}
	}
	else if (cmd) {
		inputBuffer.trim();
		inputBuffer.toUpperCase();
		if (inputBuffer == "HELP") {
			help_h(NULL);
			cmd = false;
			inputBuffer = "";
		}
		else if (inputBuffer == "RUN") {
			mode = SIMU;
			set_devsel();
		}
		else {
			mode = PGM;
			set_devsel();
			if (inputBuffer == "ID?") {
				Serial.println("EPROM EMULATOR 1.0");
			}
			else if (inputBuffer == "MODEL?") {
				switch (eprom) {
					case E27C16:
						Serial.println("27C16");
						break;
					case E27C32:
						Serial.println("27C32");
						break;
					case E27C64:
						Serial.println("27C64");
						break;
					case E27C128:
						Serial.println("27C128");
						break;
					case E27C256:
						Serial.println("27C256");
						break;
					case E27C512:
						Serial.println("27C512");
						break;
					default:
						Serial.println("UNDEF");
						break;
				}
			}
			else if (inputBuffer == "QTY?") {
				Serial.println(qty);
			}
			else if (inputBuffer.startsWith("QTY")) {
				int newq;
				inputBuffer = inputBuffer.substring(3);
				inputBuffer.trim();
				newq = inputBuffer.toInt();
				Serial.println(newq);
				if ((newq != 1) && (newq != 2) && (newq != 4))
					Serial.println("KO");
				else if ((newq == 4) && (eprom > E27C128))
					Serial.println("KO");
				else if ((newq == 2) && (eprom > E27C256))
					Serial.println("KO");
				else {
					qty = newq;
					updateTotalSize();
					Serial.println("OK");
				}
			}
			else if (inputBuffer.startsWith("MODEL")) {
				inputBuffer = inputBuffer.substring(5);
				inputBuffer.trim();
				if (inputBuffer == "27C16")
					eprom = E27C16;
				else if (inputBuffer == "27C32")
					eprom = E27C32;
				else if (inputBuffer == "27C64")
					eprom = E27C64;
				else if (inputBuffer == "27C128")
					eprom = E27C128;
				else if (inputBuffer == "27C256")
					eprom = E27C256;
				else if (inputBuffer == "27C512")
					eprom = E27C512;
				else
					eprom = EUNDEF;
				qty = 1;
				if (eprom == EUNDEF)
					Serial.println("KO");
				else
					Serial.println("OK");
				updateTotalSize();
			}
			else if (inputBuffer == "DATA") {
				if (eprom == EUNDEF) {
					Serial.println("EPROM CFG UNSET");
				}
				else {
					rxmode = MDATA;
					if ((eprom != E27C512) && (devsel ^ 0x08)) // if bit 3 is set, EP_CS1 -> CS2
						page = 32;      // => buggy hardware
					else
						page = 0;
					page_received = 0;
					received = 0;
					address = page * 1024;
					Serial.println("OK");
				}
			}
			else if (inputBuffer == "CLR") {
				clear_sram();
				Serial.println("OK");
			}
			else if (inputBuffer.startsWith("TST")) {
				inputBuffer = inputBuffer.substring(3);
				inputBuffer.trim();
				testmode = 1;

				if (inputBuffer.startsWith("ADDH")) {
					testreg = LDADDRH;
				} else if (inputBuffer.startsWith("ADDL")) {
					testreg = LDADDRL;
				} else if (inputBuffer.startsWith("DATA")) {
					testreg = LDDATA;
				} else if (inputBuffer.startsWith("LDEV")) {
					testreg = LDDEVSEL;
				} else if (inputBuffer.startsWith("WRIT")) {
					testmode = 2;
				} else {
					Serial.println("INVALID TEST MODE ");
					testmode = 0;
				}

				if (testmode) {
					inputBuffer = inputBuffer.substring(4);
					inputBuffer.trim();
					step = inputBuffer.toInt();
					Serial.print("TEST MODE ");
					if (testmode == 1) {
						switch(testreg) {
							case LDADDRH:
								Serial.print("ADDRH  ");
								break;
							case LDADDRL:
								Serial.print("ADDRL  ");
								break;
							case LDDATA:
								Serial.print("DATA   ");
								break;
							case LDDEVSEL:
								Serial.print("DEVSEL ");
								break;
						}
						Serial.print("STEP: ");
					}
					else {
						Serial.print("WRITE  ");
						for (int i=0; i<1024; i++) buffer[i] = ((i+step)%256);
						Serial.print("START: ");
					}

					Serial.print(step);
					Serial.println();
				}
			}
			else {
				Serial.println("INVALID CMD");
			}
			inputBuffer = "";
			cmd = false;
		}
	}
}
