LDmicro0.2
MICRO=Microchip PIC16F877 40-PDIP
CYCLE=10000 us at Timer1, YPlcCycleDuty:0, ConfigurationWord(s):0xE7FD88700003F72
CRYSTAL=8000000 Hz
BAUD=9600 Hz, RATE=1000000 Hz, SPEED=100000 Hz
COMPILER=IHEX

PULL-UP LIST
    RA: 0xFFFFFFFF 
    RB: 0xFFFFFFFF 
    RC: 0xFFFFFFFF 
    RD: 0xFFFFFFFF 
    RE: 0xFFFFFFFF 
END

VAR LIST
    2 bytes ATPS_RAW 	Now not used !!!
    1 bytes CCRANK_CTU 	Now not used !!!
    2 bytes CPULSE 	Now not used !!!
    1 bytes CPULSO 	Now not used !!!
    1 bytes CRANK_CTC 	Now not used !!!
    1 bytes CRANK_CTU 	Now not used !!!
    1 bytes CRCOUNT 	Now not used !!!
    2 bytes CRCOUT 	Now not used !!!
    1 bytes CSTEP_CYL 	Now not used !!!
    2 bytes CTU 	Now not used !!!
    2 bytes Cnew 	Now not used !!!
    2 bytes CstepDec 	Now not used !!!
    2 bytes CstepInc 	Now not used !!!
    2 bytes CstepP 	Now not used !!!
    2 bytes MTCRANK 	Now not used !!!
    2 bytes OSR 	Now not used !!!
    2 bytes RANK_CTU 	Now not used !!!
    1 bytes TBLINK 	Now not used !!!
    1 bytes TBLINK_CN 	Now not used !!!
    1 bytes TBLINK_LUZ 	Now not used !!!
    1 bytes TCLK 	Now not used !!!
    1 bytes TCRANK 	Now not used !!!
    2 bytes TCRANK_DONE 	Now not used !!!
    1 bytes TDELAY 	Now not used !!!
    2 bytes TDELAY11 	Now not used !!!
    1 bytes TDELAY2 	Now not used !!!
    2 bytes TDELAY22 	Now not used !!!
    1 bytes TDELAY3 	Now not used !!!
    2 bytes TDELAY33 	Now not used !!!
    1 bytes TDELAY4 	Now not used !!!
    2 bytes TDELAY44 	Now not used !!!
    1 bytes TMR500 	Now not used !!!
    2 bytes TOF 	Now not used !!!
    1 bytes TOFF 	Now not used !!!
    2 bytes TOF_BOB1 	Now not used !!!
    2 bytes TOF_BOB2 	Now not used !!!
    2 bytes TOF_BOB3 	Now not used !!!
    2 bytes TOF_BOB4 	Now not used !!!
    2 bytes TOF_CYL1 	Now not used !!!
    2 bytes TOF_CYL2 	Now not used !!!
    2 bytes TOF_CYL3 	Now not used !!!
    2 bytes TOF_CYL4 	Now not used !!!
    1 bytes TOF_INJ1 	Now not used !!!
    1 bytes TOF_INJ2 	Now not used !!!
    1 bytes TOF_INJ3 	Now not used !!!
    1 bytes TOF_INJ4 	Now not used !!!
    1 bytes TON 	Now not used !!!
    1 bytes TPULSE 	Now not used !!!
    1 bytes TTCRANK 	Now not used !!!
    1 bytes TTDELAY 	Now not used !!!
    2 bytes TTON 	Now not used !!!
    2 bytes Tnew 	Now not used !!!
END

IO LIST
    XBTN_IGN at 5 0 0
    XBTN_LED at 4 0 0
    XBTN_OFF at 6 0 0
    YBOB1 at 15 0 0
    YBOB2 at 16 0 0
    YBOB3 at 17 0 0
    YBOB4 at 18 0 0
    YDIR_A at 34 0 0
    YDIR_B at 19 0 0
    YFAN at 25 0 0
    YINJ1 at 37 0 0
    YINJ2 at 38 0 0
    YINJ3 at 39 0 0
    YINJ4 at 40 0 0
    YLED_CHECK at 35 0 0
    YLED_IGN at 33 0 0
    YLED_LUZ at 36 0 0
    YMOT_A at 23 0 0
    YMOT_B at 24 0 0
    YOFF at 0 0 0
    YON at 0 0 0
    AVTEMP_RAW at 3 0 0
    AVTPS_RAW at 2 0 0
END

PROGRAM
RUNG 1
  CONTACTS XBTN_IGN 0 0
  OSR
  COIL RSYS_ON 0 1 0 0
END
RUNG 2
  CONTACTS XBTN_OFF 0 0
  COIL RSYS_ON 0 0 1 0
END
RUNG 3
  CONTACTS RSYS_ON 0 0
  CONTACTS YLED_IGN 1 0
END
RUNG 4
  CONTACTS RSYS_ON 0 0
  READ_ADC AVTPS_RAW 0
END
RUNG 5
  CONTACTS RSYS_ON 0 0
  READ_ADC AVTEMP_RAW 0
END
RUNG 6
  CONTACTS RSYS_ON 0 0
  GRT AVTPS_RAW 532
  COIL YDIR_A 0 0 0 0
