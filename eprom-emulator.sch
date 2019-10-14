EESchema Schematic File Version 4
LIBS:eprom-emulator-cache
EELAYER 26 0
EELAYER END
$Descr A4 11693 8268
encoding utf-8
Sheet 1 1
Title ""
Date ""
Rev ""
Comp ""
Comment1 ""
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L 74xx:74HC595 U3
U 1 1 5D800139
P 2950 1350
F 0 "U3" H 2950 1100 50  0000 C CNN
F 1 "74HC595" H 3200 650 50  0000 C CNN
F 2 "Package_SO:SOIC-16_3.9x9.9mm_P1.27mm" H 2950 1350 50  0001 C CNN
F 3 "http://www.ti.com/lit/ds/symlink/sn74hc595.pdf" H 2950 1350 50  0001 C CNN
	1    2950 1350
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC595 U4
U 1 1 5D800227
P 2950 3000
F 0 "U4" H 2900 2750 50  0000 C CNN
F 1 "74HC595" H 3200 2300 50  0000 C CNN
F 2 "Package_SO:SOIC-16_3.9x9.9mm_P1.27mm" H 2950 3000 50  0001 C CNN
F 3 "http://www.ti.com/lit/ds/symlink/sn74hc595.pdf" H 2950 3000 50  0001 C CNN
	1    2950 3000
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC595 U5
U 1 1 5D800269
P 2950 4550
F 0 "U5" H 2950 4300 50  0000 C CNN
F 1 "74HC595" H 3200 3850 50  0000 C CNN
F 2 "Package_SO:SOIC-16_3.9x9.9mm_P1.27mm" H 2950 4550 50  0001 C CNN
F 3 "http://www.ti.com/lit/ds/symlink/sn74hc595.pdf" H 2950 4550 50  0001 C CNN
	1    2950 4550
	1    0    0    -1  
$EndComp
$Comp
L Gekkio_Memory_RAM:IS62C256AL-xxT U6
U 1 1 5D8004B8
P 4850 4000
F 0 "U6" H 4850 3500 50  0000 C CNN
F 1 "IS62C256AL-xxT" H 5200 3100 50  0000 C CNN
F 2 "Package_SO:SOIC-28W_7.5x17.9mm_P1.27mm" H 4850 2650 50  0001 C CNN
F 3 "http://www.issi.com/WW/pdf/61C256AL.pdf" H 4650 3800 50  0001 C CNN
	1    4850 4000
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HCT541 U8
U 1 1 5D8007A1
P 6600 1500
F 0 "U8" H 6600 1200 50  0000 C CNN
F 1 "74HCT541" H 6850 800 50  0000 C CNN
F 2 "Package_SO:SO-20_12.8x7.5mm_P1.27mm" H 6600 1500 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74HCT541" H 6600 1500 50  0001 C CNN
	1    6600 1500
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HCT541 U9
U 1 1 5D800863
P 6600 3400
F 0 "U9" H 6600 3150 50  0000 C CNN
F 1 "74HCT541" H 6850 2700 50  0000 C CNN
F 2 "Package_SO:SO-20_12.8x7.5mm_P1.27mm" H 6600 3400 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74HCT541" H 6600 3400 50  0001 C CNN
	1    6600 3400
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HCT541 U10
U 1 1 5D8008CA
P 6600 5250
F 0 "U10" H 6600 5000 50  0000 C CNN
F 1 "74HCT541" H 6850 4550 50  0000 C CNN
F 2 "Package_SO:SO-20_12.8x7.5mm_P1.27mm" H 6600 5250 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74HCT541" H 6600 5250 50  0001 C CNN
	1    6600 5250
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC04 U2
U 1 1 5D8009C2
P 1200 2250
F 0 "U2" H 1150 2250 50  0000 C CNN
F 1 "74HC04" H 1350 2350 50  0000 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 1200 2250 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 1200 2250 50  0001 C CNN
	1    1200 2250
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC04 U2
U 2 1 5D800A88
P 1500 2750
F 0 "U2" H 1450 2750 50  0000 C CNN
F 1 "74HC04" H 1500 2976 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 1500 2750 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 1500 2750 50  0001 C CNN
	2    1500 2750
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74LS08 U1
U 1 1 5D800CF5
P 4250 5300
F 0 "U1" H 4250 5300 50  0000 C CNN
F 1 "74LS08" H 4250 5534 50  0000 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4250 5300 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS08" H 4250 5300 50  0001 C CNN
	1    4250 5300
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74LS08 U1
U 2 1 5D800DBD
P 4250 5650
F 0 "U1" H 4250 5650 50  0000 C CNN
F 1 "74LS08" H 4250 5884 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4250 5650 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS08" H 4250 5650 50  0001 C CNN
	2    4250 5650
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74LS08 U1
U 3 1 5D800E76
P 4250 6000
F 0 "U1" H 4250 6000 50  0000 C CNN
F 1 "74LS08" H 4250 6234 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4250 6000 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS08" H 4250 6000 50  0001 C CNN
	3    4250 6000
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74LS08 U1
U 4 1 5D800F2E
P 4600 6350
F 0 "U1" H 4600 6350 50  0000 C CNN
F 1 "74LS08" H 4600 6584 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4600 6350 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS08" H 4600 6350 50  0001 C CNN
	4    4600 6350
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74LS08 U1
U 5 1 5D800FDD
P 10550 2950
F 0 "U1" H 10500 2950 50  0000 L CNN
F 1 "74LS08" H 10600 2600 50  0000 L CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 10550 2950 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS08" H 10550 2950 50  0001 C CNN
	5    10550 2950
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC04 U2
U 7 1 5D80116D
P 10550 1400
F 0 "U2" H 10500 1400 50  0000 L CNN
F 1 "74HC04" H 10600 1050 50  0000 L CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 10550 1400 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 10550 1400 50  0001 C CNN
	7    10550 1400
	1    0    0    -1  
