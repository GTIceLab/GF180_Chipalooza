v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -180 -70 -170 -70 {lab=Vref}
N -210 -70 -180 -70 {lab=Vref}
N -210 -100 -210 -70 {lab=Vref}
N -320 -30 -170 -30 {lab=VFG}
N -130 -90 -130 -80 {lab=Vout}
N -130 -90 20 -90 {lab=Vout}
N -130 -20 -130 -10 {lab=0}
N -190 -30 -190 80 {lab=VFG}
N -190 80 -160 80 {lab=VFG}
N -100 80 -70 80 {lab=Vout}
N -70 -90 -70 80 {lab=Vout}
N -460 30 -460 50 {lab=b9}
N -400 30 -400 50 {lab=b10}
N -340 30 -340 50 {lab=b11}
N -460 -30 -320 -30 {lab=VFG}
N -820 30 -820 50 {lab=b3}
N -760 30 -760 50 {lab=b4}
N -700 30 -700 50 {lab=b5}
N -820 -30 -680 -30 {lab=VFG}
N -640 30 -640 50 {lab=b6}
N -580 30 -580 50 {lab=b7}
N -520 30 -520 50 {lab=b8}
N -640 -30 -500 -30 {lab=VFG}
N -500 -30 -460 -30 {lab=VFG}
N -680 -30 -640 -30 {lab=VFG}
N -1000 30 -1000 50 {lab=b0}
N -940 30 -940 50 {lab=b1}
N -880 30 -880 50 {lab=b2}
N -1000 -30 -820 -30 {lab=VFG}
C {capa.sym} -130 80 1 0 {name=C1
m=1
value=300f
footprint=1206
device="ceramic capacitor"}
C {vcvs.sym} -130 -50 0 0 {name=E1 value=1e6}
C {lab_wire.sym} -210 -100 0 0 {name=p1 sig_type=std_logic lab=Vref}
C {gnd.sym} -130 -10 0 0 {name=l1 lab=0}
C {lab_wire.sym} 20 -90 0 0 {name=p2 sig_type=std_logic lab=Vout}
C {capa.sym} -400 0 0 0 {name=C3
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -340 0 0 0 {name=C4
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -460 0 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -460 50 2 1 {name=p3 sig_type=std_logic lab=b9}
C {lab_wire.sym} -400 50 2 1 {name=p4 sig_type=std_logic lab=b10}
C {lab_wire.sym} -340 50 2 1 {name=p5 sig_type=std_logic lab=b11}
C {lab_wire.sym} -420 -30 0 0 {name=p6 sig_type=std_logic lab=VFG}
C {devices/code_shown.sym} -950 130 0 0 {name=NGSPICE only_toplevel=true
value="
.param C=100f Vref_val=0.5 S=1.5 Dl=\{S/2048\}
.param Tc=100n Tstart=3u

** reference ramps up from 0 (charge stays 0 during ramp)
Vref vref 0 PWL(0 0 1u \{Vref_val\})

** bit clocks: binary counter, one code per Tc, starting at Tstart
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

** ideal bottom plates: Vref when off, Vref + 2^i * Delta when on
Bb0  b0  0 V = v(vref) + 1*\{Dl\}*v(c0)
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

** injection: pull 375 fC out of the FG node (electrons in) -> code 0 at 1.75 V
Iinj VFG 0 PWL(0 0 1u 0 1.001u 375n 2u 375n 2.001u 0)

** everything starts discharged -> Qx = 0
.ic v(VFG)=0 v(vout)=0

.control
  tran 5n 412.7u 0 5n uic

  * sample mid-code: code k is at Tstart + (k + 0.5)*Tc
  meas tran v0    FIND v(vout) AT=3.05u
  meas tran v1    FIND v(vout) AT=3.15u
  meas tran v2048 FIND v(vout) AT=207.85u
  meas tran v4095 FIND v(vout) AT=412.55u

  let range  = v0 - v4095
  let lsb_uV = range / 4095 * 1e6
  let step1_uV = (v0 - v1) * 1e6
  let msb_V  = v0 - v2048

  echo code0_V  code4095_V  range_V  lsb_uV  step1_uV  msb_V
  echo $&v0  $&v4095  $&range  $&lsb_uV  $&step1_uV  $&msb_V

  plot v(vout)
  plot v(VFG)
.endc
"}
C {capa.sym} -760 0 0 0 {name=C5
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -700 0 0 0 {name=C6
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -820 0 0 0 {name=C7
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -820 50 2 1 {name=p7 sig_type=std_logic lab=b3}
C {lab_wire.sym} -760 50 2 1 {name=p8 sig_type=std_logic lab=b4}
C {lab_wire.sym} -700 50 2 1 {name=p9 sig_type=std_logic lab=b5}
C {capa.sym} -580 0 0 0 {name=C8
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -520 0 0 0 {name=C9
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -640 0 0 0 {name=C10
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -640 50 2 1 {name=p10 sig_type=std_logic lab=b6}
C {lab_wire.sym} -580 50 2 1 {name=p11 sig_type=std_logic lab=b7}
C {lab_wire.sym} -520 50 2 1 {name=p12 sig_type=std_logic lab=b8}
C {capa.sym} -940 0 0 0 {name=C11
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -880 0 0 0 {name=C12
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -1000 0 0 0 {name=C13
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -1000 50 2 1 {name=p13 sig_type=std_logic lab=b0}
C {lab_wire.sym} -940 50 2 1 {name=p14 sig_type=std_logic lab=b1}
C {lab_wire.sym} -880 50 2 1 {name=p15 sig_type=std_logic lab=b2}
