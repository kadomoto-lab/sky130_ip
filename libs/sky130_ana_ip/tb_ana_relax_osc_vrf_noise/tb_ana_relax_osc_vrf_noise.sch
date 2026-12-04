v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vq value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vr value="SIN(1.8 0.05 100k)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vs value="SIN(1.8 0.05 1.1Meg)" savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vn value="DC 1.8 TRNOISE(10m 1n 0 0)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Ven value="PWL(0 0 5e-07 0 5.01e-07 1.75)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CLQ value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 800 320 0 0 {name=xq}
C {devices/capa.sym} 1200 320 0 0 {name=CLR value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 640 0 0 {name=xr}
C {devices/capa.sym} 400 640 0 0 {name=CLS value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 800 640 0 0 {name=xs}
C {devices/capa.sym} 1200 640 0 0 {name=CLN value=100f m=1}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 960 0 0 {name=xn}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 1n 18.5u
.meas tran pCQ_5 TRIG v(CQ) VAL=0.9 RISE=5 TARG v(CQ) VAL=0.9 RISE=6
.meas tran pCQ_6 TRIG v(CQ) VAL=0.9 RISE=6 TARG v(CQ) VAL=0.9 RISE=7
.meas tran pCQ_7 TRIG v(CQ) VAL=0.9 RISE=7 TARG v(CQ) VAL=0.9 RISE=8
.meas tran pCQ_8 TRIG v(CQ) VAL=0.9 RISE=8 TARG v(CQ) VAL=0.9 RISE=9
.meas tran pCQ_9 TRIG v(CQ) VAL=0.9 RISE=9 TARG v(CQ) VAL=0.9 RISE=10
.meas tran pCQ_10 TRIG v(CQ) VAL=0.9 RISE=10 TARG v(CQ) VAL=0.9 RISE=11
.meas tran pCQ_11 TRIG v(CQ) VAL=0.9 RISE=11 TARG v(CQ) VAL=0.9 RISE=12
.meas tran pCQ_12 TRIG v(CQ) VAL=0.9 RISE=12 TARG v(CQ) VAL=0.9 RISE=13
.meas tran pCQ_13 TRIG v(CQ) VAL=0.9 RISE=13 TARG v(CQ) VAL=0.9 RISE=14
.meas tran pCQ_14 TRIG v(CQ) VAL=0.9 RISE=14 TARG v(CQ) VAL=0.9 RISE=15
.meas tran pCQ_15 TRIG v(CQ) VAL=0.9 RISE=15 TARG v(CQ) VAL=0.9 RISE=16
.meas tran pCQ_16 TRIG v(CQ) VAL=0.9 RISE=16 TARG v(CQ) VAL=0.9 RISE=17
.meas tran pCQ_17 TRIG v(CQ) VAL=0.9 RISE=17 TARG v(CQ) VAL=0.9 RISE=18
.meas tran pCQ_18 TRIG v(CQ) VAL=0.9 RISE=18 TARG v(CQ) VAL=0.9 RISE=19
.meas tran pCQ_19 TRIG v(CQ) VAL=0.9 RISE=19 TARG v(CQ) VAL=0.9 RISE=20
.meas tran pCQ_20 TRIG v(CQ) VAL=0.9 RISE=20 TARG v(CQ) VAL=0.9 RISE=21
.meas tran pCQ_21 TRIG v(CQ) VAL=0.9 RISE=21 TARG v(CQ) VAL=0.9 RISE=22
.meas tran pCQ_22 TRIG v(CQ) VAL=0.9 RISE=22 TARG v(CQ) VAL=0.9 RISE=23
.meas tran pCQ_23 TRIG v(CQ) VAL=0.9 RISE=23 TARG v(CQ) VAL=0.9 RISE=24
.meas tran pCQ_24 TRIG v(CQ) VAL=0.9 RISE=24 TARG v(CQ) VAL=0.9 RISE=25
.meas tran pCQ_25 TRIG v(CQ) VAL=0.9 RISE=25 TARG v(CQ) VAL=0.9 RISE=26
.meas tran pCQ_26 TRIG v(CQ) VAL=0.9 RISE=26 TARG v(CQ) VAL=0.9 RISE=27
.meas tran pCQ_27 TRIG v(CQ) VAL=0.9 RISE=27 TARG v(CQ) VAL=0.9 RISE=28
.meas tran pCQ_28 TRIG v(CQ) VAL=0.9 RISE=28 TARG v(CQ) VAL=0.9 RISE=29
.meas tran pCQ_29 TRIG v(CQ) VAL=0.9 RISE=29 TARG v(CQ) VAL=0.9 RISE=30
.meas tran pCQ_30 TRIG v(CQ) VAL=0.9 RISE=30 TARG v(CQ) VAL=0.9 RISE=31
.meas tran pCQ_31 TRIG v(CQ) VAL=0.9 RISE=31 TARG v(CQ) VAL=0.9 RISE=32
.meas tran pCQ_32 TRIG v(CQ) VAL=0.9 RISE=32 TARG v(CQ) VAL=0.9 RISE=33
.meas tran pCQ_33 TRIG v(CQ) VAL=0.9 RISE=33 TARG v(CQ) VAL=0.9 RISE=34
.meas tran pCQ_34 TRIG v(CQ) VAL=0.9 RISE=34 TARG v(CQ) VAL=0.9 RISE=35
.meas tran pCR_5 TRIG v(CR) VAL=0.9 RISE=5 TARG v(CR) VAL=0.9 RISE=6
.meas tran pCR_6 TRIG v(CR) VAL=0.9 RISE=6 TARG v(CR) VAL=0.9 RISE=7
.meas tran pCR_7 TRIG v(CR) VAL=0.9 RISE=7 TARG v(CR) VAL=0.9 RISE=8
.meas tran pCR_8 TRIG v(CR) VAL=0.9 RISE=8 TARG v(CR) VAL=0.9 RISE=9
.meas tran pCR_9 TRIG v(CR) VAL=0.9 RISE=9 TARG v(CR) VAL=0.9 RISE=10
.meas tran pCR_10 TRIG v(CR) VAL=0.9 RISE=10 TARG v(CR) VAL=0.9 RISE=11
.meas tran pCR_11 TRIG v(CR) VAL=0.9 RISE=11 TARG v(CR) VAL=0.9 RISE=12
.meas tran pCR_12 TRIG v(CR) VAL=0.9 RISE=12 TARG v(CR) VAL=0.9 RISE=13
.meas tran pCR_13 TRIG v(CR) VAL=0.9 RISE=13 TARG v(CR) VAL=0.9 RISE=14
.meas tran pCR_14 TRIG v(CR) VAL=0.9 RISE=14 TARG v(CR) VAL=0.9 RISE=15
.meas tran pCR_15 TRIG v(CR) VAL=0.9 RISE=15 TARG v(CR) VAL=0.9 RISE=16
.meas tran pCR_16 TRIG v(CR) VAL=0.9 RISE=16 TARG v(CR) VAL=0.9 RISE=17
.meas tran pCR_17 TRIG v(CR) VAL=0.9 RISE=17 TARG v(CR) VAL=0.9 RISE=18
.meas tran pCR_18 TRIG v(CR) VAL=0.9 RISE=18 TARG v(CR) VAL=0.9 RISE=19
.meas tran pCR_19 TRIG v(CR) VAL=0.9 RISE=19 TARG v(CR) VAL=0.9 RISE=20
.meas tran pCR_20 TRIG v(CR) VAL=0.9 RISE=20 TARG v(CR) VAL=0.9 RISE=21
.meas tran pCR_21 TRIG v(CR) VAL=0.9 RISE=21 TARG v(CR) VAL=0.9 RISE=22
.meas tran pCR_22 TRIG v(CR) VAL=0.9 RISE=22 TARG v(CR) VAL=0.9 RISE=23
.meas tran pCR_23 TRIG v(CR) VAL=0.9 RISE=23 TARG v(CR) VAL=0.9 RISE=24
.meas tran pCR_24 TRIG v(CR) VAL=0.9 RISE=24 TARG v(CR) VAL=0.9 RISE=25
.meas tran pCR_25 TRIG v(CR) VAL=0.9 RISE=25 TARG v(CR) VAL=0.9 RISE=26
.meas tran pCR_26 TRIG v(CR) VAL=0.9 RISE=26 TARG v(CR) VAL=0.9 RISE=27
.meas tran pCR_27 TRIG v(CR) VAL=0.9 RISE=27 TARG v(CR) VAL=0.9 RISE=28
.meas tran pCR_28 TRIG v(CR) VAL=0.9 RISE=28 TARG v(CR) VAL=0.9 RISE=29
.meas tran pCR_29 TRIG v(CR) VAL=0.9 RISE=29 TARG v(CR) VAL=0.9 RISE=30
.meas tran pCR_30 TRIG v(CR) VAL=0.9 RISE=30 TARG v(CR) VAL=0.9 RISE=31
.meas tran pCR_31 TRIG v(CR) VAL=0.9 RISE=31 TARG v(CR) VAL=0.9 RISE=32
.meas tran pCR_32 TRIG v(CR) VAL=0.9 RISE=32 TARG v(CR) VAL=0.9 RISE=33
.meas tran pCR_33 TRIG v(CR) VAL=0.9 RISE=33 TARG v(CR) VAL=0.9 RISE=34
.meas tran pCR_34 TRIG v(CR) VAL=0.9 RISE=34 TARG v(CR) VAL=0.9 RISE=35
.meas tran pCS_5 TRIG v(CS) VAL=0.9 RISE=5 TARG v(CS) VAL=0.9 RISE=6
.meas tran pCS_6 TRIG v(CS) VAL=0.9 RISE=6 TARG v(CS) VAL=0.9 RISE=7
.meas tran pCS_7 TRIG v(CS) VAL=0.9 RISE=7 TARG v(CS) VAL=0.9 RISE=8
.meas tran pCS_8 TRIG v(CS) VAL=0.9 RISE=8 TARG v(CS) VAL=0.9 RISE=9
.meas tran pCS_9 TRIG v(CS) VAL=0.9 RISE=9 TARG v(CS) VAL=0.9 RISE=10
.meas tran pCS_10 TRIG v(CS) VAL=0.9 RISE=10 TARG v(CS) VAL=0.9 RISE=11
.meas tran pCS_11 TRIG v(CS) VAL=0.9 RISE=11 TARG v(CS) VAL=0.9 RISE=12
.meas tran pCS_12 TRIG v(CS) VAL=0.9 RISE=12 TARG v(CS) VAL=0.9 RISE=13
.meas tran pCS_13 TRIG v(CS) VAL=0.9 RISE=13 TARG v(CS) VAL=0.9 RISE=14
.meas tran pCS_14 TRIG v(CS) VAL=0.9 RISE=14 TARG v(CS) VAL=0.9 RISE=15
.meas tran pCS_15 TRIG v(CS) VAL=0.9 RISE=15 TARG v(CS) VAL=0.9 RISE=16
.meas tran pCS_16 TRIG v(CS) VAL=0.9 RISE=16 TARG v(CS) VAL=0.9 RISE=17
.meas tran pCS_17 TRIG v(CS) VAL=0.9 RISE=17 TARG v(CS) VAL=0.9 RISE=18
.meas tran pCS_18 TRIG v(CS) VAL=0.9 RISE=18 TARG v(CS) VAL=0.9 RISE=19
.meas tran pCS_19 TRIG v(CS) VAL=0.9 RISE=19 TARG v(CS) VAL=0.9 RISE=20
.meas tran pCS_20 TRIG v(CS) VAL=0.9 RISE=20 TARG v(CS) VAL=0.9 RISE=21
.meas tran pCS_21 TRIG v(CS) VAL=0.9 RISE=21 TARG v(CS) VAL=0.9 RISE=22
.meas tran pCS_22 TRIG v(CS) VAL=0.9 RISE=22 TARG v(CS) VAL=0.9 RISE=23
.meas tran pCS_23 TRIG v(CS) VAL=0.9 RISE=23 TARG v(CS) VAL=0.9 RISE=24
.meas tran pCS_24 TRIG v(CS) VAL=0.9 RISE=24 TARG v(CS) VAL=0.9 RISE=25
.meas tran pCS_25 TRIG v(CS) VAL=0.9 RISE=25 TARG v(CS) VAL=0.9 RISE=26
.meas tran pCS_26 TRIG v(CS) VAL=0.9 RISE=26 TARG v(CS) VAL=0.9 RISE=27
.meas tran pCS_27 TRIG v(CS) VAL=0.9 RISE=27 TARG v(CS) VAL=0.9 RISE=28
.meas tran pCS_28 TRIG v(CS) VAL=0.9 RISE=28 TARG v(CS) VAL=0.9 RISE=29
.meas tran pCS_29 TRIG v(CS) VAL=0.9 RISE=29 TARG v(CS) VAL=0.9 RISE=30
.meas tran pCS_30 TRIG v(CS) VAL=0.9 RISE=30 TARG v(CS) VAL=0.9 RISE=31
.meas tran pCS_31 TRIG v(CS) VAL=0.9 RISE=31 TARG v(CS) VAL=0.9 RISE=32
.meas tran pCS_32 TRIG v(CS) VAL=0.9 RISE=32 TARG v(CS) VAL=0.9 RISE=33
.meas tran pCS_33 TRIG v(CS) VAL=0.9 RISE=33 TARG v(CS) VAL=0.9 RISE=34
.meas tran pCS_34 TRIG v(CS) VAL=0.9 RISE=34 TARG v(CS) VAL=0.9 RISE=35
.meas tran pCN_5 TRIG v(CN) VAL=0.9 RISE=5 TARG v(CN) VAL=0.9 RISE=6
.meas tran pCN_6 TRIG v(CN) VAL=0.9 RISE=6 TARG v(CN) VAL=0.9 RISE=7
.meas tran pCN_7 TRIG v(CN) VAL=0.9 RISE=7 TARG v(CN) VAL=0.9 RISE=8
.meas tran pCN_8 TRIG v(CN) VAL=0.9 RISE=8 TARG v(CN) VAL=0.9 RISE=9
.meas tran pCN_9 TRIG v(CN) VAL=0.9 RISE=9 TARG v(CN) VAL=0.9 RISE=10
.meas tran pCN_10 TRIG v(CN) VAL=0.9 RISE=10 TARG v(CN) VAL=0.9 RISE=11
.meas tran pCN_11 TRIG v(CN) VAL=0.9 RISE=11 TARG v(CN) VAL=0.9 RISE=12
.meas tran pCN_12 TRIG v(CN) VAL=0.9 RISE=12 TARG v(CN) VAL=0.9 RISE=13
.meas tran pCN_13 TRIG v(CN) VAL=0.9 RISE=13 TARG v(CN) VAL=0.9 RISE=14
.meas tran pCN_14 TRIG v(CN) VAL=0.9 RISE=14 TARG v(CN) VAL=0.9 RISE=15
.meas tran pCN_15 TRIG v(CN) VAL=0.9 RISE=15 TARG v(CN) VAL=0.9 RISE=16
.meas tran pCN_16 TRIG v(CN) VAL=0.9 RISE=16 TARG v(CN) VAL=0.9 RISE=17
.meas tran pCN_17 TRIG v(CN) VAL=0.9 RISE=17 TARG v(CN) VAL=0.9 RISE=18
.meas tran pCN_18 TRIG v(CN) VAL=0.9 RISE=18 TARG v(CN) VAL=0.9 RISE=19
.meas tran pCN_19 TRIG v(CN) VAL=0.9 RISE=19 TARG v(CN) VAL=0.9 RISE=20
.meas tran pCN_20 TRIG v(CN) VAL=0.9 RISE=20 TARG v(CN) VAL=0.9 RISE=21
.meas tran pCN_21 TRIG v(CN) VAL=0.9 RISE=21 TARG v(CN) VAL=0.9 RISE=22
.meas tran pCN_22 TRIG v(CN) VAL=0.9 RISE=22 TARG v(CN) VAL=0.9 RISE=23
.meas tran pCN_23 TRIG v(CN) VAL=0.9 RISE=23 TARG v(CN) VAL=0.9 RISE=24
.meas tran pCN_24 TRIG v(CN) VAL=0.9 RISE=24 TARG v(CN) VAL=0.9 RISE=25
.meas tran pCN_25 TRIG v(CN) VAL=0.9 RISE=25 TARG v(CN) VAL=0.9 RISE=26
.meas tran pCN_26 TRIG v(CN) VAL=0.9 RISE=26 TARG v(CN) VAL=0.9 RISE=27
.meas tran pCN_27 TRIG v(CN) VAL=0.9 RISE=27 TARG v(CN) VAL=0.9 RISE=28
.meas tran pCN_28 TRIG v(CN) VAL=0.9 RISE=28 TARG v(CN) VAL=0.9 RISE=29
.meas tran pCN_29 TRIG v(CN) VAL=0.9 RISE=29 TARG v(CN) VAL=0.9 RISE=30
.meas tran pCN_30 TRIG v(CN) VAL=0.9 RISE=30 TARG v(CN) VAL=0.9 RISE=31
.meas tran pCN_31 TRIG v(CN) VAL=0.9 RISE=31 TARG v(CN) VAL=0.9 RISE=32
.meas tran pCN_32 TRIG v(CN) VAL=0.9 RISE=32 TARG v(CN) VAL=0.9 RISE=33
.meas tran pCN_33 TRIG v(CN) VAL=0.9 RISE=33 TARG v(CN) VAL=0.9 RISE=34
.meas tran pCN_34 TRIG v(CN) VAL=0.9 RISE=34 TARG v(CN) VAL=0.9 RISE=35"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VQ}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VR}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VS}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VN}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=EN}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=CQ}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l13 lab=VQ}
C {devices/lab_pin.sym} 800 380 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 740 320 0 0 {name=l15 lab=EN}
C {devices/lab_pin.sym} 860 320 0 1 {name=l16 lab=CQ}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l17 lab=CR}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l19 lab=VR}
C {devices/lab_pin.sym} 0 700 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} -60 640 0 0 {name=l21 lab=EN}
C {devices/lab_pin.sym} 60 640 0 1 {name=l22 lab=CR}
C {devices/lab_pin.sym} 400 610 3 0 {name=l23 lab=CS}
C {devices/lab_pin.sym} 400 670 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l25 lab=VS}
C {devices/lab_pin.sym} 800 700 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 740 640 0 0 {name=l27 lab=EN}
C {devices/lab_pin.sym} 860 640 0 1 {name=l28 lab=CS}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l29 lab=CN}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 0 900 3 0 {name=l31 lab=VN}
C {devices/lab_pin.sym} 0 1020 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} -60 960 0 0 {name=l33 lab=EN}
C {devices/lab_pin.sym} 60 960 0 1 {name=l34 lab=CN}
