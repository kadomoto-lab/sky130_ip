v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/isource.sym} 0 320 0 0 {name=Iout value=0}
C {sky130_ana_ip/ana_dac_r2r8/ana_dac_r2r8.sym} 400 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".dc Iout 0 1u 1u
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 0 350 1 0 {name=l6 lab=OUT}
C {devices/lab_pin.sym} 390 210 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 410 210 3 0 {name=l8 lab=VREFP}
C {devices/lab_pin.sym} 340 250 3 0 {name=l9 lab=0}
C {devices/lab_pin.sym} 340 270 0 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 340 290 0 0 {name=l11 lab=0}
C {devices/lab_pin.sym} 340 310 0 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 340 330 0 0 {name=l13 lab=0}
C {devices/lab_pin.sym} 340 350 0 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 340 370 0 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 340 390 1 0 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 460 320 0 1 {name=l17 lab=OUT}
C {devices/lab_pin.sym} 390 430 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 410 430 1 0 {name=l19 lab=0}
