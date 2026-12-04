v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ir value=10u}
C {devices/vsource.sym} 800 0 0 0 {name=Vb value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vi0 value=0 savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vi1 value=0 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vi3 value=0 savecurrent=false}
C {sky130_ana_ip/ana_amux4/ana_amux4.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".dc Vb 0 1.8 0.01
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=0}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IN2}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=OUT}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=IN0}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=IN1}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=IN3}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 540 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} -60 580 0 0 {name=l14 lab=IN0}
C {devices/lab_pin.sym} -60 600 0 0 {name=l15 lab=IN1}
C {devices/lab_pin.sym} -60 620 0 0 {name=l16 lab=IN2}
C {devices/lab_pin.sym} -60 640 0 0 {name=l17 lab=IN3}
C {devices/lab_pin.sym} -60 660 0 0 {name=l18 lab=0}
C {devices/lab_pin.sym} -60 680 0 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} -60 700 0 0 {name=l20 lab=VDD}
C {devices/lab_pin.sym} 60 640 0 1 {name=l21 lab=OUT}
C {devices/lab_pin.sym} 0 740 1 0 {name=l22 lab=0}
