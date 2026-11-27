v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=IN0}
C {devices/iopin.sym} -160 60 0 0 {name=p3 lab=IN1}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=IN2}
C {devices/iopin.sym} -160 120 0 0 {name=p5 lab=IN3}
C {devices/ipin.sym} -300 150 0 0 {name=p6 lab=SEL0}
C {devices/ipin.sym} -300 180 0 0 {name=p7 lab=SEL1}
C {devices/ipin.sym} -300 210 0 0 {name=p8 lab=EN}
C {devices/iopin.sym} -160 240 0 0 {name=p9 lab=OUT}
C {devices/iopin.sym} -160 270 0 0 {name=p10 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XS0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XS0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=XS1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=XS1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=XD0NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 0 0 0 {name=XD0NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 0 0 0 {name=XD0NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 0 0 0 {name=XD0PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 0 0 0 {name=XD0PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3600 0 0 0 {name=XD0PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=XC0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=XC0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=XO0NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=XO0NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 320 0 0 {name=XO0NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 320 0 0 {name=XO0PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 320 0 0 {name=XO0PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 320 0 0 {name=XO0PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 320 0 0 {name=XN0NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3600 320 0 0 {name=XN0NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 640 0 0 {name=XN0PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 640 0 0 {name=XN0PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=XE0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 640 0 0 {name=XE0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1600 640 0 0 {name=MS0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 2000 640 0 0 {name=MS0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=20 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 640 0 0 {name=XD1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 640 0 0 {name=XD1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 640 0 0 {name=XD1NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3600 640 0 0 {name=XD1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=XD1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=XD1PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 960 0 0 {name=XC1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 960 0 0 {name=XC1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 960 0 0 {name=XO1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 960 0 0 {name=XO1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 960 0 0 {name=XO1NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 960 0 0 {name=XO1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 960 0 0 {name=XO1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3600 960 0 0 {name=XO1PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=XN1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 1280 0 0 {name=XN1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 1280 0 0 {name=XN1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1280 0 0 {name=XN1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1280 0 0 {name=XE1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1280 0 0 {name=XE1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 2400 1280 0 0 {name=MS1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 2800 1280 0 0 {name=MS1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=20 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 1280 0 0 {name=XD2NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3600 1280 0 0 {name=XD2NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1600 0 0 {name=XD2NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1600 0 0 {name=XD2PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 1600 0 0 {name=XD2PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1600 0 0 {name=XD2PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1600 0 0 {name=XC2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1600 0 0 {name=XC2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1600 0 0 {name=XO2NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 1600 0 0 {name=XO2NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 1600 0 0 {name=XO2NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3600 1600 0 0 {name=XO2PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1920 0 0 {name=XO2PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1920 0 0 {name=XO2PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1920 0 0 {name=XN2NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 1920 0 0 {name=XN2NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 1920 0 0 {name=XN2PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1920 0 0 {name=XN2PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1920 0 0 {name=XE2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1920 0 0 {name=XE2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 3200 1920 0 0 {name=MS2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 3600 1920 0 0 {name=MS2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=20 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 2240 0 0 {name=XD3NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 2240 0 0 {name=XD3NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 2240 0 0 {name=XD3NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 2240 0 0 {name=XD3PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 2240 0 0 {name=XD3PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 2240 0 0 {name=XD3PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 2240 0 0 {name=XC3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 2240 0 0 {name=XC3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 2240 0 0 {name=XO3NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3600 2240 0 0 {name=XO3NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 2560 0 0 {name=XO3NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 2560 0 0 {name=XO3PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 2560 0 0 {name=XO3PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 2560 0 0 {name=XO3PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 2560 0 0 {name=XN3NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 2560 0 0 {name=XN3NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 2560 0 0 {name=XN3PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 2560 0 0 {name=XN3PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 2560 0 0 {name=XE3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3600 2560 0 0 {name=XE3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 0 2880 0 0 {name=MS3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=6 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 2880 0 0 {name=MS3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=20 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=s0b}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=SEL0}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=s0b}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=SEL0}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=s1b}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=SEL1}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=s1b}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=SEL1}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=decb0}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=EN}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=xd0_m1}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l21 lab=xd0_m1}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l22 lab=s1b}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l23 lab=xd0_m2}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 2420 -30 3 0 {name=l25 lab=xd0_m2}
C {devices/lab_pin.sym} 2380 0 0 0 {name=l26 lab=s0b}
C {devices/lab_pin.sym} 2420 30 1 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 2420 0 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 2820 30 1 0 {name=l29 lab=decb0}
C {devices/lab_pin.sym} 2780 0 0 0 {name=l30 lab=EN}
C {devices/lab_pin.sym} 2820 -30 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 2820 0 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 3220 30 1 0 {name=l33 lab=decb0}
C {devices/lab_pin.sym} 3180 0 0 0 {name=l34 lab=s1b}
C {devices/lab_pin.sym} 3220 -30 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 3220 0 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 3620 30 1 0 {name=l37 lab=decb0}
C {devices/lab_pin.sym} 3580 0 0 0 {name=l38 lab=s0b}
C {devices/lab_pin.sym} 3620 -30 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 3620 0 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 20 290 3 0 {name=l41 lab=dec0}
C {devices/lab_pin.sym} -20 320 0 0 {name=l42 lab=decb0}
C {devices/lab_pin.sym} 20 350 1 0 {name=l43 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l44 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l45 lab=dec0}
C {devices/lab_pin.sym} 380 320 0 0 {name=l46 lab=decb0}
C {devices/lab_pin.sym} 420 290 3 0 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l48 lab=VDD}
C {devices/lab_pin.sym} 820 290 3 0 {name=l49 lab=ok0}
C {devices/lab_pin.sym} 780 320 0 0 {name=l50 lab=en1}
C {devices/lab_pin.sym} 820 350 1 0 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 820 320 0 1 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l53 lab=ok0}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l54 lab=en2}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l55 lab=VSS}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l56 lab=VSS}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l57 lab=ok0}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l58 lab=en3}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l59 lab=VSS}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l60 lab=VSS}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l61 lab=xo0_m1}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l62 lab=en1}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l64 lab=VDD}
C {devices/lab_pin.sym} 2420 350 1 0 {name=l65 lab=xo0_m2}
C {devices/lab_pin.sym} 2380 320 0 0 {name=l66 lab=en2}
C {devices/lab_pin.sym} 2420 290 3 0 {name=l67 lab=xo0_m1}
C {devices/lab_pin.sym} 2420 320 0 1 {name=l68 lab=VDD}
C {devices/lab_pin.sym} 2820 350 1 0 {name=l69 lab=ok0}
C {devices/lab_pin.sym} 2780 320 0 0 {name=l70 lab=en3}
C {devices/lab_pin.sym} 2820 290 3 0 {name=l71 lab=xo0_m2}
C {devices/lab_pin.sym} 2820 320 0 1 {name=l72 lab=VDD}
C {devices/lab_pin.sym} 3220 290 3 0 {name=l73 lab=enb0}
C {devices/lab_pin.sym} 3180 320 0 0 {name=l74 lab=dec0}
C {devices/lab_pin.sym} 3220 350 1 0 {name=l75 lab=xn0_m}
C {devices/lab_pin.sym} 3220 320 0 1 {name=l76 lab=VSS}
C {devices/lab_pin.sym} 3620 290 3 0 {name=l77 lab=xn0_m}
C {devices/lab_pin.sym} 3580 320 0 0 {name=l78 lab=ok0}
C {devices/lab_pin.sym} 3620 350 1 0 {name=l79 lab=VSS}
C {devices/lab_pin.sym} 3620 320 0 1 {name=l80 lab=VSS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l81 lab=enb0}
C {devices/lab_pin.sym} -20 640 0 0 {name=l82 lab=dec0}
C {devices/lab_pin.sym} 20 610 3 0 {name=l83 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l84 lab=VDD}
C {devices/lab_pin.sym} 420 670 1 0 {name=l85 lab=enb0}
C {devices/lab_pin.sym} 380 640 0 0 {name=l86 lab=ok0}
C {devices/lab_pin.sym} 420 610 3 0 {name=l87 lab=VDD}
C {devices/lab_pin.sym} 420 640 0 1 {name=l88 lab=VDD}
C {devices/lab_pin.sym} 820 610 3 0 {name=l89 lab=en0}
C {devices/lab_pin.sym} 780 640 0 0 {name=l90 lab=enb0}
C {devices/lab_pin.sym} 820 670 1 0 {name=l91 lab=VSS}
C {devices/lab_pin.sym} 820 640 0 1 {name=l92 lab=VSS}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l93 lab=en0}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l94 lab=enb0}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l95 lab=VDD}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l96 lab=VDD}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l97 lab=OUT}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l98 lab=en0}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l99 lab=IN0}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l100 lab=VSS}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l101 lab=OUT}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l102 lab=enb0}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l103 lab=IN0}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l104 lab=VDD}
C {devices/lab_pin.sym} 2420 610 3 0 {name=l105 lab=decb1}
C {devices/lab_pin.sym} 2380 640 0 0 {name=l106 lab=EN}
C {devices/lab_pin.sym} 2420 670 1 0 {name=l107 lab=xd1_m1}
C {devices/lab_pin.sym} 2420 640 0 1 {name=l108 lab=VSS}
C {devices/lab_pin.sym} 2820 610 3 0 {name=l109 lab=xd1_m1}
C {devices/lab_pin.sym} 2780 640 0 0 {name=l110 lab=s1b}
C {devices/lab_pin.sym} 2820 670 1 0 {name=l111 lab=xd1_m2}
C {devices/lab_pin.sym} 2820 640 0 1 {name=l112 lab=VSS}
C {devices/lab_pin.sym} 3220 610 3 0 {name=l113 lab=xd1_m2}
C {devices/lab_pin.sym} 3180 640 0 0 {name=l114 lab=SEL0}
C {devices/lab_pin.sym} 3220 670 1 0 {name=l115 lab=VSS}
C {devices/lab_pin.sym} 3220 640 0 1 {name=l116 lab=VSS}
C {devices/lab_pin.sym} 3620 670 1 0 {name=l117 lab=decb1}
C {devices/lab_pin.sym} 3580 640 0 0 {name=l118 lab=EN}
C {devices/lab_pin.sym} 3620 610 3 0 {name=l119 lab=VDD}
C {devices/lab_pin.sym} 3620 640 0 1 {name=l120 lab=VDD}
C {devices/lab_pin.sym} 20 990 1 0 {name=l121 lab=decb1}
C {devices/lab_pin.sym} -20 960 0 0 {name=l122 lab=s1b}
C {devices/lab_pin.sym} 20 930 3 0 {name=l123 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l124 lab=VDD}
C {devices/lab_pin.sym} 420 990 1 0 {name=l125 lab=decb1}
C {devices/lab_pin.sym} 380 960 0 0 {name=l126 lab=SEL0}
C {devices/lab_pin.sym} 420 930 3 0 {name=l127 lab=VDD}
C {devices/lab_pin.sym} 420 960 0 1 {name=l128 lab=VDD}
C {devices/lab_pin.sym} 820 930 3 0 {name=l129 lab=dec1}
C {devices/lab_pin.sym} 780 960 0 0 {name=l130 lab=decb1}
C {devices/lab_pin.sym} 820 990 1 0 {name=l131 lab=VSS}
C {devices/lab_pin.sym} 820 960 0 1 {name=l132 lab=VSS}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l133 lab=dec1}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l134 lab=decb1}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l135 lab=VDD}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l136 lab=VDD}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l137 lab=ok1}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l138 lab=en0}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l139 lab=VSS}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l140 lab=VSS}
C {devices/lab_pin.sym} 2020 930 3 0 {name=l141 lab=ok1}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l142 lab=en2}
C {devices/lab_pin.sym} 2020 990 1 0 {name=l143 lab=VSS}
C {devices/lab_pin.sym} 2020 960 0 1 {name=l144 lab=VSS}
C {devices/lab_pin.sym} 2420 930 3 0 {name=l145 lab=ok1}
C {devices/lab_pin.sym} 2380 960 0 0 {name=l146 lab=en3}
C {devices/lab_pin.sym} 2420 990 1 0 {name=l147 lab=VSS}
C {devices/lab_pin.sym} 2420 960 0 1 {name=l148 lab=VSS}
C {devices/lab_pin.sym} 2820 990 1 0 {name=l149 lab=xo1_m1}
C {devices/lab_pin.sym} 2780 960 0 0 {name=l150 lab=en0}
C {devices/lab_pin.sym} 2820 930 3 0 {name=l151 lab=VDD}
C {devices/lab_pin.sym} 2820 960 0 1 {name=l152 lab=VDD}
C {devices/lab_pin.sym} 3220 990 1 0 {name=l153 lab=xo1_m2}
C {devices/lab_pin.sym} 3180 960 0 0 {name=l154 lab=en2}
C {devices/lab_pin.sym} 3220 930 3 0 {name=l155 lab=xo1_m1}
C {devices/lab_pin.sym} 3220 960 0 1 {name=l156 lab=VDD}
C {devices/lab_pin.sym} 3620 990 1 0 {name=l157 lab=ok1}
C {devices/lab_pin.sym} 3580 960 0 0 {name=l158 lab=en3}
C {devices/lab_pin.sym} 3620 930 3 0 {name=l159 lab=xo1_m2}
C {devices/lab_pin.sym} 3620 960 0 1 {name=l160 lab=VDD}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l161 lab=enb1}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l162 lab=dec1}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l163 lab=xn1_m}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l164 lab=VSS}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l165 lab=xn1_m}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l166 lab=ok1}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l167 lab=VSS}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l168 lab=VSS}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l169 lab=enb1}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l170 lab=dec1}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l171 lab=VDD}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l172 lab=VDD}
C {devices/lab_pin.sym} 1220 1310 1 0 {name=l173 lab=enb1}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l174 lab=ok1}
C {devices/lab_pin.sym} 1220 1250 3 0 {name=l175 lab=VDD}
C {devices/lab_pin.sym} 1220 1280 0 1 {name=l176 lab=VDD}
C {devices/lab_pin.sym} 1620 1250 3 0 {name=l177 lab=en1}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l178 lab=enb1}
C {devices/lab_pin.sym} 1620 1310 1 0 {name=l179 lab=VSS}
C {devices/lab_pin.sym} 1620 1280 0 1 {name=l180 lab=VSS}
C {devices/lab_pin.sym} 2020 1310 1 0 {name=l181 lab=en1}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l182 lab=enb1}
C {devices/lab_pin.sym} 2020 1250 3 0 {name=l183 lab=VDD}
C {devices/lab_pin.sym} 2020 1280 0 1 {name=l184 lab=VDD}
C {devices/lab_pin.sym} 2420 1250 3 0 {name=l185 lab=OUT}
C {devices/lab_pin.sym} 2380 1280 0 0 {name=l186 lab=en1}
C {devices/lab_pin.sym} 2420 1310 1 0 {name=l187 lab=IN1}
C {devices/lab_pin.sym} 2420 1280 0 1 {name=l188 lab=VSS}
C {devices/lab_pin.sym} 2820 1310 1 0 {name=l189 lab=OUT}
C {devices/lab_pin.sym} 2780 1280 0 0 {name=l190 lab=enb1}
C {devices/lab_pin.sym} 2820 1250 3 0 {name=l191 lab=IN1}
C {devices/lab_pin.sym} 2820 1280 0 1 {name=l192 lab=VDD}
C {devices/lab_pin.sym} 3220 1250 3 0 {name=l193 lab=decb2}
C {devices/lab_pin.sym} 3180 1280 0 0 {name=l194 lab=EN}
C {devices/lab_pin.sym} 3220 1310 1 0 {name=l195 lab=xd2_m1}
C {devices/lab_pin.sym} 3220 1280 0 1 {name=l196 lab=VSS}
C {devices/lab_pin.sym} 3620 1250 3 0 {name=l197 lab=xd2_m1}
C {devices/lab_pin.sym} 3580 1280 0 0 {name=l198 lab=SEL1}
C {devices/lab_pin.sym} 3620 1310 1 0 {name=l199 lab=xd2_m2}
C {devices/lab_pin.sym} 3620 1280 0 1 {name=l200 lab=VSS}
C {devices/lab_pin.sym} 20 1570 3 0 {name=l201 lab=xd2_m2}
C {devices/lab_pin.sym} -20 1600 0 0 {name=l202 lab=s0b}
C {devices/lab_pin.sym} 20 1630 1 0 {name=l203 lab=VSS}
C {devices/lab_pin.sym} 20 1600 0 1 {name=l204 lab=VSS}
C {devices/lab_pin.sym} 420 1630 1 0 {name=l205 lab=decb2}
C {devices/lab_pin.sym} 380 1600 0 0 {name=l206 lab=EN}
C {devices/lab_pin.sym} 420 1570 3 0 {name=l207 lab=VDD}
C {devices/lab_pin.sym} 420 1600 0 1 {name=l208 lab=VDD}
C {devices/lab_pin.sym} 820 1630 1 0 {name=l209 lab=decb2}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l210 lab=SEL1}
C {devices/lab_pin.sym} 820 1570 3 0 {name=l211 lab=VDD}
C {devices/lab_pin.sym} 820 1600 0 1 {name=l212 lab=VDD}
C {devices/lab_pin.sym} 1220 1630 1 0 {name=l213 lab=decb2}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l214 lab=s0b}
C {devices/lab_pin.sym} 1220 1570 3 0 {name=l215 lab=VDD}
C {devices/lab_pin.sym} 1220 1600 0 1 {name=l216 lab=VDD}
C {devices/lab_pin.sym} 1620 1570 3 0 {name=l217 lab=dec2}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l218 lab=decb2}
C {devices/lab_pin.sym} 1620 1630 1 0 {name=l219 lab=VSS}
C {devices/lab_pin.sym} 1620 1600 0 1 {name=l220 lab=VSS}
C {devices/lab_pin.sym} 2020 1630 1 0 {name=l221 lab=dec2}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l222 lab=decb2}
C {devices/lab_pin.sym} 2020 1570 3 0 {name=l223 lab=VDD}
C {devices/lab_pin.sym} 2020 1600 0 1 {name=l224 lab=VDD}
C {devices/lab_pin.sym} 2420 1570 3 0 {name=l225 lab=ok2}
C {devices/lab_pin.sym} 2380 1600 0 0 {name=l226 lab=en0}
C {devices/lab_pin.sym} 2420 1630 1 0 {name=l227 lab=VSS}
C {devices/lab_pin.sym} 2420 1600 0 1 {name=l228 lab=VSS}
C {devices/lab_pin.sym} 2820 1570 3 0 {name=l229 lab=ok2}
C {devices/lab_pin.sym} 2780 1600 0 0 {name=l230 lab=en1}
C {devices/lab_pin.sym} 2820 1630 1 0 {name=l231 lab=VSS}
C {devices/lab_pin.sym} 2820 1600 0 1 {name=l232 lab=VSS}
C {devices/lab_pin.sym} 3220 1570 3 0 {name=l233 lab=ok2}
C {devices/lab_pin.sym} 3180 1600 0 0 {name=l234 lab=en3}
C {devices/lab_pin.sym} 3220 1630 1 0 {name=l235 lab=VSS}
C {devices/lab_pin.sym} 3220 1600 0 1 {name=l236 lab=VSS}
C {devices/lab_pin.sym} 3620 1630 1 0 {name=l237 lab=xo2_m1}
C {devices/lab_pin.sym} 3580 1600 0 0 {name=l238 lab=en0}
C {devices/lab_pin.sym} 3620 1570 3 0 {name=l239 lab=VDD}
C {devices/lab_pin.sym} 3620 1600 0 1 {name=l240 lab=VDD}
C {devices/lab_pin.sym} 20 1950 1 0 {name=l241 lab=xo2_m2}
C {devices/lab_pin.sym} -20 1920 0 0 {name=l242 lab=en1}
C {devices/lab_pin.sym} 20 1890 3 0 {name=l243 lab=xo2_m1}
C {devices/lab_pin.sym} 20 1920 0 1 {name=l244 lab=VDD}
C {devices/lab_pin.sym} 420 1950 1 0 {name=l245 lab=ok2}
C {devices/lab_pin.sym} 380 1920 0 0 {name=l246 lab=en3}
C {devices/lab_pin.sym} 420 1890 3 0 {name=l247 lab=xo2_m2}
C {devices/lab_pin.sym} 420 1920 0 1 {name=l248 lab=VDD}
C {devices/lab_pin.sym} 820 1890 3 0 {name=l249 lab=enb2}
C {devices/lab_pin.sym} 780 1920 0 0 {name=l250 lab=dec2}
C {devices/lab_pin.sym} 820 1950 1 0 {name=l251 lab=xn2_m}
C {devices/lab_pin.sym} 820 1920 0 1 {name=l252 lab=VSS}
C {devices/lab_pin.sym} 1220 1890 3 0 {name=l253 lab=xn2_m}
C {devices/lab_pin.sym} 1180 1920 0 0 {name=l254 lab=ok2}
C {devices/lab_pin.sym} 1220 1950 1 0 {name=l255 lab=VSS}
C {devices/lab_pin.sym} 1220 1920 0 1 {name=l256 lab=VSS}
C {devices/lab_pin.sym} 1620 1950 1 0 {name=l257 lab=enb2}
C {devices/lab_pin.sym} 1580 1920 0 0 {name=l258 lab=dec2}
C {devices/lab_pin.sym} 1620 1890 3 0 {name=l259 lab=VDD}
C {devices/lab_pin.sym} 1620 1920 0 1 {name=l260 lab=VDD}
C {devices/lab_pin.sym} 2020 1950 1 0 {name=l261 lab=enb2}
C {devices/lab_pin.sym} 1980 1920 0 0 {name=l262 lab=ok2}
C {devices/lab_pin.sym} 2020 1890 3 0 {name=l263 lab=VDD}
C {devices/lab_pin.sym} 2020 1920 0 1 {name=l264 lab=VDD}
C {devices/lab_pin.sym} 2420 1890 3 0 {name=l265 lab=en2}
C {devices/lab_pin.sym} 2380 1920 0 0 {name=l266 lab=enb2}
C {devices/lab_pin.sym} 2420 1950 1 0 {name=l267 lab=VSS}
C {devices/lab_pin.sym} 2420 1920 0 1 {name=l268 lab=VSS}
C {devices/lab_pin.sym} 2820 1950 1 0 {name=l269 lab=en2}
C {devices/lab_pin.sym} 2780 1920 0 0 {name=l270 lab=enb2}
C {devices/lab_pin.sym} 2820 1890 3 0 {name=l271 lab=VDD}
C {devices/lab_pin.sym} 2820 1920 0 1 {name=l272 lab=VDD}
C {devices/lab_pin.sym} 3220 1890 3 0 {name=l273 lab=OUT}
C {devices/lab_pin.sym} 3180 1920 0 0 {name=l274 lab=en2}
C {devices/lab_pin.sym} 3220 1950 1 0 {name=l275 lab=IN2}
C {devices/lab_pin.sym} 3220 1920 0 1 {name=l276 lab=VSS}
C {devices/lab_pin.sym} 3620 1950 1 0 {name=l277 lab=OUT}
C {devices/lab_pin.sym} 3580 1920 0 0 {name=l278 lab=enb2}
C {devices/lab_pin.sym} 3620 1890 3 0 {name=l279 lab=IN2}
C {devices/lab_pin.sym} 3620 1920 0 1 {name=l280 lab=VDD}
C {devices/lab_pin.sym} 20 2210 3 0 {name=l281 lab=decb3}
C {devices/lab_pin.sym} -20 2240 0 0 {name=l282 lab=EN}
C {devices/lab_pin.sym} 20 2270 1 0 {name=l283 lab=xd3_m1}
C {devices/lab_pin.sym} 20 2240 0 1 {name=l284 lab=VSS}
C {devices/lab_pin.sym} 420 2210 3 0 {name=l285 lab=xd3_m1}
C {devices/lab_pin.sym} 380 2240 0 0 {name=l286 lab=SEL1}
C {devices/lab_pin.sym} 420 2270 1 0 {name=l287 lab=xd3_m2}
C {devices/lab_pin.sym} 420 2240 0 1 {name=l288 lab=VSS}
C {devices/lab_pin.sym} 820 2210 3 0 {name=l289 lab=xd3_m2}
C {devices/lab_pin.sym} 780 2240 0 0 {name=l290 lab=SEL0}
C {devices/lab_pin.sym} 820 2270 1 0 {name=l291 lab=VSS}
C {devices/lab_pin.sym} 820 2240 0 1 {name=l292 lab=VSS}
C {devices/lab_pin.sym} 1220 2270 1 0 {name=l293 lab=decb3}
C {devices/lab_pin.sym} 1180 2240 0 0 {name=l294 lab=EN}
C {devices/lab_pin.sym} 1220 2210 3 0 {name=l295 lab=VDD}
C {devices/lab_pin.sym} 1220 2240 0 1 {name=l296 lab=VDD}
C {devices/lab_pin.sym} 1620 2270 1 0 {name=l297 lab=decb3}
C {devices/lab_pin.sym} 1580 2240 0 0 {name=l298 lab=SEL1}
C {devices/lab_pin.sym} 1620 2210 3 0 {name=l299 lab=VDD}
C {devices/lab_pin.sym} 1620 2240 0 1 {name=l300 lab=VDD}
C {devices/lab_pin.sym} 2020 2270 1 0 {name=l301 lab=decb3}
C {devices/lab_pin.sym} 1980 2240 0 0 {name=l302 lab=SEL0}
C {devices/lab_pin.sym} 2020 2210 3 0 {name=l303 lab=VDD}
C {devices/lab_pin.sym} 2020 2240 0 1 {name=l304 lab=VDD}
C {devices/lab_pin.sym} 2420 2210 3 0 {name=l305 lab=dec3}
C {devices/lab_pin.sym} 2380 2240 0 0 {name=l306 lab=decb3}
C {devices/lab_pin.sym} 2420 2270 1 0 {name=l307 lab=VSS}
C {devices/lab_pin.sym} 2420 2240 0 1 {name=l308 lab=VSS}
C {devices/lab_pin.sym} 2820 2270 1 0 {name=l309 lab=dec3}
C {devices/lab_pin.sym} 2780 2240 0 0 {name=l310 lab=decb3}
C {devices/lab_pin.sym} 2820 2210 3 0 {name=l311 lab=VDD}
C {devices/lab_pin.sym} 2820 2240 0 1 {name=l312 lab=VDD}
C {devices/lab_pin.sym} 3220 2210 3 0 {name=l313 lab=ok3}
C {devices/lab_pin.sym} 3180 2240 0 0 {name=l314 lab=en0}
C {devices/lab_pin.sym} 3220 2270 1 0 {name=l315 lab=VSS}
C {devices/lab_pin.sym} 3220 2240 0 1 {name=l316 lab=VSS}
C {devices/lab_pin.sym} 3620 2210 3 0 {name=l317 lab=ok3}
C {devices/lab_pin.sym} 3580 2240 0 0 {name=l318 lab=en1}
C {devices/lab_pin.sym} 3620 2270 1 0 {name=l319 lab=VSS}
C {devices/lab_pin.sym} 3620 2240 0 1 {name=l320 lab=VSS}
C {devices/lab_pin.sym} 20 2530 3 0 {name=l321 lab=ok3}
C {devices/lab_pin.sym} -20 2560 0 0 {name=l322 lab=en2}
C {devices/lab_pin.sym} 20 2590 1 0 {name=l323 lab=VSS}
C {devices/lab_pin.sym} 20 2560 0 1 {name=l324 lab=VSS}
C {devices/lab_pin.sym} 420 2590 1 0 {name=l325 lab=xo3_m1}
C {devices/lab_pin.sym} 380 2560 0 0 {name=l326 lab=en0}
C {devices/lab_pin.sym} 420 2530 3 0 {name=l327 lab=VDD}
C {devices/lab_pin.sym} 420 2560 0 1 {name=l328 lab=VDD}
C {devices/lab_pin.sym} 820 2590 1 0 {name=l329 lab=xo3_m2}
C {devices/lab_pin.sym} 780 2560 0 0 {name=l330 lab=en1}
C {devices/lab_pin.sym} 820 2530 3 0 {name=l331 lab=xo3_m1}
C {devices/lab_pin.sym} 820 2560 0 1 {name=l332 lab=VDD}
C {devices/lab_pin.sym} 1220 2590 1 0 {name=l333 lab=ok3}
C {devices/lab_pin.sym} 1180 2560 0 0 {name=l334 lab=en2}
C {devices/lab_pin.sym} 1220 2530 3 0 {name=l335 lab=xo3_m2}
C {devices/lab_pin.sym} 1220 2560 0 1 {name=l336 lab=VDD}
C {devices/lab_pin.sym} 1620 2530 3 0 {name=l337 lab=enb3}
C {devices/lab_pin.sym} 1580 2560 0 0 {name=l338 lab=dec3}
C {devices/lab_pin.sym} 1620 2590 1 0 {name=l339 lab=xn3_m}
C {devices/lab_pin.sym} 1620 2560 0 1 {name=l340 lab=VSS}
C {devices/lab_pin.sym} 2020 2530 3 0 {name=l341 lab=xn3_m}
C {devices/lab_pin.sym} 1980 2560 0 0 {name=l342 lab=ok3}
C {devices/lab_pin.sym} 2020 2590 1 0 {name=l343 lab=VSS}
C {devices/lab_pin.sym} 2020 2560 0 1 {name=l344 lab=VSS}
C {devices/lab_pin.sym} 2420 2590 1 0 {name=l345 lab=enb3}
C {devices/lab_pin.sym} 2380 2560 0 0 {name=l346 lab=dec3}
C {devices/lab_pin.sym} 2420 2530 3 0 {name=l347 lab=VDD}
C {devices/lab_pin.sym} 2420 2560 0 1 {name=l348 lab=VDD}
C {devices/lab_pin.sym} 2820 2590 1 0 {name=l349 lab=enb3}
C {devices/lab_pin.sym} 2780 2560 0 0 {name=l350 lab=ok3}
C {devices/lab_pin.sym} 2820 2530 3 0 {name=l351 lab=VDD}
C {devices/lab_pin.sym} 2820 2560 0 1 {name=l352 lab=VDD}
C {devices/lab_pin.sym} 3220 2530 3 0 {name=l353 lab=en3}
C {devices/lab_pin.sym} 3180 2560 0 0 {name=l354 lab=enb3}
C {devices/lab_pin.sym} 3220 2590 1 0 {name=l355 lab=VSS}
C {devices/lab_pin.sym} 3220 2560 0 1 {name=l356 lab=VSS}
C {devices/lab_pin.sym} 3620 2590 1 0 {name=l357 lab=en3}
C {devices/lab_pin.sym} 3580 2560 0 0 {name=l358 lab=enb3}
C {devices/lab_pin.sym} 3620 2530 3 0 {name=l359 lab=VDD}
C {devices/lab_pin.sym} 3620 2560 0 1 {name=l360 lab=VDD}
C {devices/lab_pin.sym} 20 2850 3 0 {name=l361 lab=OUT}
C {devices/lab_pin.sym} -20 2880 0 0 {name=l362 lab=en3}
C {devices/lab_pin.sym} 20 2910 1 0 {name=l363 lab=IN3}
C {devices/lab_pin.sym} 20 2880 0 1 {name=l364 lab=VSS}
C {devices/lab_pin.sym} 420 2910 1 0 {name=l365 lab=OUT}
C {devices/lab_pin.sym} 380 2880 0 0 {name=l366 lab=enb3}
C {devices/lab_pin.sym} 420 2850 3 0 {name=l367 lab=IN3}
C {devices/lab_pin.sym} 420 2880 0 1 {name=l368 lab=VDD}
