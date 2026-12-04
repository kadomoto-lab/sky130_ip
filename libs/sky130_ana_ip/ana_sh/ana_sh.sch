v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=VIN}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=SAMPLE}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUT}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {sky130_ana_ip/ana_tgate/ana_tgate.sym} 0 0 0 0 {name=XSW}
C {sky130_fd_pr/cap_mim_m3_1.sym} 400 0 0 0 {name=CH W=32 L=32 MF=1 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_ana_ip/ana_vbuf/ana_vbuf.sym} 800 0 0 0 {name=XBUF}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=XI1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=XI1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=XI2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 640 0 0 {name=XI2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 400 640 0 0 {name=MDN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 800 640 0 0 {name=MDP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=10 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} -60 -10 0 0 {name=l2 lab=VIN}
C {devices/lab_pin.sym} -60 10 0 0 {name=l3 lab=SAMPLE}
C {devices/lab_pin.sym} 60 0 0 1 {name=l4 lab=hold}
C {devices/lab_pin.sym} 0 60 1 0 {name=l5 lab=VSS}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l6 lab=hold}
C {devices/lab_pin.sym} 400 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 730 -10 0 0 {name=l9 lab=hold}
C {devices/lab_pin.sym} 730 10 0 0 {name=l10 lab=IBIAS}
C {devices/lab_pin.sym} 870 0 0 1 {name=l11 lab=OUT}
C {devices/lab_pin.sym} 800 60 1 0 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 20 290 3 0 {name=l13 lab=sb}
C {devices/lab_pin.sym} -20 320 0 0 {name=l14 lab=SAMPLE}
C {devices/lab_pin.sym} 20 350 1 0 {name=l15 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l17 lab=sb}
C {devices/lab_pin.sym} 380 320 0 0 {name=l18 lab=SAMPLE}
C {devices/lab_pin.sym} 420 290 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l20 lab=VDD}
C {devices/lab_pin.sym} 820 290 3 0 {name=l21 lab=sd}
C {devices/lab_pin.sym} 780 320 0 0 {name=l22 lab=sb}
C {devices/lab_pin.sym} 820 350 1 0 {name=l23 lab=VSS}
C {devices/lab_pin.sym} 820 320 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l25 lab=sd}
C {devices/lab_pin.sym} -20 640 0 0 {name=l26 lab=sb}
C {devices/lab_pin.sym} 20 610 3 0 {name=l27 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l28 lab=VDD}
C {devices/lab_pin.sym} 420 610 3 0 {name=l29 lab=hold}
C {devices/lab_pin.sym} 380 640 0 0 {name=l30 lab=sb}
C {devices/lab_pin.sym} 420 670 1 0 {name=l31 lab=hold}
C {devices/lab_pin.sym} 420 640 0 1 {name=l32 lab=VSS}
C {devices/lab_pin.sym} 820 670 1 0 {name=l33 lab=hold}
C {devices/lab_pin.sym} 780 640 0 0 {name=l34 lab=sd}
C {devices/lab_pin.sym} 820 610 3 0 {name=l35 lab=hold}
C {devices/lab_pin.sym} 820 640 0 1 {name=l36 lab=VDD}
