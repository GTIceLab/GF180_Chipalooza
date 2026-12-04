v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 110 -210 110 -180 {lab=VINJ}
N 130 -210 130 -180 {lab=VTUN}
N 150 -210 150 -180 {lab=Vsel}
N 170 -210 170 -180 {lab=Vg}
N 190 -210 190 -180 {lab=Vbias}
N 330 -190 330 -160 {lab=VDD}
N 350 -190 350 -160 {lab=GND}
N 450 -190 450 -160 {lab=Vref}
N 510 -190 510 -160 {lab=VDD}
N 530 -190 530 -160 {lab=GND}
N 110 -180 110 -160 {lab=VINJ}
N 130 -180 130 -160 {lab=VTUN}
N 150 -180 150 -160 {lab=Vsel}
N 170 -180 170 -160 {lab=Vg}
N 190 -180 190 -160 {lab=Vbias}
N 330 -210 330 -190 {lab=VDD}
N 350 -210 350 -190 {lab=GND}
N 450 -210 450 -190 {lab=Vref}
N 510 -210 510 -190 {lab=VDD}
N 530 -210 530 -190 {lab=GND}
N 60 -110 90 -110 {lab=Vd_P[11:0]}
N 60 -80 90 -80 {lab=Vref}
N 610 -70 650 -70 {lab=DAC_SUM}
N 610 -130 650 -130 {lab=SEL[11:0]}
N 370 -90 420 -90 {lab=EREF[11:0]}
N -720 -80 -720 -40 {lab=Vbias}
N -720 -160 -720 -140 {lab=VINJ}
N -730 -110 -720 -110 {lab=VINJ}
N -730 -140 -730 -110 {lab=VINJ}
N -730 -140 -720 -140 {lab=VINJ}
N -680 -110 -660 -110 {lab=Vbias}
N -720 -60 -660 -60 {lab=Vbias}
N -660 -110 -660 -60 {lab=Vbias}
N -660 -110 -640 -110 {lab=Vbias}
N -580 -110 -540 -110 {lab=Vbias}
N -640 -110 -580 -110 {lab=Vbias}
N 820 -130 840 -130 {lab=Vref}
N 730 -110 840 -110 {lab=DAC_SUM}
N 730 -110 730 -70 {lab=DAC_SUM}
N 650 -70 730 -70 {lab=DAC_SUM}
N 790 -90 840 -90 {lab=Ibias}
N 790 -90 790 -50 {lab=Ibias}
N 810 -70 840 -70 {lab=RST}
N 810 -70 810 -50 {lab=RST}
N 1140 -130 1170 -130 {lab=VDD}
N 1140 -110 1170 -110 {lab=GND}
N 1170 -130 1190 -130 {lab=VDD}
N 1170 -110 1190 -110 {lab=GND}
N 1140 -90 1260 -90 {lab=Vout}
N 730 -260 970 -260 {lab=DAC_SUM}
N 730 -260 730 -110 {lab=DAC_SUM}
N 1030 -260 1240 -260 {lab=Vout}
N 1240 -260 1240 -90 {lab=Vout}
N 1000 -260 1000 -240 {lab=GND}
N 1000 -320 1000 -300 {lab=RST}
C {GF180_Chipalooza/1_Design/FG_EPOT/FG_EPOT.sym} 240 -100 0 0 {name=x1[11:0]}
C {GF180_Chipalooza/1_Design/DAC_Switch/DAC_Switch.sym} 550 -40 0 0 {name=x2[11:0]}
C {lab_wire.sym} 110 -210 3 0 {name=p1 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 130 -210 3 0 {name=p2 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 150 -210 3 0 {name=p3 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 170 -210 3 0 {name=p4 sig_type=std_logic lab=Vg}
C {lab_wire.sym} 190 -210 3 0 {name=p5 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 330 -210 3 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 350 -210 3 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 510 -210 3 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 530 -210 3 0 {name=p9 sig_type=std_logic lab=GND}
C {lab_wire.sym} 450 -210 3 0 {name=p10 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 60 -110 0 0 {name=p11 sig_type=std_logic lab=Vd_P[11:0]}
C {lab_wire.sym} 60 -80 0 0 {name=p12 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 650 -70 0 1 {name=p13 sig_type=std_logic lab=DAC_SUM}
C {lab_wire.sym} 650 -130 0 1 {name=p25 sig_type=std_logic lab=SEL[11:0]}
C {lab_wire.sym} 380 -90 1 1 {name=p26 sig_type=std_logic lab=EREF[11:0]}
C {isource.sym} -720 -10 0 0 {name=I1 value=30u}
C {gnd.sym} -720 20 0 0 {name=l7 lab=0}
C {lab_wire.sym} -720 -160 0 0 {name=p14 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -540 -110 0 1 {name=p15 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -700 -110 0 1 {name=M10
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
C {devices/code_shown.sym} -750 120 0 0 {name=NGSPICE only_toplevel=true
value="** ================= design point =================
.param Vref_val=0.25
.param Trst=4u Tstart=5.01u Tc=100n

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

** ================= DAC opamp bias (ramped with the supplies) =================
Ibias Ibias 0 PWL(0 0 1u 8u)

** ================= SEL: binary counter, code k on [Tstart+k*Tc, Tstart+(k+1)*Tc] =================
VS0  SEL[0]  0 PULSE(0 2.5 \{Tstart+1*Tc\}    1n 1n \{1*Tc-1n\}    \{2*Tc\})
VS1  SEL[1]  0 PULSE(0 2.5 \{Tstart+2*Tc\}    1n 1n \{2*Tc-1n\}    \{4*Tc\})
VS2  SEL[2]  0 PULSE(0 2.5 \{Tstart+4*Tc\}    1n 1n \{4*Tc-1n\}    \{8*Tc\})
VS3  SEL[3]  0 PULSE(0 2.5 \{Tstart+8*Tc\}    1n 1n \{8*Tc-1n\}    \{16*Tc\})
VS4  SEL[4]  0 PULSE(0 2.5 \{Tstart+16*Tc\}   1n 1n \{16*Tc-1n\}   \{32*Tc\})
VS5  SEL[5]  0 PULSE(0 2.5 \{Tstart+32*Tc\}   1n 1n \{32*Tc-1n\}   \{64*Tc\})
VS6  SEL[6]  0 PULSE(0 2.5 \{Tstart+64*Tc\}   1n 1n \{64*Tc-1n\}   \{128*Tc\})
VS7  SEL[7]  0 PULSE(0 2.5 \{Tstart+128*Tc\}  1n 1n \{128*Tc-1n\}  \{256*Tc\})
VS8  SEL[8]  0 PULSE(0 2.5 \{Tstart+256*Tc\}  1n 1n \{256*Tc-1n\}  \{512*Tc\})
VS9  SEL[9]  0 PULSE(0 2.5 \{Tstart+512*Tc\}  1n 1n \{512*Tc-1n\}  \{1024*Tc\})
VS10 SEL[10] 0 PULSE(0 2.5 \{Tstart+1024*Tc\} 1n 1n \{1024*Tc-1n\} \{2048*Tc\})
VS11 SEL[11] 0 PULSE(0 2.5 \{Tstart+2048*Tc\} 1n 1n \{2048*Tc-1n\} \{4096*Tc\})

** ================= Cfb = 2 MIM units; reset: RST 2.5 V until Trst =================
XCfb1 DAC_SUM Vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
XCfb2 DAC_SUM Vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
VRST RST 0 PWL(0 2.5 \{Trst\} 2.5 \{Trst+10n\} 0)

** ================= injection currents (A), 1 us pulse -> Q = I * 1us (linear caps) =================
.param I0=63.392n  I1=63.786n  I2=64.572n  I3=66.146n
.param I4=69.291n  I5=75.581n  I6=88.155n  I7=113.292n
.param I8=163.538n I9=263.994n I10=464.886n I11=867.122n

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
Eer11 er11 0 EREF[11] 0 1



** gmin=1e-24: the default 1e-12 S leaks ~0.3 pA off every floating gate
.options method=gear gmin=1e-24 reltol=1e-5

.control
  ** output grid = tstep (100 ns); code k is sampled 90 ns into its slot, at 5.1u + k*100n
  tran 100n 414.7u 0 5n

  ** sanity checks: programming, FG hold, and the opamp's reset level
  meas tran e0_chk  FIND v(er0)  AT=3.9u
  meas tran e11_chk FIND v(er11) AT=3.9u
  meas tran e0_end  FIND v(er0)  AT=414.5u
  meas tran e11_end FIND v(er11) AT=414.5u
  meas tran vo_rst  FIND v(Vout) AT=4.9u
  ** full staircase, raw waveform
  plot v(Vout) xlimit 3.9u 414.7u
  ** zoom: first 16 codes, so the individual LSB steps show
  plot v(Vout) xlimit 5u 6.7u

  ** resample onto the 100 ns grid; index 51 = 5.1u = code 0
  linearize v(Vout)
  let vl  = v(Vout)
  let v   = vl[51,4146]
  let k   = vector(4096)
  let lsb = (v[4095] - v[0]) / 4095
  let inl = (v - v[0] - k*lsb) / lsb
  let dnl = (v[1,4095] - v[0,4094]) / lsb - 1
  ** sampled output vs code: one point per code
  plot v vs k
  let k2  = vector(4095)

  let v0 = v[0]
  let v4095 = v[4095]
  let lsb_uV  = lsb * 1e6
  let inl_max = vecmax(inl)
  let inl_min = vecmin(inl)
  let dnl_max = vecmax(dnl)
  let dnl_min = vecmin(dnl)

  echo code0_V code4095_V lsb_uV INL_max INL_min DNL_max DNL_min > cdac_inl.txt
  echo $&v0 $&v4095 $&lsb_uV $&inl_max $&inl_min $&dnl_max $&dnl_min >> cdac_inl.txt
  echo code0_V code4095_V lsb_uV INL_max INL_min DNL_max DNL_min
  echo $&v0 $&v4095 $&lsb_uV $&inl_max $&inl_min $&dnl_max $&dnl_min
  wrdata cdac_inl_curve.txt inl

  plot inl vs k
  plot dnl vs k2
.endc
"}
C {devices/code_shown.sym} -1770 -480 0 0 {name=MODELS1 only_toplevel=true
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
C {GF180_Chipalooza/1_Design/DAC_OTA/DAC_OTA.sym} 990 -100 0 0 {name=x3}
C {lab_wire.sym} 820 -130 0 0 {name=p16 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 810 -50 3 0 {name=p17 sig_type=std_logic lab=RST}
C {lab_wire.sym} 1190 -130 0 0 {name=p18 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 1190 -110 0 0 {name=p19 sig_type=std_logic lab=GND}
C {lab_wire.sym} 1260 -90 0 1 {name=p20 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 790 -50 3 0 {name=p21 sig_type=std_logic lab=Ibias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 1000 -280 3 1 {name=M1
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
C {lab_wire.sym} 1000 -240 2 0 {name=p22 sig_type=std_logic lab=GND}
C {lab_wire.sym} 1000 -320 0 0 {name=p23 sig_type=std_logic lab=RST}
