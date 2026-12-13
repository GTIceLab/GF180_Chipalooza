v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 10 -140 10 -110 {lab=VINJ}
N 30 -140 30 -110 {lab=VTUN}
N 50 -140 50 -110 {lab=Vsel}
N 70 -140 70 -110 {lab=Vg}
N 90 -140 90 -110 {lab=Vbias}
N 230 -120 230 -90 {lab=VDD}
N 250 -120 250 -90 {lab=GND}
N 350 -120 350 -90 {lab=Vref}
N 410 -120 410 -90 {lab=VDD}
N 430 -120 430 -90 {lab=GND}
N 10 -110 10 -90 {lab=VINJ}
N 30 -110 30 -90 {lab=VTUN}
N 50 -110 50 -90 {lab=Vsel}
N 70 -110 70 -90 {lab=Vg}
N 90 -110 90 -90 {lab=Vbias}
N 230 -140 230 -120 {lab=VDD}
N 250 -140 250 -120 {lab=GND}
N 350 -140 350 -120 {lab=Vref}
N 410 -140 410 -120 {lab=VDD}
N 430 -140 430 -120 {lab=GND}
N -40 -40 -10 -40 {lab=Vd_P[11:0]}
N -40 -10 -10 -10 {lab=Vref}
N 510 0 550 0 {lab=DAC_SUM}
N 510 -60 550 -60 {lab=SEL[11:0]}
N 270 -20 320 -20 {lab=Vi[11:0]}
N 550 -0 630 0 {lab=DAC_SUM}
N 630 -30 630 -0 {lab=DAC_SUM}
N 630 -30 670 -30 {lab=DAC_SUM}
N 660 -50 670 -50 {lab=Vref}
N 660 -90 660 -50 {lab=Vref}
N 640 -10 670 -10 {lab=DAC_OTA_Bias}
N 640 -10 640 40 {lab=DAC_OTA_Bias}
N 650 10 670 10 {lab=RST}
N 650 10 650 40 {lab=RST}
N 970 -50 1000 -50 {lab=VDD}
N 970 -30 1000 -30 {lab=GND}
N 970 -10 1000 -10 {lab=Vout}
N 1000 -10 1060 -10 {lab=Vout}
N 840 -200 840 -180 {lab=GND}
N 840 -260 840 -240 {lab=RST}
N 870 -200 1040 -200 {lab=Vout}
N 1040 -200 1040 -10 {lab=Vout}
N 630 -200 810 -200 {lab=DAC_SUM}
N 630 -200 630 -30 {lab=DAC_SUM}
N 870 -410 1040 -410 {lab=Vout}
N 1040 -410 1040 -200 {lab=Vout}
N 630 -410 810 -410 {lab=DAC_SUM}
N 630 -410 630 -200 {lab=DAC_SUM}
N 630 -540 810 -540 {lab=DAC_SUM}
N 630 -540 630 -410 {lab=DAC_SUM}
N 870 -540 1040 -540 {lab=Vout}
N 1040 -540 1040 -410 {lab=Vout}
C {GF180_Chipalooza/1_Design/FG_EPOT/FG_EPOT.sym} 140 -30 0 0 {name=x1[11:0]}
C {GF180_Chipalooza/1_Design/DAC_Switch/DAC_Switch.sym} 450 30 0 0 {name=x2[11:0]}
C {lab_wire.sym} 10 -140 3 0 {name=p1 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 30 -140 3 0 {name=p2 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 50 -140 3 0 {name=p3 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 70 -140 3 0 {name=p4 sig_type=std_logic lab=Vg}
C {lab_wire.sym} 90 -140 3 0 {name=p5 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 230 -140 3 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 250 -140 3 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 410 -140 3 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 430 -140 3 0 {name=p9 sig_type=std_logic lab=GND}
C {lab_wire.sym} 350 -140 3 0 {name=p10 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -40 -40 0 0 {name=p11 sig_type=std_logic lab=Vd_P[11:0]}
C {lab_wire.sym} -40 -10 0 0 {name=p12 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 550 0 0 1 {name=p13 sig_type=std_logic lab=DAC_SUM}
C {iopin.sym} -250 -190 0 0 {name=p14 lab=VDD}
C {iopin.sym} -250 -170 0 0 {name=p15 lab=VINJ}
C {iopin.sym} -250 -150 0 0 {name=p16 lab=VTUN}
C {iopin.sym} -250 -130 0 0 {name=p17 lab=GND}
C {ipin.sym} -230 -90 0 0 {name=p18 lab=Vref}
C {ipin.sym} -230 -70 0 0 {name=p19 lab=Vsel}
C {ipin.sym} -230 -50 0 0 {name=p20 lab=Vg}
C {ipin.sym} -230 -30 0 0 {name=p21 lab=Vbias}
C {iopin.sym} -250 -110 0 0 {name=p22 lab=Vd_P[11:0]}
C {ipin.sym} -230 -10 0 0 {name=p24 lab=SEL[11:0]}
C {lab_wire.sym} 550 -60 0 1 {name=p25 sig_type=std_logic lab=SEL[11:0]}
C {lab_wire.sym} 280 -20 1 1 {name=p26 sig_type=std_logic lab=Vi[11:0]}
C {GF180_Chipalooza/1_Design/DAC_OTA/DAC_OTA.sym} 820 -20 0 0 {name=x1}
C {lab_wire.sym} 660 -90 3 1 {name=p27 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 1000 -50 0 1 {name=p28 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 1000 -30 0 1 {name=p29 sig_type=std_logic lab=GND}
C {ipin.sym} -230 10 0 0 {name=p30 lab=DAC_OTA_Bias}
C {lab_wire.sym} 640 40 3 0 {name=p31 sig_type=std_logic lab=DAC_OTA_Bias}
C {lab_wire.sym} 650 40 1 1 {name=p32 sig_type=std_logic lab=RST}
C {ipin.sym} -230 30 0 0 {name=p33 lab=RST}
C {lab_wire.sym} 1060 -10 0 1 {name=p23 sig_type=std_logic lab=Vout}
C {opin.sym} -250 50 0 0 {name=p34 lab=Vout}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 840 -220 3 1 {name=M1
L=0.28u
W=4u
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
C {lab_wire.sym} 840 -180 2 0 {name=p35 sig_type=std_logic lab=GND}
C {lab_wire.sym} 840 -260 0 0 {name=p36 sig_type=std_logic lab=RST}
C {opin.sym} -250 70 0 0 {name=p37 lab=Vi[0:11]}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 840 -410 3 1 {name=C1
W=11.54e-6
L=8e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 840 -540 3 1 {name=C2
W=11.54e-6
L=8e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
