v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Open problems 12/10/26: generating Vref, Vbias, DAC_OTA_Bias
Vref=.25V -> Generate with another EPOT
Vbias -> check sims
DAC_OTA_Bias -> 8uA, check sims} -700 -420 0 0 0.4 0.4 {}
N -520 -70 -500 -70 {lab=Vd_R[0:3]}
N -520 170 -500 170 {lab=Vd_R[4:7]}
N -520 450 -500 450 {lab=Vd_P[8:11]}
N -840 -110 -780 -110 {lab=#net1}
N -840 -90 -780 -90 {lab=#net2}
N -1080 -40 -1060 -40 {lab=dig_in[0:3]}
N -1080 200 -1060 200 {lab=dig_in[4:7]}
N -1080 440 -1060 440 {lab=dig_in[8:11]}
N -840 370 -780 370 {lab=#net3}
N -840 390 -780 390 {lab=#net4}
N -840 130 -780 130 {lab=#net5}
N -840 150 -780 150 {lab=#net6}
N -560 -160 -560 -140 {lab=s13_an[0]}
N -540 -160 -540 -140 {lab=vss_3v3}
N -560 80 -560 100 {lab=s13_an[0]}
N -540 80 -540 100 {lab=vss_3v3}
N -560 320 -560 340 {lab=s13_an[0]}
N -540 320 -540 340 {lab=vss_3v3}
N -950 -140 -950 -120 {lab=s13_an[0]}
N -1040 -140 -1040 -120 {lab=vss_3v3}
N -950 100 -950 120 {lab=s13_an[0]}
N -1040 100 -1040 120 {lab=vss_3v3}
N -950 340 -950 360 {lab=s13_an[0]}
N -1040 340 -1040 360 {lab=vss_3v3}
N -1000 -140 -1000 -120 {lab=vdd_3v3}
N -1000 100 -1000 120 {lab=vdd_3v3}
N -1000 340 -1000 360 {lab=vdd_3v3}
N 50 330 50 350 {lab=s13_an[0]}
N 30 330 30 350 {lab=vdd_3v3}
N 90 330 90 350 {lab=vss_3v3}
N 70 330 70 350 {lab=s13_an[1]}
N 130 330 130 350 {lab=dig_in[12]}
N 180 330 180 350 {lab=analog_bus1}
N -60 390 -40 390 {lab=analog_bus3}
N -60 410 -40 410 {lab=dig_out[1],DAC_B[10:0]}
N -60 430 -40 430 {lab=dig_in[21]}
N -60 450 -40 450 {lab=vbias}
N -60 470 -40 470 {lab=analog_bus2}
N -60 490 -40 490 {lab=Vd_P[11:0]}
N 550 490 580 490 {lab=dig_in[16],SCAN_D[1:6]}
N 550 510 580 510 {lab=dig_in[17]}
N 550 530 580 530 {lab=dig_in[18]}
N 730 610 730 640 {lab=analog_bus0}
N 260 440 280 440 {lab=DAC_OUT}
N 260 470 280 470 {lab=Vi[11:0]}
N -520 -30 -500 -30 {lab=Vd_P[0:3]}
N -520 210 -500 210 {lab=Vd_P[4:7]}
N -520 410 -500 410 {lab=Vd_R[8:11]}
N -800 -70 -780 -70 {lab=vss_3v3}
N -800 -40 -780 -40 {lab=Drainline_Indirect}
N 730 410 730 450 {lab=Vi[0:11],Drainline_Indirect,DAC_OUT}
N 670 430 670 450 {lab=vss_3v3}
N 640 430 640 450 {lab=vdd_3v3}
N 770 490 830 490 {lab=SCAN_D[1:6],dig_out[0]}
N -530 870 -500 870 {lab=dig_in[13]}
N -530 890 -500 890 {lab=dig_in[14]}
N -530 910 -500 910 {lab=dig_in[15]}
N -440 790 -440 830 {lab=vdd_3v3}
N -410 790 -410 830 {lab=vss_3v3}
N -110 790 -110 830 {lab=vdd_3v3}
N -80 790 -80 830 {lab=vss_3v3}
N 220 790 220 830 {lab=vdd_3v3}
N 250 790 250 830 {lab=vss_3v3}
N 550 790 550 830 {lab=vdd_3v3}
N 580 790 580 830 {lab=vss_3v3}
N 880 790 880 830 {lab=vdd_3v3}
N 910 790 910 830 {lab=vss_3v3}
N 1210 790 1210 830 {lab=vdd_3v3}
N 1240 790 1240 830 {lab=vss_3v3}
N -370 790 -370 830 {lab=DAC_B[0]}
N -260 790 -260 830 {lab=DAC_B[1]}
N -40 790 -40 830 {lab=DAC_B[2]}
N 70 790 70 830 {lab=DAC_B[3]}
N 290 790 290 830 {lab=DAC_B[4]}
N 400 790 400 830 {lab=DAC_B[5]}
N 620 790 620 830 {lab=DAC_B[6]}
N 730 790 730 830 {lab=DAC_B[7]}
N 950 790 950 830 {lab=DAC_B[8]}
N 1060 790 1060 830 {lab=DAC_B[9]}
N 1280 790 1280 830 {lab=DAC_B[10]}
N 1390 790 1390 830 {lab=dig_out[1]}
N -260 810 -190 810 {lab=DAC_B[1]}
N -190 810 -190 870 {lab=DAC_B[1]}
N -190 870 -170 870 {lab=DAC_B[1]}
N 70 810 140 810 {lab=DAC_B[3]}
N 140 810 140 870 {lab=DAC_B[3]}
N 140 870 160 870 {lab=DAC_B[3]}
N 400 810 470 810 {lab=DAC_B[5]}
N 470 810 470 870 {lab=DAC_B[5]}
N 470 870 490 870 {lab=DAC_B[5]}
N 730 810 800 810 {lab=DAC_B[7]}
N 800 810 800 870 {lab=DAC_B[7]}
N 800 870 820 870 {lab=DAC_B[7]}
N 1060 810 1130 810 {lab=DAC_B[9]}
N 1130 810 1130 870 {lab=DAC_B[9]}
N 1130 870 1150 870 {lab=DAC_B[9]}
N -210 890 -170 890 {lab=dig_in[14]}
N -190 910 -170 910 {lab=dig_in[15]}
N -210 890 -210 920 {lab=dig_in[14]}
N -210 920 -210 930 {lab=dig_in[14]}
N -190 910 -190 920 {lab=dig_in[15]}
N -190 920 -190 930 {lab=dig_in[15]}
N 120 890 160 890 {lab=dig_in[14]}
N 140 910 160 910 {lab=dig_in[15]}
N 120 890 120 920 {lab=dig_in[14]}
N 120 920 120 930 {lab=dig_in[14]}
N 140 910 140 920 {lab=dig_in[15]}
N 140 920 140 930 {lab=dig_in[15]}
N 450 890 490 890 {lab=dig_in[14]}
N 470 910 490 910 {lab=dig_in[15]}
N 450 890 450 920 {lab=dig_in[14]}
N 450 920 450 930 {lab=dig_in[14]}
N 470 910 470 920 {lab=dig_in[15]}
N 470 920 470 930 {lab=dig_in[15]}
N 780 890 820 890 {lab=dig_in[14]}
N 800 910 820 910 {lab=dig_in[15]}
N 780 890 780 920 {lab=dig_in[14]}
N 780 920 780 930 {lab=dig_in[14]}
N 800 910 800 920 {lab=dig_in[15]}
N 800 920 800 930 {lab=dig_in[15]}
N 1110 890 1150 890 {lab=dig_in[14]}
N 1130 910 1150 910 {lab=dig_in[15]}
N 1110 890 1110 920 {lab=dig_in[14]}
N 1110 920 1110 930 {lab=dig_in[14]}
N 1130 910 1130 920 {lab=dig_in[15]}
N 1130 920 1130 930 {lab=dig_in[15]}
N 730 640 820 640 {lab=analog_bus0}
N -290 420 -290 440 {lab=vdd_3v3}
N -250 470 -230 470 {lab=analog_bus2}
N -230 470 -230 520 {lab=analog_bus2}
N -290 520 -230 520 {lab=analog_bus2}
N -290 500 -290 520 {lab=analog_bus2}
N -230 470 -60 470 {lab=analog_bus2}
N -600 -160 -600 -140 {lab=vss_3v3}
N -580 -160 -580 -140 {lab=vss_3v3}
N -600 80 -600 100 {lab=vss_3v3}
N -580 80 -580 100 {lab=vss_3v3}
N -600 320 -600 340 {lab=vss_3v3}
N -580 320 -580 340 {lab=vss_3v3}
N -820 -70 -800 -70 {lab=vss_3v3}
N -820 -70 -820 -10 {lab=vss_3v3}
N -800 170 -780 170 {lab=vss_3v3}
N -800 200 -780 200 {lab=Drainline_Indirect}
N -820 170 -800 170 {lab=vss_3v3}
N -820 170 -820 230 {lab=vss_3v3}
N -800 410 -780 410 {lab=vss_3v3}
N -800 440 -780 440 {lab=Drainline_Indirect}
N -820 410 -800 410 {lab=vss_3v3}
N -820 410 -820 470 {lab=vss_3v3}
N 360 160 360 180 {lab=vss_3v3}
N 360 130 380 130 {lab=vss_3v3}
N 380 130 380 170 {lab=vss_3v3}
N 360 170 380 170 {lab=vss_3v3}
N 360 80 360 100 {lab=dig_out[2:11]}
N 300 130 320 130 {lab=vdd_3v3}
N -320 470 -290 470 {lab=vdd_3v3}
N -50 290 -50 310 {lab=vss_3v3}
N -50 370 -50 390 {lab=analog_bus3}
N -510 -110 -510 -70 {lab=Vd_R[0:3]}
N -510 -110 -500 -110 {lab=Vd_R[0:3]}
N -510 130 -510 170 {lab=Vd_R[4:7]}
N -510 130 -500 130 {lab=Vd_R[4:7]}
N -510 370 -510 410 {lab=Vd_R[8:11]}
N -510 370 -500 370 {lab=Vd_R[8:11]}
N -1160 730 -1130 730 {lab=dig_in[19]}
N -1160 930 -1130 930 {lab=dig_in[20]}
N -830 730 -810 730 {lab=vdd_3v3}
N -830 770 -810 770 {lab=vss_3v3}
N -830 750 -800 750 {lab=#net7}
N -830 790 -800 790 {lab=#net8}
N -830 950 -800 950 {lab=#net9}
N -830 990 -800 990 {lab=#net10}
N -830 930 -810 930 {lab=vdd_3v3}
N -830 970 -810 970 {lab=vss_3v3}
C {GF180_Chipalooza/1_Design/CDAC/CDAC.sym} 110 440 0 0 {name=x1}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -650 -60 0 0 {name=x3}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -650 180 0 0 {name=x4}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -650 420 0 0 {name=x5}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -970 -60 0 0 {name=x6}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -970 180 0 0 {name=x7}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -970 420 0 0 {name=x8}
C {lab_pin.sym} -560 -160 1 0 {name=p1 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} -540 -160 1 0 {name=p2 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -950 -140 1 0 {name=p7 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} -1040 -140 1 0 {name=p8 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -950 100 1 0 {name=p9 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} -950 340 1 0 {name=p11 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} -1000 -140 1 0 {name=p15 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 30 330 1 0 {name=p17 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 90 330 1 0 {name=p18 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 70 330 1 0 {name=p19 sig_type=std_logic lab=s13_an[1]}
C {lab_pin.sym} 130 330 1 0 {name=p20 sig_type=std_logic lab=dig_in[12]}
C {lab_pin.sym} 180 330 1 0 {name=p21 sig_type=std_logic lab=analog_bus1}
C {GF180_Chipalooza/1_Design/Scanner/Scanner.sym} 710 490 0 0 {name=x9[0:6]}
C {lab_pin.sym} 550 490 0 0 {name=p22 sig_type=std_logic lab=dig_in[16],SCAN_D[1:6]}
C {lab_pin.sym} 550 510 0 0 {name=p23 sig_type=std_logic lab=dig_in[17]}
C {lab_pin.sym} 550 530 0 0 {name=p24 sig_type=std_logic lab=dig_in[18]}
C {lab_pin.sym} -500 -30 0 1 {name=p27 sig_type=std_logic lab=Vd_P[0:3]}
C {lab_pin.sym} -500 210 0 1 {name=p28 sig_type=std_logic lab=Vd_P[4:7]}
C {lab_pin.sym} -500 450 0 1 {name=p29 sig_type=std_logic lab=Vd_P[8:11]}
C {lab_pin.sym} -60 490 0 0 {name=p30 sig_type=std_logic lab=Vd_P[11:0]}
C {lab_pin.sym} -1080 -40 0 0 {name=p31 sig_type=std_logic lab=dig_in[0:3]}
C {lab_pin.sym} -800 -40 3 0 {name=p32 sig_type=std_logic lab=Drainline_Indirect}
C {lab_pin.sym} 730 410 1 0 {name=p35 sig_type=std_logic lab=Vi[0:11],Drainline_Indirect,DAC_OUT}
C {lab_pin.sym} 670 430 1 0 {name=p36 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 640 430 1 0 {name=p37 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -60 410 0 0 {name=p38 sig_type=std_logic lab=dig_out[1],DAC_B[10:0]}
C {lab_pin.sym} -60 390 0 0 {name=p39 sig_type=std_logic lab=analog_bus3}
C {lab_pin.sym} -60 430 0 0 {name=p40 sig_type=std_logic lab=dig_in[21]}
C {lab_pin.sym} -60 450 0 0 {name=p41 sig_type=std_logic lab=vbias}
C {lab_pin.sym} -290 520 3 0 {name=p42 sig_type=std_logic lab=analog_bus2}
C {lab_pin.sym} 280 470 2 0 {name=p43 sig_type=std_logic lab=Vi[11:0]}
C {lab_pin.sym} 830 490 0 1 {name=p25 sig_type=std_logic lab=SCAN_D[1:6],dig_out[0]}
C {lab_pin.sym} -1080 200 0 0 {name=p26 sig_type=std_logic lab=dig_in[4:7]}
C {lab_pin.sym} -1080 440 0 0 {name=p44 sig_type=std_logic lab=dig_in[8:11]}
C {lab_pin.sym} 280 440 2 0 {name=p45 sig_type=std_logic lab=DAC_OUT}
C {iopin.sym} -340 10 0 0 {name=p46 lab=analog_bus0}
C {iopin.sym} -340 40 0 0 {name=p47 lab=analog_bus1}
C {iopin.sym} -340 70 0 0 {name=p48 lab=analog_bus2}
C {iopin.sym} -340 100 0 0 {name=p49 lab=analog_bus3}
C {iopin.sym} -210 10 0 0 {name=p50 lab=ibias1}
C {iopin.sym} -210 40 0 0 {name=p51 lab=ibias0}
C {iopin.sym} -210 70 0 0 {name=p52 lab=vbias}
C {ipin.sym} -60 10 0 0 {name=p53 lab=clk}
C {ipin.sym} -60 40 0 0 {name=p54 lab=reset}
C {ipin.sym} -60 70 0 0 {name=p55 lab=enable}
C {ipin.sym} -60 100 0 0 {name=p56 lab=dig_in[0:23]}
C {opin.sym} -80 130 0 0 {name=p57 lab=dig_out[0:11]}
C {iopin.sym} -340 130 0 0 {name=p58 lab=vss_3v3}
C {iopin.sym} -340 160 0 0 {name=p59 lab=vdd_3v3}
C {iopin.sym} -250 130 0 0 {name=p60 lab=vss_5v0}
C {iopin.sym} -250 160 0 0 {name=p61 lab=vdd_5v0}
C {lab_pin.sym} -540 80 1 0 {name=p4 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -1040 100 1 0 {name=p10 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -1000 100 1 0 {name=p14 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -540 320 1 0 {name=p62 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -1040 340 1 0 {name=p63 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -1000 340 1 0 {name=p64 sig_type=std_logic lab=vdd_3v3}
C {iopin.sym} -30 10 0 0 {name=p6 lab=s13_an[0]}
C {iopin.sym} -30 40 0 0 {name=p12 lab=s13_an[1]}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} -330 950 0 0 {name=x2}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 0 950 0 0 {name=x9}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 330 950 0 0 {name=x10}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 660 950 0 0 {name=x11}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 990 950 0 0 {name=x12}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 1320 950 0 0 {name=x13}
C {lab_pin.sym} -440 790 1 0 {name=p13 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -410 790 1 0 {name=p65 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -110 790 1 0 {name=p66 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -80 790 1 0 {name=p67 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 220 790 1 0 {name=p68 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 250 790 1 0 {name=p69 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 550 790 1 0 {name=p70 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 580 790 1 0 {name=p71 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 880 790 1 0 {name=p72 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 910 790 1 0 {name=p73 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 1210 790 1 0 {name=p74 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} 1240 790 1 0 {name=p75 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -370 790 1 0 {name=p76 sig_type=std_logic lab=DAC_B[0]}
C {lab_pin.sym} -260 790 1 0 {name=p77 sig_type=std_logic lab=DAC_B[1]}
C {lab_pin.sym} -40 790 1 0 {name=p78 sig_type=std_logic lab=DAC_B[2]}
C {lab_pin.sym} 70 790 1 0 {name=p79 sig_type=std_logic lab=DAC_B[3]}
C {lab_pin.sym} 290 790 1 0 {name=p80 sig_type=std_logic lab=DAC_B[4]}
C {lab_pin.sym} 400 790 1 0 {name=p81 sig_type=std_logic lab=DAC_B[5]}
C {lab_pin.sym} 620 790 1 0 {name=p82 sig_type=std_logic lab=DAC_B[6]}
C {lab_pin.sym} 730 790 1 0 {name=p83 sig_type=std_logic lab=DAC_B[7]}
C {lab_pin.sym} 950 790 1 0 {name=p84 sig_type=std_logic lab=DAC_B[8]}
C {lab_pin.sym} 1060 790 1 0 {name=p85 sig_type=std_logic lab=DAC_B[9]}
C {lab_pin.sym} 1280 790 1 0 {name=p86 sig_type=std_logic lab=DAC_B[10]}
C {lab_pin.sym} 1390 790 1 0 {name=p87 sig_type=std_logic lab=dig_out[1]}
C {lab_pin.sym} -530 870 2 1 {name=p88 sig_type=std_logic lab=dig_in[13]}
C {lab_pin.sym} -530 890 2 1 {name=p89 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} -530 910 2 1 {name=p90 sig_type=std_logic lab=dig_in[15]}
C {lab_pin.sym} 820 640 2 0 {name=p101 sig_type=std_logic lab=analog_bus0}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -270 470 0 1 {name=M1
L=1.50u
W=40u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {lab_pin.sym} -290 420 1 0 {name=p102 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -600 -160 1 0 {name=p103 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -580 -160 1 0 {name=p104 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -600 80 1 0 {name=p105 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -580 80 1 0 {name=p106 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -600 320 1 0 {name=p107 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -580 320 1 0 {name=p108 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -820 -10 3 0 {name=p110 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -800 200 3 0 {name=p33 sig_type=std_logic lab=Drainline_Indirect}
C {lab_pin.sym} -820 230 3 0 {name=p34 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -800 440 3 0 {name=p111 sig_type=std_logic lab=Drainline_Indirect}
C {lab_pin.sym} -820 470 3 0 {name=p112 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -210 930 1 1 {name=p91 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} -190 930 1 1 {name=p92 sig_type=std_logic lab=dig_in[15]}
C {lab_pin.sym} 120 930 1 1 {name=p93 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} 140 930 1 1 {name=p94 sig_type=std_logic lab=dig_in[15]}
C {lab_pin.sym} 450 930 1 1 {name=p95 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} 470 930 1 1 {name=p96 sig_type=std_logic lab=dig_in[15]}
C {lab_pin.sym} 780 930 1 1 {name=p97 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} 800 930 1 1 {name=p98 sig_type=std_logic lab=dig_in[15]}
C {lab_pin.sym} 1110 930 1 1 {name=p99 sig_type=std_logic lab=dig_in[14]}
C {lab_pin.sym} 1130 930 1 1 {name=p100 sig_type=std_logic lab=dig_in[15]}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 340 130 0 0 {name=M2[0:9]
L=0.28u
W=0.22u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 360 180 3 0 {name=p121 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} 360 80 3 1 {name=p122 sig_type=std_logic lab=dig_out[2:11]}
C {lab_pin.sym} 300 130 0 0 {name=p123 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -320 470 3 0 {name=p124 sig_type=std_logic lab=vdd_3v3}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} -50 340 2 0 {name=C1
W=20e-6
L=20e-6
model=cap_mim_2f0fF
spiceprefix=X
m=6}
C {lab_pin.sym} -50 290 2 1 {name=p125 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -560 80 1 0 {name=p3 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} -560 320 1 0 {name=p5 sig_type=std_logic lab=s13_an[0]}
C {lab_pin.sym} 50 330 1 0 {name=p115 sig_type=std_logic lab=s13_an[0]}
C {noconn.sym} -500 -70 0 1 {name=l1}
C {noconn.sym} -500 170 0 1 {name=l2}
C {noconn.sym} -500 410 0 1 {name=l3}
C {lab_pin.sym} -500 -110 0 1 {name=p16 sig_type=std_logic lab=Vd_R[0:3]}
C {lab_pin.sym} -500 130 0 1 {name=p109 sig_type=std_logic lab=Vd_R[4:7]}
C {lab_pin.sym} -500 370 0 1 {name=p113 sig_type=std_logic lab=Vd_R[8:11]}
C {GF180_Chipalooza/1_Design/NonOvCLKGen/design/NonOvCLKGen.sym} -980 760 0 0 {name=x14}
C {GF180_Chipalooza/1_Design/NonOvCLKGen/design/NonOvCLKGen.sym} -980 960 0 0 {name=x15}
C {lab_pin.sym} -1160 730 0 0 {name=p114 sig_type=std_logic lab=dig_in[19]}
C {lab_pin.sym} -1160 930 0 0 {name=p116 sig_type=std_logic lab=dig_in[20]}
C {lab_pin.sym} -810 730 2 0 {name=p117 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -810 770 2 0 {name=p119 sig_type=std_logic lab=vss_3v3}
C {lab_pin.sym} -810 930 2 0 {name=p126 sig_type=std_logic lab=vdd_3v3}
C {lab_pin.sym} -810 970 2 0 {name=p127 sig_type=std_logic lab=vss_3v3}
C {code_shown.sym} -160 -200 0 0 {name=BLOCKS
only_toplevel=false 
value="
xant dig_in[16] vdd_3v3 vdd_3v3 vss_3v3 vss_3v3 gf180mcu_fd_sc_mcu7t5v0__antenna
xvtun s13_an[1] VTUN_CLKA vdd_3v3 VTUN_CLKB VTUN_PUMP
xvinj s13_an[0] vdd_3v3 VINJ_CLKA VINJ_CLKB VINJ_PUMP
xr_vtun s13_an[1] vss_3v3 vss_3v3 ppolyf_u_1k r_width=1e-6 r_length=1000e-6
"}
C {code_shown.sym} -30 -420 0 0 {name=BLOCKS1
only_toplevel=false 
place=end
value="
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
.subckt VTUN_PUMP VTUN CLKA VDD CLKB
.ends
.subckt VINJ_PUMP VINJ VDD CLKA CLKB
.ends
"}
