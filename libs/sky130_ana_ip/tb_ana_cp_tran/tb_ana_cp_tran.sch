v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=10u}
C {devices/vsource.sym} 800 0 0 0 {name=Vup value="PULSE(0 1.8 10n 50p 50p 2n 100n)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vdn value="PULSE(0 1.8 10n 50p 50p 2n 100n)" savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vo value=0.9 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 800 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".tran 10p 40n
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=IBIAS}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=UP}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=DN}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 730 300 0 0 {name=l12 lab=UP}
C {devices/lab_pin.sym} 730 320 0 0 {name=l13 lab=DN}
C {devices/lab_pin.sym} 730 340 0 0 {name=l14 lab=IBIAS}
C {devices/lab_pin.sym} 870 320 0 1 {name=l15 lab=OUT}
C {devices/lab_pin.sym} 800 380 1 0 {name=l16 lab=0}
