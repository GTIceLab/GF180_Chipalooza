v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -220 -110 -70 -110 {lab=VFG}
N -360 -50 -360 -30 {lab=b9}
N -300 -50 -300 -30 {lab=b10}
N -240 -50 -240 -30 {lab=b11}
N -360 -110 -220 -110 {lab=VFG}
N -720 -50 -720 -30 {lab=b3}
N -660 -50 -660 -30 {lab=b4}
N -600 -50 -600 -30 {lab=b5}
N -720 -110 -580 -110 {lab=VFG}
N -540 -50 -540 -30 {lab=b6}
N -480 -50 -480 -30 {lab=b7}
N -420 -50 -420 -30 {lab=b8}
N -540 -110 -400 -110 {lab=VFG}
N -400 -110 -360 -110 {lab=VFG}
N -580 -110 -540 -110 {lab=VFG}
N -900 -50 -900 -30 {lab=b0}
N -840 -50 -840 -30 {lab=b1}
N -780 -50 -780 -30 {lab=b2}
N -900 -110 -720 -110 {lab=VFG}
N 120 -130 120 -120 {lab=Vout}
N 120 -130 270 -130 {lab=Vout}
N 270 -130 340 -130 {lab=Vout}
N 180 -240 180 -130 {lab=Vout}
N 60 -240 60 -110 {lab=VFG}
N 150 -240 180 -240 {lab=Vout}
N 60 -240 90 -240 {lab=VFG}
N 120 -70 120 -60 {lab=Vout}
N 120 0 120 10 {lab=0}
N 120 -120 120 -70 {lab=Vout}
N -70 -110 60 -110 {lab=VFG}
C {lab_wire.sym} -360 -30 2 1 {name=p3 sig_type=std_logic lab=b9}
C {lab_wire.sym} -300 -30 2 1 {name=p4 sig_type=std_logic lab=b10}
C {lab_wire.sym} -240 -30 2 1 {name=p5 sig_type=std_logic lab=b11}
C {lab_wire.sym} -320 -110 0 0 {name=p6 sig_type=std_logic lab=VFG}
C {devices/code_shown.sym} -850 50 0 0 {name=NGSPICE only_toplevel=true
value="
** ================= design point =================
.param C=200f Vref_val=0.25 S=2 Dl=\{S/2048\}
.param Tc=100n Tstart=3u Trst=2.5u
.param W0=1

** ================= DAC opamp: tanh single-pole model =================
* beta = 400f/(400f+2.4p) = 1/7 ; Ceff = Cout + (6/7)*400f = 443f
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
.param Itail_ref=30u gm_ref=\{7.5*Itail_ref\} A_ref=300 Cp_ref=20f
Bvi0 vi0 0 V = (v(vref) + \{W0\}*\{Dl\})*(1 + 1/\{A_ref\})
Bref0 0 ref0 I = \{Itail_ref\}*tanh(\{gm_ref\}*(v(vi0)-v(ref0))/\{Itail_ref\})
Rr0 ref0 0 \{A_ref/gm_ref\}
Cr0 ref0 0 \{Cp_ref\}
* new polarity: b0 -> ref0 when RELEASED (c0=0), b0 -> vref when ASSERTED (c0=1)
Bc0n c0n 0 V = 1 - v(c0)
S0ref  b0 ref0 c0n 0 swm
S0vref b0 vref c0  0 swm

** ================= ideal bottom plates, bits 1-11 =================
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

** ================= tolerances for microvolt-level INL =================
.options reltol=1e-6 vntol=1e-9 abstol=1e-15 method=gear

.control
  * ---- static run on a uniform 10 ns grid ----
  tran 10n 412.7u 0 10n
  linearize v(vout)
  let vo = v(vout)

  * ---- sample each code mid-step ----
  * code k sits at Tstart + (k + 0.5)*Tc = 3u + (k+0.5)*100n
  * on a 10 ns grid that is index 300 + 10*k + 5
  let ncodes = 4096
  let vk = vector(ncodes)
  let kv = vector(ncodes)
  let k = 0
  while k < ncodes
    let vk[k] = vo[305 + 10*k]
    let k = k + 1
  end

  * ---- endpoint-fit line and LSB (positive: output rises with code) ----
  let lsb  = (vk[ncodes-1] - vk[0]) / (ncodes - 1)
  let line = vk[0] + lsb * kv

  * ---- INL and DNL in LSB ----
  let inl = (vk - line) / lsb
  let dnl = (vk[1,ncodes-1] - vk[0,ncodes-2]) / lsb - 1
  let kd  = kv[0,ncodes-2]

  let lsb_uV = lsb * 1e6
  let inl_max = vecmax(inl)
  let inl_min = vecmin(inl)
  let dnl_max = vecmax(dnl)
  let dnl_min = vecmin(dnl)
  echo LSB_uV INL_max INL_min DNL_max DNL_min
  echo $&lsb_uV $&inl_max $&inl_min $&dnl_max $&dnl_min

  plot inl vs kv
  plot dnl vs kd
.endc
"}
C {lab_wire.sym} -720 -30 2 1 {name=p7 sig_type=std_logic lab=b3}
C {lab_wire.sym} -660 -30 2 1 {name=p8 sig_type=std_logic lab=b4}
C {lab_wire.sym} -600 -30 2 1 {name=p9 sig_type=std_logic lab=b5}
C {lab_wire.sym} -540 -30 2 1 {name=p10 sig_type=std_logic lab=b6}
C {lab_wire.sym} -480 -30 2 1 {name=p11 sig_type=std_logic lab=b7}
C {lab_wire.sym} -420 -30 2 1 {name=p12 sig_type=std_logic lab=b8}
C {lab_wire.sym} -900 -30 2 1 {name=p13 sig_type=std_logic lab=b0}
C {lab_wire.sym} -840 -30 2 1 {name=p14 sig_type=std_logic lab=b1}
C {lab_wire.sym} -780 -30 2 1 {name=p15 sig_type=std_logic lab=b2}
C {lab_wire.sym} 270 -130 0 0 {name=p17 sig_type=std_logic lab=Vout}
C {res.sym} 260 -100 0 0 {name=R2
value=\{Ro\}
footprint=1206
device=resistor
m=1}
C {gnd.sym} 260 -70 0 0 {name=l3 lab=0}
C {capa.sym} 340 -100 0 0 {name=C14
m=1
value=\{Cout\}
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 340 -70 0 0 {name=l4 lab=0}
C {gnd.sym} 120 10 0 0 {name=l1 lab=0}
C {bsource.sym} 120 -30 2 1 {name=B1 VAR=I FUNC="'\{Itail_dac\}*tanh(\{gm_dac\}*(v(vref)-v(VFG))/\{Itail_dac\})'" m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 120 -240 3 0 {name=C15
W=13.9395e-6
L=13.9395e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {devices/code_shown.sym} -840 -340 0 0 {name=MODELS only_toplevel=true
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
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -900 -80 0 0 {name=C1
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -840 -80 0 0 {name=C2
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -780 -80 0 0 {name=C3
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -720 -80 0 0 {name=C4
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -660 -80 0 0 {name=C5
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -600 -80 0 0 {name=C6
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -540 -80 0 0 {name=C7
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -480 -80 0 0 {name=C8
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -420 -80 0 0 {name=C9
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -360 -80 0 0 {name=C10
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -300 -80 0 0 {name=C11
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -240 -80 0 0 {name=C12
W=9.79e-6
L=9.79e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