$EndComp
Text GLabel 3350 950  2    50   BiDi ~ 0
D0
Text GLabel 3350 1050 2    50   BiDi ~ 0
D1
Text GLabel 3350 1150 2    50   BiDi ~ 0
D2
Text GLabel 3350 1250 2    50   BiDi ~ 0
D3
Text GLabel 3350 1350 2    50   BiDi ~ 0
D4
Text GLabel 3350 1450 2    50   BiDi ~ 0
D5
Text GLabel 3350 1550 2    50   BiDi ~ 0
D6
Text GLabel 3350 1650 2    50   BiDi ~ 0
D7
Text GLabel 5350 3300 2    50   BiDi ~ 0
D0
Text GLabel 5350 3400 2    50   BiDi ~ 0
D1
Text GLabel 5350 3500 2    50   BiDi ~ 0
D2
Text GLabel 5350 3600 2    50   BiDi ~ 0
D3
Text GLabel 5350 3700 2    50   BiDi ~ 0
D4
Text GLabel 5350 3800 2    50   BiDi ~ 0
D5
Text GLabel 5350 3900 2    50   BiDi ~ 0
D6
Text GLabel 5350 4000 2    50   BiDi ~ 0
D7
Text GLabel 4350 3300 0    50   Input ~ 0
A0
Text GLabel 4350 3400 0    50   Input ~ 0
A1
Text GLabel 4350 3500 0    50   Input ~ 0
A2
Text GLabel 4350 3600 0    50   Input ~ 0
A3
Text GLabel 4350 3700 0    50   Input ~ 0
A4
Text GLabel 4350 3800 0    50   Input ~ 0
A5
Text GLabel 4350 3900 0    50   Input ~ 0
A6
Text GLabel 4350 4000 0    50   Input ~ 0
A7
Text GLabel 4350 4100 0    50   Input ~ 0
A8
Text GLabel 4350 4200 0    50   Input ~ 0
A9
Text GLabel 4350 4300 0    50   Input ~ 0
A10
Text GLabel 4350 4400 0    50   Input ~ 0
RAM_A11
Text GLabel 4350 4500 0    50   Input ~ 0
RAM_A12
Text GLabel 4350 4600 0    50   Input ~ 0
RAM_A13
Text GLabel 4350 4700 0    50   Input ~ 0
RAM_A14
Text GLabel 6100 1000 0    50   Input ~ 0
D0
Text GLabel 6100 1100 0    50   Input ~ 0
D1
Text GLabel 6100 1200 0    50   Input ~ 0
D2
Text GLabel 6100 1300 0    50   Input ~ 0
D3
Text GLabel 6100 1400 0    50   Input ~ 0
D4
Text GLabel 6100 1500 0    50   Input ~ 0
D5
Text GLabel 6100 1600 0    50   Input ~ 0
D6
Text GLabel 6100 1700 0    50   Input ~ 0
D7
Text GLabel 7100 1000 2    50   3State ~ 0
EP_D0
Text GLabel 7100 1100 2    50   3State ~ 0
EP_D1
Text GLabel 7100 1200 2    50   3State ~ 0
EP_D2
Text GLabel 7100 1300 2    50   3State ~ 0
EP_D3
Text GLabel 7100 1400 2    50   3State ~ 0
EP_D4
Text GLabel 7100 1500 2    50   3State ~ 0
EP_D5
Text GLabel 7100 1600 2    50   3State ~ 0
EP_D6
Text GLabel 7100 1700 2    50   3State ~ 0
EP_D7
Text GLabel 7100 2900 2    50   3State ~ 0
A0
Text GLabel 7100 3000 2    50   3State ~ 0
A1
Text GLabel 7100 3100 2    50   3State ~ 0
A2
Text GLabel 7100 3200 2    50   3State ~ 0
A3
Text GLabel 7100 3300 2    50   3State ~ 0
A4
Text GLabel 7100 3400 2    50   3State ~ 0
A5
Text GLabel 7100 3500 2    50   3State ~ 0
A6
Text GLabel 7100 3600 2    50   3State ~ 0
A7
Text GLabel 7100 4750 2    50   3State ~ 0
A8
Text GLabel 7100 4850 2    50   3State ~ 0
A9
Text GLabel 7100 4950 2    50   3State ~ 0
A10
Text GLabel 7100 5050 2    50   3State ~ 0
A11
Text GLabel 7100 5150 2    50   3State ~ 0
A12
Text GLabel 7100 5250 2    50   3State ~ 0
A13
Text GLabel 7100 5350 2    50   3State ~ 0
A14
Text GLabel 7100 5450 2    50   3State ~ 0
A15
Text GLabel 6100 2900 0    50   Input ~ 0
EP_A0
Text GLabel 6100 3000 0    50   Input ~ 0
EP_A1
Text GLabel 6100 3100 0    50   Input ~ 0
EP_A2
Text GLabel 6100 3200 0    50   Input ~ 0
EP_A3
Text GLabel 6100 3300 0    50   Input ~ 0
EP_A4
Text GLabel 6100 3400 0    50   Input ~ 0
EP_A5
Text GLabel 6100 3500 0    50   Input ~ 0
EP_A6
Text GLabel 6100 3600 0    50   Input ~ 0
EP_A7
Text GLabel 6100 4750 0    50   Input ~ 0
EP_A8
Text GLabel 6100 4850 0    50   Input ~ 0
EP_A9
Text GLabel 6100 4950 0    50   Input ~ 0
EP_A10
Text GLabel 6100 5050 0    50   Input ~ 0
EP_A11
Text GLabel 6100 5150 0    50   Input ~ 0
EP_A12
Text GLabel 6100 5250 0    50   Input ~ 0
EP_A13
Text GLabel 6100 5350 0    50   Input ~ 0
EP_A14
Text GLabel 6100 5450 0    50   Input ~ 0
EP_A15
$Comp
L power:+5V #PWR019
U 1 1 5D808C0D
P 6600 4450
F 0 "#PWR019" H 6600 4300 50  0001 C CNN
F 1 "+5V" H 6450 4450 50  0000 C CNN
F 2 "" H 6600 4450 50  0001 C CNN
F 3 "" H 6600 4450 50  0001 C CNN
	1    6600 4450
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR017
U 1 1 5D808CE3
P 6600 2600
F 0 "#PWR017" H 6600 2450 50  0001 C CNN
F 1 "+5V" H 6450 2650 50  0000 C CNN
F 2 "" H 6600 2600 50  0001 C CNN
F 3 "" H 6600 2600 50  0001 C CNN
	1    6600 2600
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR015
U 1 1 5D808D5F
P 6600 700
F 0 "#PWR015" H 6600 550 50  0001 C CNN
F 1 "+5V" H 6615 873 50  0000 C CNN
F 2 "" H 6600 700 50  0001 C CNN
F 3 "" H 6600 700 50  0001 C CNN
	1    6600 700 
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR013
U 1 1 5D808DB7
P 4850 3000
F 0 "#PWR013" H 4850 2850 50  0001 C CNN
F 1 "+5V" H 5000 3000 50  0000 C CNN
F 2 "" H 4850 3000 50  0001 C CNN
F 3 "" H 4850 3000 50  0001 C CNN
	1    4850 3000
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR03
U 1 1 5D808E9D
P 2950 750
F 0 "#PWR03" H 2950 600 50  0001 C CNN
F 1 "+5V" H 2965 923 50  0000 C CNN
F 2 "" H 2950 750 50  0001 C CNN
F 3 "" H 2950 750 50  0001 C CNN
	1    2950 750 
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR05
U 1 1 5D808EF5
P 2950 2400
F 0 "#PWR05" H 2950 2250 50  0001 C CNN
F 1 "+5V" H 2965 2573 50  0001 C CNN
F 2 "" H 2950 2400 50  0001 C CNN
F 3 "" H 2950 2400 50  0001 C CNN
	1    2950 2400
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR021
U 1 1 5D808F7F
P 10550 850
F 0 "#PWR021" H 10550 700 50  0001 C CNN
F 1 "+5V" H 10565 1023 50  0000 C CNN
F 2 "" H 10550 850 50  0001 C CNN
F 3 "" H 10550 850 50  0001 C CNN
	1    10550 850 
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR023
U 1 1 5D809079
P 10550 2450
F 0 "#PWR023" H 10550 2300 50  0001 C CNN
F 1 "+5V" H 10565 2623 50  0000 C CNN
F 2 "" H 10550 2450 50  0001 C CNN
F 3 "" H 10550 2450 50  0001 C CNN
	1    10550 2450
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR024
U 1 1 5D8090FB
P 10550 3450
F 0 "#PWR024" H 10550 3200 50  0001 C CNN
F 1 "GND" H 10555 3277 50  0000 C CNN
F 2 "" H 10550 3450 50  0001 C CNN
F 3 "" H 10550 3450 50  0001 C CNN
	1    10550 3450
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR08
U 1 1 5D809153
P 2950 5250
F 0 "#PWR08" H 2950 5000 50  0001 C CNN
F 1 "GND" H 2850 5150 50  0001 C CNN
F 2 "" H 2950 5250 50  0001 C CNN
F 3 "" H 2950 5250 50  0001 C CNN
	1    2950 5250
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR06
U 1 1 5D8091AB
P 2950 3700
F 0 "#PWR06" H 2950 3450 50  0001 C CNN
F 1 "GND" H 2955 3527 50  0001 C CNN
F 2 "" H 2950 3700 50  0001 C CNN
F 3 "" H 2950 3700 50  0001 C CNN
	1    2950 3700
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR020
U 1 1 5D80925B
P 6600 6150
F 0 "#PWR020" H 6600 5900 50  0001 C CNN
F 1 "GND" H 6605 5977 50  0000 C CNN
F 2 "" H 6600 6150 50  0001 C CNN
F 3 "" H 6600 6150 50  0001 C CNN
	1    6600 6150
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR018
U 1 1 5D8092B3
P 6600 4200
F 0 "#PWR018" H 6600 3950 50  0001 C CNN
F 1 "GND" H 6500 4200 50  0000 C CNN
F 2 "" H 6600 4200 50  0001 C CNN
F 3 "" H 6600 4200 50  0001 C CNN
	1    6600 4200
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR04
U 1 1 5D809365
P 2950 2050
F 0 "#PWR04" H 2950 1800 50  0001 C CNN
F 1 "GND" H 2955 1877 50  0001 C CNN
F 2 "" H 2950 2050 50  0001 C CNN
F 3 "" H 2950 2050 50  0001 C CNN
	1    2950 2050
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR022
U 1 1 5D8093BD
P 10550 1950
F 0 "#PWR022" H 10550 1700 50  0001 C CNN
F 1 "GND" H 10555 1777 50  0000 C CNN
F 2 "" H 10550 1950 50  0001 C CNN
F 3 "" H 10550 1950 50  0001 C CNN
	1    10550 1950
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR014
U 1 1 5D809415
P 4850 5000
F 0 "#PWR014" H 4850 4750 50  0001 C CNN
F 1 "GND" H 4855 4827 50  0000 C CNN
F 2 "" H 4850 5000 50  0001 C CNN
F 3 "" H 4850 5000 50  0001 C CNN
	1    4850 5000
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR016
U 1 1 5D80946D
P 6600 2300
F 0 "#PWR016" H 6600 2050 50  0001 C CNN
F 1 "GND" H 6450 2250 50  0000 C CNN
F 2 "" H 6600 2300 50  0001 C CNN
F 3 "" H 6600 2300 50  0001 C CNN
	1    6600 2300
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC04 U2
U 3 1 5D80975B
P 1200 3150
F 0 "U2" H 1150 3150 50  0000 C CNN
F 1 "74HC04" H 1200 3376 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 1200 3150 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 1200 3150 50  0001 C CNN
	3    1200 3150
	1    0    0    -1  
