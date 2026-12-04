v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vss value=0 savecurrent=false}
C {devices/isource.sym} 800 0 0 0 {name=Ib value=10u}
C {devices/capa.sym} 1200 0 0 0 {name=CL value=2p m=1}
C {devices/res.sym} 0 320 0 0 {name=RL value=1G m=1}
C {devices/vsource.sym} 400 320 0 0 {name=Vcm value=0.5 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vin value="DC 0 AC 1" savecurrent=false}
C {devices/bsource.sym} 1200 320 0 0 {name=Bsh VAR=V FUNC="V(OUT) - 0.9 + V(VCMDC)"}
C {devices/res.sym} 0 640 0 0 {name=Rfb value=1G m=1}
C {devices/capa.sym} 400 640 0 0 {name=Cfb value=1 m=1}
C {sky130_ana_ip/ana_ota_fc/ana_ota_fc.sym} 800 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".ac dec 20 1 1G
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
C {devices/lab_pin.sym} 1200 290 3 0 {name=l15 lab=fbs}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l17 lab=fbs}
C {devices/lab_pin.sym} 0 670 1 0 {name=l18 lab=INN}
C {devices/lab_pin.sym} 400 610 3 0 {name=l19 lab=INN}
C {devices/lab_pin.sym} 400 670 1 0 {name=l20 lab=INP}
C {devices/lab_pin.sym} 800 580 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 730 620 0 0 {name=l22 lab=INP}
C {devices/lab_pin.sym} 730 640 0 0 {name=l23 lab=INN}
C {devices/lab_pin.sym} 730 660 0 0 {name=l24 lab=IBIAS}
C {devices/lab_pin.sym} 870 640 0 1 {name=l25 lab=OUT}
C {devices/lab_pin.sym} 800 700 1 0 {name=l26 lab=VSSN}
