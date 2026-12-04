v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=10u}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0 0.5 2u 0.5 2.01u 1.5 6u 1.5 6.01u 0.5 12u 0.5 12.01u 1.5)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vs value="PWL(0 1.8 1e-06 1.8 1.002e-06 0 3e-06 0 3.002e-06 1.8 3.502e-06 1.8 3.504e-06 0 9e-06 0 9.002e-06 1.8 9.502e-06 1.8 9.504e-06 0)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL value=10p m=1}
C {devices/res.sym} 800 320 0 0 {name=RL value=10k m=1}
C {sky130_ana_ip/ana_sh/ana_sh.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 2n 15u
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IBIAS}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=OUT}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} -70 620 0 0 {name=l14 lab=VIN}
C {devices/lab_pin.sym} -70 640 0 0 {name=l15 lab=SAMPLE}
C {devices/lab_pin.sym} -70 660 0 0 {name=l16 lab=IBIAS}
C {devices/lab_pin.sym} 70 640 0 1 {name=l17 lab=OUT}
C {devices/lab_pin.sym} 0 700 1 0 {name=l18 lab=0}
