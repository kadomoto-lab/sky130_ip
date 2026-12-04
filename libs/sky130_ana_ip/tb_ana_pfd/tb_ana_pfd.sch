v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vref value="PULSE(0 1.8 5n 50p 50p 5n 10n)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vfb value="PULSE(0 1.8 6e-09 50p 50p 5n 10n)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CU value=20f m=1}
C {devices/capa.sym} 400 320 0 0 {name=CD value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 800 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".tran 5p 60n
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=REF}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=FB}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=UP}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=DN}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 740 310 0 0 {name=l12 lab=REF}
C {devices/lab_pin.sym} 740 330 0 0 {name=l13 lab=FB}
C {devices/lab_pin.sym} 860 310 0 1 {name=l14 lab=UP}
C {devices/lab_pin.sym} 860 330 0 1 {name=l15 lab=DN}
C {devices/lab_pin.sym} 800 380 1 0 {name=l16 lab=0}
