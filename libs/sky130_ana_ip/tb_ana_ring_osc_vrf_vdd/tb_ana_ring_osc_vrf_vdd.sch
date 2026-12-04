v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vd16 value=1.6 savecurrent=false}
C {devices/capa.sym} 400 0 0 0 {name=CL16 value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 800 0 0 0 {name=x16}
C {devices/vsource.sym} 1200 0 0 0 {name=Vd17 value=1.7 savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL17 value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 400 320 0 0 {name=x17}
C {devices/vsource.sym} 800 320 0 0 {name=Vd18 value=1.8 savecurrent=false}
C {devices/capa.sym} 1200 320 0 0 {name=CL18 value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 0 640 0 0 {name=x18}
C {devices/vsource.sym} 400 640 0 0 {name=Vd19 value=1.9 savecurrent=false}
C {devices/capa.sym} 800 640 0 0 {name=CL19 value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 1200 640 0 0 {name=x19}
C {devices/vsource.sym} 0 960 0 0 {name=Vd20 value=2.0 savecurrent=false}
C {devices/capa.sym} 400 960 0 0 {name=CL20 value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 800 960 0 0 {name=x20}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 10p 260n
.meas tran tp16 TRIG v(O16) VAL=0.8 RISE=1 TD=150n TARG v(O16) VAL=0.8 RISE=11 TD=150n
.meas tran th16 TRIG v(O16) VAL=0.8 RISE=1 TD=150n TARG v(O16) VAL=0.8 FALL=1 TD=150n
.meas tran id16 AVG i(Vd16) FROM=150n TO=250n
.meas tran tp17 TRIG v(O17) VAL=0.85 RISE=1 TD=150n TARG v(O17) VAL=0.85 RISE=11 TD=150n
.meas tran th17 TRIG v(O17) VAL=0.85 RISE=1 TD=150n TARG v(O17) VAL=0.85 FALL=1 TD=150n
.meas tran id17 AVG i(Vd17) FROM=150n TO=250n
.meas tran tp18 TRIG v(O18) VAL=0.9 RISE=1 TD=150n TARG v(O18) VAL=0.9 RISE=11 TD=150n
.meas tran th18 TRIG v(O18) VAL=0.9 RISE=1 TD=150n TARG v(O18) VAL=0.9 FALL=1 TD=150n
.meas tran id18 AVG i(Vd18) FROM=150n TO=250n
.meas tran tp19 TRIG v(O19) VAL=0.95 RISE=1 TD=150n TARG v(O19) VAL=0.95 RISE=11 TD=150n
.meas tran th19 TRIG v(O19) VAL=0.95 RISE=1 TD=150n TARG v(O19) VAL=0.95 FALL=1 TD=150n
.meas tran id19 AVG i(Vd19) FROM=150n TO=250n
.meas tran tp20 TRIG v(O20) VAL=1 RISE=1 TD=150n TARG v(O20) VAL=1 RISE=11 TD=150n
.meas tran th20 TRIG v(O20) VAL=1 RISE=1 TD=150n TARG v(O20) VAL=1 FALL=1 TD=150n
.meas tran id20 AVG i(Vd20) FROM=150n TO=250n"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VD16}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=O16}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l5 lab=VD16}
C {devices/lab_pin.sym} 800 60 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 740 0 0 0 {name=l7 lab=VD16}
C {devices/lab_pin.sym} 860 0 0 1 {name=l8 lab=O16}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l9 lab=VD17}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=O17}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l13 lab=VD17}
C {devices/lab_pin.sym} 400 380 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 340 320 0 0 {name=l15 lab=VD17}
C {devices/lab_pin.sym} 460 320 0 1 {name=l16 lab=O17}
C {devices/lab_pin.sym} 800 290 3 0 {name=l17 lab=VD18}
C {devices/lab_pin.sym} 800 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l19 lab=O18}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l21 lab=VD18}
C {devices/lab_pin.sym} 0 700 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} -60 640 0 0 {name=l23 lab=VD18}
C {devices/lab_pin.sym} 60 640 0 1 {name=l24 lab=O18}
C {devices/lab_pin.sym} 400 610 3 0 {name=l25 lab=VD19}
C {devices/lab_pin.sym} 400 670 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l27 lab=O19}
C {devices/lab_pin.sym} 800 670 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 1200 580 3 0 {name=l29 lab=VD19}
C {devices/lab_pin.sym} 1200 700 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 1140 640 0 0 {name=l31 lab=VD19}
C {devices/lab_pin.sym} 1260 640 0 1 {name=l32 lab=O19}
C {devices/lab_pin.sym} 0 930 3 0 {name=l33 lab=VD20}
C {devices/lab_pin.sym} 0 990 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l35 lab=O20}
C {devices/lab_pin.sym} 400 990 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 800 900 3 0 {name=l37 lab=VD20}
C {devices/lab_pin.sym} 800 1020 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 740 960 0 0 {name=l39 lab=VD20}
C {devices/lab_pin.sym} 860 960 0 1 {name=l40 lab=O20}
