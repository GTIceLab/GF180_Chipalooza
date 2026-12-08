v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -200 -70 -180 -70 {lab=#net1}
N -200 140 -180 140 {lab=#net2}
N -200 350 -180 350 {lab=#net3}
N -520 -110 -460 -110 {lab=#net4}
N -520 -90 -460 -90 {lab=#net5}
N -760 -40 -740 -40 {lab=#net6}
N -760 170 -740 170 {lab=#net7}
N -760 380 -740 380 {lab=#net8}
N -520 310 -460 310 {lab=#net9}
N -520 330 -460 330 {lab=#net10}
N -520 100 -460 100 {lab=#net11}
N -520 120 -460 120 {lab=#net12}
N -240 -160 -240 -140 {lab=VINJ}
N -220 -160 -220 -140 {lab=GND}
N -240 50 -240 70 {lab=VINJ}
N -220 50 -220 70 {lab=GND}
N -240 260 -240 280 {lab=VINJ}
N -220 260 -220 280 {lab=GND}
N -630 -140 -630 -120 {lab=VINJ}
N -720 -140 -720 -120 {lab=GND}
N -630 70 -630 90 {lab=VINJ}
N -720 70 -720 90 {lab=GND}
N -630 280 -630 300 {lab=VINJ}
N -720 280 -720 300 {lab=GND}
N -680 -140 -680 -120 {lab=VDD}
N -680 70 -680 90 {lab=VDD}
N -680 280 -680 300 {lab=VDD}
N 90 -110 90 -90 {lab=VINJ}
N 70 -110 70 -90 {lab=VDD}
N 130 -110 130 -90 {lab=GND}
N 110 -110 110 -90 {lab=VTUN}
N 170 -110 170 -90 {lab=GND}
N 220 -110 220 -90 {lab=DAC_OTA_Ibias}
N -20 -50 -0 -50 {lab=#net13}
N -20 -30 -0 -30 {lab=#net14}
N -20 -10 -0 -10 {lab=#net15}
N -20 10 -0 10 {lab=#net16}
N -20 30 -0 30 {lab=#net17}
N -20 50 -0 50 {lab=#net18}
N -20 480 0 480 {lab=#net13}
N -20 500 0 500 {lab=#net14}
N -20 520 0 520 {lab=#net15}
N -20 540 0 540 {lab=#net16}
N -20 560 0 560 {lab=#net17}
N -20 580 0 580 {lab=#net18}
N 90 420 90 440 {lab=VINJ}
N 70 420 70 440 {lab=VDD}
N 130 420 130 440 {lab=GND}
N 110 420 110 440 {lab=VTUN}
N 170 420 170 440 {lab=GND}
N 220 420 220 440 {lab=DAC_OTA_Ibias}
C {GF180_Chipalooza/1_Design/CDAC/CDAC.sym} 150 0 0 0 {name=x1}
C {GF180_Chipalooza/1_Design/CDAC/CDAC.sym} 150 530 0 0 {name=x2}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -330 -60 0 0 {name=x3}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -330 150 0 0 {name=x4}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} -330 360 0 0 {name=x5}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -650 -60 0 0 {name=x6}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -650 150 0 0 {name=x7}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} -650 360 0 0 {name=x8}
C {lab_pin.sym} -240 -160 1 0 {name=p1 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -220 -160 1 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -240 50 1 0 {name=p3 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -220 50 1 0 {name=p4 sig_type=std_logic lab=GND}
C {lab_pin.sym} -240 260 1 0 {name=p5 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -220 260 1 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_pin.sym} -630 -140 1 0 {name=p7 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -720 -140 1 0 {name=p8 sig_type=std_logic lab=GND}
C {lab_pin.sym} -630 70 1 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -720 70 1 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_pin.sym} -630 280 1 0 {name=p11 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} -720 280 1 0 {name=p12 sig_type=std_logic lab=GND}
C {lab_pin.sym} -680 280 1 0 {name=p13 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -680 70 1 0 {name=p14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -680 -140 1 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 90 -110 1 0 {name=p16 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} 70 -110 1 0 {name=p17 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 130 -110 1 0 {name=p18 sig_type=std_logic lab=GND}
C {lab_pin.sym} 110 -110 1 0 {name=p19 sig_type=std_logic lab=VTUN}
C {lab_pin.sym} 170 -110 1 0 {name=p20 sig_type=std_logic lab=GND}
C {lab_pin.sym} 220 -110 1 0 {name=p21 sig_type=std_logic lab=DAC_OTA_Ibias}
C {lab_pin.sym} 90 420 1 0 {name=p22 sig_type=std_logic lab=VINJ}
C {lab_pin.sym} 70 420 1 0 {name=p23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 130 420 1 0 {name=p24 sig_type=std_logic lab=GND}
C {lab_pin.sym} 110 420 1 0 {name=p25 sig_type=std_logic lab=VTUN}
C {lab_pin.sym} 170 420 1 0 {name=p26 sig_type=std_logic lab=GND}
C {lab_pin.sym} 220 420 1 0 {name=p27 sig_type=std_logic lab=DAC_OTA_Ibias}
