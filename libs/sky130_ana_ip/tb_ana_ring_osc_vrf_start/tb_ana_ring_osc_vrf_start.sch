v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdda value="PWL(0 0 1e-08 0 2.1e-07 1.8)" savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vddb value="PWL(0 0 1e-08 0 1.1e-08 1.8)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vddc value=1.8 savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Venc value="PWL(0 0 1e-08 0 1.002e-08 1.8 1.022e-08 1.8 1.024e-08 0 1.054e-08 0 1.056e-08 1.8 1.106e-08 1.8 1.108e-08 0 1.158e-08 0 1.16e-08 1.8 1.26e-08 1.8 1.262e-08 0 1.362e-08 0 1.364e-08 1.8 1.514e-08 1.8 1.516e-08 0 1.586e-08 0 1.588e-08 1.8 1.788e-08 1.8 1.79e-08 0 1.99e-08 0 1.992e-08 1.8 2.292e-08 1.8 2.294e-08 0 2.324e-08 0 2.326e-08 1.8 300n 1.8 3.0002e-07 0 3.0012e-07 0 3.0014e-07 1.8 400n 1.8 4.0002e-07 0 4.0052e-07 0 4.0054e-07 1.8)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CLa value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 400 320 0 0 {name=xa}
C {devices/capa.sym} 800 320 0 0 {name=CLb value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 1200 320 0 0 {name=xb}
C {devices/capa.sym} 0 640 0 0 {name=CLc value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 400 640 0 0 {name=xc}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".tran 10p 600n
.meas tran tpA TRIG v(OA) VAL=0.9 RISE=1 TD=450n TARG v(OA) VAL=0.9 RISE=11 TD=450n
.meas tran mnA MIN v(OA) FROM=450n TO=600n
.meas tran mxA MAX v(OA) FROM=450n TO=600n
.meas tran tpB TRIG v(OB) VAL=0.9 RISE=1 TD=450n TARG v(OB) VAL=0.9 RISE=11 TD=450n
.meas tran mnB MIN v(OB) FROM=450n TO=600n
.meas tran mxB MAX v(OB) FROM=450n TO=600n
.meas tran tpC TRIG v(OC) VAL=0.9 RISE=1 TD=450n TARG v(OC) VAL=0.9 RISE=11 TD=450n
.meas tran mnC MIN v(OC) FROM=450n TO=600n
.meas tran mxC MAX v(OC) FROM=450n TO=600n
.meas tran t1a WHEN v(OA)=0.9 RISE=1
.meas tran t1b WHEN v(OB)=0.9 RISE=1
.meas tran t1c TRIG v(ENC) VAL=0.9 RISE=7 TARG v(OC) VAL=0.9 RISE=1 TD=40n"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDDA}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDDB}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDDC}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=ENC}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=OA}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l11 lab=VDDA}
C {devices/lab_pin.sym} 400 380 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 340 320 0 0 {name=l13 lab=VDDA}
C {devices/lab_pin.sym} 460 320 0 1 {name=l14 lab=OA}
C {devices/lab_pin.sym} 800 290 3 0 {name=l15 lab=OB}
C {devices/lab_pin.sym} 800 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 1200 260 3 0 {name=l17 lab=VDDB}
C {devices/lab_pin.sym} 1200 380 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 1140 320 0 0 {name=l19 lab=VDDB}
C {devices/lab_pin.sym} 1260 320 0 1 {name=l20 lab=OB}
C {devices/lab_pin.sym} 0 610 3 0 {name=l21 lab=OC}
C {devices/lab_pin.sym} 0 670 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l23 lab=VDDC}
C {devices/lab_pin.sym} 400 700 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 340 640 0 0 {name=l25 lab=ENC}
C {devices/lab_pin.sym} 460 640 0 1 {name=l26 lab=OC}
