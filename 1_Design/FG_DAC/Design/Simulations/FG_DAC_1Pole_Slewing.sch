v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 600 -660 600 -650 {lab=Vout}
N 600 -660 750 -660 {lab=Vout}
N 600 -590 600 -580 {lab=0}
N 540 -770 570 -770 {lab=VFG}
N 630 -770 660 -770 {lab=Vout}
N 980 -660 1050 -660 {lab=Vout}
N 660 -770 660 -660 {lab=Vout}
N 410 -640 560 -640 {lab=VFG}
N 540 -770 540 -640 {lab=VFG}
N 170 -670 170 -650 {lab=b9}
N 230 -670 230 -650 {lab=b10}
N 290 -670 290 -650 {lab=b11}
N 170 -730 310 -730 {lab=VFG}
N -190 -670 -190 -650 {lab=b3}
N -130 -670 -130 -650 {lab=b4}
N -70 -670 -70 -650 {lab=b5}
N -190 -730 -50 -730 {lab=VFG}
N -10 -670 -10 -650 {lab=b6}
N 50 -670 50 -650 {lab=b7}
N 110 -670 110 -650 {lab=b8}
N -10 -730 130 -730 {lab=VFG}
N 130 -730 170 -730 {lab=VFG}
N -50 -730 -10 -730 {lab=VFG}
N -370 -670 -370 -650 {lab=b0}
N -310 -670 -310 -650 {lab=b1}
N -250 -670 -250 -650 {lab=b2}
N -370 -730 -190 -730 {lab=VFG}
N 310 -730 410 -730 {lab=VFG}
N 410 -730 410 -640 {lab=VFG}
N 750 -660 980 -660 {lab=Vout}
C {gnd.sym} 600 -580 0 0 {name=l1 lab=0}
C {lab_wire.sym} 980 -660 0 0 {name=p2 sig_type=std_logic lab=Vout}
C {res.sym} 970 -630 0 0 {name=R2
value=\{ro\}
footprint=1206
device=resistor
m=1}
C {gnd.sym} 970 -600 0 0 {name=l2 lab=0}
C {capa.sym} 1050 -630 0 0 {name=C5
m=1
value=\{Cout\}
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 1050 -600 0 0 {name=l3 lab=0}
C {capa.sym} 230 -700 0 0 {name=C7
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 290 -700 0 0 {name=C8
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 170 -700 0 0 {name=C9
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 170 -650 2 1 {name=p8 sig_type=std_logic lab=b9}
C {lab_wire.sym} 230 -650 2 1 {name=p9 sig_type=std_logic lab=b10}
C {lab_wire.sym} 290 -650 2 1 {name=p10 sig_type=std_logic lab=b11}
C {lab_wire.sym} 210 -730 0 0 {name=p11 sig_type=std_logic lab=VFG}
C {capa.sym} -130 -700 0 0 {name=C10
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -70 -700 0 0 {name=C11
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -190 -700 0 0 {name=C12
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -190 -650 2 1 {name=p12 sig_type=std_logic lab=b3}
C {lab_wire.sym} -130 -650 2 1 {name=p13 sig_type=std_logic lab=b4}
C {lab_wire.sym} -70 -650 2 1 {name=p14 sig_type=std_logic lab=b5}
C {capa.sym} 50 -700 0 0 {name=C13
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 110 -700 0 0 {name=C14
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -10 -700 0 0 {name=C15
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -10 -650 2 1 {name=p15 sig_type=std_logic lab=b6}
C {lab_wire.sym} 50 -650 2 1 {name=p16 sig_type=std_logic lab=b7}
C {lab_wire.sym} 110 -650 2 1 {name=p17 sig_type=std_logic lab=b8}
C {capa.sym} -310 -700 0 0 {name=C16
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -250 -700 0 0 {name=C17
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -370 -650 2 1 {name=p18 sig_type=std_logic lab=b0}
C {lab_wire.sym} -310 -650 2 1 {name=p19 sig_type=std_logic lab=b1}
C {lab_wire.sym} -250 -650 2 1 {name=p20 sig_type=std_logic lab=b2}
C {devices/code_shown.sym} -410 -520 0 0 {name=NGSPICE only_toplevel=true
value="
** ================= design point =================
.param C=100f Vref_val=0 S=2 Dl=\{S/2048\}
.param Tc=100n Tstart=3u
.param W0=1
.param Itail_dac = 84u

** ================= DAC opamp: single-pole model =================
* beta = 300f/(300f+1.2p) = 0.2 ; Ceff = Cout + 0.8*300f = 340f
* gm = Ceff/(beta*tau) with tau = 3 ns ; Ro = A/gm
.param gm_dac=632u A_dac=300 Cout=100f
.param Ro = \{A_dac/gm_dac\}


** ================= reference voltage =================
Vref vref 0 PWL(0 0 1u \{Vref_val\})

** ================= bit clocks: binary counter, one code per Tc =================
Vc0  c0  0 PULSE(0 1 \{Tstart+1*Tc\}    1n 1n \{1*Tc-1n\}    \{2*Tc\})
Vc1  c1  0 PULSE(0 1 \{Tstart+2*Tc\}    1n 1n \{2*Tc-1n\}    \{4*Tc\})
Vc2  c2  0 PULSE(0 1 \{Tstart+4*Tc\}    1n 1n \{4*Tc-1n\}    \{8*Tc\})
Vc3  c3  0 PULSE(0 1 \{Tstart+8*Tc\}    1n 1n \{8*Tc-1n\}    \{16*Tc\})
Vc4  c4  0 PULSE(0 1 \{Tstart+16*Tc\}   1n 1n \{16*Tc-1n\}   \{32*Tc\})
Vc5  c5  0 PULSE(0 1 \{Tstart+32*Tc\}   1n 1n \{32*Tc-1n\}   \{64*Tc\})
Vc6  c6  0 PULSE(0 1 \{Tstart+64*Tc\}   1n 1n \{64*Tc-1n\}   \{128*Tc\})
Vc7  c7  0 PULSE(0 1 \{Tstart+128*Tc\}  1n 1n \{128*Tc-1n\}  \{256*Tc\})
Vc8  c8  0 PULSE(0 1 \{Tstart+256*Tc\}  1n 1n \{256*Tc-1n\}  \{512*Tc\})
Vc9  c9  0 PULSE(0 1 \{Tstart+512*Tc\}  1n 1n \{512*Tc-1n\}  \{1024*Tc\})
Vc10 c10 0 PULSE(0 1 \{Tstart+1024*Tc\} 1n 1n \{1024*Tc-1n\} \{2048*Tc\})
Vc11 c11 0 PULSE(0 1 \{Tstart+2048*Tc\} 1n 1n \{2048*Tc-1n\} \{4096*Tc\})

** ================= ideal bottom plates =================
* Vref when off, Vref + 2^i * Delta when on
* W0 lets the settling run turn bit 0 into an MSB-sized step

** ================= bit 0: real reference + switches =================
.param Itail_ref=15u gm_ref=\{7.5*Itail_ref\} A_ref=300 Cp_ref=20f

* reference target, pre-scaled by (1+1/A_ref) so the buffer output lands
* exactly on Vref + W0*Delta  (mimics programming the reference correctly)
Bvi0 vi0 0 V = (v(vref) + \{W0\}*\{Dl\})*(1 + 1/\{A_ref\})

* reference OTA as a unity-gain buffer
Bref0 0 ref0 I = \{Itail_ref\}*tanh(\{gm_ref\}*(v(vi0)-v(ref0))/\{Itail_ref\})
Rr0 ref0 0 \{A_ref/gm_ref\}
Cr0 ref0 0 \{Cp_ref\}

* switches: b0 -> ref0 when c0 = 1, b0 -> vref when c0 = 0
.model swm sw vt=0.5 vh=0.1 ron=100 roff=1e12
Bc0n c0n 0 V = 1 - v(c0)
S0on  b0 ref0 c0  0 swm
S0off b0 vref c0n 0 swm

Bb1  b1  0 V = v(vref) + 2*\{Dl\}*v(c1)
Bb2  b2  0 V = v(vref) + 4*\{Dl\}*v(c2)
Bb3  b3  0 V = v(vref) + 8*\{Dl\}*v(c3)
Bb4  b4  0 V = v(vref) + 16*\{Dl\}*v(c4)
Bb5  b5  0 V = v(vref) + 32*\{Dl\}*v(c5)
Bb6  b6  0 V = v(vref) + 64*\{Dl\}*v(c6)
Bb7  b7  0 V = v(vref) + 128*\{Dl\}*v(c7)
Bb8  b8  0 V = v(vref) + 256*\{Dl\}*v(c8)
Bb9  b9  0 V = v(vref) + 512*\{Dl\}*v(c9)
Bb10 b10 0 V = v(vref) + 1024*\{Dl\}*v(c10)
Bb11 b11 0 V = v(vref) + 2048*\{Dl\}*v(c11)

** ================= FG programming =================
* Qx = Cfb*(Vref - Vout0) = 300f*(0.5 - 1.75) = -375 fC -> injection
Iinj VFG 0 PWL(0 0 1u 0 1.001u 2250n 2u 2250n 2.001u 0)

** everything starts discharged -> Qx = 0
.ic v(VFG)=0 v(vout)=0

** tighter tolerance so microvolt-level settling is resolved
#.options reltol=1e-5

.control
  ** ---------- run 1: static staircase ----------
  alterparam W0 = 1
  reset
  tran 5n 412.7u 0 5n uic

  * code k sits at Tstart + (k + 0.5)*Tc
  meas tran v0    FIND v(vout) AT=3.05u
  meas tran v1    FIND v(vout) AT=3.15u
  meas tran v2048 FIND v(vout) AT=207.85u
  meas tran v4095 FIND v(vout) AT=412.55u

  let range    = v0 - v4095
  let lsb_uV   = range / 4095 * 1e6
  let step1_uV = (v0 - v1) * 1e6
  let msb_V    = v0 - v2048

  echo STATIC: code0_V code4095_V range_V lsb_uV step1_uV msb_V
  echo $&v0 $&v4095 $&range $&lsb_uV $&step1_uV $&msb_V
  plot v(vout)
  plot v(vfg)

  ** ---------- run 2: MSB-sized settling on the first edge ----------
  alterparam W0 = 2048
  reset
  tran 0.05n 3.2u 0 0.05n uic

  let t_edge = 3.1u
  let nbits  = 12
  meas tran vinit  FIND v(vout) AT=3.099u
  meas tran vfinal FIND v(vout) AT=3.195u

  let step = abs(vfinal - vinit)
  let tol  = step / 2^(nbits+1)
  let err  = abs(v(vout) - vfinal)
  meas tran tcross WHEN err=tol FALL=LAST
  let tsettle = (tcross - t_edge) * 1e9

  echo SETTLING: step_V tol_uV tsettle_ns
  let tol_uV = tol * 1e6
  echo $&step $&tol_uV $&tsettle
  plot v(vout) xlimit 3.09u 3.2u
.endc
"}
C {bsource.sym} 600 -620 2 1 {name=B1 VAR=I FUNC="'\{Itail_dac\}*tanh(\{gm_dac\}*(v(vref)-v(VFG))/\{Itail_dac\})'" m=1}
C {devices/code_shown.sym} -1020 -530 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {capa.sym} -370 -700 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {gf180mcu_fd_pr/cap_pmos_06v0_b.sym} 600 -770 1 0 {name=C3
W=21.3691e-6
L=21.3691e-6
model=cap_pmos_06v0_b
spiceprefix=X
m=1}