$EndComp
Text GLabel 900  3150 0    50   Input ~ 0
WRITE
Text GLabel 1500 3150 2    50   Output ~ 0
WE-
Text GLabel 5350 4300 2    50   Input ~ 0
WE-
$Comp
L Gekkio_Memory_RAM:IS62C256AL-xxT U11
U 1 1 5D80B3DE
P 4850 1700
F 0 "U11" H 4850 1250 50  0000 C CNN
F 1 "IS62C256AL-xxT" H 5250 800 50  0000 C CNN
F 2 "Package_SO:SOIC-28W_7.5x17.9mm_P1.27mm" H 4850 350 50  0001 C CNN
F 3 "http://www.issi.com/WW/pdf/61C256AL.pdf" H 4650 1500 50  0001 C CNN
	1    4850 1700
	1    0    0    -1  
$EndComp
Text GLabel 5350 1000 2    50   BiDi ~ 0
D0
Text GLabel 5350 1100 2    50   BiDi ~ 0
D1
Text GLabel 5350 1200 2    50   BiDi ~ 0
D2
Text GLabel 5350 1300 2    50   BiDi ~ 0
D3
Text GLabel 5350 1400 2    50   BiDi ~ 0
D4
Text GLabel 5350 1500 2    50   BiDi ~ 0
D5
Text GLabel 5350 1600 2    50   BiDi ~ 0
D6
Text GLabel 5350 1700 2    50   BiDi ~ 0
D7
Text GLabel 4350 1000 0    50   Input ~ 0
A0
Text GLabel 4350 1100 0    50   Input ~ 0
A1
Text GLabel 4350 1200 0    50   Input ~ 0
A2
Text GLabel 4350 1300 0    50   Input ~ 0
A3
Text GLabel 4350 1400 0    50   Input ~ 0
A4
Text GLabel 4350 1500 0    50   Input ~ 0
A5
Text GLabel 4350 1600 0    50   Input ~ 0
A6
Text GLabel 4350 1700 0    50   Input ~ 0
A7
Text GLabel 4350 1800 0    50   Input ~ 0
A8
Text GLabel 4350 1900 0    50   Input ~ 0
A9
Text GLabel 4350 2000 0    50   Input ~ 0
A10
Text GLabel 4350 2100 0    50   Input ~ 0
RAM_A11
Text GLabel 4350 2200 0    50   Input ~ 0
RAM_A12
Text GLabel 4350 2300 0    50   Input ~ 0
RAM_A13
Text GLabel 4350 2400 0    50   Input ~ 0
RAM_A14
$Comp
L power:+5V #PWR011
U 1 1 5D80B3FC
P 4850 700
F 0 "#PWR011" H 4850 550 50  0001 C CNN
F 1 "+5V" H 5000 700 50  0000 C CNN
F 2 "" H 4850 700 50  0001 C CNN
F 3 "" H 4850 700 50  0001 C CNN
	1    4850 700 
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR012
U 1 1 5D80B402
P 4850 2700
F 0 "#PWR012" H 4850 2450 50  0001 C CNN
F 1 "GND" H 4650 2700 50  0000 C CNN
F 2 "" H 4850 2700 50  0001 C CNN
F 3 "" H 4850 2700 50  0001 C CNN
	1    4850 2700
	1    0    0    -1  
$EndComp
Text GLabel 5350 2000 2    50   Input ~ 0
WE-
$Comp
L power:GND #PWR010
U 1 1 5D80BB94
P 2950 7300
F 0 "#PWR010" H 2950 7050 50  0001 C CNN
F 1 "GND" H 2800 7250 50  0001 C CNN
F 2 "" H 2950 7300 50  0001 C CNN
F 3 "" H 2950 7300 50  0001 C CNN
	1    2950 7300
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR09
U 1 1 5D80BC79
P 2950 6000
F 0 "#PWR09" H 2950 5850 50  0001 C CNN
F 1 "+5V" H 2850 6050 50  0001 C CNN
F 2 "" H 2950 6000 50  0001 C CNN
F 3 "" H 2950 6000 50  0001 C CNN
	1    2950 6000
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR07
U 1 1 5D80BD9F
P 2950 3950
F 0 "#PWR07" H 2950 3800 50  0001 C CNN
F 1 "+5V" H 2965 4123 50  0001 C CNN
F 2 "" H 2950 3950 50  0001 C CNN
F 3 "" H 2950 3950 50  0001 C CNN
	1    2950 3950
	1    0    0    -1  
$EndComp
Text GLabel 900  950  0    50   Input ~ 0
SDA
Wire Wire Line
	2350 1150 2350 2800
Text GLabel 900  1150 0    50   Input ~ 0
SCL
Wire Wire Line
	900  1150 2350 1150
Text GLabel 900  1350 0    50   Input ~ 0
LDATA
Text GLabel 900  1550 0    50   Input ~ 0
LADDRL
Text GLabel 900  1750 0    50   Input ~ 0
LADDRH
Text GLabel 900  1950 0    50   Input ~ 0
LDEVSEL
Connection ~ 2350 1150
Wire Wire Line
	2400 1350 2400 1450
Wire Wire Line
	900  1550 2250 1550
Wire Wire Line
	2250 1550 2250 3100
Wire Wire Line
	900  1750 2200 1750
Wire Wire Line
	2200 1750 2200 4650
Wire Wire Line
	900  1950 2150 1950
Wire Wire Line
	2150 1950 2150 6700
Wire Wire Line
	2400 1550 2400 2500
Text GLabel 900  2250 0    50   Input ~ 0
RESET
Wire Wire Line
	1500 2250 1600 2250
Wire Wire Line
	1600 2250 1600 2500
Wire Wire Line
	1600 2500 1100 2500
Wire Wire Line
	1100 2500 1100 2750
Wire Wire Line
	1100 2750 1200 2750
Text GLabel 1800 2750 2    50   Output ~ 0
RST
Wire Wire Line
	2350 1150 2550 1150
Wire Wire Line
	2400 1550 2550 1550
Wire Wire Line
	2300 2600 2550 2600
Wire Wire Line
	2350 2800 2550 2800
Wire Wire Line
	2400 3200 2550 3200
Wire Wire Line
	2300 4150 2550 4150
Wire Wire Line
	2350 4350 2550 4350
Wire Wire Line
	2200 4650 2550 4650
Wire Wire Line
	2400 4750 2550 4750
Wire Wire Line
	2300 6200 2550 6200
Wire Wire Line
	2350 6400 2550 6400
$Comp
L power:GND #PWR02
U 1 1 5D81A29D
P 2450 6900
F 0 "#PWR02" H 2450 6650 50  0001 C CNN
F 1 "GND" H 2455 6727 50  0000 C CNN
F 2 "" H 2450 6900 50  0001 C CNN
F 3 "" H 2450 6900 50  0001 C CNN
	1    2450 6900
	1    0    0    -1  
