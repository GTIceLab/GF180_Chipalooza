v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -190 -80 -40 -80 {lab=VFG}
N -330 -20 -330 0 {lab=b9}
N -270 -20 -270 0 {lab=b10}
N -210 -20 -210 0 {lab=b11}
N -330 -80 -190 -80 {lab=VFG}
N -690 -20 -690 0 {lab=b3}
N -630 -20 -630 0 {lab=b4}
N -570 -20 -570 0 {lab=b5}
N -690 -80 -550 -80 {lab=VFG}
N -510 -20 -510 0 {lab=b6}
N -450 -20 -450 0 {lab=b7}
N -390 -20 -390 0 {lab=b8}
N -510 -80 -370 -80 {lab=VFG}
N -370 -80 -330 -80 {lab=VFG}
N -550 -80 -510 -80 {lab=VFG}
N -870 -20 -870 0 {lab=b0}
N -810 -20 -810 0 {lab=b1}
N -750 -20 -750 0 {lab=b2}
N -870 -80 -690 -80 {lab=VFG}
N 150 -100 150 -90 {lab=Vout}
N 150 -100 300 -100 {lab=Vout}
N 300 -100 370 -100 {lab=Vout}
N 210 -210 210 -100 {lab=Vout}
N 90 -210 90 -80 {lab=VFG}
N 180 -210 210 -210 {lab=Vout}
N 90 -210 120 -210 {lab=VFG}
N 150 -40 150 -30 {lab=Vout}
N 150 30 150 40 {lab=0}
N 150 -90 150 -40 {lab=Vout}
N -40 -80 90 -80 {lab=VFG}
C {lab_wire.sym} -330 0 2 1 {name=p3 sig_type=std_logic lab=b9}
C {lab_wire.sym} -270 0 2 1 {name=p4 sig_type=std_logic lab=b10}
C {lab_wire.sym} -210 0 2 1 {name=p5 sig_type=std_logic lab=b11}
C {lab_wire.sym} -290 -80 0 0 {name=p6 sig_type=std_logic lab=VFG}
C {devices/code_shown.sym} -820 80 0 0 {name=NGSPICE only_toplevel=true
value="
** ================= design point =================
.param C=200f Vref_val=0.25 S=2 Dl=\{S/2048\}
.param Tc=100n Tstart=3u Trst=2.5u
.param W0=1

** ================= DAC opamp: tanh single-pole model =================
* beta = 400f/(400f+2.4p) = 1/7 ; Ceff = Cout + (6/7)*400f = 443f
* gm = Ceff/(beta*tau), tau = 3 ns ; Itail = 2*gm/15 ; Ro = A/gm
.param gm_dac=1.03m Itail_dac=137u A_dac=300 Cout=100f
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

** ================= bit 0: real reference + switches =================
.param Itail_ref=30u gm_ref=\{7.5*Itail_ref\} A_ref=300 Cp_ref=730f

* reference target, pre-scaled by (1+1/A_ref) so the buffer output lands
* exactly on Vref + W0*Delta  (mimics programming the reference correctly)
Bvi0 vi0 0 V = (v(vref) + \{W0\}*\{Dl\})*(1 + 1/\{A_ref\})

* reference OTA as a unity-gain buffer
Bref0 0 ref0 I = \{Itail_ref\}*tanh(\{gm_ref\}*(v(vi0)-v(ref0))/\{Itail_ref\})
Rr0 ref0 0 \{A_ref/gm_ref\}
Cr0 ref0 0 \{Cp_ref\}

* switches (new polarity): b0 -> ref0 when RELEASED (c0=0), b0 -> vref when ASSERTED (c0=1)
Bc0n c0n 0 V = 1 - v(c0)
S0ref  b0 ref0 c0n 0 swm
S0vref b0 vref c0  0 swm

** ================= ideal bottom plates, bits 1-11 =================
* at Vref + 2^i*Delta when RELEASED (incl. reset), at Vref when ASSERTED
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
  ** ---------- run 1: static staircase ----------
  alterparam W0 = 1
  reset
  tran 5n 412.7u 0 5n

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

  ** ---------- run 2: MSB-sized assert (3.1u) and release (3.2u) ----------
  alterparam W0 = 2048
  reset
  tran 0.05n 3.3u 0 0.05n
  let nbits = 12

  * --- assert edge: charge goes into Vref (ideal) -> tests the DAC opamp ---
  meas tran va_init  FIND v(vout) AT=3.099u
  meas tran va_final FIND v(vout) AT=3.195u
  let a_step = abs(va_final - va_init)
  let a_tol  = a_step / 2^(nbits+1)
  let a_err  = abs(v(vout) - va_final)
  meas tran ta_cross WHEN a_err=a_tol FALL=LAST FROM=3.1u TO=3.199u
  let ta_settle = (ta_cross - 3.1u) * 1e9

  * --- release edge: bottom plate back onto ref0 -> tests the reference ---
  meas tran vr_init  FIND v(vout) AT=3.199u
  meas tran vr_final FIND v(vout) AT=3.295u
  let r_step = abs(vr_final - vr_init)
  let r_tol  = r_step / 2^(nbits+1)
  let r_err  = abs(v(vout) - vr_final)
  meas tran tr_cross WHEN r_err=r_tol FALL=LAST FROM=3.2u TO=3.299u
  let tr_settle = (tr_cross - 3.2u) * 1e9

  echo ASSERT: step_V tsettle_ns
  echo $&a_step $&ta_settle
  echo RELEASE: step_V tsettle_ns
  echo $&r_step $&tr_settle

  plot v(vout) xlimit 3.09u 3.3u
  plot v(ref0) v(b0) xlimit 3.09u 3.3u
.endc

"}
C {lab_wire.sym} -690 0 2 1 {name=p7 sig_type=std_logic lab=b3}
C {lab_wire.sym} -630 0 2 1 {name=p8 sig_type=std_logic lab=b4}
C {lab_wire.sym} -570 0 2 1 {name=p9 sig_type=std_logic lab=b5}
C {lab_wire.sym} -510 0 2 1 {name=p10 sig_type=std_logic lab=b6}
C {lab_wire.sym} -450 0 2 1 {name=p11 sig_type=std_logic lab=b7}
C {lab_wire.sym} -390 0 2 1 {name=p12 sig_type=std_logic lab=b8}
C {lab_wire.sym} -870 0 2 1 {name=p13 sig_type=std_logic lab=b0}
C {lab_wire.sym} -810 0 2 1 {name=p14 sig_type=std_logic lab=b1}
C {lab_wire.sym} -750 0 2 1 {name=p15 sig_type=std_logic lab=b2}
C {lab_wire.sym} 300 -100 0 0 {name=p17 sig_type=std_logic lab=Vout}
C {res.sym} 290 -70 0 0 {name=R2
value=\{Ro\}
footprint=1206
device=resistor
m=1}
C {gnd.sym} 290 -40 0 0 {name=l3 lab=0}
C {capa.sym} 370 -70 0 0 {name=C14
m=1
value=\{Cout\}
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 370 -40 0 0 {name=l4 lab=0}
C {gnd.sym} 150 40 0 0 {name=l1 lab=0}
C {bsource.sym} 150 0 2 1 {name=B1 VAR=I FUNC="'\{Itail_dac\}*tanh(\{gm_dac\}*(v(vref)-v(VFG))/\{Itail_dac\})'" m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 150 -210 3 0 {name=C15
W=13.9395e-6
L=13.9395e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {devices/code_shown.sym} -810 -310 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -870 -50 0 0 {name=C1
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -810 -50 0 0 {name=C2
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -750 -50 0 0 {name=C3
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -690 -50 0 0 {name=C4
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -630 -50 0 0 {name=C5
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -570 -50 0 0 {name=C6
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -510 -50 0 0 {name=C7
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -450 -50 0 0 {name=C8
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -390 -50 0 0 {name=C9
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -330 -50 0 0 {name=C10
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -270 -50 0 0 {name=C11
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -210 -50 0 0 {name=C12
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
