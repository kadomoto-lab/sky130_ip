v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=10u}
C {devices/vsource.sym} 800 0 0 0 {name=Vref value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vramp value="PWL(0 -30m 100u 30m 200u -30m)" savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vn value="SIN(0 0 1Meg)" savecurrent=false}
C {devices/capa.sym} 800 320 0 0 {name=CL value=20f m=1}
C {sky130_ana_ip/ana_comp_hyst/ana_comp_hyst.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 10n 200u
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IBIAS}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=INN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=MID}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=INN}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=INP}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=MID}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=OUT}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} -70 620 0 0 {name=l14 lab=INP}
C {devices/lab_pin.sym} -70 640 0 0 {name=l15 lab=INN}
C {devices/lab_pin.sym} -70 660 0 0 {name=l16 lab=IBIAS}
C {devices/lab_pin.sym} 70 640 0 1 {name=l17 lab=OUT}
C {devices/lab_pin.sym} 0 700 1 0 {name=l18 lab=0}
