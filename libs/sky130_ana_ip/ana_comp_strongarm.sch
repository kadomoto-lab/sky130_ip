v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=CLK}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=INP}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=INN}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUTP}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=OUTN}
C {devices/iopin.sym} -160 180 0 0 {name=p7 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=M0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=12 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=M1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.3 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=M2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.3 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 0 0 0 {name=M3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=M4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=M5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=M6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 320 0 0 {name=M7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 320 0 0 {name=M8 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=M9 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 640 0 0 {name=M10 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=XISN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 640 0 0 {name=XISP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=XIRN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 640 0 0 {name=XIRP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 960 0 0 {name=XNQNA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 960 0 0 {name=XNQNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=XNQPA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 960 0 0 {name=XNQPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 960 0 0 {name=XNQBNA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=XNQBNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.26 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=XNQBPA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 1280 0 0 {name=XNQBPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=tail}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=CLK}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=dn}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=INP}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=tail}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=dp}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=INN}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=tail}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l13 lab=xn}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=xp}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l15 lab=dn}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=xp}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=xn}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=dp}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 20 350 1 0 {name=l21 lab=xn}
C {devices/lab_pin.sym} -20 320 0 0 {name=l22 lab=xp}
C {devices/lab_pin.sym} 20 290 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l24 lab=VDD}
C {devices/lab_pin.sym} 420 350 1 0 {name=l25 lab=xp}
C {devices/lab_pin.sym} 380 320 0 0 {name=l26 lab=xn}
C {devices/lab_pin.sym} 420 290 3 0 {name=l27 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l28 lab=VDD}
C {devices/lab_pin.sym} 820 350 1 0 {name=l29 lab=xn}
C {devices/lab_pin.sym} 780 320 0 0 {name=l30 lab=CLK}
C {devices/lab_pin.sym} 820 290 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 820 320 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l33 lab=xp}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l34 lab=CLK}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l37 lab=dn}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l38 lab=CLK}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 20 670 1 0 {name=l41 lab=dp}
C {devices/lab_pin.sym} -20 640 0 0 {name=l42 lab=CLK}
C {devices/lab_pin.sym} 20 610 3 0 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l44 lab=VDD}
C {devices/lab_pin.sym} 420 610 3 0 {name=l45 lab=set}
C {devices/lab_pin.sym} 380 640 0 0 {name=l46 lab=xn}
C {devices/lab_pin.sym} 420 670 1 0 {name=l47 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l48 lab=VSS}
C {devices/lab_pin.sym} 820 670 1 0 {name=l49 lab=set}
C {devices/lab_pin.sym} 780 640 0 0 {name=l50 lab=xn}
C {devices/lab_pin.sym} 820 610 3 0 {name=l51 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l52 lab=VDD}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l53 lab=rst}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l54 lab=xp}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l55 lab=VSS}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l56 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l57 lab=rst}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l58 lab=xp}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l59 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l60 lab=VDD}
C {devices/lab_pin.sym} 20 930 3 0 {name=l61 lab=OUTP}
C {devices/lab_pin.sym} -20 960 0 0 {name=l62 lab=rst}
C {devices/lab_pin.sym} 20 990 1 0 {name=l63 lab=VSS}
C {devices/lab_pin.sym} 20 960 0 1 {name=l64 lab=VSS}
C {devices/lab_pin.sym} 420 930 3 0 {name=l65 lab=OUTP}
C {devices/lab_pin.sym} 380 960 0 0 {name=l66 lab=OUTN}
C {devices/lab_pin.sym} 420 990 1 0 {name=l67 lab=VSS}
C {devices/lab_pin.sym} 420 960 0 1 {name=l68 lab=VSS}
C {devices/lab_pin.sym} 820 990 1 0 {name=l69 lab=xnq_m}
C {devices/lab_pin.sym} 780 960 0 0 {name=l70 lab=rst}
C {devices/lab_pin.sym} 820 930 3 0 {name=l71 lab=VDD}
C {devices/lab_pin.sym} 820 960 0 1 {name=l72 lab=VDD}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l73 lab=OUTP}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l74 lab=OUTN}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l75 lab=xnq_m}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l76 lab=VDD}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l77 lab=OUTN}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l78 lab=set}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l79 lab=VSS}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l80 lab=VSS}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l81 lab=OUTN}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l82 lab=OUTP}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l83 lab=VSS}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l84 lab=VSS}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l85 lab=xnqb_m}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l86 lab=set}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l87 lab=VDD}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l88 lab=VDD}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l89 lab=OUTN}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l90 lab=OUTP}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l91 lab=xnqb_m}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l92 lab=VDD}
