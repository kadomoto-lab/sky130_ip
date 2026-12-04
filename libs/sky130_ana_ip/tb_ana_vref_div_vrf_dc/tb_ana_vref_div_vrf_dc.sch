v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vref value=1.2 savecurrent=false}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 0 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".dc Vref 1.19 1.21 0.01
.meas dc a FIND v(A1) AT=1.2
.meas dc b FIND v(B1) AT=1.2
.meas dc c FIND v(C1) AT=1.2
.meas dc top FIND v(x1.top) AT=1.2"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREF}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 0 260 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 0 380 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} -70 320 0 0 {name=l7 lab=VREF}
C {devices/lab_pin.sym} 70 300 0 1 {name=l8 lab=A1}
C {devices/lab_pin.sym} 70 320 0 1 {name=l9 lab=B1}
C {devices/lab_pin.sym} 70 340 0 1 {name=l10 lab=C1}
