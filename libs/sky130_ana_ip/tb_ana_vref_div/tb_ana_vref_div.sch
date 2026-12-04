v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vref value=1.2 savecurrent=false}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".dc Vref 0.6 1.4 0.01
.meas dc a75 FIND v(o75) AT=1.2
.meas dc a50 FIND v(o50) AT=1.2
.meas dc a25 FIND v(o25) AT=1.2
.meas dc b75 FIND v(o75) AT=0.8
.meas dc b25 FIND v(o25) AT=0.8
.meas dc c75 FIND v(o75) AT=1.3
.meas dc c25 FIND v(o25) AT=1.3
.meas dc iref FIND i(vref) AT=1.2
.meas dc idd FIND i(vdd) AT=1.2
.meas dc top FIND v(x1.top) AT=1.2"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -70 0 0 0 {name=l3 lab=vref}
C {devices/lab_pin.sym} 70 -20 0 1 {name=l4 lab=o75}
C {devices/lab_pin.sym} 70 0 0 1 {name=l5 lab=o50}
C {devices/lab_pin.sym} 70 20 0 1 {name=l6 lab=o25}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l7 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=vref}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
