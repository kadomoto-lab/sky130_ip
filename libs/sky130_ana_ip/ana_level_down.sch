v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=IN}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=OUT}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 0 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 400 0 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 320 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.5 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 400 320 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=inb}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=inb}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=IN}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 20 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} -20 320 0 0 {name=l10 lab=inb}
C {devices/lab_pin.sym} 20 350 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l13 lab=OUT}
C {devices/lab_pin.sym} 380 320 0 0 {name=l14 lab=inb}
C {devices/lab_pin.sym} 420 290 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l16 lab=VDD}
