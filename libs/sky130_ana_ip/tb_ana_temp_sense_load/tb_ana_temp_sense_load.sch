v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 0 0 0 0 {name=XP}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 400 0 0 0 {name=XN}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 800 0 0 0 {name=XR}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 0 320 0 0 {name=X0}
C {devices/vsource.sym} 400 320 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 800 320 0 0 {name=Iip value=1u}
C {devices/isource.sym} 0 640 0 0 {name=Iin value=1u}
C {devices/res.sym} 400 640 0 0 {name=RL value=1Meg m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim only_toplevel=false value=.op}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 70 0 0 1 {name=l3 lab=vip}
C {devices/lab_pin.sym} 400 -60 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 60 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 470 0 0 1 {name=l6 lab=vin}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l7 lab=vdd}
C {devices/lab_pin.sym} 800 60 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 870 0 0 1 {name=l9 lab=vr}
C {devices/lab_pin.sym} 0 260 3 0 {name=l10 lab=vdd}
C {devices/lab_pin.sym} 0 380 1 0 {name=l11 lab=0}
C {devices/lab_pin.sym} 70 320 0 1 {name=l12 lab=v0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=vdd}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 800 350 1 0 {name=l16 lab=vip}
C {devices/lab_pin.sym} 0 610 3 0 {name=l17 lab=vin}
C {devices/lab_pin.sym} 0 670 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l19 lab=vr}
C {devices/lab_pin.sym} 400 670 1 0 {name=l20 lab=0}
