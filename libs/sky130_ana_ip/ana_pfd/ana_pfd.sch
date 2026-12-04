v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=REF}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=FB}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=UP}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=DN}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XUG1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=XUG1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 0 0 0 {name=XUG1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=XUG1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=XUG2NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 0 0 0 {name=XUG2NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 0 0 0 {name=XUG2NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 0 0 0 {name=XUG2PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 0 0 0 {name=XUG2PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=XUG2PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 320 0 0 {name=XUG3NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=XUG3NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=XUG3NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=XUG3PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 320 0 0 {name=XUG3PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 320 0 0 {name=XUG3PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 320 0 0 {name=XUG4NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 320 0 0 {name=XUG4NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 640 0 0 {name=XUG4PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 640 0 0 {name=XUG4PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=XUG5NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=XUG5NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 640 0 0 {name=XUG5PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 640 0 0 {name=XUG5PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 640 0 0 {name=XUG6NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 640 0 0 {name=XUG6NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 640 0 0 {name=XUG6NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=XUG6PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=XUG6PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=XUG6PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 960 0 0 {name=XDG1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 960 0 0 {name=XDG1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 960 0 0 {name=XDG1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 960 0 0 {name=XDG1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 960 0 0 {name=XDG2NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 3200 960 0 0 {name=XDG2NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=XDG2NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=XDG2PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 1280 0 0 {name=XDG2PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1280 0 0 {name=XDG2PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1280 0 0 {name=XDG3NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 1280 0 0 {name=XDG3NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1280 0 0 {name=XDG3NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1280 0 0 {name=XDG3PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 1280 0 0 {name=XDG3PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1600 0 0 {name=XDG3PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 1600 0 0 {name=XDG4NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1600 0 0 {name=XDG4NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1600 0 0 {name=XDG4PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 1600 0 0 {name=XDG4PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 1600 0 0 {name=XDG5NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1600 0 0 {name=XDG5NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1600 0 0 {name=XDG5PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 1600 0 0 {name=XDG5PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1920 0 0 {name=XDG6NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 1920 0 0 {name=XDG6NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1920 0 0 {name=XDG6NC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1920 0 0 {name=XDG6PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 1920 0 0 {name=XDG6PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1920 0 0 {name=XDG6PC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1920 0 0 {name=XRNA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 1920 0 0 {name=XRNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 1920 0 0 {name=XRPA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 2240 0 0 {name=XRPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 2240 0 0 {name=XR1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 2240 0 0 {name=XR1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 2240 0 0 {name=XR2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 2240 0 0 {name=XR2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 2240 0 0 {name=XU1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 2240 0 0 {name=XU1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 2240 0 0 {name=XU2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 3200 2240 0 0 {name=XU2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 2560 0 0 {name=XD1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 2560 0 0 {name=XD1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 2560 0 0 {name=XD2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 2560 0 0 {name=XD2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=U_n1}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=U_n4}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=xug1_m}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=xug1_m}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=U_n2}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=U_n1}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=U_n4}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=U_n1}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=U_n2}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=U_n2}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=U_n1}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=xug2_m1}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l21 lab=xug2_m1}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l22 lab=clrb}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l23 lab=xug2_m2}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 2420 -30 3 0 {name=l25 lab=xug2_m2}
C {devices/lab_pin.sym} 2380 0 0 0 {name=l26 lab=REF}
C {devices/lab_pin.sym} 2420 30 1 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 2420 0 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 2820 30 1 0 {name=l29 lab=U_n2}
C {devices/lab_pin.sym} 2780 0 0 0 {name=l30 lab=U_n1}
C {devices/lab_pin.sym} 2820 -30 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 2820 0 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 3220 30 1 0 {name=l33 lab=U_n2}
C {devices/lab_pin.sym} 3180 0 0 0 {name=l34 lab=clrb}
C {devices/lab_pin.sym} 3220 -30 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 3220 0 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 20 350 1 0 {name=l37 lab=U_n2}
C {devices/lab_pin.sym} -20 320 0 0 {name=l38 lab=REF}
C {devices/lab_pin.sym} 20 290 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 420 290 3 0 {name=l41 lab=U_n3}
C {devices/lab_pin.sym} 380 320 0 0 {name=l42 lab=U_n2}
C {devices/lab_pin.sym} 420 350 1 0 {name=l43 lab=xug3_m1}
C {devices/lab_pin.sym} 420 320 0 1 {name=l44 lab=VSS}
C {devices/lab_pin.sym} 820 290 3 0 {name=l45 lab=xug3_m1}
C {devices/lab_pin.sym} 780 320 0 0 {name=l46 lab=REF}
C {devices/lab_pin.sym} 820 350 1 0 {name=l47 lab=xug3_m2}
C {devices/lab_pin.sym} 820 320 0 1 {name=l48 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l49 lab=xug3_m2}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l50 lab=U_n4}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l53 lab=U_n3}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l54 lab=U_n2}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l55 lab=VDD}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l56 lab=VDD}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l57 lab=U_n3}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l58 lab=REF}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l59 lab=VDD}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l60 lab=VDD}
C {devices/lab_pin.sym} 2420 350 1 0 {name=l61 lab=U_n3}
C {devices/lab_pin.sym} 2380 320 0 0 {name=l62 lab=U_n4}
C {devices/lab_pin.sym} 2420 290 3 0 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 2420 320 0 1 {name=l64 lab=VDD}
C {devices/lab_pin.sym} 2820 290 3 0 {name=l65 lab=U_n4}
C {devices/lab_pin.sym} 2780 320 0 0 {name=l66 lab=U_n3}
C {devices/lab_pin.sym} 2820 350 1 0 {name=l67 lab=xug4_m}
C {devices/lab_pin.sym} 2820 320 0 1 {name=l68 lab=VSS}
C {devices/lab_pin.sym} 3220 290 3 0 {name=l69 lab=xug4_m}
C {devices/lab_pin.sym} 3180 320 0 0 {name=l70 lab=clrb}
C {devices/lab_pin.sym} 3220 350 1 0 {name=l71 lab=VSS}
C {devices/lab_pin.sym} 3220 320 0 1 {name=l72 lab=VSS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l73 lab=U_n4}
C {devices/lab_pin.sym} -20 640 0 0 {name=l74 lab=U_n3}
C {devices/lab_pin.sym} 20 610 3 0 {name=l75 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l76 lab=VDD}
C {devices/lab_pin.sym} 420 670 1 0 {name=l77 lab=U_n4}
C {devices/lab_pin.sym} 380 640 0 0 {name=l78 lab=clrb}
C {devices/lab_pin.sym} 420 610 3 0 {name=l79 lab=VDD}
C {devices/lab_pin.sym} 420 640 0 1 {name=l80 lab=VDD}
C {devices/lab_pin.sym} 820 610 3 0 {name=l81 lab=qu}
C {devices/lab_pin.sym} 780 640 0 0 {name=l82 lab=U_n2}
C {devices/lab_pin.sym} 820 670 1 0 {name=l83 lab=xug5_m}
C {devices/lab_pin.sym} 820 640 0 1 {name=l84 lab=VSS}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l85 lab=xug5_m}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l86 lab=U_qb}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l87 lab=VSS}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l88 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l89 lab=qu}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l90 lab=U_n2}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l91 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l92 lab=VDD}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l93 lab=qu}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l94 lab=U_qb}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l95 lab=VDD}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l96 lab=VDD}
C {devices/lab_pin.sym} 2420 610 3 0 {name=l97 lab=U_qb}
C {devices/lab_pin.sym} 2380 640 0 0 {name=l98 lab=qu}
C {devices/lab_pin.sym} 2420 670 1 0 {name=l99 lab=xug6_m1}
C {devices/lab_pin.sym} 2420 640 0 1 {name=l100 lab=VSS}
C {devices/lab_pin.sym} 2820 610 3 0 {name=l101 lab=xug6_m1}
C {devices/lab_pin.sym} 2780 640 0 0 {name=l102 lab=U_n3}
C {devices/lab_pin.sym} 2820 670 1 0 {name=l103 lab=xug6_m2}
C {devices/lab_pin.sym} 2820 640 0 1 {name=l104 lab=VSS}
C {devices/lab_pin.sym} 3220 610 3 0 {name=l105 lab=xug6_m2}
C {devices/lab_pin.sym} 3180 640 0 0 {name=l106 lab=clrb}
C {devices/lab_pin.sym} 3220 670 1 0 {name=l107 lab=VSS}
C {devices/lab_pin.sym} 3220 640 0 1 {name=l108 lab=VSS}
C {devices/lab_pin.sym} 20 990 1 0 {name=l109 lab=U_qb}
C {devices/lab_pin.sym} -20 960 0 0 {name=l110 lab=qu}
C {devices/lab_pin.sym} 20 930 3 0 {name=l111 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l112 lab=VDD}
C {devices/lab_pin.sym} 420 990 1 0 {name=l113 lab=U_qb}
C {devices/lab_pin.sym} 380 960 0 0 {name=l114 lab=U_n3}
C {devices/lab_pin.sym} 420 930 3 0 {name=l115 lab=VDD}
C {devices/lab_pin.sym} 420 960 0 1 {name=l116 lab=VDD}
C {devices/lab_pin.sym} 820 990 1 0 {name=l117 lab=U_qb}
C {devices/lab_pin.sym} 780 960 0 0 {name=l118 lab=clrb}
C {devices/lab_pin.sym} 820 930 3 0 {name=l119 lab=VDD}
C {devices/lab_pin.sym} 820 960 0 1 {name=l120 lab=VDD}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l121 lab=D_n1}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l122 lab=D_n4}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l123 lab=xdg1_m}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l124 lab=VSS}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l125 lab=xdg1_m}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l126 lab=D_n2}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l127 lab=VSS}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l128 lab=VSS}
C {devices/lab_pin.sym} 2020 990 1 0 {name=l129 lab=D_n1}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l130 lab=D_n4}
C {devices/lab_pin.sym} 2020 930 3 0 {name=l131 lab=VDD}
C {devices/lab_pin.sym} 2020 960 0 1 {name=l132 lab=VDD}
C {devices/lab_pin.sym} 2420 990 1 0 {name=l133 lab=D_n1}
C {devices/lab_pin.sym} 2380 960 0 0 {name=l134 lab=D_n2}
C {devices/lab_pin.sym} 2420 930 3 0 {name=l135 lab=VDD}
C {devices/lab_pin.sym} 2420 960 0 1 {name=l136 lab=VDD}
C {devices/lab_pin.sym} 2820 930 3 0 {name=l137 lab=D_n2}
C {devices/lab_pin.sym} 2780 960 0 0 {name=l138 lab=D_n1}
C {devices/lab_pin.sym} 2820 990 1 0 {name=l139 lab=xdg2_m1}
C {devices/lab_pin.sym} 2820 960 0 1 {name=l140 lab=VSS}
C {devices/lab_pin.sym} 3220 930 3 0 {name=l141 lab=xdg2_m1}
C {devices/lab_pin.sym} 3180 960 0 0 {name=l142 lab=clrb}
C {devices/lab_pin.sym} 3220 990 1 0 {name=l143 lab=xdg2_m2}
C {devices/lab_pin.sym} 3220 960 0 1 {name=l144 lab=VSS}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l145 lab=xdg2_m2}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l146 lab=FB}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l147 lab=VSS}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l148 lab=VSS}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l149 lab=D_n2}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l150 lab=D_n1}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l151 lab=VDD}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l152 lab=VDD}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l153 lab=D_n2}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l154 lab=clrb}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l155 lab=VDD}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l156 lab=VDD}
C {devices/lab_pin.sym} 1220 1310 1 0 {name=l157 lab=D_n2}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l158 lab=FB}
C {devices/lab_pin.sym} 1220 1250 3 0 {name=l159 lab=VDD}
C {devices/lab_pin.sym} 1220 1280 0 1 {name=l160 lab=VDD}
C {devices/lab_pin.sym} 1620 1250 3 0 {name=l161 lab=D_n3}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l162 lab=D_n2}
C {devices/lab_pin.sym} 1620 1310 1 0 {name=l163 lab=xdg3_m1}
C {devices/lab_pin.sym} 1620 1280 0 1 {name=l164 lab=VSS}
C {devices/lab_pin.sym} 2020 1250 3 0 {name=l165 lab=xdg3_m1}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l166 lab=FB}
C {devices/lab_pin.sym} 2020 1310 1 0 {name=l167 lab=xdg3_m2}
C {devices/lab_pin.sym} 2020 1280 0 1 {name=l168 lab=VSS}
C {devices/lab_pin.sym} 2420 1250 3 0 {name=l169 lab=xdg3_m2}
C {devices/lab_pin.sym} 2380 1280 0 0 {name=l170 lab=D_n4}
C {devices/lab_pin.sym} 2420 1310 1 0 {name=l171 lab=VSS}
C {devices/lab_pin.sym} 2420 1280 0 1 {name=l172 lab=VSS}
C {devices/lab_pin.sym} 2820 1310 1 0 {name=l173 lab=D_n3}
C {devices/lab_pin.sym} 2780 1280 0 0 {name=l174 lab=D_n2}
C {devices/lab_pin.sym} 2820 1250 3 0 {name=l175 lab=VDD}
C {devices/lab_pin.sym} 2820 1280 0 1 {name=l176 lab=VDD}
C {devices/lab_pin.sym} 3220 1310 1 0 {name=l177 lab=D_n3}
C {devices/lab_pin.sym} 3180 1280 0 0 {name=l178 lab=FB}
C {devices/lab_pin.sym} 3220 1250 3 0 {name=l179 lab=VDD}
C {devices/lab_pin.sym} 3220 1280 0 1 {name=l180 lab=VDD}
C {devices/lab_pin.sym} 20 1630 1 0 {name=l181 lab=D_n3}
C {devices/lab_pin.sym} -20 1600 0 0 {name=l182 lab=D_n4}
C {devices/lab_pin.sym} 20 1570 3 0 {name=l183 lab=VDD}
C {devices/lab_pin.sym} 20 1600 0 1 {name=l184 lab=VDD}
C {devices/lab_pin.sym} 420 1570 3 0 {name=l185 lab=D_n4}
C {devices/lab_pin.sym} 380 1600 0 0 {name=l186 lab=D_n3}
C {devices/lab_pin.sym} 420 1630 1 0 {name=l187 lab=xdg4_m}
C {devices/lab_pin.sym} 420 1600 0 1 {name=l188 lab=VSS}
C {devices/lab_pin.sym} 820 1570 3 0 {name=l189 lab=xdg4_m}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l190 lab=clrb}
C {devices/lab_pin.sym} 820 1630 1 0 {name=l191 lab=VSS}
C {devices/lab_pin.sym} 820 1600 0 1 {name=l192 lab=VSS}
C {devices/lab_pin.sym} 1220 1630 1 0 {name=l193 lab=D_n4}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l194 lab=D_n3}
C {devices/lab_pin.sym} 1220 1570 3 0 {name=l195 lab=VDD}
C {devices/lab_pin.sym} 1220 1600 0 1 {name=l196 lab=VDD}
C {devices/lab_pin.sym} 1620 1630 1 0 {name=l197 lab=D_n4}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l198 lab=clrb}
C {devices/lab_pin.sym} 1620 1570 3 0 {name=l199 lab=VDD}
C {devices/lab_pin.sym} 1620 1600 0 1 {name=l200 lab=VDD}
C {devices/lab_pin.sym} 2020 1570 3 0 {name=l201 lab=qd}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l202 lab=D_n2}
C {devices/lab_pin.sym} 2020 1630 1 0 {name=l203 lab=xdg5_m}
C {devices/lab_pin.sym} 2020 1600 0 1 {name=l204 lab=VSS}
C {devices/lab_pin.sym} 2420 1570 3 0 {name=l205 lab=xdg5_m}
C {devices/lab_pin.sym} 2380 1600 0 0 {name=l206 lab=D_qb}
C {devices/lab_pin.sym} 2420 1630 1 0 {name=l207 lab=VSS}
C {devices/lab_pin.sym} 2420 1600 0 1 {name=l208 lab=VSS}
C {devices/lab_pin.sym} 2820 1630 1 0 {name=l209 lab=qd}
C {devices/lab_pin.sym} 2780 1600 0 0 {name=l210 lab=D_n2}
C {devices/lab_pin.sym} 2820 1570 3 0 {name=l211 lab=VDD}
C {devices/lab_pin.sym} 2820 1600 0 1 {name=l212 lab=VDD}
C {devices/lab_pin.sym} 3220 1630 1 0 {name=l213 lab=qd}
C {devices/lab_pin.sym} 3180 1600 0 0 {name=l214 lab=D_qb}
C {devices/lab_pin.sym} 3220 1570 3 0 {name=l215 lab=VDD}
C {devices/lab_pin.sym} 3220 1600 0 1 {name=l216 lab=VDD}
C {devices/lab_pin.sym} 20 1890 3 0 {name=l217 lab=D_qb}
C {devices/lab_pin.sym} -20 1920 0 0 {name=l218 lab=qd}
C {devices/lab_pin.sym} 20 1950 1 0 {name=l219 lab=xdg6_m1}
C {devices/lab_pin.sym} 20 1920 0 1 {name=l220 lab=VSS}
C {devices/lab_pin.sym} 420 1890 3 0 {name=l221 lab=xdg6_m1}
C {devices/lab_pin.sym} 380 1920 0 0 {name=l222 lab=D_n3}
C {devices/lab_pin.sym} 420 1950 1 0 {name=l223 lab=xdg6_m2}
C {devices/lab_pin.sym} 420 1920 0 1 {name=l224 lab=VSS}
C {devices/lab_pin.sym} 820 1890 3 0 {name=l225 lab=xdg6_m2}
C {devices/lab_pin.sym} 780 1920 0 0 {name=l226 lab=clrb}
C {devices/lab_pin.sym} 820 1950 1 0 {name=l227 lab=VSS}
C {devices/lab_pin.sym} 820 1920 0 1 {name=l228 lab=VSS}
C {devices/lab_pin.sym} 1220 1950 1 0 {name=l229 lab=D_qb}
C {devices/lab_pin.sym} 1180 1920 0 0 {name=l230 lab=qd}
C {devices/lab_pin.sym} 1220 1890 3 0 {name=l231 lab=VDD}
C {devices/lab_pin.sym} 1220 1920 0 1 {name=l232 lab=VDD}
C {devices/lab_pin.sym} 1620 1950 1 0 {name=l233 lab=D_qb}
C {devices/lab_pin.sym} 1580 1920 0 0 {name=l234 lab=D_n3}
C {devices/lab_pin.sym} 1620 1890 3 0 {name=l235 lab=VDD}
C {devices/lab_pin.sym} 1620 1920 0 1 {name=l236 lab=VDD}
C {devices/lab_pin.sym} 2020 1950 1 0 {name=l237 lab=D_qb}
C {devices/lab_pin.sym} 1980 1920 0 0 {name=l238 lab=clrb}
C {devices/lab_pin.sym} 2020 1890 3 0 {name=l239 lab=VDD}
C {devices/lab_pin.sym} 2020 1920 0 1 {name=l240 lab=VDD}
C {devices/lab_pin.sym} 2420 1890 3 0 {name=l241 lab=r0}
C {devices/lab_pin.sym} 2380 1920 0 0 {name=l242 lab=qu}
C {devices/lab_pin.sym} 2420 1950 1 0 {name=l243 lab=xr_m}
C {devices/lab_pin.sym} 2420 1920 0 1 {name=l244 lab=VSS}
C {devices/lab_pin.sym} 2820 1890 3 0 {name=l245 lab=xr_m}
C {devices/lab_pin.sym} 2780 1920 0 0 {name=l246 lab=qd}
C {devices/lab_pin.sym} 2820 1950 1 0 {name=l247 lab=VSS}
C {devices/lab_pin.sym} 2820 1920 0 1 {name=l248 lab=VSS}
C {devices/lab_pin.sym} 3220 1950 1 0 {name=l249 lab=r0}
C {devices/lab_pin.sym} 3180 1920 0 0 {name=l250 lab=qu}
C {devices/lab_pin.sym} 3220 1890 3 0 {name=l251 lab=VDD}
C {devices/lab_pin.sym} 3220 1920 0 1 {name=l252 lab=VDD}
C {devices/lab_pin.sym} 20 2270 1 0 {name=l253 lab=r0}
C {devices/lab_pin.sym} -20 2240 0 0 {name=l254 lab=qd}
C {devices/lab_pin.sym} 20 2210 3 0 {name=l255 lab=VDD}
C {devices/lab_pin.sym} 20 2240 0 1 {name=l256 lab=VDD}
C {devices/lab_pin.sym} 420 2210 3 0 {name=l257 lab=r1}
C {devices/lab_pin.sym} 380 2240 0 0 {name=l258 lab=r0}
C {devices/lab_pin.sym} 420 2270 1 0 {name=l259 lab=VSS}
C {devices/lab_pin.sym} 420 2240 0 1 {name=l260 lab=VSS}
C {devices/lab_pin.sym} 820 2270 1 0 {name=l261 lab=r1}
C {devices/lab_pin.sym} 780 2240 0 0 {name=l262 lab=r0}
C {devices/lab_pin.sym} 820 2210 3 0 {name=l263 lab=VDD}
C {devices/lab_pin.sym} 820 2240 0 1 {name=l264 lab=VDD}
C {devices/lab_pin.sym} 1220 2210 3 0 {name=l265 lab=clrb}
C {devices/lab_pin.sym} 1180 2240 0 0 {name=l266 lab=r1}
C {devices/lab_pin.sym} 1220 2270 1 0 {name=l267 lab=VSS}
C {devices/lab_pin.sym} 1220 2240 0 1 {name=l268 lab=VSS}
C {devices/lab_pin.sym} 1620 2270 1 0 {name=l269 lab=clrb}
C {devices/lab_pin.sym} 1580 2240 0 0 {name=l270 lab=r1}
C {devices/lab_pin.sym} 1620 2210 3 0 {name=l271 lab=VDD}
C {devices/lab_pin.sym} 1620 2240 0 1 {name=l272 lab=VDD}
C {devices/lab_pin.sym} 2020 2210 3 0 {name=l273 lab=upb}
C {devices/lab_pin.sym} 1980 2240 0 0 {name=l274 lab=qu}
C {devices/lab_pin.sym} 2020 2270 1 0 {name=l275 lab=VSS}
C {devices/lab_pin.sym} 2020 2240 0 1 {name=l276 lab=VSS}
C {devices/lab_pin.sym} 2420 2270 1 0 {name=l277 lab=upb}
C {devices/lab_pin.sym} 2380 2240 0 0 {name=l278 lab=qu}
C {devices/lab_pin.sym} 2420 2210 3 0 {name=l279 lab=VDD}
C {devices/lab_pin.sym} 2420 2240 0 1 {name=l280 lab=VDD}
C {devices/lab_pin.sym} 2820 2210 3 0 {name=l281 lab=UP}
C {devices/lab_pin.sym} 2780 2240 0 0 {name=l282 lab=upb}
C {devices/lab_pin.sym} 2820 2270 1 0 {name=l283 lab=VSS}
C {devices/lab_pin.sym} 2820 2240 0 1 {name=l284 lab=VSS}
C {devices/lab_pin.sym} 3220 2270 1 0 {name=l285 lab=UP}
C {devices/lab_pin.sym} 3180 2240 0 0 {name=l286 lab=upb}
C {devices/lab_pin.sym} 3220 2210 3 0 {name=l287 lab=VDD}
C {devices/lab_pin.sym} 3220 2240 0 1 {name=l288 lab=VDD}
C {devices/lab_pin.sym} 20 2530 3 0 {name=l289 lab=dnb}
C {devices/lab_pin.sym} -20 2560 0 0 {name=l290 lab=qd}
C {devices/lab_pin.sym} 20 2590 1 0 {name=l291 lab=VSS}
C {devices/lab_pin.sym} 20 2560 0 1 {name=l292 lab=VSS}
C {devices/lab_pin.sym} 420 2590 1 0 {name=l293 lab=dnb}
C {devices/lab_pin.sym} 380 2560 0 0 {name=l294 lab=qd}
C {devices/lab_pin.sym} 420 2530 3 0 {name=l295 lab=VDD}
C {devices/lab_pin.sym} 420 2560 0 1 {name=l296 lab=VDD}
C {devices/lab_pin.sym} 820 2530 3 0 {name=l297 lab=DN}
C {devices/lab_pin.sym} 780 2560 0 0 {name=l298 lab=dnb}
C {devices/lab_pin.sym} 820 2590 1 0 {name=l299 lab=VSS}
C {devices/lab_pin.sym} 820 2560 0 1 {name=l300 lab=VSS}
C {devices/lab_pin.sym} 1220 2590 1 0 {name=l301 lab=DN}
C {devices/lab_pin.sym} 1180 2560 0 0 {name=l302 lab=dnb}
C {devices/lab_pin.sym} 1220 2530 3 0 {name=l303 lab=VDD}
C {devices/lab_pin.sym} 1220 2560 0 1 {name=l304 lab=VDD}
