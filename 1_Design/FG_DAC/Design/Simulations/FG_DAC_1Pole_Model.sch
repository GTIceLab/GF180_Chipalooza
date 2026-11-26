v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 -100 30 -100 {lab=Vref}
N -10 -100 20 -100 {lab=Vref}
N -10 -100 -10 -70 {lab=Vref}
N 70 -160 70 -150 {lab=Vout}
N 70 -160 220 -160 {lab=Vout}
N 70 -90 70 -80 {lab=0}
N 10 -270 40 -270 {lab=VFG}
N 100 -270 130 -270 {lab=Vout}
N 220 -160 290 -160 {lab=Vout}
N 130 -270 130 -160 {lab=Vout}
N -120 -140 30 -140 {lab=VFG}
N 10 -270 10 -140 {lab=VFG}
N -330 -170 -330 -150 {lab=b9}
N -270 -170 -270 -150 {lab=b10}
N -210 -170 -210 -150 {lab=b11}
N -330 -230 -190 -230 {lab=VFG}
N -690 -170 -690 -150 {lab=b3}
N -630 -170 -630 -150 {lab=b4}
N -570 -170 -570 -150 {lab=b5}
N -690 -230 -550 -230 {lab=VFG}
N -510 -170 -510 -150 {lab=b6}
N -450 -170 -450 -150 {lab=b7}
N -390 -170 -390 -150 {lab=b8}
N -510 -230 -370 -230 {lab=VFG}
N -370 -230 -330 -230 {lab=VFG}
N -550 -230 -510 -230 {lab=VFG}
N -870 -170 -870 -150 {lab=b0}
N -810 -170 -810 -150 {lab=b1}
N -750 -170 -750 -150 {lab=b2}
N -870 -230 -690 -230 {lab=VFG}
N -190 -230 -120 -230 {lab=VFG}
N -120 -230 -120 -140 {lab=VFG}
C {capa.sym} 70 -270 1 0 {name=C1
m=1
value=300f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -10 -70 0 0 {name=p1 sig_type=std_logic lab=Vref}
C {gnd.sym} 70 -80 0 0 {name=l1 lab=0}
C {lab_wire.sym} 220 -160 0 0 {name=p2 sig_type=std_logic lab=Vout}
C {devices/code_shown.sym} -750 60 0 0 {name=NGSPICE only_toplevel=true
value="
** ================= design point =================
.param C=100f Vref_val=0.5 S=1.5 Dl=\{S/2048\}
.param Tc=100n Tstart=3u
.param W0=1

** ================= DAC opamp: single-pole model =================
* beta = 300f/(300f+1.2p) = 0.2 ; Ceff = Cout + 0.8*300f = 340f
* gm = Ceff/(beta*tau) with tau = 3 ns ; Ro = A/gm
.param gm_dac=567u A_dac=300 Cout=100f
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
Bb0  b0  0 V = v(vref) + \{W0\}*\{Dl\}*v(c0)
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
Iinj VFG 0 PWL(0 0 1u 0 1.001u 375n 2u 375n 2.001u 0)

** everything starts discharged -> Qx = 0
.ic v(VFG)=0 v(vout)=0

** tighter tolerance so microvolt-level settling is resolved
.options reltol=1e-5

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
C {vccs.sym} 70 -120 2 1 {name=G1 value=\{gm_dac\}}
C {res.sym} 210 -130 0 0 {name=R2
value=\{Ro\}
footprint=1206
device=resistor
m=1}
C {gnd.sym} 210 -100 0 0 {name=l2 lab=0}
C {capa.sym} 290 -130 0 0 {name=C5
m=1
value=\{Cout\}
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 290 -100 0 0 {name=l3 lab=0}
C {capa.sym} -270 -200 0 0 {name=C7
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -210 -200 0 0 {name=C8
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -330 -200 0 0 {name=C9
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -330 -150 2 1 {name=p8 sig_type=std_logic lab=b9}
C {lab_wire.sym} -270 -150 2 1 {name=p9 sig_type=std_logic lab=b10}
C {lab_wire.sym} -210 -150 2 1 {name=p10 sig_type=std_logic lab=b11}
C {lab_wire.sym} -290 -230 0 0 {name=p11 sig_type=std_logic lab=VFG}
C {capa.sym} -630 -200 0 0 {name=C10
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -570 -200 0 0 {name=C11
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -690 -200 0 0 {name=C12
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -690 -150 2 1 {name=p12 sig_type=std_logic lab=b3}
C {lab_wire.sym} -630 -150 2 1 {name=p13 sig_type=std_logic lab=b4}
C {lab_wire.sym} -570 -150 2 1 {name=p14 sig_type=std_logic lab=b5}
C {capa.sym} -450 -200 0 0 {name=C13
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -390 -200 0 0 {name=C14
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -510 -200 0 0 {name=C15
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -510 -150 2 1 {name=p15 sig_type=std_logic lab=b6}
C {lab_wire.sym} -450 -150 2 1 {name=p16 sig_type=std_logic lab=b7}
C {lab_wire.sym} -390 -150 2 1 {name=p17 sig_type=std_logic lab=b8}
C {capa.sym} -810 -200 0 0 {name=C16
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -750 -200 0 0 {name=C17
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -870 -200 0 0 {name=C18
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -870 -150 2 1 {name=p18 sig_type=std_logic lab=b0}
C {lab_wire.sym} -810 -150 2 1 {name=p19 sig_type=std_logic lab=b1}
C {lab_wire.sym} -750 -150 2 1 {name=p20 sig_type=std_logic lab=b2}
