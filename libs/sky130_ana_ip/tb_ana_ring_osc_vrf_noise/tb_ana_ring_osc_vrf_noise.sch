v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vq value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vr value="SIN(1.8 0.02 7Meg)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vn value="DC 1.8 TRNOISE(10m 20p 0 0)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CLQ value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 400 320 0 0 {name=xq}
C {devices/capa.sym} 800 320 0 0 {name=CLR value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 0 640 0 0 {name=xr}
C {devices/capa.sym} 400 640 0 0 {name=CLN value=50f m=1}
C {sky130_ana_ip/ana_ring_osc/ana_ring_osc.sym} 800 640 0 0 {name=xn}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".tran 5p 200n
.meas tran pOQ_20 TRIG v(OQ) VAL=0.9 RISE=20 TARG v(OQ) VAL=0.9 RISE=21
.meas tran pOQ_21 TRIG v(OQ) VAL=0.9 RISE=21 TARG v(OQ) VAL=0.9 RISE=22
.meas tran pOQ_22 TRIG v(OQ) VAL=0.9 RISE=22 TARG v(OQ) VAL=0.9 RISE=23
.meas tran pOQ_23 TRIG v(OQ) VAL=0.9 RISE=23 TARG v(OQ) VAL=0.9 RISE=24
.meas tran pOQ_24 TRIG v(OQ) VAL=0.9 RISE=24 TARG v(OQ) VAL=0.9 RISE=25
.meas tran pOQ_25 TRIG v(OQ) VAL=0.9 RISE=25 TARG v(OQ) VAL=0.9 RISE=26
.meas tran pOQ_26 TRIG v(OQ) VAL=0.9 RISE=26 TARG v(OQ) VAL=0.9 RISE=27
.meas tran pOQ_27 TRIG v(OQ) VAL=0.9 RISE=27 TARG v(OQ) VAL=0.9 RISE=28
.meas tran pOQ_28 TRIG v(OQ) VAL=0.9 RISE=28 TARG v(OQ) VAL=0.9 RISE=29
.meas tran pOQ_29 TRIG v(OQ) VAL=0.9 RISE=29 TARG v(OQ) VAL=0.9 RISE=30
.meas tran pOQ_30 TRIG v(OQ) VAL=0.9 RISE=30 TARG v(OQ) VAL=0.9 RISE=31
.meas tran pOQ_31 TRIG v(OQ) VAL=0.9 RISE=31 TARG v(OQ) VAL=0.9 RISE=32
.meas tran pOQ_32 TRIG v(OQ) VAL=0.9 RISE=32 TARG v(OQ) VAL=0.9 RISE=33
.meas tran pOQ_33 TRIG v(OQ) VAL=0.9 RISE=33 TARG v(OQ) VAL=0.9 RISE=34
.meas tran pOQ_34 TRIG v(OQ) VAL=0.9 RISE=34 TARG v(OQ) VAL=0.9 RISE=35
.meas tran pOQ_35 TRIG v(OQ) VAL=0.9 RISE=35 TARG v(OQ) VAL=0.9 RISE=36
.meas tran pOQ_36 TRIG v(OQ) VAL=0.9 RISE=36 TARG v(OQ) VAL=0.9 RISE=37
.meas tran pOQ_37 TRIG v(OQ) VAL=0.9 RISE=37 TARG v(OQ) VAL=0.9 RISE=38
.meas tran pOQ_38 TRIG v(OQ) VAL=0.9 RISE=38 TARG v(OQ) VAL=0.9 RISE=39
.meas tran pOQ_39 TRIG v(OQ) VAL=0.9 RISE=39 TARG v(OQ) VAL=0.9 RISE=40
.meas tran pOQ_40 TRIG v(OQ) VAL=0.9 RISE=40 TARG v(OQ) VAL=0.9 RISE=41
.meas tran pOQ_41 TRIG v(OQ) VAL=0.9 RISE=41 TARG v(OQ) VAL=0.9 RISE=42
.meas tran pOQ_42 TRIG v(OQ) VAL=0.9 RISE=42 TARG v(OQ) VAL=0.9 RISE=43
.meas tran pOQ_43 TRIG v(OQ) VAL=0.9 RISE=43 TARG v(OQ) VAL=0.9 RISE=44
.meas tran pOQ_44 TRIG v(OQ) VAL=0.9 RISE=44 TARG v(OQ) VAL=0.9 RISE=45
.meas tran pOQ_45 TRIG v(OQ) VAL=0.9 RISE=45 TARG v(OQ) VAL=0.9 RISE=46
.meas tran pOQ_46 TRIG v(OQ) VAL=0.9 RISE=46 TARG v(OQ) VAL=0.9 RISE=47
.meas tran pOQ_47 TRIG v(OQ) VAL=0.9 RISE=47 TARG v(OQ) VAL=0.9 RISE=48
.meas tran pOQ_48 TRIG v(OQ) VAL=0.9 RISE=48 TARG v(OQ) VAL=0.9 RISE=49
.meas tran pOQ_49 TRIG v(OQ) VAL=0.9 RISE=49 TARG v(OQ) VAL=0.9 RISE=50
.meas tran pOQ_50 TRIG v(OQ) VAL=0.9 RISE=50 TARG v(OQ) VAL=0.9 RISE=51
.meas tran pOQ_51 TRIG v(OQ) VAL=0.9 RISE=51 TARG v(OQ) VAL=0.9 RISE=52
.meas tran pOQ_52 TRIG v(OQ) VAL=0.9 RISE=52 TARG v(OQ) VAL=0.9 RISE=53
.meas tran pOQ_53 TRIG v(OQ) VAL=0.9 RISE=53 TARG v(OQ) VAL=0.9 RISE=54
.meas tran pOQ_54 TRIG v(OQ) VAL=0.9 RISE=54 TARG v(OQ) VAL=0.9 RISE=55
.meas tran pOQ_55 TRIG v(OQ) VAL=0.9 RISE=55 TARG v(OQ) VAL=0.9 RISE=56
.meas tran pOQ_56 TRIG v(OQ) VAL=0.9 RISE=56 TARG v(OQ) VAL=0.9 RISE=57
.meas tran pOQ_57 TRIG v(OQ) VAL=0.9 RISE=57 TARG v(OQ) VAL=0.9 RISE=58
.meas tran pOQ_58 TRIG v(OQ) VAL=0.9 RISE=58 TARG v(OQ) VAL=0.9 RISE=59
.meas tran pOQ_59 TRIG v(OQ) VAL=0.9 RISE=59 TARG v(OQ) VAL=0.9 RISE=60
.meas tran pOR_20 TRIG v(OR) VAL=0.9 RISE=20 TARG v(OR) VAL=0.9 RISE=21
.meas tran pOR_21 TRIG v(OR) VAL=0.9 RISE=21 TARG v(OR) VAL=0.9 RISE=22
.meas tran pOR_22 TRIG v(OR) VAL=0.9 RISE=22 TARG v(OR) VAL=0.9 RISE=23
.meas tran pOR_23 TRIG v(OR) VAL=0.9 RISE=23 TARG v(OR) VAL=0.9 RISE=24
.meas tran pOR_24 TRIG v(OR) VAL=0.9 RISE=24 TARG v(OR) VAL=0.9 RISE=25
.meas tran pOR_25 TRIG v(OR) VAL=0.9 RISE=25 TARG v(OR) VAL=0.9 RISE=26
.meas tran pOR_26 TRIG v(OR) VAL=0.9 RISE=26 TARG v(OR) VAL=0.9 RISE=27
.meas tran pOR_27 TRIG v(OR) VAL=0.9 RISE=27 TARG v(OR) VAL=0.9 RISE=28
.meas tran pOR_28 TRIG v(OR) VAL=0.9 RISE=28 TARG v(OR) VAL=0.9 RISE=29
.meas tran pOR_29 TRIG v(OR) VAL=0.9 RISE=29 TARG v(OR) VAL=0.9 RISE=30
.meas tran pOR_30 TRIG v(OR) VAL=0.9 RISE=30 TARG v(OR) VAL=0.9 RISE=31
.meas tran pOR_31 TRIG v(OR) VAL=0.9 RISE=31 TARG v(OR) VAL=0.9 RISE=32
.meas tran pOR_32 TRIG v(OR) VAL=0.9 RISE=32 TARG v(OR) VAL=0.9 RISE=33
.meas tran pOR_33 TRIG v(OR) VAL=0.9 RISE=33 TARG v(OR) VAL=0.9 RISE=34
.meas tran pOR_34 TRIG v(OR) VAL=0.9 RISE=34 TARG v(OR) VAL=0.9 RISE=35
.meas tran pOR_35 TRIG v(OR) VAL=0.9 RISE=35 TARG v(OR) VAL=0.9 RISE=36
.meas tran pOR_36 TRIG v(OR) VAL=0.9 RISE=36 TARG v(OR) VAL=0.9 RISE=37
.meas tran pOR_37 TRIG v(OR) VAL=0.9 RISE=37 TARG v(OR) VAL=0.9 RISE=38
.meas tran pOR_38 TRIG v(OR) VAL=0.9 RISE=38 TARG v(OR) VAL=0.9 RISE=39
.meas tran pOR_39 TRIG v(OR) VAL=0.9 RISE=39 TARG v(OR) VAL=0.9 RISE=40
.meas tran pOR_40 TRIG v(OR) VAL=0.9 RISE=40 TARG v(OR) VAL=0.9 RISE=41
.meas tran pOR_41 TRIG v(OR) VAL=0.9 RISE=41 TARG v(OR) VAL=0.9 RISE=42
.meas tran pOR_42 TRIG v(OR) VAL=0.9 RISE=42 TARG v(OR) VAL=0.9 RISE=43
.meas tran pOR_43 TRIG v(OR) VAL=0.9 RISE=43 TARG v(OR) VAL=0.9 RISE=44
.meas tran pOR_44 TRIG v(OR) VAL=0.9 RISE=44 TARG v(OR) VAL=0.9 RISE=45
.meas tran pOR_45 TRIG v(OR) VAL=0.9 RISE=45 TARG v(OR) VAL=0.9 RISE=46
.meas tran pOR_46 TRIG v(OR) VAL=0.9 RISE=46 TARG v(OR) VAL=0.9 RISE=47
.meas tran pOR_47 TRIG v(OR) VAL=0.9 RISE=47 TARG v(OR) VAL=0.9 RISE=48
.meas tran pOR_48 TRIG v(OR) VAL=0.9 RISE=48 TARG v(OR) VAL=0.9 RISE=49
.meas tran pOR_49 TRIG v(OR) VAL=0.9 RISE=49 TARG v(OR) VAL=0.9 RISE=50
.meas tran pOR_50 TRIG v(OR) VAL=0.9 RISE=50 TARG v(OR) VAL=0.9 RISE=51
.meas tran pOR_51 TRIG v(OR) VAL=0.9 RISE=51 TARG v(OR) VAL=0.9 RISE=52
.meas tran pOR_52 TRIG v(OR) VAL=0.9 RISE=52 TARG v(OR) VAL=0.9 RISE=53
.meas tran pOR_53 TRIG v(OR) VAL=0.9 RISE=53 TARG v(OR) VAL=0.9 RISE=54
.meas tran pOR_54 TRIG v(OR) VAL=0.9 RISE=54 TARG v(OR) VAL=0.9 RISE=55
.meas tran pOR_55 TRIG v(OR) VAL=0.9 RISE=55 TARG v(OR) VAL=0.9 RISE=56
.meas tran pOR_56 TRIG v(OR) VAL=0.9 RISE=56 TARG v(OR) VAL=0.9 RISE=57
.meas tran pOR_57 TRIG v(OR) VAL=0.9 RISE=57 TARG v(OR) VAL=0.9 RISE=58
.meas tran pOR_58 TRIG v(OR) VAL=0.9 RISE=58 TARG v(OR) VAL=0.9 RISE=59
.meas tran pOR_59 TRIG v(OR) VAL=0.9 RISE=59 TARG v(OR) VAL=0.9 RISE=60
.meas tran pON_20 TRIG v(ON) VAL=0.9 RISE=20 TARG v(ON) VAL=0.9 RISE=21
.meas tran pON_21 TRIG v(ON) VAL=0.9 RISE=21 TARG v(ON) VAL=0.9 RISE=22
.meas tran pON_22 TRIG v(ON) VAL=0.9 RISE=22 TARG v(ON) VAL=0.9 RISE=23
.meas tran pON_23 TRIG v(ON) VAL=0.9 RISE=23 TARG v(ON) VAL=0.9 RISE=24
.meas tran pON_24 TRIG v(ON) VAL=0.9 RISE=24 TARG v(ON) VAL=0.9 RISE=25
.meas tran pON_25 TRIG v(ON) VAL=0.9 RISE=25 TARG v(ON) VAL=0.9 RISE=26
.meas tran pON_26 TRIG v(ON) VAL=0.9 RISE=26 TARG v(ON) VAL=0.9 RISE=27
.meas tran pON_27 TRIG v(ON) VAL=0.9 RISE=27 TARG v(ON) VAL=0.9 RISE=28
.meas tran pON_28 TRIG v(ON) VAL=0.9 RISE=28 TARG v(ON) VAL=0.9 RISE=29
.meas tran pON_29 TRIG v(ON) VAL=0.9 RISE=29 TARG v(ON) VAL=0.9 RISE=30
.meas tran pON_30 TRIG v(ON) VAL=0.9 RISE=30 TARG v(ON) VAL=0.9 RISE=31
.meas tran pON_31 TRIG v(ON) VAL=0.9 RISE=31 TARG v(ON) VAL=0.9 RISE=32
.meas tran pON_32 TRIG v(ON) VAL=0.9 RISE=32 TARG v(ON) VAL=0.9 RISE=33
.meas tran pON_33 TRIG v(ON) VAL=0.9 RISE=33 TARG v(ON) VAL=0.9 RISE=34
.meas tran pON_34 TRIG v(ON) VAL=0.9 RISE=34 TARG v(ON) VAL=0.9 RISE=35
.meas tran pON_35 TRIG v(ON) VAL=0.9 RISE=35 TARG v(ON) VAL=0.9 RISE=36
.meas tran pON_36 TRIG v(ON) VAL=0.9 RISE=36 TARG v(ON) VAL=0.9 RISE=37
.meas tran pON_37 TRIG v(ON) VAL=0.9 RISE=37 TARG v(ON) VAL=0.9 RISE=38
.meas tran pON_38 TRIG v(ON) VAL=0.9 RISE=38 TARG v(ON) VAL=0.9 RISE=39
.meas tran pON_39 TRIG v(ON) VAL=0.9 RISE=39 TARG v(ON) VAL=0.9 RISE=40
.meas tran pON_40 TRIG v(ON) VAL=0.9 RISE=40 TARG v(ON) VAL=0.9 RISE=41
.meas tran pON_41 TRIG v(ON) VAL=0.9 RISE=41 TARG v(ON) VAL=0.9 RISE=42
.meas tran pON_42 TRIG v(ON) VAL=0.9 RISE=42 TARG v(ON) VAL=0.9 RISE=43
.meas tran pON_43 TRIG v(ON) VAL=0.9 RISE=43 TARG v(ON) VAL=0.9 RISE=44
.meas tran pON_44 TRIG v(ON) VAL=0.9 RISE=44 TARG v(ON) VAL=0.9 RISE=45
.meas tran pON_45 TRIG v(ON) VAL=0.9 RISE=45 TARG v(ON) VAL=0.9 RISE=46
.meas tran pON_46 TRIG v(ON) VAL=0.9 RISE=46 TARG v(ON) VAL=0.9 RISE=47
.meas tran pON_47 TRIG v(ON) VAL=0.9 RISE=47 TARG v(ON) VAL=0.9 RISE=48
.meas tran pON_48 TRIG v(ON) VAL=0.9 RISE=48 TARG v(ON) VAL=0.9 RISE=49
.meas tran pON_49 TRIG v(ON) VAL=0.9 RISE=49 TARG v(ON) VAL=0.9 RISE=50
.meas tran pON_50 TRIG v(ON) VAL=0.9 RISE=50 TARG v(ON) VAL=0.9 RISE=51
.meas tran pON_51 TRIG v(ON) VAL=0.9 RISE=51 TARG v(ON) VAL=0.9 RISE=52
.meas tran pON_52 TRIG v(ON) VAL=0.9 RISE=52 TARG v(ON) VAL=0.9 RISE=53
.meas tran pON_53 TRIG v(ON) VAL=0.9 RISE=53 TARG v(ON) VAL=0.9 RISE=54
.meas tran pON_54 TRIG v(ON) VAL=0.9 RISE=54 TARG v(ON) VAL=0.9 RISE=55
.meas tran pON_55 TRIG v(ON) VAL=0.9 RISE=55 TARG v(ON) VAL=0.9 RISE=56
.meas tran pON_56 TRIG v(ON) VAL=0.9 RISE=56 TARG v(ON) VAL=0.9 RISE=57
.meas tran pON_57 TRIG v(ON) VAL=0.9 RISE=57 TARG v(ON) VAL=0.9 RISE=58
.meas tran pON_58 TRIG v(ON) VAL=0.9 RISE=58 TARG v(ON) VAL=0.9 RISE=59
.meas tran pON_59 TRIG v(ON) VAL=0.9 RISE=59 TARG v(ON) VAL=0.9 RISE=60"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VQ}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VR}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=OQ}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l9 lab=VQ}
C {devices/lab_pin.sym} 400 380 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 340 320 0 0 {name=l11 lab=VQ}
C {devices/lab_pin.sym} 460 320 0 1 {name=l12 lab=OQ}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=OR}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l15 lab=VR}
C {devices/lab_pin.sym} 0 700 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} -60 640 0 0 {name=l17 lab=VR}
C {devices/lab_pin.sym} 60 640 0 1 {name=l18 lab=OR}
C {devices/lab_pin.sym} 400 610 3 0 {name=l19 lab=ON}
C {devices/lab_pin.sym} 400 670 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l21 lab=VN}
C {devices/lab_pin.sym} 800 700 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 740 640 0 0 {name=l23 lab=VN}
C {devices/lab_pin.sym} 860 640 0 1 {name=l24 lab=ON}