$EndComp
Wire Wire Line
	2550 6800 2450 6800
Wire Wire Line
	2450 6800 2450 6900
Wire Wire Line
	2550 1250 2450 1250
Wire Wire Line
	2450 1250 2450 2900
Wire Wire Line
	2450 2900 2550 2900
Wire Wire Line
	2450 4450 2550 4450
Wire Wire Line
	2450 6500 2550 6500
Wire Wire Line
	2400 1450 2550 1450
Wire Wire Line
	2300 950  2550 950 
Wire Wire Line
	900  950  2300 950 
Connection ~ 2300 950 
Wire Wire Line
	2300 950  2300 2600
Wire Wire Line
	900  1350 2400 1350
$Comp
L power:+5V #PWR01
U 1 1 5D81F5C7
P 2450 1100
F 0 "#PWR01" H 2450 950 50  0001 C CNN
F 1 "+5V" H 2550 1150 50  0000 C CNN
F 2 "" H 2450 1100 50  0001 C CNN
F 3 "" H 2450 1100 50  0001 C CNN
	1    2450 1100
	1    0    0    -1  
$EndComp
Wire Wire Line
	2450 1100 2450 1250
Connection ~ 2450 1250
Text GLabel 3350 2600 2    50   3State ~ 0
A0
Text GLabel 3350 2700 2    50   3State ~ 0
A1
Text GLabel 3350 2800 2    50   3State ~ 0
A2
Text GLabel 3350 2900 2    50   3State ~ 0
A3
Text GLabel 3350 3000 2    50   3State ~ 0
A4
Text GLabel 3350 3100 2    50   3State ~ 0
A5
Text GLabel 3350 3200 2    50   3State ~ 0
A6
Text GLabel 3350 3300 2    50   3State ~ 0
A7
Text GLabel 3350 4150 2    50   3State ~ 0
A8
Text GLabel 3350 4250 2    50   3State ~ 0
A9
Text GLabel 3350 4350 2    50   3State ~ 0
A10
Text GLabel 3350 4450 2    50   3State ~ 0
A11
Text GLabel 3350 4550 2    50   3State ~ 0
A12
Text GLabel 3350 4650 2    50   3State ~ 0
A13
Text GLabel 3350 4750 2    50   3State ~ 0
A14
Text GLabel 3350 4850 2    50   3State ~ 0
A15
Text GLabel 3950 5400 0    50   Input ~ 0
A11
Text GLabel 3950 5750 0    50   Input ~ 0
A12
Text GLabel 3950 6100 0    50   Input ~ 0
A13
Text GLabel 6650 7000 2    50   Output ~ 0
CS1-
Text GLabel 5350 2100 2    50   Input ~ 0
CS1-
Text GLabel 5350 4400 2    50   Input ~ 0
CS2-
Text GLabel 4700 5300 2    50   Output ~ 0
RAM_A11
Text GLabel 4700 5400 2    50   Output ~ 0
RAM_A12
Text GLabel 4700 5500 2    50   Output ~ 0
RAM_A13
Wire Wire Line
	6100 3800 6100 3900
Wire Wire Line
	6100 5650 6100 5750
Text GLabel 6000 5650 0    50   Input ~ 0
RST
Text GLabel 6050 3800 0    50   Input ~ 0
RST
Wire Wire Line
	6100 3800 6050 3800
Connection ~ 6100 3800
Wire Wire Line
	6100 5650 6000 5650
Connection ~ 6100 5650
Text GLabel 5350 4200 2    50   Input ~ 0
RST
Text GLabel 5350 1900 2    50   Input ~ 0
RST
$Comp
L 74xx:74LS00 U12
U 5 1 5D8368D6
P 10550 4500
F 0 "U12" H 10450 4500 50  0000 L CNN
F 1 "74LS00" H 10600 4150 50  0000 L CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 10550 4500 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74ls00" H 10550 4500 50  0001 C CNN
	5    10550 4500
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR026
U 1 1 5D836A2D
P 10550 5000
F 0 "#PWR026" H 10550 4750 50  0001 C CNN
F 1 "GND" H 10555 4827 50  0000 C CNN
F 2 "" H 10550 5000 50  0001 C CNN
F 3 "" H 10550 5000 50  0001 C CNN
	1    10550 5000
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR025
U 1 1 5D836A95
P 10550 4000
F 0 "#PWR025" H 10550 3850 50  0001 C CNN
F 1 "+5V" H 10565 4173 50  0000 C CNN
F 2 "" H 10550 4000 50  0001 C CNN
F 3 "" H 10550 4000 50  0001 C CNN
	1    10550 4000
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C1
U 1 1 5D83B01C
P 7950 6150
F 0 "C1" H 7850 6200 50  0000 L CNN
F 1 "100nF" H 7700 6050 50  0000 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 7950 6150 50  0001 C CNN
F 3 "~" H 7950 6150 50  0001 C CNN
	1    7950 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C2
U 1 1 5D83B110
P 8150 6150
F 0 "C2" H 8050 6200 50  0000 L CNN
F 1 "100nF" H 8242 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 8150 6150 50  0001 C CNN
F 3 "~" H 8150 6150 50  0001 C CNN
	1    8150 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C3
U 1 1 5D83B1BD
P 8350 6150
F 0 "C3" H 8250 6200 50  0000 L CNN
F 1 "100nF" H 8442 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 8350 6150 50  0001 C CNN
F 3 "~" H 8350 6150 50  0001 C CNN
	1    8350 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C4
U 1 1 5D83B22D
P 8550 6150
F 0 "C4" H 8450 6200 50  0000 L CNN
F 1 "100nF" H 8642 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 8550 6150 50  0001 C CNN
F 3 "~" H 8550 6150 50  0001 C CNN
	1    8550 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C5
U 1 1 5D83B400
P 8750 6150
F 0 "C5" H 8650 6200 50  0000 L CNN
F 1 "100nF" H 8842 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 8750 6150 50  0001 C CNN
F 3 "~" H 8750 6150 50  0001 C CNN
	1    8750 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C6
U 1 1 5D83B407
P 8950 6150
F 0 "C6" H 8850 6200 50  0000 L CNN
F 1 "100nF" H 9042 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 8950 6150 50  0001 C CNN
F 3 "~" H 8950 6150 50  0001 C CNN
	1    8950 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C7
U 1 1 5D83B40E
P 9150 6150
F 0 "C7" H 9050 6200 50  0000 L CNN
F 1 "100nF" H 9242 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 9150 6150 50  0001 C CNN
F 3 "~" H 9150 6150 50  0001 C CNN
	1    9150 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C8
U 1 1 5D83B415
P 9350 6150
F 0 "C8" H 9250 6200 50  0000 L CNN
F 1 "100nF" H 9442 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 9350 6150 50  0001 C CNN
F 3 "~" H 9350 6150 50  0001 C CNN
	1    9350 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C9
U 1 1 5D83C778
P 9550 6150
F 0 "C9" H 9450 6200 50  0000 L CNN
F 1 "100nF" H 9642 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 9550 6150 50  0001 C CNN
F 3 "~" H 9550 6150 50  0001 C CNN
	1    9550 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C10
U 1 1 5D83C77F
P 9750 6150
F 0 "C10" H 9600 6200 50  0000 L CNN
F 1 "100nF" H 9842 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 9750 6150 50  0001 C CNN
F 3 "~" H 9750 6150 50  0001 C CNN
	1    9750 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C11
