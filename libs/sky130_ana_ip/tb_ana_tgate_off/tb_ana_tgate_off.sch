v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Va value=1.8 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vb value=0 savecurrent=false}
C {sky130_ana_ip/ana_tgate/ana_tgate.sym} 400 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".dc Vb 0 1.8 0.01
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=A}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l5 lab=B}
C {devices/lab_pin.sym} 0 350 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 340 310 0 0 {name=l8 lab=A}
C {devices/lab_pin.sym} 340 330 0 0 {name=l9 lab=0}
C {devices/lab_pin.sym} 460 320 0 1 {name=l10 lab=B}
C {devices/lab_pin.sym} 400 380 1 0 {name=l11 lab=0}
