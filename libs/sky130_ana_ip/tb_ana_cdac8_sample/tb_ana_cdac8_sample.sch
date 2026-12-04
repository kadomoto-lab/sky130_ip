v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0 0.2 40n 0.2 40.1n 1.6)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vs value="PWL(0 0 20n 0 20.1n 1.8)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=Ccmp value=10f m=1}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 800 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".tran 20p 80n
.save v(TOP) v(VIN) v(SAMPLE)"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=TOP}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 790 190 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 810 190 3 0 {name=l12 lab=VREFP}
C {devices/lab_pin.sym} 730 230 3 0 {name=l13 lab=VIN}
C {devices/lab_pin.sym} 730 250 0 0 {name=l14 lab=SAMPLE}
C {devices/lab_pin.sym} 730 270 0 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 730 290 0 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 730 310 0 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 730 330 0 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 730 350 0 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 730 370 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 730 390 0 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 730 410 1 0 {name=l22 lab=VDD}
C {devices/lab_pin.sym} 870 320 0 1 {name=l23 lab=TOP}
C {devices/lab_pin.sym} 790 450 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 810 450 1 0 {name=l25 lab=0}
