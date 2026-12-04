v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vclk value="PULSE(0 1.8 10n 0.1n 0.1n 9.8n 20n)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vcm value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vdp value="PWL(0 -15m 4u 15m 8u -15m)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CP value=10f m=1}
C {devices/capa.sym} 800 320 0 0 {name=CN value=10f m=1}
C {sky130_ana_ip/ana_comp_strongarm/ana_comp_strongarm.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 50p 8u
.save all
.meas tran vth_r FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 RISE=1 TD=60n
.meas tran vth_f FIND par('v(INP)-v(INN)') WHEN v(OUTP)=0.9 FALL=1 TD=4u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=CLK}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=INN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=INP}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=INN}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=OUTP}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=OUTN}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} -60 620 0 0 {name=l14 lab=CLK}
C {devices/lab_pin.sym} -60 640 0 0 {name=l15 lab=INP}
C {devices/lab_pin.sym} -60 660 0 0 {name=l16 lab=INN}
C {devices/lab_pin.sym} 60 630 0 1 {name=l17 lab=OUTP}
C {devices/lab_pin.sym} 60 650 0 1 {name=l18 lab=OUTN}
C {devices/lab_pin.sym} 0 700 1 0 {name=l19 lab=0}