U 1 1 5D83C786
P 9950 6150
F 0 "C11" H 9800 6200 50  0000 L CNN
F 1 "100nF" H 10042 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 9950 6150 50  0001 C CNN
F 3 "~" H 9950 6150 50  0001 C CNN
	1    9950 6150
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C12
U 1 1 5D83C78D
P 10150 6150
F 0 "C12" H 10000 6200 50  0000 L CNN
F 1 "100nF" H 10242 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 10150 6150 50  0001 C CNN
F 3 "~" H 10150 6150 50  0001 C CNN
	1    10150 6150
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR027
U 1 1 5D83DAE7
P 7950 5850
F 0 "#PWR027" H 7950 5700 50  0001 C CNN
F 1 "+5V" H 8050 5850 50  0000 C CNN
F 2 "" H 7950 5850 50  0001 C CNN
F 3 "" H 7950 5850 50  0001 C CNN
	1    7950 5850
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR028
U 1 1 5D83DB73
P 7950 6400
F 0 "#PWR028" H 7950 6150 50  0001 C CNN
F 1 "GND" H 8050 6400 50  0000 C CNN
F 2 "" H 7950 6400 50  0001 C CNN
F 3 "" H 7950 6400 50  0001 C CNN
	1    7950 6400
	1    0    0    -1  
$EndComp
Wire Wire Line
	7950 6250 7950 6300
Wire Wire Line
	7950 6000 8150 6000
Wire Wire Line
	8150 6000 8150 6050
Wire Wire Line
	7950 6000 7950 6050
Wire Wire Line
	8150 6000 8350 6000
Wire Wire Line
	8350 6000 8350 6050
Connection ~ 8150 6000
Wire Wire Line
	8350 6000 8550 6000
Wire Wire Line
	8550 6000 8550 6050
Connection ~ 8350 6000
Wire Wire Line
	8550 6000 8750 6000
Wire Wire Line
	8750 6000 8750 6050
Connection ~ 8550 6000
Wire Wire Line
	8750 6000 8950 6000
Wire Wire Line
	8950 6000 8950 6050
Connection ~ 8750 6000
Wire Wire Line
	8950 6000 9150 6000
Wire Wire Line
	9150 6000 9150 6050
Connection ~ 8950 6000
Wire Wire Line
	9150 6000 9350 6000
Wire Wire Line
	9350 6000 9350 6050
Connection ~ 9150 6000
Wire Wire Line
	9350 6000 9550 6000
Wire Wire Line
	9550 6000 9550 6050
Connection ~ 9350 6000
Wire Wire Line
	9550 6000 9750 6000
Wire Wire Line
	9750 6000 9750 6050
Connection ~ 9550 6000
Wire Wire Line
	9750 6000 9950 6000
Wire Wire Line
	9950 6000 9950 6050
Connection ~ 9750 6000
Wire Wire Line
	9950 6000 10150 6000
Wire Wire Line
	10150 6000 10150 6050
Connection ~ 9950 6000
Wire Wire Line
	7950 6300 8150 6300
Wire Wire Line
	8150 6300 8150 6250
Connection ~ 7950 6300
Wire Wire Line
	7950 6300 7950 6400
Wire Wire Line
	8150 6300 8350 6300
Wire Wire Line
	8350 6300 8350 6250
Connection ~ 8150 6300
Wire Wire Line
	8350 6300 8550 6300
Wire Wire Line
	8550 6300 8550 6250
Connection ~ 8350 6300
Wire Wire Line
	8550 6300 8750 6300
Wire Wire Line
	8750 6300 8750 6250
Connection ~ 8550 6300
Wire Wire Line
	8750 6300 8950 6300
Wire Wire Line
	8950 6300 8950 6250
Connection ~ 8750 6300
Wire Wire Line
	8950 6300 9150 6300
Wire Wire Line
	9150 6300 9150 6250
Connection ~ 8950 6300
Wire Wire Line
	9150 6300 9350 6300
Wire Wire Line
	9350 6300 9350 6250
Connection ~ 9150 6300
Wire Wire Line
	9350 6300 9550 6300
Wire Wire Line
	9550 6300 9550 6250
Connection ~ 9350 6300
Wire Wire Line
	9550 6300 9750 6300
Wire Wire Line
	9750 6300 9750 6250
Connection ~ 9550 6300
Wire Wire Line
	9750 6300 9950 6300
Wire Wire Line
	9950 6300 9950 6250
Connection ~ 9750 6300
Wire Wire Line
	9950 6300 10150 6300
Wire Wire Line
	10150 6300 10150 6250
Connection ~ 9950 6300
$Comp
L Connector_Generic:Conn_02x17_Odd_Even J1
U 1 1 5D86EDBD
P 8650 1700
F 0 "J1" H 8700 2625 50  0000 C CNN
F 1 "Conn_02x17_Odd_Even" H 8700 2626 50  0001 C CNN
F 2 "Connector_IDC:IDC-Header_2x17_P2.54mm_Vertical" H 8650 1700 50  0001 C CNN
F 3 "~" H 8650 1700 50  0001 C CNN
	1    8650 1700
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR031
U 1 1 5D86EF8D
P 8450 900
F 0 "#PWR031" H 8450 650 50  0001 C CNN
F 1 "GND" V 8455 772 50  0000 R CNN
F 2 "" H 8450 900 50  0001 C CNN
F 3 "" H 8450 900 50  0001 C CNN
	1    8450 900 
	0    1    1    0   
$EndComp
Text GLabel 8450 1000 0    50   Input ~ 0
EP_D2
Text GLabel 8450 1100 0    50   Input ~ 0
EP_D1
Text GLabel 8450 1200 0    50   Input ~ 0
EP_D0
Text GLabel 8450 1300 0    50   Output ~ 0
EP_A0
Text GLabel 8450 1400 0    50   Output ~ 0
EP_A1
Text GLabel 8450 1500 0    50   Output ~ 0
EP_A2
Text GLabel 8450 1600 0    50   Output ~ 0
EP_A3
Text GLabel 8450 1700 0    50   Output ~ 0
EP_A4
Text GLabel 8450 1800 0    50   Output ~ 0
EP_A5
Text GLabel 8450 1900 0    50   Output ~ 0
EP_A6
Text GLabel 8450 2000 0    50   Output ~ 0
EP_A7
Text GLabel 8450 2100 0    50   Output ~ 0
EP_A12
Text GLabel 8450 2200 0    50   Output ~ 0
EP_A15
Text GLabel 8950 900  2    50   Input ~ 0
EP_D3
Text GLabel 8950 1000 2    50   Input ~ 0
EP_D4
Text GLabel 8950 1100 2    50   Input ~ 0
EP_D5
Text GLabel 8950 1200 2    50   Input ~ 0
EP_D6
Text GLabel 8950 1300 2    50   Input ~ 0
EP_D7
Text GLabel 9250 1400 2    50   Output ~ 0
EP_CS1-
Text GLabel 8950 1500 2    50   Output ~ 0
EP_A10
Text GLabel 8950 1600 2    50   Output ~ 0
EP_OE-
Text GLabel 8950 1700 2    50   Output ~ 0
EP_A11
Text GLabel 8950 1800 2    50   Output ~ 0
EP_A9
Text GLabel 8950 1900 2    50   Output ~ 0
EP_A8
Text GLabel 8950 2000 2    50   Output ~ 0
EP_A13
Text GLabel 8950 2100 2    50   Output ~ 0
EP_A14
NoConn ~ 8950 2200
NoConn ~ 8950 2300
NoConn ~ 8950 2400
NoConn ~ 8950 2500
NoConn ~ 8450 2500
NoConn ~ 8450 2300
NoConn ~ 8450 2400
$Comp
L Connector:Screw_Terminal_01x02 J2
U 1 1 5D8855FD
P 9900 5150
F 0 "J2" H 9979 5096 50  0000 L CNN
F 1 "Screw_Terminal_01x02" H 9980 5051 50  0001 L CNN
F 2 "TerminalBlock:TerminalBlock_bornier-2_P5.08mm" H 9900 5150 50  0001 C CNN
F 3 "~" H 9900 5150 50  0001 C CNN
	1    9900 5150
	1    0    0    -1  
