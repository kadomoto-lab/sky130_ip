v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vss value=0 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vddb value=1.8 savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vbg value=0.98 savecurrent=false}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=MB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=2 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 400 320 0 0 {name=CL value=5p m=1}
C {devices/res.sym} 800 320 0 0 {name=RL value=1G m=1}
C {devices/vsource.sym} 1200 320 0 0 {name=Vcm value=0.9 savecurrent=false}
C {devices/res.sym} 0 640 0 0 {name=Rsh value=1m m=1}
C {sky130_ana_ip/ana_ota_miller/ana_ota_miller.sym} 400 640 0 0 {name=x1}
C {devices/vsource.sym} 800 640 0 0 {name=Ven value=0 savecurrent=false}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".op
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VSSN}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDDB}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=bg}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 20 350 1 0 {name=l9 lab=IBIAS}
C {devices/lab_pin.sym} -20 320 0 0 {name=l10 lab=bg}
C {devices/lab_pin.sym} 20 290 3 0 {name=l11 lab=VDDB}
C {devices/lab_pin.sym} 20 320 0 1 {name=l12 lab=VDDB}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=OUT}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l15 lab=OUT}
C {devices/lab_pin.sym} 800 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l17 lab=INP}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l19 lab=OUT}
C {devices/lab_pin.sym} 0 670 1 0 {name=l20 lab=INN}
C {devices/lab_pin.sym} 400 570 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 330 610 0 0 {name=l22 lab=INP}
C {devices/lab_pin.sym} 330 630 0 0 {name=l23 lab=INN}
C {devices/lab_pin.sym} 330 650 0 0 {name=l24 lab=IBIAS}
C {devices/lab_pin.sym} 330 670 0 0 {name=l25 lab=EN}
C {devices/lab_pin.sym} 470 640 0 1 {name=l26 lab=OUT}
C {devices/lab_pin.sym} 400 710 1 0 {name=l27 lab=VSSN}
C {devices/lab_pin.sym} 800 610 3 0 {name=l28 lab=EN}
C {devices/lab_pin.sym} 800 670 1 0 {name=l29 lab=VSSN}
