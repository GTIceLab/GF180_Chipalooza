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
C {opin.sym} -250 10 0 0 {name=p23 lab=DAC_SUM}
C {ipin.sym} -230 -10 0 0 {name=p24 lab=SEL[11:0]}
C {lab_wire.sym} 550 -60 0 1 {name=p25 sig_type=std_logic lab=SEL[11:0]}
C {lab_wire.sym} 280 -20 1 1 {name=p26 sig_type=std_logic lab=Vi[11:0]}
