v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vclk value="PULSE(0 1.8 4.95n 50p 50p 4.95n 10n)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vcm value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vdp value="PULSE(0.0005 -0.0005 1e-08 20p 20p 9.98e-09 2e-08)" savecurrent=false}
C {devices/vcvs.sym} 400 320 0 0 {name=Edn value=1}
C {devices/capa.sym} 800 320 0 0 {name=CP value=10f m=1}
C {devices/capa.sym} 0 640 0 0 {name=CN value=10f m=1}
C {sky130_ana_ip/ana_comp_strongarm/ana_comp_strongarm.sym} 400 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 10p 60n
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=CLK}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=CM}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=INP}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=CM}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=INN}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=CM}
C {devices/lab_pin.sym} 360 300 0 0 {name=l11 lab=CM}
C {devices/lab_pin.sym} 360 340 0 0 {name=l12 lab=INP}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=OUTP}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l15 lab=OUTN}
C {devices/lab_pin.sym} 0 670 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l17 lab=VDD}
C {devices/lab_pin.sym} 340 620 0 0 {name=l18 lab=CLK}
C {devices/lab_pin.sym} 340 640 0 0 {name=l19 lab=INP}
C {devices/lab_pin.sym} 340 660 0 0 {name=l20 lab=INN}
C {devices/lab_pin.sym} 460 630 0 1 {name=l21 lab=OUTP}
C {devices/lab_pin.sym} 460 650 0 1 {name=l22 lab=OUTN}
C {devices/lab_pin.sym} 400 700 1 0 {name=l23 lab=0}
