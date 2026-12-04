v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 400 0 0 0 {name=x0}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 800 0 0 0 {name=xr1}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 1200 0 0 0 {name=xr10}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 0 320 0 0 {name=xip}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 400 320 0 0 {name=xin}
C {devices/res.sym} 800 320 0 0 {name=RL1 value=1Meg m=1}
C {devices/res.sym} 1200 320 0 0 {name=RL10 value=10Meg m=1}
C {devices/isource.sym} 0 640 0 0 {name=Iip value=1u}
C {devices/isource.sym} 400 640 0 0 {name=Iin value=1u}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".dc temp -40 125 5
.meas dc m40 FIND v(V0) AT=-40
.meas dc m35 FIND v(V0) AT=-35
.meas dc m30 FIND v(V0) AT=-30
.meas dc m25 FIND v(V0) AT=-25
.meas dc m20 FIND v(V0) AT=-20
.meas dc m15 FIND v(V0) AT=-15
.meas dc m10 FIND v(V0) AT=-10
.meas dc m5 FIND v(V0) AT=-5
.meas dc p0 FIND v(V0) AT=0
.meas dc p5 FIND v(V0) AT=5
.meas dc p10 FIND v(V0) AT=10
.meas dc p15 FIND v(V0) AT=15
.meas dc p20 FIND v(V0) AT=20
.meas dc p25 FIND v(V0) AT=25
.meas dc p27 FIND v(V0) AT=27
.meas dc p30 FIND v(V0) AT=30
.meas dc p35 FIND v(V0) AT=35
.meas dc p40 FIND v(V0) AT=40
.meas dc p45 FIND v(V0) AT=45
.meas dc p50 FIND v(V0) AT=50
.meas dc p55 FIND v(V0) AT=55
.meas dc p60 FIND v(V0) AT=60
.meas dc p65 FIND v(V0) AT=65
.meas dc p70 FIND v(V0) AT=70
.meas dc p75 FIND v(V0) AT=75
.meas dc p80 FIND v(V0) AT=80
.meas dc p85 FIND v(V0) AT=85
.meas dc p90 FIND v(V0) AT=90
.meas dc p95 FIND v(V0) AT=95
.meas dc p100 FIND v(V0) AT=100
.meas dc p105 FIND v(V0) AT=105
.meas dc p110 FIND v(V0) AT=110
.meas dc p115 FIND v(V0) AT=115
.meas dc p120 FIND v(V0) AT=120
.meas dc p125 FIND v(V0) AT=125
.meas dc r1_m40 FIND v(VR1) AT=-40
.meas dc r1_p27 FIND v(VR1) AT=27
.meas dc r1_p125 FIND v(VR1) AT=125
.meas dc r10_m40 FIND v(VR10) AT=-40
.meas dc r10_p27 FIND v(VR10) AT=27
.meas dc r10_p125 FIND v(VR10) AT=125
.meas dc ip_m40 FIND v(VIP) AT=-40
.meas dc ip_p27 FIND v(VIP) AT=27
.meas dc ip_p125 FIND v(VIP) AT=125
.meas dc in_m40 FIND v(VIN) AT=-40
.meas dc in_p27 FIND v(VIN) AT=27
.meas dc in_p125 FIND v(VIN) AT=125"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -60 3 0 {name=l3 lab=VDD}
C {devices/lab_pin.sym} 400 60 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 470 0 0 1 {name=l5 lab=V0}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l6 lab=VDD}
C {devices/lab_pin.sym} 800 60 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 870 0 0 1 {name=l8 lab=VR1}
C {devices/lab_pin.sym} 1200 -60 3 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} 1200 60 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 1270 0 0 1 {name=l11 lab=VR10}
C {devices/lab_pin.sym} 0 260 3 0 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 0 380 1 0 {name=l13 lab=0}
C {devices/lab_pin.sym} 70 320 0 1 {name=l14 lab=VIP}
C {devices/lab_pin.sym} 400 260 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 400 380 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 470 320 0 1 {name=l17 lab=VIN}
C {devices/lab_pin.sym} 800 290 3 0 {name=l18 lab=VR1}
C {devices/lab_pin.sym} 800 350 1 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l20 lab=VR10}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 0 670 1 0 {name=l23 lab=VIP}
C {devices/lab_pin.sym} 400 610 3 0 {name=l24 lab=VIN}
C {devices/lab_pin.sym} 400 670 1 0 {name=l25 lab=0}
