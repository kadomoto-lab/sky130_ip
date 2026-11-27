v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VDDH}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=IN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=OUT}
C {devices/iopin.sym} -160 120 0 0 {name=p5 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XI1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XI1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=XI2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=XI2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 320 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=10 L=0.5 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 400 320 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=10 L=0.5 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 800 320 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 320 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 640 0 0 {name=MN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.5 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 400 640 0 0 {name=MP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=inb}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=inb}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=IN}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=inbuf}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=inb}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=inbuf}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=inb}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 20 290 3 0 {name=l17 lab=q}
C {devices/lab_pin.sym} -20 320 0 0 {name=l18 lab=inbuf}
C {devices/lab_pin.sym} 20 350 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 420 290 3 0 {name=l21 lab=qb}
C {devices/lab_pin.sym} 380 320 0 0 {name=l22 lab=inb}
C {devices/lab_pin.sym} 420 350 1 0 {name=l23 lab=VSS}
C {devices/lab_pin.sym} 420 320 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 820 350 1 0 {name=l25 lab=q}
C {devices/lab_pin.sym} 780 320 0 0 {name=l26 lab=qb}
C {devices/lab_pin.sym} 820 290 3 0 {name=l27 lab=VDDH}
C {devices/lab_pin.sym} 820 320 0 1 {name=l28 lab=VDDH}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l29 lab=qb}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l30 lab=q}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l31 lab=VDDH}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l32 lab=VDDH}
C {devices/lab_pin.sym} 20 610 3 0 {name=l33 lab=OUT}
C {devices/lab_pin.sym} -20 640 0 0 {name=l34 lab=q}
C {devices/lab_pin.sym} 20 670 1 0 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l36 lab=VSS}
C {devices/lab_pin.sym} 420 670 1 0 {name=l37 lab=OUT}
C {devices/lab_pin.sym} 380 640 0 0 {name=l38 lab=q}
C {devices/lab_pin.sym} 420 610 3 0 {name=l39 lab=VDDH}
C {devices/lab_pin.sym} 420 640 0 1 {name=l40 lab=VDDH}
