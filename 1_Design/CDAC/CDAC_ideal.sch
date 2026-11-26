v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 660 -60 670 -60 {lab=Vref}
N 630 -60 660 -60 {lab=Vref}
N 630 -90 630 -60 {lab=Vref}
N 520 -20 670 -20 {lab=VFG}
N 710 -80 710 -70 {lab=Vout}
N 710 -80 860 -80 {lab=Vout}
N 710 -10 710 0 {lab=0}
N 650 -20 650 90 {lab=VFG}
N 650 90 680 90 {lab=VFG}
N 740 90 770 90 {lab=Vout}
N 770 -80 770 90 {lab=Vout}
N 380 40 380 60 {lab=b9}
N 440 40 440 60 {lab=b10}
N 500 40 500 60 {lab=b11}
N 380 -20 520 -20 {lab=VFG}
N 20 40 20 60 {lab=b3}
N 80 40 80 60 {lab=b4}
N 140 40 140 60 {lab=b5}
N 20 -20 160 -20 {lab=VFG}
N 200 40 200 60 {lab=b6}
N 260 40 260 60 {lab=b7}
N 320 40 320 60 {lab=b8}
N 200 -20 340 -20 {lab=VFG}
N 340 -20 380 -20 {lab=VFG}
N 160 -20 200 -20 {lab=VFG}
N -160 40 -160 60 {lab=b0}
N -100 40 -100 60 {lab=b1}
N -40 40 -40 60 {lab=b2}
N -160 -20 20 -20 {lab=VFG}
C {capa.sym} 710 90 1 0 {name=C1
m=1
value=400f
footprint=1206
device="ceramic capacitor"}
C {vcvs.sym} 710 -40 0 0 {name=E1 value=1e6}
C {lab_wire.sym} 630 -90 0 0 {name=p1 sig_type=std_logic lab=Vref}
C {gnd.sym} 710 0 0 0 {name=l1 lab=0}
C {lab_wire.sym} 860 -80 0 0 {name=p2 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 380 60 2 1 {name=p3 sig_type=std_logic lab=b9}
C {lab_wire.sym} 440 60 2 1 {name=p4 sig_type=std_logic lab=b10}
C {lab_wire.sym} 500 60 2 1 {name=p5 sig_type=std_logic lab=b11}
C {lab_wire.sym} 420 -20 0 0 {name=p6 sig_type=std_logic lab=VFG}
C {devices/code_shown.sym} -110 140 0 0 {name=NGSPICE only_toplevel=true
value="
.param C=200f Vref_val=0.25 S=2.0 Dl=\{S/2048\}
.param Tc=100n Tstart=3u Trst=2.5u

** reference ramps up from 0 (reset switch is closed, so everything tracks)
Vref vref 0 PWL(0 0 1u \{Vref_val\})

** reset switch across Cfb: closed until Trst, then open
.model swm sw vt=0.5 vh=0.1 ron=10 roff=1e15
Vrst rst 0 PWL(0 1 \{Trst\} 1 \{Trst+1n\} 0)
Srst VFG vout rst 0 swm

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

** ideal bottom plates: at Vi when NOT asserted (incl. reset), at Vref when asserted
Bb0  b0  0 V = v(vref) + 1*\{Dl\}*(1-v(c0))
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

.control
  tran 5n 412.7u 0 5n

  * sample mid-code: code k is at Tstart + (k + 0.5)*Tc
  meas tran v0    FIND v(vout) AT=3.05u
  meas tran v1    FIND v(vout) AT=3.15u
  meas tran v2048 FIND v(vout) AT=207.85u
  meas tran v4095 FIND v(vout) AT=412.55u

  let range    = v4095 - v0
  let lsb_uV   = range / 4095 * 1e6
  let step1_uV = (v1 - v0) * 1e6
  let msb_V    = v2048 - v0

  echo code0_V code4095_V range_V lsb_uV step1_uV msb_V
  echo $&v0 $&v4095 $&range $&lsb_uV $&step1_uV $&msb_V

  plot v(vout)
  plot v(VFG)
.endc
"}
C {lab_wire.sym} 20 60 2 1 {name=p7 sig_type=std_logic lab=b3}
C {lab_wire.sym} 80 60 2 1 {name=p8 sig_type=std_logic lab=b4}
C {lab_wire.sym} 140 60 2 1 {name=p9 sig_type=std_logic lab=b5}
C {lab_wire.sym} 200 60 2 1 {name=p10 sig_type=std_logic lab=b6}
C {lab_wire.sym} 260 60 2 1 {name=p11 sig_type=std_logic lab=b7}
C {lab_wire.sym} 320 60 2 1 {name=p12 sig_type=std_logic lab=b8}
C {capa.sym} -160 10 0 0 {name=C13
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} -160 60 2 1 {name=p13 sig_type=std_logic lab=b0}
C {lab_wire.sym} -100 60 2 1 {name=p14 sig_type=std_logic lab=b1}
C {lab_wire.sym} -40 60 2 1 {name=p15 sig_type=std_logic lab=b2}
C {capa.sym} -100 10 0 0 {name=C2
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -40 10 0 0 {name=C3
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 20 10 0 0 {name=C4
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 80 10 0 0 {name=C5
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 140 10 0 0 {name=C6
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 200 10 0 0 {name=C7
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 260 10 0 0 {name=C8
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 320 10 0 0 {name=C9
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 380 10 0 0 {name=C10
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 440 10 0 0 {name=C11
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 500 10 0 0 {name=C12
m=1
value=\{C\}
footprint=1206
device="ceramic capacitor"}
