v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -70 -120 -70 -90 {lab=VINJ}
N -50 -120 -50 -90 {lab=VTUN}
N -30 -120 -30 -90 {lab=Vsel}
N -10 -120 -10 -90 {lab=Vg}
N 10 -120 10 -90 {lab=Vbias}
N 150 -100 150 -70 {lab=VDD}
N 170 -100 170 -70 {lab=GND}
N 270 -100 270 -70 {lab=Vref}
N 330 -100 330 -70 {lab=VDD}
N 350 -100 350 -70 {lab=GND}
N -70 -90 -70 -70 {lab=VINJ}
N -50 -90 -50 -70 {lab=VTUN}
N -30 -90 -30 -70 {lab=Vsel}
N -10 -90 -10 -70 {lab=Vg}
N 10 -90 10 -70 {lab=Vbias}
N 150 -120 150 -100 {lab=VDD}
N 170 -120 170 -100 {lab=GND}
N 270 -120 270 -100 {lab=Vref}
N 330 -120 330 -100 {lab=VDD}
N 350 -120 350 -100 {lab=GND}
N -120 -20 -90 -20 {lab=Vd_P[11:0]}
N -120 10 -90 10 {lab=Vref}
N 430 20 470 20 {lab=DAC_SUM}
N 430 -40 470 -40 {lab=SEL[11:0]}
N 190 0 240 0 {lab=EREF[11:0]}
N -900 10 -900 50 {lab=Vbias}
N -900 -70 -900 -50 {lab=VINJ}
N -910 -20 -900 -20 {lab=VINJ}
N -910 -50 -910 -20 {lab=VINJ}
N -910 -50 -900 -50 {lab=VINJ}
N -860 -20 -840 -20 {lab=Vbias}
N -900 30 -840 30 {lab=Vbias}
N -840 -20 -840 30 {lab=Vbias}
N -840 -20 -820 -20 {lab=Vbias}
N -760 -20 -720 -20 {lab=Vbias}
N -820 -20 -760 -20 {lab=Vbias}
N 640 -40 660 -40 {lab=Vref}
N 550 -20 660 -20 {lab=DAC_SUM}
N 550 -20 550 20 {lab=DAC_SUM}
N 470 20 550 20 {lab=DAC_SUM}
N 610 0 660 0 {lab=Ibias}
N 610 0 610 40 {lab=Ibias}
N 630 20 660 20 {lab=RST}
N 630 20 630 40 {lab=RST}
N 960 -40 990 -40 {lab=VDD}
N 960 -20 990 -20 {lab=GND}
N 990 -40 1010 -40 {lab=VDD}
N 990 -20 1010 -20 {lab=GND}
N 960 0 1080 0 {lab=Vout}
N 550 -170 790 -170 {lab=DAC_SUM}
N 550 -170 550 -20 {lab=DAC_SUM}
N 850 -170 1060 -170 {lab=Vout}
N 1060 -170 1060 0 {lab=Vout}
N 820 -170 820 -150 {lab=GND}
N 820 -230 820 -210 {lab=RST}
C {GF180_Chipalooza/1_Design/FG_EPOT/FG_EPOT.sym} 60 -10 0 0 {name=x1[11:0]}
C {GF180_Chipalooza/1_Design/DAC_Switch/DAC_Switch.sym} 370 50 0 0 {name=x2[11:0]}
C {lab_wire.sym} -70 -120 3 0 {name=p1 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -50 -120 3 0 {name=p2 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} -30 -120 3 0 {name=p3 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} -10 -120 3 0 {name=p4 sig_type=std_logic lab=Vg}
C {lab_wire.sym} 10 -120 3 0 {name=p5 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 150 -120 3 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 170 -120 3 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 330 -120 3 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 350 -120 3 0 {name=p9 sig_type=std_logic lab=GND}
C {lab_wire.sym} 270 -120 3 0 {name=p10 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -120 -20 0 0 {name=p11 sig_type=std_logic lab=Vd_P[11:0]}
C {lab_wire.sym} -120 10 0 0 {name=p12 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 470 20 0 1 {name=p13 sig_type=std_logic lab=DAC_SUM}
C {lab_wire.sym} 470 -40 0 1 {name=p25 sig_type=std_logic lab=SEL[11:0]}
C {lab_wire.sym} 200 0 1 1 {name=p26 sig_type=std_logic lab=EREF[11:0]}
C {isource.sym} -900 80 0 0 {name=I1 value=30u}
C {gnd.sym} -900 110 0 0 {name=l7 lab=0}
C {lab_wire.sym} -900 -70 0 0 {name=p14 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -720 -20 0 1 {name=p15 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -880 -20 0 1 {name=M10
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
C {devices/code_shown.sym} -1950 -390 0 0 {name=MODELS1 only_toplevel=true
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


.subckt cap_pmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_nmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_pmos_06v0 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
"}
C {GF180_Chipalooza/1_Design/DAC_OTA/DAC_OTA.sym} 810 -10 0 0 {name=x3}
C {lab_wire.sym} 640 -40 0 0 {name=p16 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 630 40 3 0 {name=p17 sig_type=std_logic lab=RST}
C {lab_wire.sym} 1010 -40 0 0 {name=p18 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 1010 -20 0 0 {name=p19 sig_type=std_logic lab=GND}
C {lab_wire.sym} 1080 0 0 1 {name=p20 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 610 40 3 0 {name=p21 sig_type=std_logic lab=Ibias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 820 -190 3 1 {name=M1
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
C {lab_wire.sym} 820 -150 2 0 {name=p22 sig_type=std_logic lab=GND}
C {lab_wire.sym} 820 -230 0 0 {name=p23 sig_type=std_logic lab=RST}
C {devices/code_shown.sym} -830 330 0 0 {name=NGSPICE only_toplevel=true
value="** ================= design point =================
.param Vref_val=0.25
.param Trst=4u
.param tol=244u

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

** ================= DAC opamp bias =================
Ibias Ibias 0 PWL(0 0 1u 8u)

** ================= SEL: all released; bit 11 asserts at 5u, releases at 5.5u =================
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
VS11 SEL[11] 0 PWL(0 0 5u 0 5.001u 2.5 5.5u 2.5 5.501u 0)

** ================= Cfb = 2 MIM units; reset: RST 2.5 V until Trst =================
XCfb1 DAC_SUM Vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
XCfb2 DAC_SUM Vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
VRST RST 0 PWL(0 2.5 \{Trst\} 2.5 \{Trst+10n\} 0)


** ================= injection currents (A), 1 us pulse -> Q = I * 1us (linear caps) =================
.param I0=63.392n  I1=63.786n  I2=64.572n  I3=66.146n
.param I4=69.291n  I5=75.581n  I6=88.155n  I7=113.292n
.param I8=163.538n I9=263.994n I10=464.886n I11=867.122n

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
Eer11 er11 0 EREF[11] 0 1
Esel11 s11 0 SEL[11] 0 1

** ================= linear MOS-cap stand-ins (comment out moscap_typical) =================
.subckt cap_pmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_nmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_pmos_06v0 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends

.options method=gear gmin=1e-24 reltol=1e-5

.control
  tran 0.05n 6.2u 0 0.1n

  ** ---------- assert: bit 11 plate EREF[11] -> Vref at 5u (opamp slews up ~1 V) ----------
  meas tran va_init  FIND v(Vout) AT=4.99u
  meas tran va_final FIND v(Vout) AT=5.49u
  let a_step = va_final - va_init
  let a_err  = abs(v(Vout) - va_final)
  meas tran ta_cross WHEN a_err=244e-6 FALL=LAST FROM=5u TO=5.49u
  let ta_settle = (ta_cross - 5u) * 1e9
  let v10a = va_init + 0.1*a_step
  let v90a = va_init + 0.9*a_step
  meas tran t_rise TRIG v(Vout) VAL=$&v10a TD=5u RISE=1 TARG v(Vout) VAL=$&v90a TD=5u RISE=1

  ** ---------- release: plate back onto EREF[11] at 5.5u (opamp + EPOT recovery) ----------
  meas tran vr_final FIND v(Vout) AT=6.19u
  let r_step = vr_final - va_final
  let r_err  = abs(v(Vout) - vr_final)
  meas tran tr_cross WHEN r_err=244e-6 FALL=LAST FROM=5.5u TO=6.19u
  let tr_settle = (tr_cross - 5.5u) * 1e9
  let v90r = va_final + 0.1*r_step
  let v10r = va_final + 0.9*r_step
  meas tran t_fall TRIG v(Vout) VAL=$&v90r TD=5.5u FALL=1 TARG v(Vout) VAL=$&v10r TD=5.5u FALL=1

  let t_rise_ns = t_rise * 1e9
  let t_fall_ns = t_fall * 1e9
  echo ASSERT_step_V settle_halfLSB_ns rise_10_90_ns
  echo $&a_step $&ta_settle $&t_rise_ns
  echo RELEASE_step_V settle_halfLSB_ns fall_10_90_ns
  echo $&r_step $&tr_settle $&t_fall_ns

  plot v(Vout) xlimit 4.98u 5.2u
  plot v(Vout) xlimit 5.48u 5.7u
  plot v(er11) v(s11) xlimit 4.98u 5.7u
.endc
"}
