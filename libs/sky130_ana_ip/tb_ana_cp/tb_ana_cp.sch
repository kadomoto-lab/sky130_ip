v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib1 value=10u}
C {devices/isource.sym} 800 0 0 0 {name=Ib2 value=10u}
C {devices/vsource.sym} 0 320 0 0 {name=Vout value=0.9 savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vo1 value=0 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vo2 value=0 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 0 640 0 0 {name=x1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 400 640 0 0 {name=x2}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".dc Vout 0.2 1.6 0.01
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IB1}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=IB2}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=OUTV}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=O1}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=OUTV}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=O2}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=OUTV}
C {devices/lab_pin.sym} 0 580 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} -70 620 0 0 {name=l14 lab=VDD}
C {devices/lab_pin.sym} -70 640 0 0 {name=l15 lab=0}
C {devices/lab_pin.sym} -70 660 0 0 {name=l16 lab=IB1}
C {devices/lab_pin.sym} 70 640 0 1 {name=l17 lab=O1}
C {devices/lab_pin.sym} 0 700 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 330 620 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 330 640 0 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 330 660 0 0 {name=l22 lab=IB2}
C {devices/lab_pin.sym} 470 640 0 1 {name=l23 lab=O2}
C {devices/lab_pin.sym} 400 700 1 0 {name=l24 lab=0}
