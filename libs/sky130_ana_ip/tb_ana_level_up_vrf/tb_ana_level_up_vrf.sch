v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vddh value=3.63 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vp value="PULSE(0 1 5n 100p 100p 10n 20n)" savecurrent=false}
C {devices/bsource.sym} 0 320 0 0 {name=Bin VAR=V FUNC=v(P01)*v(VDD)}
C {devices/capa.sym} 400 320 0 0 {name=CL value=20f m=1}
C {devices/bsource.sym} 800 320 0 0 {name=Bon VAR=V FUNC=v(OUT)/v(VDDH)}
C {sky130_ana_ip/ana_level_up/ana_level_up.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 10p 40n
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDDH}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=P01}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=IN}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=ONRM}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} -10 580 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} 10 580 3 0 {name=l14 lab=VDDH}
C {devices/lab_pin.sym} -60 640 0 0 {name=l15 lab=IN}
C {devices/lab_pin.sym} 60 640 0 1 {name=l16 lab=OUT}
C {devices/lab_pin.sym} 0 700 1 0 {name=l17 lab=0}
