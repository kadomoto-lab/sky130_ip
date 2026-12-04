v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Venn value="PWL(0 0 1u 0 1.001u 1 12u 1 12.001u 0)" savecurrent=false}
C {devices/bsource.sym} 0 320 0 0 {name=Ben VAR=V FUNC=v(vdd)*v(enn)}
C {devices/capa.sym} 400 320 0 0 {name=CL value=100f m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 1n 30u
.meas tran tper TRIG v(clk) VAL=0.9 RISE=6 TARG v(clk) VAL=0.9 RISE=16
.meas tran thi TRIG v(clk) VAL=0.9 RISE=8 TARG v(clk) VAL=0.9 FALL=8
.meas tran tp1 TRIG v(clk) VAL=0.9 RISE=8 TARG v(clk) VAL=0.9 RISE=9
.meas tran iavg AVG i(vdd) FROM=4u TO=11u
.meas tran voff FIND v(clk) AT=29.9u
.meas tran ioff AVG i(vdd) FROM=25u TO=29.9u
.meas tran tfirst TRIG v(en) VAL=0.9 RISE=1 TARG v(clk) VAL=0.9 FALL=1
.meas tran rmx MAX v(x1.vc)
.meas tran rmn MIN v(x1.vc)"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -60 0 0 0 {name=l3 lab=en}
C {devices/lab_pin.sym} 60 0 0 1 {name=l4 lab=clk}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l5 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l7 lab=enn}
C {devices/lab_pin.sym} 800 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=en}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=clk}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
