v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vd16 value=1.6 savecurrent=false}
C {devices/capa.sym} 400 0 0 0 {name=CL16 value=100f m=1}
C {devices/vsource.sym} 800 0 0 0 {name=Ve16 value="PWL(0 0 5e-07 0 5.01e-07 1.6)" savecurrent=false}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 1200 0 0 0 {name=x16}
C {devices/vsource.sym} 1600 0 0 0 {name=Vd17 value=1.7 savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL17 value=100f m=1}
C {devices/vsource.sym} 400 320 0 0 {name=Ve17 value="PWL(0 0 5e-07 0 5.01e-07 1.7)" savecurrent=false}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 800 320 0 0 {name=x17}
C {devices/vsource.sym} 1200 320 0 0 {name=Vd18 value=1.8 savecurrent=false}
C {devices/capa.sym} 1600 320 0 0 {name=CL18 value=100f m=1}
C {devices/vsource.sym} 0 640 0 0 {name=Ve18 value="PWL(0 0 5e-07 0 5.01e-07 1.8)" savecurrent=false}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 400 640 0 0 {name=x18}
C {devices/vsource.sym} 800 640 0 0 {name=Vd19 value=1.9 savecurrent=false}
C {devices/capa.sym} 1200 640 0 0 {name=CL19 value=100f m=1}
C {devices/vsource.sym} 1600 640 0 0 {name=Ve19 value="PWL(0 0 5e-07 0 5.01e-07 1.9)" savecurrent=false}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 960 0 0 {name=x19}
C {devices/vsource.sym} 400 960 0 0 {name=Vd20 value=2.0 savecurrent=false}
C {devices/capa.sym} 800 960 0 0 {name=CL20 value=100f m=1}
C {devices/vsource.sym} 1200 960 0 0 {name=Ve20 value="PWL(0 0 5e-07 0 5.01e-07 2)" savecurrent=false}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 1600 960 0 0 {name=x20}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 1n 12u
.meas tran tp16 TRIG v(C16) VAL=0.8 RISE=1 TD=3u TARG v(C16) VAL=0.8 RISE=11 TD=3u
.meas tran th16 TRIG v(C16) VAL=0.8 RISE=1 TD=3u TARG v(C16) VAL=0.8 FALL=1 TD=3u
.meas tran id16 AVG i(Vd16) FROM=3u TO=11u
.meas tran tp17 TRIG v(C17) VAL=0.85 RISE=1 TD=3u TARG v(C17) VAL=0.85 RISE=11 TD=3u
.meas tran th17 TRIG v(C17) VAL=0.85 RISE=1 TD=3u TARG v(C17) VAL=0.85 FALL=1 TD=3u
.meas tran id17 AVG i(Vd17) FROM=3u TO=11u
.meas tran tp18 TRIG v(C18) VAL=0.9 RISE=1 TD=3u TARG v(C18) VAL=0.9 RISE=11 TD=3u
.meas tran th18 TRIG v(C18) VAL=0.9 RISE=1 TD=3u TARG v(C18) VAL=0.9 FALL=1 TD=3u
.meas tran id18 AVG i(Vd18) FROM=3u TO=11u
.meas tran tp19 TRIG v(C19) VAL=0.95 RISE=1 TD=3u TARG v(C19) VAL=0.95 RISE=11 TD=3u
.meas tran th19 TRIG v(C19) VAL=0.95 RISE=1 TD=3u TARG v(C19) VAL=0.95 FALL=1 TD=3u
.meas tran id19 AVG i(Vd19) FROM=3u TO=11u
.meas tran tp20 TRIG v(C20) VAL=1 RISE=1 TD=3u TARG v(C20) VAL=1 RISE=11 TD=3u
.meas tran th20 TRIG v(C20) VAL=1 RISE=1 TD=3u TARG v(C20) VAL=1 FALL=1 TD=3u
.meas tran id20 AVG i(Vd20) FROM=3u TO=11u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VD16}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=C16}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=E16}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -60 3 0 {name=l7 lab=VD16}
C {devices/lab_pin.sym} 1200 60 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 1140 0 0 0 {name=l9 lab=E16}
C {devices/lab_pin.sym} 1260 0 0 1 {name=l10 lab=C16}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l11 lab=VD17}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=C17}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=E17}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l17 lab=VD17}
C {devices/lab_pin.sym} 800 380 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 740 320 0 0 {name=l19 lab=E17}
C {devices/lab_pin.sym} 860 320 0 1 {name=l20 lab=C17}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l21 lab=VD18}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l23 lab=C18}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l25 lab=E18}
C {devices/lab_pin.sym} 0 670 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l27 lab=VD18}
C {devices/lab_pin.sym} 400 700 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 340 640 0 0 {name=l29 lab=E18}
C {devices/lab_pin.sym} 460 640 0 1 {name=l30 lab=C18}
C {devices/lab_pin.sym} 800 610 3 0 {name=l31 lab=VD19}
C {devices/lab_pin.sym} 800 670 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l33 lab=C19}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l35 lab=E19}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 0 900 3 0 {name=l37 lab=VD19}
C {devices/lab_pin.sym} 0 1020 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} -60 960 0 0 {name=l39 lab=E19}
C {devices/lab_pin.sym} 60 960 0 1 {name=l40 lab=C19}
C {devices/lab_pin.sym} 400 930 3 0 {name=l41 lab=VD20}
C {devices/lab_pin.sym} 400 990 1 0 {name=l42 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l43 lab=C20}
C {devices/lab_pin.sym} 800 990 1 0 {name=l44 lab=0}
C {devices/lab_pin.sym} 1200 930 3 0 {name=l45 lab=E20}
C {devices/lab_pin.sym} 1200 990 1 0 {name=l46 lab=0}
C {devices/lab_pin.sym} 1600 900 3 0 {name=l47 lab=VD20}
C {devices/lab_pin.sym} 1600 1020 1 0 {name=l48 lab=0}
C {devices/lab_pin.sym} 1540 960 0 0 {name=l49 lab=E20}
C {devices/lab_pin.sym} 1660 960 0 1 {name=l50 lab=C20}
