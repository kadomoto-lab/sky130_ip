v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=INP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=INN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUT}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=M5D nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16.0 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=M5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=32 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=M1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=48 L=1.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=M2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=48 L=1.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 320 0 0 {name=M3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=2 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 800 320 0 0 {name=M4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=2 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=IBIAS}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IBIAS}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=tail}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=IBIAS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=x}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=INP}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=tail}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 20 290 3 0 {name=l13 lab=OUT}
C {devices/lab_pin.sym} -20 320 0 0 {name=l14 lab=INN}
C {devices/lab_pin.sym} 20 350 1 0 {name=l15 lab=tail}
C {devices/lab_pin.sym} 20 320 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l17 lab=x}
C {devices/lab_pin.sym} 380 320 0 0 {name=l18 lab=x}
C {devices/lab_pin.sym} 420 290 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l20 lab=VDD}
C {devices/lab_pin.sym} 820 350 1 0 {name=l21 lab=OUT}
C {devices/lab_pin.sym} 780 320 0 0 {name=l22 lab=x}
C {devices/lab_pin.sym} 820 290 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 820 320 0 1 {name=l24 lab=VDD}
