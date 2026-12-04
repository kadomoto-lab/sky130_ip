v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vss value=0 savecurrent=false}
C {devices/isource.sym} 800 0 0 0 {name=Ib value=10u}
C {devices/capa.sym} 1200 0 0 0 {name=CL value=5p m=1}
C {devices/res.sym} 0 320 0 0 {name=RL value=1G m=1}
C {devices/vsource.sym} 400 320 0 0 {name=Vcm value=0 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vin value="PWL(0 0.9 0.5u 0.9 0.501u 0.95 1.5u 0.95 1.501u 0.9 2.5u 0.9 2.501u 0.65 3u 0.65 3.001u 1.15 5u 1.15 5.001u 0.65 7u 0.65)" savecurrent=false}
C {devices/res.sym} 1200 320 0 0 {name=Rsh value=1m m=1}
C {devices/vsource.sym} 0 640 0 0 {name=Ven value=1.8 savecurrent=false}
C {sky130_ana_ip/ana_ota_miller/ana_ota_miller.sym} 400 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 0.5n 7u
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VSSN}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=IBIAS}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=OUT}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=VCMDC}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=INP}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=VCMDC}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l15 lab=OUT}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l16 lab=INN}
C {devices/lab_pin.sym} 0 610 3 0 {name=l17 lab=EN}
C {devices/lab_pin.sym} 0 670 1 0 {name=l18 lab=VSSN}
C {devices/lab_pin.sym} 400 570 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 330 610 0 0 {name=l20 lab=INP}
C {devices/lab_pin.sym} 330 630 0 0 {name=l21 lab=INN}
C {devices/lab_pin.sym} 330 650 0 0 {name=l22 lab=IBIAS}
C {devices/lab_pin.sym} 330 670 0 0 {name=l23 lab=EN}
C {devices/lab_pin.sym} 470 640 0 1 {name=l24 lab=OUT}
C {devices/lab_pin.sym} 400 710 1 0 {name=l25 lab=VSSN}
