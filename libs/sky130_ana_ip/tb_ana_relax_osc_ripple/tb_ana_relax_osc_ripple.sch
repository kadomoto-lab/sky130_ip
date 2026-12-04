v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_relax_osc/ana_relax_osc.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value="SIN(1.8 0.05 1.1Meg)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Ven value="PWL(0 0 0.5u 0 0.501u 1.75)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL value=100f m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 1n 22u
.meas tran p8 TRIG v(clk) VAL=0.9 RISE=8 TARG v(clk) VAL=0.9 RISE=9
.meas tran p9 TRIG v(clk) VAL=0.9 RISE=9 TARG v(clk) VAL=0.9 RISE=10
.meas tran p10 TRIG v(clk) VAL=0.9 RISE=10 TARG v(clk) VAL=0.9 RISE=11
.meas tran p11 TRIG v(clk) VAL=0.9 RISE=11 TARG v(clk) VAL=0.9 RISE=12
.meas tran p12 TRIG v(clk) VAL=0.9 RISE=12 TARG v(clk) VAL=0.9 RISE=13
.meas tran p13 TRIG v(clk) VAL=0.9 RISE=13 TARG v(clk) VAL=0.9 RISE=14
.meas tran p14 TRIG v(clk) VAL=0.9 RISE=14 TARG v(clk) VAL=0.9 RISE=15
.meas tran p15 TRIG v(clk) VAL=0.9 RISE=15 TARG v(clk) VAL=0.9 RISE=16
.meas tran p16 TRIG v(clk) VAL=0.9 RISE=16 TARG v(clk) VAL=0.9 RISE=17
.meas tran p17 TRIG v(clk) VAL=0.9 RISE=17 TARG v(clk) VAL=0.9 RISE=18
.meas tran p18 TRIG v(clk) VAL=0.9 RISE=18 TARG v(clk) VAL=0.9 RISE=19
.meas tran p19 TRIG v(clk) VAL=0.9 RISE=19 TARG v(clk) VAL=0.9 RISE=20
.meas tran p20 TRIG v(clk) VAL=0.9 RISE=20 TARG v(clk) VAL=0.9 RISE=21
.meas tran p21 TRIG v(clk) VAL=0.9 RISE=21 TARG v(clk) VAL=0.9 RISE=22
.meas tran p22 TRIG v(clk) VAL=0.9 RISE=22 TARG v(clk) VAL=0.9 RISE=23
.meas tran p23 TRIG v(clk) VAL=0.9 RISE=23 TARG v(clk) VAL=0.9 RISE=24
.meas tran p24 TRIG v(clk) VAL=0.9 RISE=24 TARG v(clk) VAL=0.9 RISE=25
.meas tran p25 TRIG v(clk) VAL=0.9 RISE=25 TARG v(clk) VAL=0.9 RISE=26
.meas tran p26 TRIG v(clk) VAL=0.9 RISE=26 TARG v(clk) VAL=0.9 RISE=27
.meas tran p27 TRIG v(clk) VAL=0.9 RISE=27 TARG v(clk) VAL=0.9 RISE=28
.meas tran p28 TRIG v(clk) VAL=0.9 RISE=28 TARG v(clk) VAL=0.9 RISE=29
.meas tran p29 TRIG v(clk) VAL=0.9 RISE=29 TARG v(clk) VAL=0.9 RISE=30
.meas tran p30 TRIG v(clk) VAL=0.9 RISE=30 TARG v(clk) VAL=0.9 RISE=31
.meas tran p31 TRIG v(clk) VAL=0.9 RISE=31 TARG v(clk) VAL=0.9 RISE=32
.meas tran p32 TRIG v(clk) VAL=0.9 RISE=32 TARG v(clk) VAL=0.9 RISE=33
.meas tran p33 TRIG v(clk) VAL=0.9 RISE=33 TARG v(clk) VAL=0.9 RISE=34
.meas tran p34 TRIG v(clk) VAL=0.9 RISE=34 TARG v(clk) VAL=0.9 RISE=35
.meas tran p35 TRIG v(clk) VAL=0.9 RISE=35 TARG v(clk) VAL=0.9 RISE=36
.meas tran p36 TRIG v(clk) VAL=0.9 RISE=36 TARG v(clk) VAL=0.9 RISE=37
.meas tran p37 TRIG v(clk) VAL=0.9 RISE=37 TARG v(clk) VAL=0.9 RISE=38"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -60 0 0 0 {name=l3 lab=en}
C {devices/lab_pin.sym} 60 0 0 1 {name=l4 lab=clk}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l5 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=en}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=clk}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