$EndComp
$Comp
L Device:CP_Small C14
U 1 1 5D885778
P 8550 5350
F 0 "C14" H 8300 5350 50  0000 L CNN
F 1 "10µF" H 8300 5250 50  0000 L CNN
F 2 "Capacitor_THT:CP_Radial_D5.0mm_P2.50mm" H 8550 5350 50  0001 C CNN
F 3 "~" H 8550 5350 50  0001 C CNN
	1    8550 5350
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR029
U 1 1 5D885833
P 8550 5050
F 0 "#PWR029" H 8550 4900 50  0001 C CNN
F 1 "+5V" H 8565 5223 50  0000 C CNN
F 2 "" H 8550 5050 50  0001 C CNN
F 3 "" H 8550 5050 50  0001 C CNN
	1    8550 5050
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR030
U 1 1 5D8858C8
P 8550 5650
F 0 "#PWR030" H 8550 5400 50  0001 C CNN
F 1 "GND" H 8555 5477 50  0000 C CNN
F 2 "" H 8550 5650 50  0001 C CNN
F 3 "" H 8550 5650 50  0001 C CNN
	1    8550 5650
	1    0    0    -1  
$EndComp
NoConn ~ 3350 1850
NoConn ~ 3350 3500
NoConn ~ 3350 5050
Text GLabel 6100 1900 0    50   Input ~ 0
EP_OE-
Text GLabel 6100 2000 0    50   Input ~ 0
EP_CS-
NoConn ~ 3350 6700
NoConn ~ 3350 6800
NoConn ~ 3350 6900
NoConn ~ 3350 7100
Wire Wire Line
	2150 6700 2550 6700
Wire Wire Line
	7950 5850 7950 6000
Connection ~ 7950 6000
Wire Wire Line
	10550 850  10550 900 
Wire Wire Line
	10550 1950 10550 1900
Wire Wire Line
	6600 6050 6600 6150
Wire Wire Line
	2550 3100 2250 3100
$Comp
L Connector_Generic:Conn_01x10 J3
U 1 1 5D8CC14C
P 700 4800
F 0 "J3" H 700 4200 50  0000 C CNN
F 1 "Conn_01x09" H 1050 4350 50  0001 C CNN
F 2 "Connector_Hirose:Hirose_DF13-10P-1.25DSA_1x10_P1.25mm_Vertical" H 700 4800 50  0001 C CNN
F 3 "~" H 700 4800 50  0001 C CNN
	1    700  4800
	-1   0    0    1   
$EndComp
Text GLabel 900  4400 2    50   Output ~ 0
RESET
Text GLabel 900  4500 2    50   Output ~ 0
WRITE
Text GLabel 900  4600 2    50   Output ~ 0
LDEVSEL
Text GLabel 900  4700 2    50   Output ~ 0
LADDRH
Text GLabel 900  4800 2    50   Output ~ 0
LADDRL
Text GLabel 900  4900 2    50   Output ~ 0
LDATA
Text GLabel 900  5000 2    50   Output ~ 0
SCL
Text GLabel 900  5100 2    50   Output ~ 0
SDA
$Comp
L power:GND #PWR0101
U 1 1 5D8CD2FE
P 950 5300
F 0 "#PWR0101" H 950 5050 50  0001 C CNN
F 1 "GND" H 955 5127 50  0000 C CNN
F 2 "" H 950 5300 50  0001 C CNN
F 3 "" H 950 5300 50  0001 C CNN
	1    950  5300
	1    0    0    -1  
$EndComp
Wire Wire Line
	900  5200 950  5200
Wire Wire Line
	950  5200 950  5300
Wire Wire Line
	1600 2500 2400 2500
Connection ~ 1600 2500
Connection ~ 2400 2500
Wire Wire Line
	2400 2500 2400 3200
$Comp
L power:PWR_FLAG #FLG0101
U 1 1 5D8DFD09
P 8850 5050
F 0 "#FLG0101" H 8850 5125 50  0001 C CNN
F 1 "PWR_FLAG" H 8850 5224 50  0001 C CNN
F 2 "" H 8850 5050 50  0001 C CNN
F 3 "~" H 8850 5050 50  0001 C CNN
	1    8850 5050
	1    0    0    -1  
$EndComp
$Comp
L power:PWR_FLAG #FLG0102
U 1 1 5D8DFD9A
P 8850 5650
F 0 "#FLG0102" H 8850 5725 50  0001 C CNN
F 1 "PWR_FLAG" H 8850 5823 50  0001 C CNN
F 2 "" H 8850 5650 50  0001 C CNN
F 3 "~" H 8850 5650 50  0001 C CNN
	1    8850 5650
	-1   0    0    1   
$EndComp
Wire Wire Line
	8850 5050 8850 5150
Connection ~ 8850 5150
$Comp
L power:+5V #PWR0102
U 1 1 5D8F2728
P 1000 4200
F 0 "#PWR0102" H 1000 4050 50  0001 C CNN
F 1 "+5V" H 1015 4373 50  0000 C CNN
F 2 "" H 1000 4200 50  0001 C CNN
F 3 "" H 1000 4200 50  0001 C CNN
	1    1000 4200
	1    0    0    -1  
$EndComp
Wire Wire Line
	900  4300 1000 4300
Wire Wire Line
	1000 4300 1000 4200
$Comp
L Transistor_FET:BSS83P Q1
U 1 1 5D8F7F4C
P 9250 5250
F 0 "Q1" V 9593 5250 50  0000 C CNN
F 1 "BSS83P" V 9502 5250 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:SOT-23_Handsoldering" H 9450 5175 50  0001 L CIN
F 3 "http://www.farnell.com/datasheets/1835997.pdf" H 9250 5250 50  0001 L CNN
	1    9250 5250
	0    1    -1   0   
$EndComp
Wire Wire Line
	8850 5150 9050 5150
Wire Wire Line
	8850 5500 8850 5650
Wire Wire Line
	8550 5050 8550 5150
Wire Wire Line
	8550 5450 8550 5500
Wire Wire Line
	8550 5500 8850 5500
Connection ~ 8550 5500
Wire Wire Line
	8550 5500 8550 5650
Wire Wire Line
	8850 5500 9250 5500
Wire Wire Line
	9250 5500 9250 5450
Connection ~ 8850 5500
Wire Wire Line
	8850 5150 8550 5150
Connection ~ 8550 5150
Wire Wire Line
	8550 5150 8550 5250
Wire Wire Line
	9450 5150 9700 5150
Wire Wire Line
	9700 5250 9700 5500
Wire Wire Line
	9700 5500 9250 5500
Connection ~ 9250 5500
$Comp
L Connector_Generic:Conn_01x04 J4
U 1 1 5D936C2B
P 8650 2800
F 0 "J4" H 8729 2746 50  0000 L CNN
F 1 "Conn_01x04" H 8730 2701 50  0001 L CNN
F 2 "Connector:FanPinHeader_1x04_P2.54mm_Vertical" H 8650 2800 50  0001 C CNN
F 3 "~" H 8650 2800 50  0001 C CNN
	1    8650 2800
	1    0    0    -1  
$EndComp
Text GLabel 8100 2450 0    50   Output ~ 0
EP_CS1-
$Comp
L 74xx:74LS21 U13
U 1 1 5D93928D
P 7950 2850
F 0 "U13" H 7950 2850 50  0000 C CNN
F 1 "74LS21" H 7950 3100 50  0000 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 7950 2850 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS21" H 7950 2850 50  0001 C CNN
	1    7950 2850
	-1   0    0    1   
$EndComp
Text GLabel 7600 4500 3    50   Output ~ 0
EP_CS-
Wire Wire Line
	8250 2700 8350 2700
Wire Wire Line
	8250 2800 8300 2800
Wire Wire Line
	8250 2900 8300 2900
Wire Wire Line
	8250 3000 8350 3000
Wire Wire Line
	8100 2450 8350 2450
Wire Wire Line
	8350 2450 8350 2700
Connection ~ 8350 2700
Wire Wire Line
	8350 2700 8450 2700
$Comp
L 74xx:74LS21 U13
U 3 1 5D95709F
P 9900 1400
F 0 "U13" H 9850 1400 50  0000 L CNN
F 1 "74LS21" H 9950 1050 50  0000 L CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 9900 1400 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS21" H 9900 1400 50  0001 C CNN
	3    9900 1400
	1    0    0    -1  
