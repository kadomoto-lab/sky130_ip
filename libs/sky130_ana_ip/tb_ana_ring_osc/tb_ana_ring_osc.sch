v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Ven value="PWL(0 0 5n 0 5.1n 1.8 150n 1.8 150.1n 0)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL value=50f m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 10p 200n
.meas tran tper TRIG v(out) VAL=0.9 RISE=5 TARG v(out) VAL=0.9 RISE=10
.meas tran thi TRIG v(out) VAL=0.9 RISE=5 TARG v(out) VAL=0.9 FALL=5
.meas tran iavg AVG i(vdd) FROM=60n TO=140n
.meas tran voff FIND v(out) AT=199n
.meas tran ioff AVG i(vdd) FROM=180n TO=199n"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -60 0 0 0 {name=l3 lab=en}
C {devices/lab_pin.sym} 60 0 0 1 {name=l4 lab=out}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l5 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=en}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=out}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
