v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_por/ana_por.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value="PWL(0 0 10u 1.8 200u 1.8)" savecurrent=false}
C {devices/capa.sym} 800 0 0 0 {name=CL value=100f m=1}
C {devices/res.sym} 0 320 0 0 {name=RH1 value=1Meg m=1}
C {devices/res.sym} 400 320 0 0 {name=RH2 value=1Meg m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 20n 200u
.meas tran tdel TRIG v(vdd) VAL=1.5 RISE=1 TARG v(rst_n) VAL=0.9 RISE=1
.meas tran vfin FIND v(rst_n) AT=199u
.meas tran rstmax MAX v(rst_n) FROM=3.3u TO=8.3u"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 70 0 0 1 {name=l3 lab=rst_n}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l6 lab=rst_n}
C {devices/lab_pin.sym} 800 30 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l8 lab=vdd}
C {devices/lab_pin.sym} 0 350 1 0 {name=l9 lab=vh}
C {devices/lab_pin.sym} 400 290 3 0 {name=l10 lab=vh}
C {devices/lab_pin.sym} 400 350 1 0 {name=l11 lab=0}
