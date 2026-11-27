v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=A}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=B}
C {devices/iopin.sym} -160 120 0 0 {name=p5 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XI1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XI1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 0 320 0 0 {name=MSN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 320 0 0 {name=MSP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=20 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=ENB}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=EN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=ENB}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=EN}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 20 290 3 0 {name=l9 lab=B}
C {devices/lab_pin.sym} -20 320 0 0 {name=l10 lab=EN}
C {devices/lab_pin.sym} 20 350 1 0 {name=l11 lab=A}
C {devices/lab_pin.sym} 20 320 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l13 lab=B}
C {devices/lab_pin.sym} 380 320 0 0 {name=l14 lab=ENB}
C {devices/lab_pin.sym} 420 290 3 0 {name=l15 lab=A}
C {devices/lab_pin.sym} 420 320 0 1 {name=l16 lab=VDD}
