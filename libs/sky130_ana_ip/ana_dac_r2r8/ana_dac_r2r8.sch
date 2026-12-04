v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VREFP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=D0}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=D1}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=D2}
C {devices/ipin.sym} -300 150 0 0 {name=p6 lab=D3}
C {devices/ipin.sym} -300 180 0 0 {name=p7 lab=D4}
C {devices/ipin.sym} -300 210 0 0 {name=p8 lab=D5}
C {devices/ipin.sym} -300 240 0 0 {name=p9 lab=D6}
C {devices/ipin.sym} -300 270 0 0 {name=p10 lab=D7}
C {devices/opin.sym} -160 300 0 0 {name=p11 lab=OUT}
C {devices/iopin.sym} -160 330 0 0 {name=p12 lab=VREFN}
C {devices/iopin.sym} -160 360 0 0 {name=p13 lab=VSS}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 0 0 0 0 {name=RT1 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 400 0 0 0 {name=RT2 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=MNT nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 0 0 0 {name=XB0N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 0 0 0 {name=XB0P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 0 0 0 {name=MP0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2400 0 0 0 {name=MN0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2800 0 0 0 {name=RL0a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 0 320 0 0 {name=RL0b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 400 320 0 0 {name=RS0 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=XB1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 320 0 0 {name=XB1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 320 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2400 320 0 0 {name=RL1a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2800 320 0 0 {name=RL1b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 0 640 0 0 {name=RS1 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=XB2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 640 0 0 {name=XB2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 640 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 640 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2000 640 0 0 {name=RL2a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2400 640 0 0 {name=RL2b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2800 640 0 0 {name=RS2 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 0 960 0 0 {name=XB3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=XB3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=MP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 960 0 0 {name=MN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1600 960 0 0 {name=RL3a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2000 960 0 0 {name=RL3b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2400 960 0 0 {name=RS3 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 2800 960 0 0 {name=XB4N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1280 0 0 {name=XB4P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=MP4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1280 0 0 {name=MN4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1200 1280 0 0 {name=RL4a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1600 1280 0 0 {name=RL4b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 2000 1280 0 0 {name=RS4 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 2400 1280 0 0 {name=XB5N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1280 0 0 {name=XB5P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1600 0 0 {name=MP5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 1600 0 0 {name=MN5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 800 1600 0 0 {name=RL5a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1200 1600 0 0 {name=RL5b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1600 1600 0 0 {name=RS5 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 2000 1600 0 0 {name=XB6N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 1600 0 0 {name=XB6P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2800 1600 0 0 {name=MP6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1920 0 0 {name=MN6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 400 1920 0 0 {name=RL6a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 800 1920 0 0 {name=RL6b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 1200 1920 0 0 {name=RS6 L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1920 0 0 {name=XB7N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1920 0 0 {name=XB7P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2400 1920 0 0 {name=MP7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2800 1920 0 0 {name=MN7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 0 2240 0 0 {name=RL7a L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_2p85.sym} 400 2240 0 0 {name=RL7b L=137 model=res_xhigh_po_2p85 spiceprefix=X mult=1}
C {devices/lab_pin.sym} 0 30 1 0 {name=l1 lab=t0}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l2 lab=n0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=t1}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l5 lab=t0}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=VSS}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l7 lab=t1}
C {devices/lab_pin.sym} 780 0 0 0 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=VREFN}
C {devices/lab_pin.sym} 820 0 0 1 {name=l10 lab=VSS}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l11 lab=db0}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l12 lab=D0}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=VSS}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l14 lab=VSS}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l15 lab=db0}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l16 lab=D0}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=VDD}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l18 lab=VDD}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l19 lab=l0}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l20 lab=db0}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l21 lab=VREFP}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l22 lab=VDD}
C {devices/lab_pin.sym} 2420 -30 3 0 {name=l23 lab=l0}
C {devices/lab_pin.sym} 2380 0 0 0 {name=l24 lab=db0}
C {devices/lab_pin.sym} 2420 30 1 0 {name=l25 lab=VREFN}
C {devices/lab_pin.sym} 2420 0 0 1 {name=l26 lab=VSS}
C {devices/lab_pin.sym} 2800 30 1 0 {name=l27 lab=m0}
C {devices/lab_pin.sym} 2800 -30 3 0 {name=l28 lab=l0}
C {devices/lab_pin.sym} 2780 0 0 0 {name=l29 lab=VSS}
C {devices/lab_pin.sym} 0 350 1 0 {name=l30 lab=n0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l31 lab=m0}
C {devices/lab_pin.sym} -20 320 0 0 {name=l32 lab=VSS}
C {devices/lab_pin.sym} 400 350 1 0 {name=l33 lab=n1}
C {devices/lab_pin.sym} 400 290 3 0 {name=l34 lab=n0}
C {devices/lab_pin.sym} 380 320 0 0 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 820 290 3 0 {name=l36 lab=db1}
C {devices/lab_pin.sym} 780 320 0 0 {name=l37 lab=D1}
C {devices/lab_pin.sym} 820 350 1 0 {name=l38 lab=VSS}
C {devices/lab_pin.sym} 820 320 0 1 {name=l39 lab=VSS}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l40 lab=db1}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l41 lab=D1}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l42 lab=VDD}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l44 lab=l1}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l45 lab=db1}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l46 lab=VREFP}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l48 lab=l1}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l49 lab=db1}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l50 lab=VREFN}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 2400 350 1 0 {name=l52 lab=m1}
C {devices/lab_pin.sym} 2400 290 3 0 {name=l53 lab=l1}
C {devices/lab_pin.sym} 2380 320 0 0 {name=l54 lab=VSS}
C {devices/lab_pin.sym} 2800 350 1 0 {name=l55 lab=n1}
C {devices/lab_pin.sym} 2800 290 3 0 {name=l56 lab=m1}
C {devices/lab_pin.sym} 2780 320 0 0 {name=l57 lab=VSS}
C {devices/lab_pin.sym} 0 670 1 0 {name=l58 lab=n2}
C {devices/lab_pin.sym} 0 610 3 0 {name=l59 lab=n1}
C {devices/lab_pin.sym} -20 640 0 0 {name=l60 lab=VSS}
C {devices/lab_pin.sym} 420 610 3 0 {name=l61 lab=db2}
C {devices/lab_pin.sym} 380 640 0 0 {name=l62 lab=D2}
C {devices/lab_pin.sym} 420 670 1 0 {name=l63 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l64 lab=VSS}
C {devices/lab_pin.sym} 820 670 1 0 {name=l65 lab=db2}
C {devices/lab_pin.sym} 780 640 0 0 {name=l66 lab=D2}
C {devices/lab_pin.sym} 820 610 3 0 {name=l67 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l68 lab=VDD}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l69 lab=l2}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l70 lab=db2}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l71 lab=VREFP}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l72 lab=VDD}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l73 lab=l2}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l74 lab=db2}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l75 lab=VREFN}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l76 lab=VSS}
C {devices/lab_pin.sym} 2000 670 1 0 {name=l77 lab=m2}
C {devices/lab_pin.sym} 2000 610 3 0 {name=l78 lab=l2}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l79 lab=VSS}
C {devices/lab_pin.sym} 2400 670 1 0 {name=l80 lab=n2}
C {devices/lab_pin.sym} 2400 610 3 0 {name=l81 lab=m2}
C {devices/lab_pin.sym} 2380 640 0 0 {name=l82 lab=VSS}
C {devices/lab_pin.sym} 2800 670 1 0 {name=l83 lab=n3}
C {devices/lab_pin.sym} 2800 610 3 0 {name=l84 lab=n2}
C {devices/lab_pin.sym} 2780 640 0 0 {name=l85 lab=VSS}
C {devices/lab_pin.sym} 20 930 3 0 {name=l86 lab=db3}
C {devices/lab_pin.sym} -20 960 0 0 {name=l87 lab=D3}
C {devices/lab_pin.sym} 20 990 1 0 {name=l88 lab=VSS}
C {devices/lab_pin.sym} 20 960 0 1 {name=l89 lab=VSS}
C {devices/lab_pin.sym} 420 990 1 0 {name=l90 lab=db3}
C {devices/lab_pin.sym} 380 960 0 0 {name=l91 lab=D3}
C {devices/lab_pin.sym} 420 930 3 0 {name=l92 lab=VDD}
C {devices/lab_pin.sym} 420 960 0 1 {name=l93 lab=VDD}
C {devices/lab_pin.sym} 820 990 1 0 {name=l94 lab=l3}
C {devices/lab_pin.sym} 780 960 0 0 {name=l95 lab=db3}
C {devices/lab_pin.sym} 820 930 3 0 {name=l96 lab=VREFP}
C {devices/lab_pin.sym} 820 960 0 1 {name=l97 lab=VDD}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l98 lab=l3}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l99 lab=db3}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l100 lab=VREFN}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l101 lab=VSS}
C {devices/lab_pin.sym} 1600 990 1 0 {name=l102 lab=m3}
C {devices/lab_pin.sym} 1600 930 3 0 {name=l103 lab=l3}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l104 lab=VSS}
C {devices/lab_pin.sym} 2000 990 1 0 {name=l105 lab=n3}
C {devices/lab_pin.sym} 2000 930 3 0 {name=l106 lab=m3}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l107 lab=VSS}
C {devices/lab_pin.sym} 2400 990 1 0 {name=l108 lab=n4}
C {devices/lab_pin.sym} 2400 930 3 0 {name=l109 lab=n3}
C {devices/lab_pin.sym} 2380 960 0 0 {name=l110 lab=VSS}
C {devices/lab_pin.sym} 2820 930 3 0 {name=l111 lab=db4}
C {devices/lab_pin.sym} 2780 960 0 0 {name=l112 lab=D4}
C {devices/lab_pin.sym} 2820 990 1 0 {name=l113 lab=VSS}
C {devices/lab_pin.sym} 2820 960 0 1 {name=l114 lab=VSS}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l115 lab=db4}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l116 lab=D4}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l117 lab=VDD}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l118 lab=VDD}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l119 lab=l4}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l120 lab=db4}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l121 lab=VREFP}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l122 lab=VDD}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l123 lab=l4}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l124 lab=db4}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l125 lab=VREFN}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l126 lab=VSS}
C {devices/lab_pin.sym} 1200 1310 1 0 {name=l127 lab=m4}
C {devices/lab_pin.sym} 1200 1250 3 0 {name=l128 lab=l4}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l129 lab=VSS}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l130 lab=n4}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l131 lab=m4}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l132 lab=VSS}
C {devices/lab_pin.sym} 2000 1310 1 0 {name=l133 lab=n5}
C {devices/lab_pin.sym} 2000 1250 3 0 {name=l134 lab=n4}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l135 lab=VSS}
C {devices/lab_pin.sym} 2420 1250 3 0 {name=l136 lab=db5}
C {devices/lab_pin.sym} 2380 1280 0 0 {name=l137 lab=D5}
C {devices/lab_pin.sym} 2420 1310 1 0 {name=l138 lab=VSS}
C {devices/lab_pin.sym} 2420 1280 0 1 {name=l139 lab=VSS}
C {devices/lab_pin.sym} 2820 1310 1 0 {name=l140 lab=db5}
C {devices/lab_pin.sym} 2780 1280 0 0 {name=l141 lab=D5}
C {devices/lab_pin.sym} 2820 1250 3 0 {name=l142 lab=VDD}
C {devices/lab_pin.sym} 2820 1280 0 1 {name=l143 lab=VDD}
C {devices/lab_pin.sym} 20 1630 1 0 {name=l144 lab=l5}
C {devices/lab_pin.sym} -20 1600 0 0 {name=l145 lab=db5}
C {devices/lab_pin.sym} 20 1570 3 0 {name=l146 lab=VREFP}
C {devices/lab_pin.sym} 20 1600 0 1 {name=l147 lab=VDD}
C {devices/lab_pin.sym} 420 1570 3 0 {name=l148 lab=l5}
C {devices/lab_pin.sym} 380 1600 0 0 {name=l149 lab=db5}
C {devices/lab_pin.sym} 420 1630 1 0 {name=l150 lab=VREFN}
C {devices/lab_pin.sym} 420 1600 0 1 {name=l151 lab=VSS}
C {devices/lab_pin.sym} 800 1630 1 0 {name=l152 lab=m5}
C {devices/lab_pin.sym} 800 1570 3 0 {name=l153 lab=l5}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l154 lab=VSS}
C {devices/lab_pin.sym} 1200 1630 1 0 {name=l155 lab=n5}
C {devices/lab_pin.sym} 1200 1570 3 0 {name=l156 lab=m5}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l157 lab=VSS}
C {devices/lab_pin.sym} 1600 1630 1 0 {name=l158 lab=n6}
C {devices/lab_pin.sym} 1600 1570 3 0 {name=l159 lab=n5}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l160 lab=VSS}
C {devices/lab_pin.sym} 2020 1570 3 0 {name=l161 lab=db6}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l162 lab=D6}
C {devices/lab_pin.sym} 2020 1630 1 0 {name=l163 lab=VSS}
C {devices/lab_pin.sym} 2020 1600 0 1 {name=l164 lab=VSS}
C {devices/lab_pin.sym} 2420 1630 1 0 {name=l165 lab=db6}
C {devices/lab_pin.sym} 2380 1600 0 0 {name=l166 lab=D6}
C {devices/lab_pin.sym} 2420 1570 3 0 {name=l167 lab=VDD}
C {devices/lab_pin.sym} 2420 1600 0 1 {name=l168 lab=VDD}
C {devices/lab_pin.sym} 2820 1630 1 0 {name=l169 lab=l6}
C {devices/lab_pin.sym} 2780 1600 0 0 {name=l170 lab=db6}
C {devices/lab_pin.sym} 2820 1570 3 0 {name=l171 lab=VREFP}
C {devices/lab_pin.sym} 2820 1600 0 1 {name=l172 lab=VDD}
C {devices/lab_pin.sym} 20 1890 3 0 {name=l173 lab=l6}
C {devices/lab_pin.sym} -20 1920 0 0 {name=l174 lab=db6}
C {devices/lab_pin.sym} 20 1950 1 0 {name=l175 lab=VREFN}
C {devices/lab_pin.sym} 20 1920 0 1 {name=l176 lab=VSS}
C {devices/lab_pin.sym} 400 1950 1 0 {name=l177 lab=m6}
C {devices/lab_pin.sym} 400 1890 3 0 {name=l178 lab=l6}
C {devices/lab_pin.sym} 380 1920 0 0 {name=l179 lab=VSS}
C {devices/lab_pin.sym} 800 1950 1 0 {name=l180 lab=n6}
C {devices/lab_pin.sym} 800 1890 3 0 {name=l181 lab=m6}
C {devices/lab_pin.sym} 780 1920 0 0 {name=l182 lab=VSS}
C {devices/lab_pin.sym} 1200 1950 1 0 {name=l183 lab=OUT}
C {devices/lab_pin.sym} 1200 1890 3 0 {name=l184 lab=n6}
C {devices/lab_pin.sym} 1180 1920 0 0 {name=l185 lab=VSS}
C {devices/lab_pin.sym} 1620 1890 3 0 {name=l186 lab=db7}
C {devices/lab_pin.sym} 1580 1920 0 0 {name=l187 lab=D7}
C {devices/lab_pin.sym} 1620 1950 1 0 {name=l188 lab=VSS}
C {devices/lab_pin.sym} 1620 1920 0 1 {name=l189 lab=VSS}
C {devices/lab_pin.sym} 2020 1950 1 0 {name=l190 lab=db7}
C {devices/lab_pin.sym} 1980 1920 0 0 {name=l191 lab=D7}
C {devices/lab_pin.sym} 2020 1890 3 0 {name=l192 lab=VDD}
C {devices/lab_pin.sym} 2020 1920 0 1 {name=l193 lab=VDD}
C {devices/lab_pin.sym} 2420 1950 1 0 {name=l194 lab=l7}
C {devices/lab_pin.sym} 2380 1920 0 0 {name=l195 lab=db7}
C {devices/lab_pin.sym} 2420 1890 3 0 {name=l196 lab=VREFP}
C {devices/lab_pin.sym} 2420 1920 0 1 {name=l197 lab=VDD}
C {devices/lab_pin.sym} 2820 1890 3 0 {name=l198 lab=l7}
C {devices/lab_pin.sym} 2780 1920 0 0 {name=l199 lab=db7}
C {devices/lab_pin.sym} 2820 1950 1 0 {name=l200 lab=VREFN}
C {devices/lab_pin.sym} 2820 1920 0 1 {name=l201 lab=VSS}
C {devices/lab_pin.sym} 0 2270 1 0 {name=l202 lab=m7}
C {devices/lab_pin.sym} 0 2210 3 0 {name=l203 lab=l7}
C {devices/lab_pin.sym} -20 2240 0 0 {name=l204 lab=VSS}
C {devices/lab_pin.sym} 400 2270 1 0 {name=l205 lab=OUT}
C {devices/lab_pin.sym} 400 2210 3 0 {name=l206 lab=m7}
C {devices/lab_pin.sym} 380 2240 0 0 {name=l207 lab=VSS}