$EndComp
$Comp
L power:+5V #PWR032
U 1 1 5D9575B2
P 9900 900
F 0 "#PWR032" H 9900 750 50  0001 C CNN
F 1 "+5V" H 9915 1073 50  0000 C CNN
F 2 "" H 9900 900 50  0001 C CNN
F 3 "" H 9900 900 50  0001 C CNN
	1    9900 900 
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR033
U 1 1 5D957656
P 9900 1900
F 0 "#PWR033" H 9900 1650 50  0001 C CNN
F 1 "GND" H 9905 1727 50  0000 C CNN
F 2 "" H 9900 1900 50  0001 C CNN
F 3 "" H 9900 1900 50  0001 C CNN
	1    9900 1900
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C13
U 1 1 5D957954
P 10350 6150
F 0 "C13" H 10200 6200 50  0000 L CNN
F 1 "100nF" H 10442 6105 50  0001 L CNN
F 2 "Capacitor_SMD:C_1812_4532Metric_Pad1.30x3.40mm_HandSolder" H 10350 6150 50  0001 C CNN
F 3 "~" H 10350 6150 50  0001 C CNN
	1    10350 6150
	1    0    0    -1  
$EndComp
Wire Wire Line
	10150 6000 10350 6000
Wire Wire Line
	10350 6000 10350 6050
Wire Wire Line
	10150 6300 10350 6300
Wire Wire Line
	10350 6300 10350 6250
Connection ~ 10150 6000
Connection ~ 10150 6300
$Comp
L Device:R_Network08 RN2
U 1 1 5D95D88D
P 9700 3050
F 0 "RN2" V 9083 3050 50  0000 C CNN
F 1 "10k" V 9174 3050 50  0000 C CNN
F 2 "Resistor_THT:R_Array_SIP9" V 10175 3050 50  0001 C CNN
F 3 "http://www.vishay.com/docs/31509/csc.pdf" H 9700 3050 50  0001 C CNN
	1    9700 3050
	0    1    1    0   
$EndComp
$Comp
L power:+5V #PWR036
U 1 1 5D97936C
P 10000 2600
F 0 "#PWR036" H 10000 2450 50  0001 C CNN
F 1 "+5V" H 10015 2773 50  0000 C CNN
F 2 "" H 10000 2600 50  0001 C CNN
F 3 "" H 10000 2600 50  0001 C CNN
	1    10000 2600
	1    0    0    -1  
$EndComp
Wire Wire Line
	9900 2650 10000 2650
Wire Wire Line
	10000 2650 10000 2600
Text GLabel 9500 2650 0    50   Output ~ 0
EP_D7
Text GLabel 9500 2750 0    50   Output ~ 0
EP_D6
Text GLabel 9500 2850 0    50   Output ~ 0
EP_D5
Text GLabel 9500 2950 0    50   Output ~ 0
EP_D4
Text GLabel 9500 3050 0    50   Output ~ 0
EP_D3
Text GLabel 9500 3150 0    50   Output ~ 0
EP_D2
Text GLabel 9500 3250 0    50   Output ~ 0
EP_D1
Text GLabel 9500 3350 0    50   Output ~ 0
EP_D0
Text GLabel 9500 4300 0    50   Output ~ 0
EP_OE-
$Comp
L Device:R_Network08 RN3
U 1 1 5D97FD3C
P 9700 4200
F 0 "RN3" V 9083 4200 50  0000 C CNN
F 1 "10k" V 9174 4200 50  0000 C CNN
F 2 "Resistor_THT:R_Array_SIP9" V 10175 4200 50  0001 C CNN
F 3 "http://www.vishay.com/docs/31509/csc.pdf" H 9700 4200 50  0001 C CNN
	1    9700 4200
	0    1    1    0   
$EndComp
$Comp
L power:+5V #PWR037
U 1 1 5D97FD43
P 10000 3750
F 0 "#PWR037" H 10000 3600 50  0001 C CNN
F 1 "+5V" H 10015 3923 50  0000 C CNN
F 2 "" H 10000 3750 50  0001 C CNN
F 3 "" H 10000 3750 50  0001 C CNN
	1    10000 3750
	1    0    0    -1  
$EndComp
Wire Wire Line
	9900 3800 10000 3800
Wire Wire Line
	10000 3800 10000 3750
Text GLabel 9500 3800 0    50   Output ~ 0
EP_A15
Text GLabel 9500 3900 0    50   Output ~ 0
EP_A14
Text GLabel 9500 4000 0    50   Output ~ 0
EP_A13
Text GLabel 9500 4100 0    50   Output ~ 0
EP_A12
Text GLabel 9500 4200 0    50   Output ~ 0
EP_A11
$Comp
L Device:R_Network08 RN1
U 1 1 5D9865F2
P 8700 4200
F 0 "RN1" V 8083 4200 50  0000 C CNN
F 1 "10k" V 8174 4200 50  0000 C CNN
F 2 "Resistor_THT:R_Array_SIP9" V 9175 4200 50  0001 C CNN
F 3 "http://www.vishay.com/docs/31509/csc.pdf" H 8700 4200 50  0001 C CNN
	1    8700 4200
	0    1    1    0   
$EndComp
$Comp
L power:+5V #PWR035
U 1 1 5D9865F9
P 9000 3750
F 0 "#PWR035" H 9000 3600 50  0001 C CNN
F 1 "+5V" H 9015 3923 50  0000 C CNN
F 2 "" H 9000 3750 50  0001 C CNN
F 3 "" H 9000 3750 50  0001 C CNN
	1    9000 3750
	1    0    0    -1  
$EndComp
Wire Wire Line
	8900 3800 9000 3800
Wire Wire Line
	9000 3800 9000 3750
Text GLabel 8450 3800 0    50   Output ~ 0
EP_CS1-
Text GLabel 8450 3900 0    50   Output ~ 0
EP_CS2-
Text GLabel 8450 4000 0    50   Output ~ 0
EP_CS3-
Text GLabel 8450 4100 0    50   Output ~ 0
EP_CS4-
$Comp
L Device:Jumper_NC_Small JP1
U 1 1 5D98F89C
P 9100 1400
F 0 "JP1" H 9400 1500 50  0000 C CNN
F 1 "Jumper_NC_Small" H 9100 1521 50  0001 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x02_P2.54mm_Vertical" H 9100 1400 50  0001 C CNN
F 3 "~" H 9100 1400 50  0001 C CNN
	1    9100 1400
	1    0    0    -1  
$EndComp
Wire Wire Line
	8950 1400 9000 1400
Wire Wire Line
	9200 1400 9250 1400
$Comp
L 74xx:74LS253 U15
U 1 1 5D9A3D06
P 5550 6650
F 0 "U15" H 5550 6300 50  0000 C CNN
F 1 "74LS253" H 5750 5650 50  0000 C CNN
F 2 "Package_SO:SOIC-16_3.9x9.9mm_P1.27mm" H 5550 6650 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74LS253" H 5550 6650 50  0001 C CNN
	1    5550 6650
	1    0    0    -1  
$EndComp
Text GLabel 6050 5950 2    50   Output ~ 0
RAM_A14
$Comp
L 74xx:74LS00 U12
U 3 1 5D9A5B44
P 4600 6950
F 0 "U12" H 4600 6950 50  0000 C CNN
F 1 "74LS00" H 4600 7184 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4600 6950 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74ls00" H 4600 6950 50  0001 C CNN
	3    4600 6950
	1    0    0    -1  
$EndComp
Text GLabel 4300 6250 0    50   Input ~ 0
EP_CS1-
Text GLabel 4300 6450 0    50   Input ~ 0
EP_CS3-
Text GLabel 4950 5950 0    50   Input ~ 0
A14
Text GLabel 6100 6650 2    50   Output ~ 0
CS2-
Text GLabel 4100 6650 0    50   Input ~ 0
A15
Text GLabel 4300 6850 0    50   Input ~ 0
EP_CS3-
Text GLabel 4300 7050 0    50   Input ~ 0
EP_CS4-
$Comp
L 74xx:74HC04 U2
U 4 1 5D9C5F80
P 6350 7000
F 0 "U2" H 6300 7000 50  0000 C CNN
F 1 "74HC04" H 6350 7226 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 6350 7000 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 6350 7000 50  0001 C CNN
	4    6350 7000
	1    0    0    -1  
