v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=INP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=INN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUT}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=MB0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=MB1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 0 0 0 {name=MB2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 0 0 0 {name=MB3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 0 0 0 {name=MB4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=MB5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 320 0 0 {name=MB6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 320 0 0 {name=MT nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=12 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 320 0 0 {name=M1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=64 L=2 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1600 320 0 0 {name=M2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=64 L=2 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 640 0 0 {name=M3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=10 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=M4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=10 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=M5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=M6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 640 0 0 {name=M7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=2 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=M8 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=2 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=M9 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=M10 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=1 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=IBIAS}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IBIAS}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=vbp}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=IBIAS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=vbp}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=vbp}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l13 lab=vbpc}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=IBIAS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l15 lab=VSS}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l17 lab=vbpc}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=vbpc}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VDD}
C {devices/lab_pin.sym} 20 350 1 0 {name=l21 lab=vbnc}
C {devices/lab_pin.sym} -20 320 0 0 {name=l22 lab=vbp}
C {devices/lab_pin.sym} 20 290 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l24 lab=VDD}
C {devices/lab_pin.sym} 420 290 3 0 {name=l25 lab=vbnc}
C {devices/lab_pin.sym} 380 320 0 0 {name=l26 lab=vbnc}
C {devices/lab_pin.sym} 420 350 1 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 420 320 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 820 350 1 0 {name=l29 lab=tail}
C {devices/lab_pin.sym} 780 320 0 0 {name=l30 lab=vbp}
C {devices/lab_pin.sym} 820 290 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 820 320 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l33 lab=fn}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l34 lab=INP}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l35 lab=tail}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l37 lab=fp}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l38 lab=INN}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l39 lab=tail}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 20 610 3 0 {name=l41 lab=fn}
C {devices/lab_pin.sym} -20 640 0 0 {name=l42 lab=IBIAS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l43 lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l44 lab=VSS}
C {devices/lab_pin.sym} 420 610 3 0 {name=l45 lab=fp}
C {devices/lab_pin.sym} 380 640 0 0 {name=l46 lab=IBIAS}
C {devices/lab_pin.sym} 420 670 1 0 {name=l47 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l48 lab=VSS}
C {devices/lab_pin.sym} 820 610 3 0 {name=l49 lab=a}
C {devices/lab_pin.sym} 780 640 0 0 {name=l50 lab=vbnc}
C {devices/lab_pin.sym} 820 670 1 0 {name=l51 lab=fn}
C {devices/lab_pin.sym} 820 640 0 1 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l53 lab=OUT}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l54 lab=vbnc}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l55 lab=fp}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l56 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l57 lab=pa}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l58 lab=a}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l59 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l60 lab=VDD}
C {devices/lab_pin.sym} 20 990 1 0 {name=l61 lab=pb}
C {devices/lab_pin.sym} -20 960 0 0 {name=l62 lab=a}
C {devices/lab_pin.sym} 20 930 3 0 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l64 lab=VDD}
C {devices/lab_pin.sym} 420 990 1 0 {name=l65 lab=a}
C {devices/lab_pin.sym} 380 960 0 0 {name=l66 lab=vbpc}
C {devices/lab_pin.sym} 420 930 3 0 {name=l67 lab=pa}
C {devices/lab_pin.sym} 420 960 0 1 {name=l68 lab=VDD}
C {devices/lab_pin.sym} 820 990 1 0 {name=l69 lab=OUT}
C {devices/lab_pin.sym} 780 960 0 0 {name=l70 lab=vbpc}
C {devices/lab_pin.sym} 820 930 3 0 {name=l71 lab=pb}
C {devices/lab_pin.sym} 820 960 0 1 {name=l72 lab=VDD}
