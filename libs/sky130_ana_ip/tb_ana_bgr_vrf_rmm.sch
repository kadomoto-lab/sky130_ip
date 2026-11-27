v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ir0 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 800 0 0 0 {name=R0 L=8.5 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 1200 0 0 0 {name=Ir1 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 1600 0 0 0 {name=R1 L=8.5 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 0 320 0 0 {name=Ir2 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 400 320 0 0 {name=R2 L=40 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 800 320 0 0 {name=Ir3 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 1200 320 0 0 {name=R3 L=40 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 1600 320 0 0 {name=Ir4 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 0 640 0 0 {name=R4 L=70 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 400 640 0 0 {name=Ir5 value=4.4u}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 800 640 0 0 {name=R5 L=70 model=res_xhigh_po_1p41 spiceprefix=X mult=1}
C {devices/isource.sym} 1200 640 0 0 {name=Iq0 value=4.4u}
C {sky130_fd_pr/pnp_05v5.sym} 1600 640 0 0 {name=Q0 model=pnp_05v5_W3p40L3p40 m=1 spiceprefix=X}
C {devices/isource.sym} 0 960 0 0 {name=Iq1 value=4.4u}
C {sky130_fd_pr/pnp_05v5.sym} 400 960 0 0 {name=Q1 model=pnp_05v5_W3p40L3p40 m=1 spiceprefix=X}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim only_toplevel=false value=.op}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=r0}
C {devices/lab_pin.sym} 800 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l6 lab=r0}
C {devices/lab_pin.sym} 780 0 0 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l8 lab=vdd}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l9 lab=r1}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l11 lab=r1}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=vdd}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=r2}
C {devices/lab_pin.sym} 400 350 1 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l16 lab=r2}
C {devices/lab_pin.sym} 380 320 0 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l18 lab=vdd}
C {devices/lab_pin.sym} 800 350 1 0 {name=l19 lab=r3}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l21 lab=r3}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l23 lab=vdd}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l24 lab=r4}
C {devices/lab_pin.sym} 0 670 1 0 {name=l25 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l26 lab=r4}
C {devices/lab_pin.sym} -20 640 0 0 {name=l27 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l28 lab=vdd}
C {devices/lab_pin.sym} 400 670 1 0 {name=l29 lab=r5}
C {devices/lab_pin.sym} 800 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l31 lab=r5}
C {devices/lab_pin.sym} 780 640 0 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l33 lab=vdd}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l34 lab=e0}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l35 lab=0}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l37 lab=e0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l38 lab=vdd}
C {devices/lab_pin.sym} 0 990 1 0 {name=l39 lab=e1}
C {devices/lab_pin.sym} 420 990 1 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 380 960 0 0 {name=l41 lab=0}
C {devices/lab_pin.sym} 420 930 3 0 {name=l42 lab=e1}