END
RUNG 7
  CONTACTS RSYS_ON 0 0
  LES AVTPS_RAW 492
  COIL YDIR_B 0 0 0 0
END
RUNG 8
  CONTACTS RSYS_ON 0 0
  LES AVTPS_RAW 512
  COIL RYMOT_A 0 0 0 0
END
RUNG 9
  CONTACTS RSYS_ON 0 0
  GRT AVTPS_RAW 512
  COIL RYMOT_B 0 0 0 0
END
RUNG 10
  CONTACTS RYMOT_A 0 0
  COIL RYMOT_B 0 0 1 0
END
RUNG 11
  CONTACTS RYMOT_B 0 0
  COIL RYMOT_A 0 0 1 0
END
RUNG 12
  CONTACTS RYMOT_A 0 0
  COIL YMOT_A 0 0 0 0
END
RUNG 13
  CONTACTS RYMOT_B 0 0
  COIL YMOT_B 0 0 0 0
END
RUNG 14
  CONTACTS RSYS_ON 0 0
  GRT AVTEMP_RAW 550
  COIL RFAN 0 1 0 0
END
RUNG 15
  CONTACTS RSYS_ON 0 0
  LES AVTEMP_RAW 500
  COIL RFAN 0 0 1 0
END
RUNG 16
  CONTACTS RSYS_ON 1 0
  COIL RFAN 0 0 1 0
END
RUNG 17
  CONTACTS RFAN 0 0
  COIL YFAN 0 0 0 0
END
RUNG 18
  CONTACTS RSYS_ON 0 0
  TON TON 500000 0
  COIL YON 0 0 0 0
END
RUNG 19
  CONTACTS RSYS_ON 0 0
  TON TOFF 500000 0
  COIL YOFF 0 0 0 0
END
RUNG 20
  CONTACTS YON 0 0
  CONTACTS YOFF 1 0
  CTC CPULSO 4 0 /
  COIL RCPULSO 0 0 0 0
END
RUNG 21
  GRT CPULSO 4
  COIL RST_CYL 0 0 1 0
END
RUNG 22
  CONTACTS RST_CYL 0 0
  COIL RCPULSO 0 0 1 0
END
RUNG 23
  EQU CPULSO 1
  COIL RCYL1_ON 0 0 0 0
END
RUNG 24
  EQU CPULSO 2
  COIL RCYL3_ON 0 0 0 0
END
RUNG 25
  EQU CPULSO 3
  COIL RCYL4_ON 0 0 0 0
END
RUNG 26
  EQU CPULSO 4
  COIL RCYL2_ON 0 0 0 0
END
RUNG 27
  EQU CPULSO 1
  COIL YBOB1 0 0 0 0
END
RUNG 28
  EQU CPULSO 3
  COIL YBOB3 0 0 0 0
END
RUNG 29
  EQU CPULSO 4
  COIL YBOB4 0 0 0 0
END
RUNG 30
  EQU CPULSO 2
  COIL YBOB2 0 0 0 0
END
RUNG 31
  EQU CPULSO 1
  COIL YINJ1 0 0 0 0
END
RUNG 32
  EQU CPULSO 3
  COIL YINJ3 0 0 0 0
END
RUNG 33
  EQU CPULSO 4
  COIL YINJ4 0 0 0 0
END
RUNG 34
  EQU CPULSO 2
  COIL YINJ2 0 0 0 0
END
RUNG 35
  CONTACTS RCLK_PULSE 0 0
  PARALLEL
    COIL RCYL1_ON 0 0 1 0
    COIL RCYL3_ON 0 0 1 0
    COIL RCYL4_ON 0 0 1 0
    COIL RCYL2_ON 0 0 1 0
    COIL RFIRE_CYL1 0 0 1 0
    COIL RFIRE_CYL3 0 0 1 0
    COIL RFIRE_CYL4 0 0 1 0
    COIL RFIRE_CYL2 0 0 1 0
    COIL RYBOB1 0 0 1 0
    COIL RYBOB3 0 0 1 0
    COIL RYBOB4 0 0 1 0
    COIL RYBOB2 0 0 1 0
  END
END
RUNG 36
  CONTACTS RSYS_ON 1 0
  PARALLEL
    COIL RYLUZ_LED 0 0 0 0
    COIL RYLED_CHECK 0 0 1 0
    COIL RTBLINK_CN 0 0 1 0
    COIL RFLASH 0 0 1 0
  END
END
RUNG 37
  CONTACTS XBTN_LED 0 0
  COIL YLED_LUZ 0 0 0 0
END
RUNG 38
  CONTACTS RFAN 0 0
  TON TBLINK_CN 500000 0
  COIL RFLASH 0 1 0 0
END
RUNG 39
  CONTACTS RFLASH 0 0
  CONTACTS YLED_CHECK 1 0
  COIL YLED_CHECK 0 0 0 0
END
RUNG 40
  CONTACTS RFLASH 0 0
  CONTACTS YLED_CHECK 0 0
  COIL RLED_CHECK 0 0 1 0
END
RUNG 41
  CONTACTS RFLASH 0 0
  PARALLEL
    COIL RTBLINK_CN 0 0 1 0
    COIL RFLASH 0 0 1 0
  END
END
