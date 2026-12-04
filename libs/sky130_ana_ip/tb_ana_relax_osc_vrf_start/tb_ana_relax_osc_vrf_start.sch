v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdda value="PWL(0 0 1e-06 0 1.1e-05 1.8)" savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vddb value="PWL(0 0 1e-06 0 1.01e-06 1.8)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Venc value="PWL(0 0 1e-06 0 1.001e-06 1.8 1.006e-06 1.8 1.007e-06 0 1.012e-06 0 1.013e-06 1.8 1.033e-06 1.8 1.034e-06 0 1.054e-06 0 1.055e-06 1.8 1.105e-06 1.8 1.106e-06 0 1.156e-06 0 1.157e-06 1.8 1.277e-06 1.8 1.278e-06 0 1.308e-06 0 1.309e-06 1.8 1.609e-06 1.8 1.61e-06 0 1.62e-06 0 1.621e-06 1.8 2.221e-06 1.8 2.222e-06 0 2.322e-06 0 2.323e-06 1.8)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vend value="PWL(0 0 1e-06 0 1.001e-06 1.8 7.1e-06 1.8 7.101e-06 0 7.121e-06 0 7.122e-06 1.8 1.337e-05 1.8 1.3371e-05 0 1.3421e-05 0 1.3422e-05 1.8 1.76e-05 1.8 1.7601e-05 0 1.7801e-05 0 1.7802e-05 1.8)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CLa value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 800 320 0 0 {name=xa}
C {devices/capa.sym} 1200 320 0 0 {name=CLb value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 640 0 0 {name=xb}
C {devices/capa.sym} 400 640 0 0 {name=CLc value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 800 640 0 0 {name=xc}
C {devices/capa.sym} 1200 640 0 0 {name=CLd value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 960 0 0 {name=xd}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 1n 40u
.meas tran rmA MAX v(xa.rm)
.meas tran rnA MIN v(xa.rm)
.meas tran tpA TRIG v(CA) VAL=0.9 RISE=1 TD=25u TARG v(CA) VAL=0.9 RISE=11 TD=25u
.meas tran thA TRIG v(CA) VAL=0.9 RISE=1 TD=25u TARG v(CA) VAL=0.9 FALL=1 TD=25u
.meas tran mnA MIN v(CA) FROM=25u TO=40u
.meas tran mxA MAX v(CA) FROM=25u TO=40u
.meas tran rmB MAX v(xb.rm)
.meas tran rnB MIN v(xb.rm)
.meas tran tpB TRIG v(CB) VAL=0.9 RISE=1 TD=25u TARG v(CB) VAL=0.9 RISE=11 TD=25u
.meas tran thB TRIG v(CB) VAL=0.9 RISE=1 TD=25u TARG v(CB) VAL=0.9 FALL=1 TD=25u
.meas tran mnB MIN v(CB) FROM=25u TO=40u
.meas tran mxB MAX v(CB) FROM=25u TO=40u
.meas tran rmC MAX v(xc.rm)
.meas tran rnC MIN v(xc.rm)
.meas tran tpC TRIG v(CC) VAL=0.9 RISE=1 TD=25u TARG v(CC) VAL=0.9 RISE=11 TD=25u
.meas tran thC TRIG v(CC) VAL=0.9 RISE=1 TD=25u TARG v(CC) VAL=0.9 FALL=1 TD=25u
.meas tran mnC MIN v(CC) FROM=25u TO=40u
.meas tran mxC MAX v(CC) FROM=25u TO=40u
.meas tran rmD MAX v(xd.rm)
.meas tran rnD MIN v(xd.rm)
.meas tran tpD TRIG v(CD) VAL=0.9 RISE=1 TD=25u TARG v(CD) VAL=0.9 RISE=11 TD=25u
.meas tran thD TRIG v(CD) VAL=0.9 RISE=1 TD=25u TARG v(CD) VAL=0.9 FALL=1 TD=25u
.meas tran mnD MIN v(CD) FROM=25u TO=40u
.meas tran mxD MAX v(CD) FROM=25u TO=40u
.meas tran t1a WHEN v(CA)=0.9 RISE=1
.meas tran t1b WHEN v(CB)=0.9 RISE=1
.meas tran trec0 TRIG v(END) VAL=0.9 RISE=2 TARG v(CD) VAL=0.9 RISE=1 TD=7.35e-06
.meas tran trec1 TRIG v(END) VAL=0.9 RISE=3 TARG v(CD) VAL=0.9 RISE=1 TD=1.362e-05
.meas tran trec2 TRIG v(END) VAL=0.9 RISE=4 TARG v(CD) VAL=0.9 RISE=1 TD=1.785e-05"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDDA}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDDB}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=ENC}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=END}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=CA}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l13 lab=VDDA}
C {devices/lab_pin.sym} 800 380 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 740 320 0 0 {name=l15 lab=VDDA}
C {devices/lab_pin.sym} 860 320 0 1 {name=l16 lab=CA}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l17 lab=CB}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l19 lab=VDDB}
C {devices/lab_pin.sym} 0 700 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} -60 640 0 0 {name=l21 lab=VDDB}
C {devices/lab_pin.sym} 60 640 0 1 {name=l22 lab=CB}
C {devices/lab_pin.sym} 400 610 3 0 {name=l23 lab=CC}
C {devices/lab_pin.sym} 400 670 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l25 lab=VDD}
C {devices/lab_pin.sym} 800 700 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 740 640 0 0 {name=l27 lab=ENC}
C {devices/lab_pin.sym} 860 640 0 1 {name=l28 lab=CC}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l29 lab=CD}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 0 900 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 0 1020 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} -60 960 0 0 {name=l33 lab=END}
C {devices/lab_pin.sym} 60 960 0 1 {name=l34 lab=CD}
