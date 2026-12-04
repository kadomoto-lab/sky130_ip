v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/code_shown.sym} 0 640 0 0 {name=sim
only_toplevel=false
value=".dc Vdd 1.4 2.1 0.01
.meas dc v18 FIND v(vp) AT=1.8
.meas dc v16 FIND v(vp) AT=1.6
.meas dc v20 FIND v(vp) AT=2.0
.meas dc idd FIND i(vdd) AT=1.8"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 70 0 0 1 {name=l3 lab=vp}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