$EndComp
$Comp
L 74xx:74HC595 U7
U 1 1 5D80BB8D
P 2950 6600
F 0 "U7" H 2950 6350 50  0000 C CNN
F 1 "74HC595" H 3200 5900 50  0000 C CNN
F 2 "Package_SO:SOIC-16_3.9x9.9mm_P1.27mm" H 2950 6600 50  0001 C CNN
F 3 "http://www.ti.com/lit/ds/symlink/sn74hc595.pdf" H 2950 6600 50  0001 C CNN
	1    2950 6600
	1    0    0    -1  
$EndComp
Wire Wire Line
	3350 6200 3600 6200
Wire Wire Line
	3600 6200 3600 5200
Wire Wire Line
	3600 5200 3950 5200
Wire Wire Line
	3350 6300 3650 6300
Wire Wire Line
	3650 6300 3650 5550
Wire Wire Line
	3650 5550 3950 5550
Wire Wire Line
	3350 6400 3700 6400
Wire Wire Line
	3700 6400 3700 5900
Wire Wire Line
	3700 5900 3950 5900
Wire Wire Line
	4900 6150 5050 6150
Wire Wire Line
	4550 5300 4700 5300
Wire Wire Line
	4550 5650 4550 5400
Wire Wire Line
	4550 5400 4700 5400
Wire Wire Line
	4550 6000 4650 6000
Wire Wire Line
	4650 6000 4650 5500
Wire Wire Line
	4650 5500 4700 5500
Wire Wire Line
	4900 6350 4900 6150
Wire Wire Line
	3350 6500 3700 6500
Wire Wire Line
	3700 6500 3700 7350
Wire Wire Line
	3700 7350 5050 7350
Wire Wire Line
	3350 6600 3650 6600
Wire Wire Line
	3650 6600 3650 7450
Wire Wire Line
	3650 7450 5050 7450
$Comp
L power:GND #PWR034
U 1 1 5DA2F4C0
P 5000 6450
F 0 "#PWR034" H 5000 6200 50  0001 C CNN
F 1 "GND" V 5005 6322 50  0000 R CNN
F 2 "" H 5000 6450 50  0001 C CNN
F 3 "" H 5000 6450 50  0001 C CNN
	1    5000 6450
	0    1    1    0   
$EndComp
$Comp
L power:GND #PWR038
U 1 1 5DA3690F
P 5000 7600
F 0 "#PWR038" H 5000 7350 50  0001 C CNN
F 1 "GND" V 5005 7472 50  0000 R CNN
F 2 "" H 5000 7600 50  0001 C CNN
F 3 "" H 5000 7600 50  0001 C CNN
	1    5000 7600
	0    1    1    0   
$EndComp
Wire Wire Line
	5000 6250 5050 6250
Wire Wire Line
	5000 6250 5000 6450
Wire Wire Line
	5000 6450 5050 6450
Connection ~ 5000 6450
Wire Wire Line
	6050 6650 6050 7000
Wire Wire Line
	6050 6650 6100 6650
Connection ~ 6050 6650
Wire Wire Line
	5050 7150 5000 7150
Wire Wire Line
	5000 7150 5000 7600
Wire Wire Line
	5000 7750 5550 7750
$Comp
L power:+5V #PWR039
U 1 1 5DAAD9FE
P 5550 5650
F 0 "#PWR039" H 5550 5500 50  0001 C CNN
F 1 "+5V" H 5565 5823 50  0000 C CNN
F 2 "" H 5550 5650 50  0001 C CNN
F 3 "" H 5550 5650 50  0001 C CNN
	1    5550 5650
	1    0    0    -1  
$EndComp
Connection ~ 2300 2600
Connection ~ 2350 2800
Connection ~ 2400 3200
Connection ~ 2450 2900
Wire Wire Line
	2450 2900 2450 4450
Wire Wire Line
	2400 3200 2400 4750
Wire Wire Line
	2350 2800 2350 4350
Wire Wire Line
	2300 2600 2300 4150
Connection ~ 2300 4150
Connection ~ 2350 4350
Connection ~ 2450 4450
Wire Wire Line
	2350 4350 2350 6400
Wire Wire Line
	2450 4450 2450 6500
Wire Wire Line
	2300 4150 2300 6200
Wire Wire Line
	5050 5950 5000 5950
Wire Wire Line
	5000 5950 5000 6050
Wire Wire Line
	5000 6050 5050 6050
Connection ~ 5000 5950
Wire Wire Line
	5000 5950 4950 5950
$Comp
L 74xx:74HC04 U2
U 5 1 5DB0AF90
P 7600 4200
F 0 "U2" H 7550 4200 50  0000 C CNN
F 1 "74HC04" H 7600 4426 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 7600 4200 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 7600 4200 50  0001 C CNN
	5    7600 4200
	0    1    1    0   
$EndComp
Wire Wire Line
	4900 6650 5050 6650
Wire Wire Line
	4300 6650 4100 6650
Connection ~ 5000 7600
Wire Wire Line
	5000 7600 5000 7750
Wire Wire Line
	4950 6850 5050 6850
Text GLabel 4300 7250 0    50   Input ~ 0
EP_CS1-
Wire Wire Line
	4900 6950 4950 6950
Wire Wire Line
	4950 6950 4950 6850
Wire Wire Line
	4300 7250 4950 7250
Wire Wire Line
	4950 7250 4950 7050
Wire Wire Line
	4950 7050 5000 7050
Wire Wire Line
	5000 7050 5000 6950
Wire Wire Line
	5000 6950 5050 6950
Wire Wire Line
	5000 6950 5000 6750
Wire Wire Line
	5000 6750 5050 6750
Connection ~ 5000 6950
Wire Wire Line
	8450 3800 8500 3800
Wire Wire Line
	8450 4000 8500 4000
Wire Wire Line
	8450 4100 8500 4100
NoConn ~ 8500 4200
NoConn ~ 8500 4300
NoConn ~ 8500 4400
NoConn ~ 8500 4500
NoConn ~ 9500 4400
NoConn ~ 9500 4500
Wire Wire Line
	8450 3900 8500 3900
Text GLabel 8100 2550 0    50   Output ~ 0
EP_CS2-
Text GLabel 8100 3200 0    50   Output ~ 0
EP_CS3-
Text GLabel 8100 3300 0    50   Output ~ 0
EP_CS4-
Wire Wire Line
	8100 2550 8300 2550
Wire Wire Line
	8300 2550 8300 2800
Connection ~ 8300 2800
Wire Wire Line
	8300 2800 8450 2800
Wire Wire Line
	8100 3200 8300 3200
Wire Wire Line
	8300 3200 8300 2900
Connection ~ 8300 2900
Wire Wire Line
	8300 2900 8450 2900
Wire Wire Line
	8100 3300 8350 3300
Wire Wire Line
	8350 3300 8350 3000
Connection ~ 8350 3000
Wire Wire Line
	8350 3000 8450 3000
$Comp
L 74xx:74HC00 U12
U 4 1 5DC301FD
P 4600 6650
F 0 "U12" H 4600 6650 50  0000 C CNN
F 1 "74LS00" H 4600 6884 50  0001 C CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 4600 6650 50  0001 C CNN
F 3 "http://www.ti.com/lit/gpn/sn74ls00" H 4600 6650 50  0001 C CNN
	4    4600 6650
	1    0    0    -1  
$EndComp
Wire Wire Line
	4300 6550 4300 6650
Connection ~ 4300 6650
Wire Wire Line
	4300 6650 4300 6750
$Comp
L 74xx:74HC04 U2
U 6 1 5DC3B347
P 7600 3600
F 0 "U2" H 7500 3600 50  0000 L CNN
F 1 "74HC04" V 7645 3780 50  0001 L CNN
F 2 "Package_SO:SOIC-14_3.9x8.7mm_P1.27mm" H 7600 3600 50  0001 C CNN
F 3 "http://www.nxp.com/documents/data_sheet/74HC_HCT04.pdf" H 7600 3600 50  0001 C CNN
	6    7600 3600
	0    1    1    0   
$EndComp
Wire Wire Line
	7650 2850 7600 2850
Wire Wire Line
	7600 2850 7600 3300
Text Notes 7400 4400 1    50   ~ 0
add a bit of delay
$EndSCHEMATC
