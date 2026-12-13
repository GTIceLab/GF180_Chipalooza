v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {code_shown.sym} 350 -20 0 0 {name=DFF_INV
only_toplevel=false 
value="
XDFF0 D RESETN CLK Q[0] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__dffrnq_1
XDFF1 Q[0] RESETN CLK Q[1] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__dffrnq_1
"}
C {ipin.sym} -80 -50 0 0 {name=p7 lab=D}
C {ipin.sym} -80 -30 0 0 {name=p8 lab=RESETN}
C {ipin.sym} -80 -10 0 0 {name=p9 lab=CLK}
C {iopin.sym} 70 -50 0 0 {name=p10 lab=VDD}
C {iopin.sym} 70 -30 0 0 {name=p11 lab=GND}
C {opin.sym} -40 -50 0 0 {name=p14 lab=Q[0]}
C {devices/code_shown.sym} 350 -160 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice"}
C {opin.sym} -40 -30 0 0 {name=p1 lab=Q[1]}
