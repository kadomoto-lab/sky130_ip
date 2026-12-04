v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd2 value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=VBg value=0.98 savecurrent=false}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=MB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=2 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/vsource.sym} 400 320 0 0 {name=Vin value=0.9 savecurrent=false}
C {devices/capa.sym} 800 320 0 0 {name=CL value=5p m=1}
C {sky130_ana_ip/ana_ota_miller/ana_ota_miller.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 1n 200n
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDDB}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=B_g}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 20 350 1 0 {name=l7 lab=IBIAS}
C {devices/lab_pin.sym} -20 320 0 0 {name=l8 lab=B_g}
C {devices/lab_pin.sym} 20 290 3 0 {name=l9 lab=VDDB}
C {devices/lab_pin.sym} 20 320 0 1 {name=l10 lab=VDDB}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=INP}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=OUT}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 0 570 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} -70 610 0 0 {name=l16 lab=INP}
C {devices/lab_pin.sym} -70 630 0 0 {name=l17 lab=OUT}
C {devices/lab_pin.sym} -70 650 0 0 {name=l18 lab=IBIAS}
C {devices/lab_pin.sym} -70 670 0 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 70 640 0 1 {name=l20 lab=OUT}
C {devices/lab_pin.sym} 0 710 1 0 {name=l21 lab=0}
