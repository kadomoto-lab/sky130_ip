v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VREFP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=VIN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=SAMPLE}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=D0}
C {devices/ipin.sym} -300 150 0 0 {name=p6 lab=D1}
C {devices/ipin.sym} -300 180 0 0 {name=p7 lab=D2}
C {devices/ipin.sym} -300 210 0 0 {name=p8 lab=D3}
C {devices/ipin.sym} -300 240 0 0 {name=p9 lab=D4}
C {devices/ipin.sym} -300 270 0 0 {name=p10 lab=D5}
C {devices/ipin.sym} -300 300 0 0 {name=p11 lab=D6}
C {devices/ipin.sym} -300 330 0 0 {name=p12 lab=D7}
C {devices/iopin.sym} -160 360 0 0 {name=p13 lab=TOP}
C {devices/iopin.sym} -160 390 0 0 {name=p14 lab=VREFN}
C {devices/iopin.sym} -160 420 0 0 {name=p15 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XISN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XISP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=XIS2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=XIS2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=XNHNA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 0 0 0 {name=XNHNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 0 0 0 {name=XNHPA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 0 0 0 {name=XNHPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 0 0 0 {name=MS nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 320 0 0 {name=CB W=11 L=11 MF=1 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=MB3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=MB1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=MB4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=MB5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 320 0 0 {name=MB2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 320 0 0 {name=MB7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 320 0 0 {name=MB6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 320 0 0 {name=MB9 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 640 0 0 {name=MB10 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=XB0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 640 0 0 {name=XB0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=XC0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 640 0 0 {name=XC0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 640 0 0 {name=MP0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 640 0 0 {name=MN0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2800 640 0 0 {name=C0 W=3 L=3 MF=1 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 3200 640 0 0 {name=XB1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=XB1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 960 0 0 {name=XC1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=XC1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 960 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 960 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2000 960 0 0 {name=C1 W=3 L=3 MF=2 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 2400 960 0 0 {name=XB2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 960 0 0 {name=XB2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 960 0 0 {name=XC2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1280 0 0 {name=XC2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1280 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1200 1280 0 0 {name=C2 W=3 L=3 MF=4 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1280 0 0 {name=XB3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1280 0 0 {name=XB3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1280 0 0 {name=XC3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1280 0 0 {name=XC3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 1280 0 0 {name=MP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1600 0 0 {name=MN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 400 1600 0 0 {name=C3 W=3 L=3 MF=8 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 800 1600 0 0 {name=XB4N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1600 0 0 {name=XB4P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1600 0 0 {name=XC4N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1600 0 0 {name=XC4P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 1600 0 0 {name=MP4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 1600 0 0 {name=MN4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2.0 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 3200 1600 0 0 {name=C4 W=3 L=3 MF=16 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 0 1920 0 0 {name=XB5N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1920 0 0 {name=XB5P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1920 0 0 {name=XC5N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1920 0 0 {name=XC5P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 1920 0 0 {name=MP5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 1920 0 0 {name=MN5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4.0 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2400 1920 0 0 {name=C5 W=3 L=3 MF=32 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 2800 1920 0 0 {name=XB6N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 1920 0 0 {name=XB6P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 2240 0 0 {name=XC6N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 2240 0 0 {name=XC6P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 2240 0 0 {name=MP6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 2240 0 0 {name=MN6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8.0 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1600 2240 0 0 {name=C6 W=3 L=3 MF=64 model=cap_mim_m3_1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 2000 2240 0 0 {name=XB7N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 2240 0 0 {name=XB7P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 2240 0 0 {name=XC7N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3.36 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 2240 0 0 {name=XC7P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 2560 0 0 {name=MP7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=32.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 2560 0 0 {name=MN7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16.0 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 800 2560 0 0 {name=C7 W=3 L=3 MF=128 model=cap_mim_m3_1 spiceprefix=X}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=sb}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=SAMPLE}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=sb}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=SAMPLE}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=sbuf}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=sb}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=sbuf}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=sb}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=hl}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=SAMPLE}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l21 lab=hl}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l22 lab=sbuf}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l23 lab=VSS}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 2420 30 1 0 {name=l25 lab=xnh_m}
C {devices/lab_pin.sym} 2380 0 0 0 {name=l26 lab=SAMPLE}
C {devices/lab_pin.sym} 2420 -30 3 0 {name=l27 lab=VDD}
C {devices/lab_pin.sym} 2420 0 0 1 {name=l28 lab=VDD}
C {devices/lab_pin.sym} 2820 30 1 0 {name=l29 lab=hl}
C {devices/lab_pin.sym} 2780 0 0 0 {name=l30 lab=sbuf}
C {devices/lab_pin.sym} 2820 -30 3 0 {name=l31 lab=xnh_m}
C {devices/lab_pin.sym} 2820 0 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 3220 -30 3 0 {name=l33 lab=TOP}
C {devices/lab_pin.sym} 3180 0 0 0 {name=l34 lab=G}
C {devices/lab_pin.sym} 3220 30 1 0 {name=l35 lab=VIN}
C {devices/lab_pin.sym} 3220 0 0 1 {name=l36 lab=VSS}
C {devices/lab_pin.sym} 0 290 3 0 {name=l37 lab=ct}
C {devices/lab_pin.sym} 0 350 1 0 {name=l38 lab=cb}
C {devices/lab_pin.sym} 420 350 1 0 {name=l39 lab=ct}
C {devices/lab_pin.sym} 380 320 0 0 {name=l40 lab=G}
C {devices/lab_pin.sym} 420 290 3 0 {name=l41 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l42 lab=ct}
C {devices/lab_pin.sym} 820 290 3 0 {name=l43 lab=cb}
C {devices/lab_pin.sym} 780 320 0 0 {name=l44 lab=hl}
C {devices/lab_pin.sym} 820 350 1 0 {name=l45 lab=VSS}
C {devices/lab_pin.sym} 820 320 0 1 {name=l46 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l47 lab=cb}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l48 lab=G}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l49 lab=VIN}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l50 lab=VSS}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l51 lab=G}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l52 lab=P}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l53 lab=ct}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l54 lab=ct}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l55 lab=P}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l56 lab=sbuf}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l57 lab=VDD}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l58 lab=VDD}
C {devices/lab_pin.sym} 2420 290 3 0 {name=l59 lab=P}
C {devices/lab_pin.sym} 2380 320 0 0 {name=l60 lab=sbuf}
C {devices/lab_pin.sym} 2420 350 1 0 {name=l61 lab=cb}
C {devices/lab_pin.sym} 2420 320 0 1 {name=l62 lab=VSS}
C {devices/lab_pin.sym} 2820 290 3 0 {name=l63 lab=P}
C {devices/lab_pin.sym} 2780 320 0 0 {name=l64 lab=G}
C {devices/lab_pin.sym} 2820 350 1 0 {name=l65 lab=cb}
C {devices/lab_pin.sym} 2820 320 0 1 {name=l66 lab=VSS}
C {devices/lab_pin.sym} 3220 290 3 0 {name=l67 lab=G}
C {devices/lab_pin.sym} 3180 320 0 0 {name=l68 lab=VDD}
C {devices/lab_pin.sym} 3220 350 1 0 {name=l69 lab=gx}
C {devices/lab_pin.sym} 3220 320 0 1 {name=l70 lab=VSS}
C {devices/lab_pin.sym} 20 610 3 0 {name=l71 lab=gx}
C {devices/lab_pin.sym} -20 640 0 0 {name=l72 lab=sb}
C {devices/lab_pin.sym} 20 670 1 0 {name=l73 lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l74 lab=VSS}
C {devices/lab_pin.sym} 420 610 3 0 {name=l75 lab=db0}
C {devices/lab_pin.sym} 380 640 0 0 {name=l76 lab=D0}
C {devices/lab_pin.sym} 420 670 1 0 {name=l77 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l78 lab=VSS}
C {devices/lab_pin.sym} 820 670 1 0 {name=l79 lab=db0}
C {devices/lab_pin.sym} 780 640 0 0 {name=l80 lab=D0}
C {devices/lab_pin.sym} 820 610 3 0 {name=l81 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l82 lab=VDD}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l83 lab=dc0}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l84 lab=db0}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l85 lab=VSS}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l86 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l87 lab=dc0}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l88 lab=db0}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l89 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l90 lab=VDD}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l91 lab=b0}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l92 lab=dc0}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l93 lab=VREFP}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l94 lab=VDD}
C {devices/lab_pin.sym} 2420 610 3 0 {name=l95 lab=b0}
C {devices/lab_pin.sym} 2380 640 0 0 {name=l96 lab=dc0}
C {devices/lab_pin.sym} 2420 670 1 0 {name=l97 lab=VREFN}
C {devices/lab_pin.sym} 2420 640 0 1 {name=l98 lab=VSS}
C {devices/lab_pin.sym} 2800 610 3 0 {name=l99 lab=TOP}
C {devices/lab_pin.sym} 2800 670 1 0 {name=l100 lab=b0}
C {devices/lab_pin.sym} 3220 610 3 0 {name=l101 lab=db1}
C {devices/lab_pin.sym} 3180 640 0 0 {name=l102 lab=D1}
C {devices/lab_pin.sym} 3220 670 1 0 {name=l103 lab=VSS}
C {devices/lab_pin.sym} 3220 640 0 1 {name=l104 lab=VSS}
C {devices/lab_pin.sym} 20 990 1 0 {name=l105 lab=db1}
C {devices/lab_pin.sym} -20 960 0 0 {name=l106 lab=D1}
C {devices/lab_pin.sym} 20 930 3 0 {name=l107 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l108 lab=VDD}
C {devices/lab_pin.sym} 420 930 3 0 {name=l109 lab=dc1}
C {devices/lab_pin.sym} 380 960 0 0 {name=l110 lab=db1}
C {devices/lab_pin.sym} 420 990 1 0 {name=l111 lab=VSS}
C {devices/lab_pin.sym} 420 960 0 1 {name=l112 lab=VSS}
C {devices/lab_pin.sym} 820 990 1 0 {name=l113 lab=dc1}
C {devices/lab_pin.sym} 780 960 0 0 {name=l114 lab=db1}
C {devices/lab_pin.sym} 820 930 3 0 {name=l115 lab=VDD}
C {devices/lab_pin.sym} 820 960 0 1 {name=l116 lab=VDD}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l117 lab=b1}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l118 lab=dc1}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l119 lab=VREFP}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l120 lab=VDD}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l121 lab=b1}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l122 lab=dc1}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l123 lab=VREFN}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l124 lab=VSS}
C {devices/lab_pin.sym} 2000 930 3 0 {name=l125 lab=TOP}
C {devices/lab_pin.sym} 2000 990 1 0 {name=l126 lab=b1}
C {devices/lab_pin.sym} 2420 930 3 0 {name=l127 lab=db2}
C {devices/lab_pin.sym} 2380 960 0 0 {name=l128 lab=D2}
C {devices/lab_pin.sym} 2420 990 1 0 {name=l129 lab=VSS}
C {devices/lab_pin.sym} 2420 960 0 1 {name=l130 lab=VSS}
C {devices/lab_pin.sym} 2820 990 1 0 {name=l131 lab=db2}
C {devices/lab_pin.sym} 2780 960 0 0 {name=l132 lab=D2}
C {devices/lab_pin.sym} 2820 930 3 0 {name=l133 lab=VDD}
C {devices/lab_pin.sym} 2820 960 0 1 {name=l134 lab=VDD}
C {devices/lab_pin.sym} 3220 930 3 0 {name=l135 lab=dc2}
C {devices/lab_pin.sym} 3180 960 0 0 {name=l136 lab=db2}
C {devices/lab_pin.sym} 3220 990 1 0 {name=l137 lab=VSS}
C {devices/lab_pin.sym} 3220 960 0 1 {name=l138 lab=VSS}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l139 lab=dc2}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l140 lab=db2}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l141 lab=VDD}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l142 lab=VDD}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l143 lab=b2}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l144 lab=dc2}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l145 lab=VREFP}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l146 lab=VDD}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l147 lab=b2}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l148 lab=dc2}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l149 lab=VREFN}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l150 lab=VSS}
C {devices/lab_pin.sym} 1200 1250 3 0 {name=l151 lab=TOP}
C {devices/lab_pin.sym} 1200 1310 1 0 {name=l152 lab=b2}
C {devices/lab_pin.sym} 1620 1250 3 0 {name=l153 lab=db3}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l154 lab=D3}
C {devices/lab_pin.sym} 1620 1310 1 0 {name=l155 lab=VSS}
C {devices/lab_pin.sym} 1620 1280 0 1 {name=l156 lab=VSS}
C {devices/lab_pin.sym} 2020 1310 1 0 {name=l157 lab=db3}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l158 lab=D3}
C {devices/lab_pin.sym} 2020 1250 3 0 {name=l159 lab=VDD}
C {devices/lab_pin.sym} 2020 1280 0 1 {name=l160 lab=VDD}
C {devices/lab_pin.sym} 2420 1250 3 0 {name=l161 lab=dc3}
C {devices/lab_pin.sym} 2380 1280 0 0 {name=l162 lab=db3}
C {devices/lab_pin.sym} 2420 1310 1 0 {name=l163 lab=VSS}
C {devices/lab_pin.sym} 2420 1280 0 1 {name=l164 lab=VSS}
C {devices/lab_pin.sym} 2820 1310 1 0 {name=l165 lab=dc3}
C {devices/lab_pin.sym} 2780 1280 0 0 {name=l166 lab=db3}
C {devices/lab_pin.sym} 2820 1250 3 0 {name=l167 lab=VDD}
C {devices/lab_pin.sym} 2820 1280 0 1 {name=l168 lab=VDD}
C {devices/lab_pin.sym} 3220 1310 1 0 {name=l169 lab=b3}
C {devices/lab_pin.sym} 3180 1280 0 0 {name=l170 lab=dc3}
C {devices/lab_pin.sym} 3220 1250 3 0 {name=l171 lab=VREFP}
C {devices/lab_pin.sym} 3220 1280 0 1 {name=l172 lab=VDD}
C {devices/lab_pin.sym} 20 1570 3 0 {name=l173 lab=b3}
C {devices/lab_pin.sym} -20 1600 0 0 {name=l174 lab=dc3}
C {devices/lab_pin.sym} 20 1630 1 0 {name=l175 lab=VREFN}
C {devices/lab_pin.sym} 20 1600 0 1 {name=l176 lab=VSS}
C {devices/lab_pin.sym} 400 1570 3 0 {name=l177 lab=TOP}
C {devices/lab_pin.sym} 400 1630 1 0 {name=l178 lab=b3}
C {devices/lab_pin.sym} 820 1570 3 0 {name=l179 lab=db4}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l180 lab=D4}
C {devices/lab_pin.sym} 820 1630 1 0 {name=l181 lab=VSS}
C {devices/lab_pin.sym} 820 1600 0 1 {name=l182 lab=VSS}
C {devices/lab_pin.sym} 1220 1630 1 0 {name=l183 lab=db4}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l184 lab=D4}
C {devices/lab_pin.sym} 1220 1570 3 0 {name=l185 lab=VDD}
C {devices/lab_pin.sym} 1220 1600 0 1 {name=l186 lab=VDD}
C {devices/lab_pin.sym} 1620 1570 3 0 {name=l187 lab=dc4}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l188 lab=db4}
C {devices/lab_pin.sym} 1620 1630 1 0 {name=l189 lab=VSS}
C {devices/lab_pin.sym} 1620 1600 0 1 {name=l190 lab=VSS}
C {devices/lab_pin.sym} 2020 1630 1 0 {name=l191 lab=dc4}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l192 lab=db4}
C {devices/lab_pin.sym} 2020 1570 3 0 {name=l193 lab=VDD}
C {devices/lab_pin.sym} 2020 1600 0 1 {name=l194 lab=VDD}
C {devices/lab_pin.sym} 2420 1630 1 0 {name=l195 lab=b4}
C {devices/lab_pin.sym} 2380 1600 0 0 {name=l196 lab=dc4}
C {devices/lab_pin.sym} 2420 1570 3 0 {name=l197 lab=VREFP}
C {devices/lab_pin.sym} 2420 1600 0 1 {name=l198 lab=VDD}
C {devices/lab_pin.sym} 2820 1570 3 0 {name=l199 lab=b4}
C {devices/lab_pin.sym} 2780 1600 0 0 {name=l200 lab=dc4}
C {devices/lab_pin.sym} 2820 1630 1 0 {name=l201 lab=VREFN}
C {devices/lab_pin.sym} 2820 1600 0 1 {name=l202 lab=VSS}
C {devices/lab_pin.sym} 3200 1570 3 0 {name=l203 lab=TOP}
C {devices/lab_pin.sym} 3200 1630 1 0 {name=l204 lab=b4}
C {devices/lab_pin.sym} 20 1890 3 0 {name=l205 lab=db5}
C {devices/lab_pin.sym} -20 1920 0 0 {name=l206 lab=D5}
C {devices/lab_pin.sym} 20 1950 1 0 {name=l207 lab=VSS}
C {devices/lab_pin.sym} 20 1920 0 1 {name=l208 lab=VSS}
C {devices/lab_pin.sym} 420 1950 1 0 {name=l209 lab=db5}
C {devices/lab_pin.sym} 380 1920 0 0 {name=l210 lab=D5}
C {devices/lab_pin.sym} 420 1890 3 0 {name=l211 lab=VDD}
C {devices/lab_pin.sym} 420 1920 0 1 {name=l212 lab=VDD}
C {devices/lab_pin.sym} 820 1890 3 0 {name=l213 lab=dc5}
C {devices/lab_pin.sym} 780 1920 0 0 {name=l214 lab=db5}
C {devices/lab_pin.sym} 820 1950 1 0 {name=l215 lab=VSS}
C {devices/lab_pin.sym} 820 1920 0 1 {name=l216 lab=VSS}
C {devices/lab_pin.sym} 1220 1950 1 0 {name=l217 lab=dc5}
C {devices/lab_pin.sym} 1180 1920 0 0 {name=l218 lab=db5}
C {devices/lab_pin.sym} 1220 1890 3 0 {name=l219 lab=VDD}
C {devices/lab_pin.sym} 1220 1920 0 1 {name=l220 lab=VDD}
C {devices/lab_pin.sym} 1620 1950 1 0 {name=l221 lab=b5}
C {devices/lab_pin.sym} 1580 1920 0 0 {name=l222 lab=dc5}
C {devices/lab_pin.sym} 1620 1890 3 0 {name=l223 lab=VREFP}
C {devices/lab_pin.sym} 1620 1920 0 1 {name=l224 lab=VDD}
C {devices/lab_pin.sym} 2020 1890 3 0 {name=l225 lab=b5}
C {devices/lab_pin.sym} 1980 1920 0 0 {name=l226 lab=dc5}
C {devices/lab_pin.sym} 2020 1950 1 0 {name=l227 lab=VREFN}
C {devices/lab_pin.sym} 2020 1920 0 1 {name=l228 lab=VSS}
C {devices/lab_pin.sym} 2400 1890 3 0 {name=l229 lab=TOP}
C {devices/lab_pin.sym} 2400 1950 1 0 {name=l230 lab=b5}
C {devices/lab_pin.sym} 2820 1890 3 0 {name=l231 lab=db6}
C {devices/lab_pin.sym} 2780 1920 0 0 {name=l232 lab=D6}
C {devices/lab_pin.sym} 2820 1950 1 0 {name=l233 lab=VSS}
C {devices/lab_pin.sym} 2820 1920 0 1 {name=l234 lab=VSS}
C {devices/lab_pin.sym} 3220 1950 1 0 {name=l235 lab=db6}
C {devices/lab_pin.sym} 3180 1920 0 0 {name=l236 lab=D6}
C {devices/lab_pin.sym} 3220 1890 3 0 {name=l237 lab=VDD}
C {devices/lab_pin.sym} 3220 1920 0 1 {name=l238 lab=VDD}
C {devices/lab_pin.sym} 20 2210 3 0 {name=l239 lab=dc6}
C {devices/lab_pin.sym} -20 2240 0 0 {name=l240 lab=db6}
C {devices/lab_pin.sym} 20 2270 1 0 {name=l241 lab=VSS}
C {devices/lab_pin.sym} 20 2240 0 1 {name=l242 lab=VSS}
C {devices/lab_pin.sym} 420 2270 1 0 {name=l243 lab=dc6}
C {devices/lab_pin.sym} 380 2240 0 0 {name=l244 lab=db6}
C {devices/lab_pin.sym} 420 2210 3 0 {name=l245 lab=VDD}
C {devices/lab_pin.sym} 420 2240 0 1 {name=l246 lab=VDD}
C {devices/lab_pin.sym} 820 2270 1 0 {name=l247 lab=b6}
C {devices/lab_pin.sym} 780 2240 0 0 {name=l248 lab=dc6}
C {devices/lab_pin.sym} 820 2210 3 0 {name=l249 lab=VREFP}
C {devices/lab_pin.sym} 820 2240 0 1 {name=l250 lab=VDD}
C {devices/lab_pin.sym} 1220 2210 3 0 {name=l251 lab=b6}
C {devices/lab_pin.sym} 1180 2240 0 0 {name=l252 lab=dc6}
C {devices/lab_pin.sym} 1220 2270 1 0 {name=l253 lab=VREFN}
C {devices/lab_pin.sym} 1220 2240 0 1 {name=l254 lab=VSS}
C {devices/lab_pin.sym} 1600 2210 3 0 {name=l255 lab=TOP}
C {devices/lab_pin.sym} 1600 2270 1 0 {name=l256 lab=b6}
C {devices/lab_pin.sym} 2020 2210 3 0 {name=l257 lab=db7}
C {devices/lab_pin.sym} 1980 2240 0 0 {name=l258 lab=D7}
C {devices/lab_pin.sym} 2020 2270 1 0 {name=l259 lab=VSS}
C {devices/lab_pin.sym} 2020 2240 0 1 {name=l260 lab=VSS}
C {devices/lab_pin.sym} 2420 2270 1 0 {name=l261 lab=db7}
C {devices/lab_pin.sym} 2380 2240 0 0 {name=l262 lab=D7}
C {devices/lab_pin.sym} 2420 2210 3 0 {name=l263 lab=VDD}
C {devices/lab_pin.sym} 2420 2240 0 1 {name=l264 lab=VDD}
C {devices/lab_pin.sym} 2820 2210 3 0 {name=l265 lab=dc7}
C {devices/lab_pin.sym} 2780 2240 0 0 {name=l266 lab=db7}
C {devices/lab_pin.sym} 2820 2270 1 0 {name=l267 lab=VSS}
C {devices/lab_pin.sym} 2820 2240 0 1 {name=l268 lab=VSS}
C {devices/lab_pin.sym} 3220 2270 1 0 {name=l269 lab=dc7}
C {devices/lab_pin.sym} 3180 2240 0 0 {name=l270 lab=db7}
C {devices/lab_pin.sym} 3220 2210 3 0 {name=l271 lab=VDD}
C {devices/lab_pin.sym} 3220 2240 0 1 {name=l272 lab=VDD}
C {devices/lab_pin.sym} 20 2590 1 0 {name=l273 lab=b7}
C {devices/lab_pin.sym} -20 2560 0 0 {name=l274 lab=dc7}
C {devices/lab_pin.sym} 20 2530 3 0 {name=l275 lab=VREFP}
C {devices/lab_pin.sym} 20 2560 0 1 {name=l276 lab=VDD}
C {devices/lab_pin.sym} 420 2530 3 0 {name=l277 lab=b7}
C {devices/lab_pin.sym} 380 2560 0 0 {name=l278 lab=dc7}
C {devices/lab_pin.sym} 420 2590 1 0 {name=l279 lab=VREFN}
C {devices/lab_pin.sym} 420 2560 0 1 {name=l280 lab=VSS}
C {devices/lab_pin.sym} 800 2530 3 0 {name=l281 lab=TOP}
C {devices/lab_pin.sym} 800 2590 1 0 {name=l282 lab=b7}
