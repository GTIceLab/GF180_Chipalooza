v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -30 -30 120 -30 {lab=VFG}
N -170 30 -170 50 {lab=b9}
N -110 30 -110 50 {lab=b10}
N -50 30 -50 50 {lab=b11}
N -170 -30 -30 -30 {lab=VFG}
N -530 30 -530 50 {lab=b3}
N -470 30 -470 50 {lab=b4}
N -410 30 -410 50 {lab=b5}
N -530 -30 -390 -30 {lab=VFG}
N -350 30 -350 50 {lab=b6}
N -290 30 -290 50 {lab=b7}
N -230 30 -230 50 {lab=b8}
N -350 -30 -210 -30 {lab=VFG}
N -210 -30 -170 -30 {lab=VFG}
N -390 -30 -350 -30 {lab=VFG}
N -710 30 -710 50 {lab=b0}
N -650 30 -650 50 {lab=b1}
N -590 30 -590 50 {lab=b2}
N -710 -30 -530 -30 {lab=VFG}
N 260 10 270 10 {lab=Vref}
N 230 10 260 10 {lab=Vref}
N 230 10 230 40 {lab=Vref}
N 310 -50 310 -40 {lab=Vout}
N 310 -50 460 -50 {lab=Vout}
N 310 20 310 30 {lab=0}
N 460 -50 530 -50 {lab=Vout}
N 370 -160 370 -50 {lab=Vout}
N 120 -30 270 -30 {lab=VFG}
N 250 -160 250 -30 {lab=VFG}
N 340 -160 370 -160 {lab=Vout}
N 250 -160 280 -160 {lab=VFG}
C {capa.sym} 310 -160 1 0 {name=C1
m=1
value=400f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -170 50 2 1 {name=p3 sig_type=std_logic lab=b9}
C {lab_wire.sym} -110 50 2 1 {name=p4 sig_type=std_logic lab=b10}
C {lab_wire.sym} -50 50 2 1 {name=p5 sig_type=std_logic lab=b11}
C {lab_wire.sym} -130 -30 0 0 {name=p6 sig_type=std_logic lab=VFG}
C {devices/code_shown.sym} -660 130 0 0 {name=NGSPICE only_toplevel=true
value="
** ================= design point =================
.param C=200f Vref_val=0.25 S=2.0 Dl=\{S/2048\}
.param Tc=100n Tstart=3u Trst=2.5u
.param W0=1

** ================= DAC opamp: single-pole model =================
* beta = 400f/(400f+2.4p) = 1/7 ; Ceff = Cout + (6/7)*400f = 443f
* gm = Ceff/(beta*tau) with tau = 3 ns ; Ro = A/gm
.param gm_dac=1.03m A_dac=300 Cout=100f
.param Ro=\{A_dac/gm_dac\}

** ================= reference voltage =================
Vref vref 0 PWL(0 0 1u \{Vref_val\})

** ================= reset switch across Cfb =================
.model swm sw vt=0.5 vh=0.1 ron=10 roff=1e15
Vrst rst 0 PWL(0 1 \{Trst\} 1 \{Trst+1n\} 0)
Srst VFG vout rst 0 swm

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
* at Vref + 2^i*Delta when RELEASED (incl. reset), at Vref when ASSERTED
* W0 lets the settling run turn bit 0 into an MSB-sized step
Bb0  b0  0 V = v(vref) + \{W0\}*\{Dl\}*(1-v(c0))
Bb1  b1  0 V = v(vref) + 2*\{Dl\}*(1-v(c1))
Bb2  b2  0 V = v(vref) + 4*\{Dl\}*(1-v(c2))
Bb3  b3  0 V = v(vref) + 8*\{Dl\}*(1-v(c3))
Bb4  b4  0 V = v(vref) + 16*\{Dl\}*(1-v(c4))
Bb5  b5  0 V = v(vref) + 32*\{Dl\}*(1-v(c5))
Bb6  b6  0 V = v(vref) + 64*\{Dl\}*(1-v(c6))
Bb7  b7  0 V = v(vref) + 128*\{Dl\}*(1-v(c7))
Bb8  b8  0 V = v(vref) + 256*\{Dl\}*(1-v(c8))
Bb9  b9  0 V = v(vref) + 512*\{Dl\}*(1-v(c9))
Bb10 b10 0 V = v(vref) + 1024*\{Dl\}*(1-v(c10))
Bb11 b11 0 V = v(vref) + 2048*\{Dl\}*(1-v(c11))

** tighter tolerance so microvolt-level settling is resolved
.options reltol=1e-5

.control
  ** ---------- run 1: static staircase ----------
  alterparam W0 = 1
  reset
  tran 5n 412.7u 0 5n

  * code k sits at Tstart + (k + 0.5)*Tc
  meas tran v0    FIND v(vout) AT=3.05u
  meas tran v1    FIND v(vout) AT=3.15u
  meas tran v2048 FIND v(vout) AT=207.85u
  meas tran v4095 FIND v(vout) AT=412.55u

  let range    = v4095 - v0
  let lsb_uV   = range / 4095 * 1e6
  let step1_uV = (v1 - v0) * 1e6
  let msb_V    = v2048 - v0

  echo STATIC: code0_V code4095_V range_V lsb_uV step1_uV msb_V
  echo $&v0 $&v4095 $&range $&lsb_uV $&step1_uV $&msb_V
  plot v(vout)

  ** ---------- run 2: MSB-sized settling on the first edge ----------
  alterparam W0 = 2048
  reset
  tran 0.05n 3.2u 0 0.05n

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
C {lab_wire.sym} -530 50 2 1 {name=p7 sig_type=std_logic lab=b3}
C {lab_wire.sym} -470 50 2 1 {name=p8 sig_type=std_logic lab=b4}
C {lab_wire.sym} -410 50 2 1 {name=p9 sig_type=std_logic lab=b5}
C {lab_wire.sym} -350 50 2 1 {name=p10 sig_type=std_logic lab=b6}
C {lab_wire.sym} -290 50 2 1 {name=p11 sig_type=std_logic lab=b7}
C {lab_wire.sym} -230 50 2 1 {name=p12 sig_type=std_logic lab=b8}
C {capa.sym} -710 0 0 0 {name=C13
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -710 50 2 1 {name=p13 sig_type=std_logic lab=b0}
C {lab_wire.sym} -650 50 2 1 {name=p14 sig_type=std_logic lab=b1}
C {lab_wire.sym} -590 50 2 1 {name=p15 sig_type=std_logic lab=b2}
C {capa.sym} -650 0 0 0 {name=C2
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -590 0 0 0 {name=C3
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -530 0 0 0 {name=C4
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -470 0 0 0 {name=C5
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -410 0 0 0 {name=C6
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -350 0 0 0 {name=C7
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -290 0 0 0 {name=C8
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -230 0 0 0 {name=C9
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -170 0 0 0 {name=C10
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -110 0 0 0 {name=C11
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -50 0 0 0 {name=C12
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 230 40 0 0 {name=p16 sig_type=std_logic lab=Vref}
C {gnd.sym} 310 30 0 0 {name=l2 lab=0}
C {lab_wire.sym} 460 -50 0 0 {name=p17 sig_type=std_logic lab=Vout}
C {vccs.sym} 310 -10 2 1 {name=G1 value=\{gm_dac\}}
C {res.sym} 450 -20 0 0 {name=R2
value=\{Ro\}
footprint=1206
device=resistor
m=1}
C {gnd.sym} 450 10 0 0 {name=l3 lab=0}
C {capa.sym} 530 -20 0 0 {name=C14
m=1
value=\{Cout\}
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 530 10 0 0 {name=l4 lab=0}
