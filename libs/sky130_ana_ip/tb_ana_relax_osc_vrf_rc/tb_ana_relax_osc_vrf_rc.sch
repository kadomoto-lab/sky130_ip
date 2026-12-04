v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_fd_pr/corner.sym} 0 0 0 0 {name=CORNER corner=tt}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Ven value="PWL(0 0 1u 0 1.001u 1.8 12u 1.8 12.001u 0)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 400 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 1n 13u
.meas tran tper TRIG v(clk) VAL=0.9 RISE=3 TARG v(clk) VAL=0.9 RISE=13
.meas tran thi TRIG v(clk) VAL=0.9 RISE=5 TARG v(clk) VAL=0.9 FALL=5
.meas tran tp1 TRIG v(clk) VAL=0.9 RISE=5 TARG v(clk) VAL=0.9 RISE=6
.meas tran rmx MAX v(x1.rm)
.meas tran rmn MIN v(x1.rm)"}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l3 lab=EN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l5 lab=CLK}
C {devices/lab_pin.sym} 0 350 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 400 380 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 340 320 0 0 {name=l9 lab=EN}
C {devices/lab_pin.sym} 460 320 0 1 {name=l10 lab=CLK}
