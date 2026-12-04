v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=10u}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0 0.7 1u 0.7 1.002u 1.2 2u 1.2)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL value=5p m=1}
C {sky130_ana_ip/ana_ota_miller/ana_ota_miller.sym} 400 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".tran 1n 2u
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IBIAS}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=INP}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=OUT}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 250 3 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} 330 290 0 0 {name=l10 lab=INP}
C {devices/lab_pin.sym} 330 310 0 0 {name=l11 lab=OUT}
C {devices/lab_pin.sym} 330 330 0 0 {name=l12 lab=IBIAS}
C {devices/lab_pin.sym} 330 350 0 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} 470 320 0 1 {name=l14 lab=OUT}
C {devices/lab_pin.sym} 400 390 1 0 {name=l15 lab=0}
