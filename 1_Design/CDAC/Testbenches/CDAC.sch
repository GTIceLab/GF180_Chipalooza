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
N 270 -20 320 -20 {lab=EREF[11:0]}
N -820 -10 -820 30 {lab=Vbias}
N -820 -90 -820 -70 {lab=VINJ}
N -830 -40 -820 -40 {lab=VINJ}
N -830 -70 -830 -40 {lab=VINJ}
N -830 -70 -820 -70 {lab=VINJ}
N -780 -40 -760 -40 {lab=Vbias}
N -820 10 -760 10 {lab=Vbias}
N -760 -40 -760 10 {lab=Vbias}
N -760 -40 -740 -40 {lab=Vbias}
N -680 -40 -640 -40 {lab=Vbias}
N -740 -40 -680 -40 {lab=Vbias}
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
C {lab_wire.sym} 550 -60 0 1 {name=p25 sig_type=std_logic lab=SEL[11:0]}
C {lab_wire.sym} 280 -20 1 1 {name=p26 sig_type=std_logic lab=EREF[11:0]}
C {isource.sym} -820 60 0 0 {name=I1 value=30u}
C {gnd.sym} -820 90 0 0 {name=l7 lab=0}
C {lab_wire.sym} -820 -90 0 0 {name=p14 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -640 -40 0 1 {name=p15 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -800 -40 0 1 {name=M10
L=1.5u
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
C {devices/code_shown.sym} -850 190 0 0 {name=NGSPICE only_toplevel=true
value="** ================= design point =================
.param Vref_val=0.25

** ================= supplies and lines, ramped from 0 =================
VDD  VDD  0 PWL(0 0 1u 2.5)
VINJ VINJ 0 PWL(0 0 1u 2.5)
Vsel Vsel 0 PWL(0 0 1u 2.5)
VTUN VTUN 0 0
Vg   Vg   0 0
Vref Vref 0 PWL(0 0 1u \{Vref_val\})
VdP0  Vd_P[0]  0 PWL(0 0 1u 2.5)
VdP1  Vd_P[1]  0 PWL(0 0 1u 2.5)
VdP2  Vd_P[2]  0 PWL(0 0 1u 2.5)
VdP3  Vd_P[3]  0 PWL(0 0 1u 2.5)
VdP4  Vd_P[4]  0 PWL(0 0 1u 2.5)
VdP5  Vd_P[5]  0 PWL(0 0 1u 2.5)
VdP6  Vd_P[6]  0 PWL(0 0 1u 2.5)
VdP7  Vd_P[7]  0 PWL(0 0 1u 2.5)
VdP8  Vd_P[8]  0 PWL(0 0 1u 2.5)
VdP9  Vd_P[9]  0 PWL(0 0 1u 2.5)
VdP10 Vd_P[10] 0 PWL(0 0 1u 2.5)
VdP11 Vd_P[11] 0 PWL(0 0 1u 2.5)

** ================= SEL all released =================
VS0  SEL[0]  0 0
VS1  SEL[1]  0 0
VS2  SEL[2]  0 0
VS3  SEL[3]  0 0
VS4  SEL[4]  0 0
VS5  SEL[5]  0 0
VS6  SEL[6]  0 0
VS7  SEL[7]  0 0
VS8  SEL[8]  0 0
VS9  SEL[9]  0 0
VS10 SEL[10] 0 0
VS11 SEL[11] 0 0

** ================= DAC opamp (behavioral), reset always on =================
.param gm_dac=1.03m Itail_dac=137u A_dac=300
Bdac 0 vout I = \{Itail_dac\}*tanh(\{gm_dac\}*(v(Vref)-v(DAC_SUM))/\{Itail_dac\})
Rodac vout 0 \{A_dac/gm_dac\}
Codac vout 0 100f
Cfb  DAC_SUM vout 400f
Rrst DAC_SUM vout 100

** ================= injection currents (A), 1 us pulse -> Q = I * 1us =================
* bits 0-7 from the single-cell runs; bits 8-11 from the last CDAC plot (refine after this run)
.param I0=64.443n  I1=64.767n  I2=65.417n  I3=66.717n
.param I4=69.325n  I5=74.588n  I6=85.188n  I7=106.787n
.param I8=151.335n I9=244.596n I10=439.738n I11=839.762n

* 20 ns edges; area = I*(0.98u + 0.02u) = I*1us
Iinj0  x1[0].vfg  0 PWL(0 0 1.5u 0 1.52u \{I0\}  2.5u \{I0\}  2.52u 0)
Iinj1  x1[1].vfg  0 PWL(0 0 1.5u 0 1.52u \{I1\}  2.5u \{I1\}  2.52u 0)
Iinj2  x1[2].vfg  0 PWL(0 0 1.5u 0 1.52u \{I2\}  2.5u \{I2\}  2.52u 0)
Iinj3  x1[3].vfg  0 PWL(0 0 1.5u 0 1.52u \{I3\}  2.5u \{I3\}  2.52u 0)
Iinj4  x1[4].vfg  0 PWL(0 0 1.5u 0 1.52u \{I4\}  2.5u \{I4\}  2.52u 0)
Iinj5  x1[5].vfg  0 PWL(0 0 1.5u 0 1.52u \{I5\}  2.5u \{I5\}  2.52u 0)
Iinj6  x1[6].vfg  0 PWL(0 0 1.5u 0 1.52u \{I6\}  2.5u \{I6\}  2.52u 0)
Iinj7  x1[7].vfg  0 PWL(0 0 1.5u 0 1.52u \{I7\}  2.5u \{I7\}  2.52u 0)
Iinj8  x1[8].vfg  0 PWL(0 0 1.5u 0 1.52u \{I8\}  2.5u \{I8\}  2.52u 0)
Iinj9  x1[9].vfg  0 PWL(0 0 1.5u 0 1.52u \{I9\}  2.5u \{I9\}  2.52u 0)
Iinj10 x1[10].vfg 0 PWL(0 0 1.5u 0 1.52u \{I10\} 2.5u \{I10\} 2.52u 0)
Iinj11 x1[11].vfg 0 PWL(0 0 1.5u 0 1.52u \{I11\} 2.5u \{I11\} 2.52u 0)

** ================= plain-named copies for .control =================
Eer0  er0  0 EREF[0]  0 1
Eer1  er1  0 EREF[1]  0 1
Eer2  er2  0 EREF[2]  0 1
Eer3  er3  0 EREF[3]  0 1
Eer4  er4  0 EREF[4]  0 1
Eer5  er5  0 EREF[5]  0 1
Eer6  er6  0 EREF[6]  0 1
Eer7  er7  0 EREF[7]  0 1
Eer8  er8  0 EREF[8]  0 1
Eer9  er9  0 EREF[9]  0 1
Eer10 er10 0 EREF[10] 0 1
Eer11 er11 0 EREF[11] 0 1

.options cshunt=1e-17 rshunt=1e12

.control
  tran 10n 4u
  meas tran e0  FIND v(er0)  AT=3.9u
  meas tran e1  FIND v(er1)  AT=3.9u
  meas tran e2  FIND v(er2)  AT=3.9u
  meas tran e3  FIND v(er3)  AT=3.9u
  meas tran e4  FIND v(er4)  AT=3.9u
  meas tran e5  FIND v(er5)  AT=3.9u
  meas tran e6  FIND v(er6)  AT=3.9u
  meas tran e7  FIND v(er7)  AT=3.9u
  meas tran e8  FIND v(er8)  AT=3.9u
  meas tran e9  FIND v(er9)  AT=3.9u
  meas tran e10 FIND v(er10) AT=3.9u
  meas tran e11 FIND v(er11) AT=3.9u
  plot v(er11) v(er10) v(er9) v(er8) v(vout)
  plot v(er7) v(er6) v(er5) v(er4) v(er3) v(er2) v(er1) v(er0)
.endc
"}
C {devices/code_shown.sym} -1870 -410 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
*.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
* .lib /home/icelab/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice moscap_typical

.options method=gear cshunt=1e-17 rshunt=1e12

.subckt cap_pmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
.param A=\{c_length*c_width\} c1=0.001325 c2=0.000865 c3=-1.42857 c4=0.642857
C0 1 2 \{A*c1\}
B1 1 2 I = ddt(\{A*c2/c3\}*(abs(\{c3\}*v(1,2)+\{c4\}) + ln(1+exp(-2*abs(\{c3\}*v(1,2)+\{c4\})))))
.ends
.subckt cap_nmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
.param A=\{c_length*c_width\} c1=0.001293 c2=0.000863 c3=1.052632 c4=0.736842
C0 1 2 \{A*c1\}
B1 1 2 I = ddt(\{A*c2/c3\}*(abs(\{c3\}*v(1,2)+\{c4\}) + ln(1+exp(-2*abs(\{c3\}*v(1,2)+\{c4\})))))
.ends
.subckt cap_pmos_06v0 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
.param A=\{c_length*c_width\} c1=0.001107 c2=0.00107 c3=-6.25 c4=-5.75
C0 1 2 \{A*c1\}
B1 1 2 I = ddt(\{A*c2/c3\}*(abs(\{c3\}*v(1,2)+\{c4\}) + ln(1+exp(-2*abs(\{c3\}*v(1,2)+\{c4\})))))
.ends
"}
