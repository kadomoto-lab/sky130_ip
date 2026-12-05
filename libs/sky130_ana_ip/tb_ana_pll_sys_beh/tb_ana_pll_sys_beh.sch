v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value="PWL(0 0 10n 0 110n 1.8)" savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vref value="PULSE(0 1.8 205n 100p 100p 50n 100n)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vrst value="PWL(0 0 150n 0 151n 1.8)" savecurrent=false}
C {devices/isource.sym} 1200 0 0 0 {name=Ib value=10u}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 0 320 0 0 {name=xpfd}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 400 320 0 0 {name=xcp}
C {devices/capa.sym} 800 320 0 0 {name=C2 value=2p m=1}
C {devices/res.sym} 1200 320 0 0 {name=R1 value=20k m=1}
C {devices/capa.sym} 0 640 0 0 {name=C1 value=40p m=1}
C {devices/res.sym} 400 640 0 0 {name=R3 value=10k m=1}
C {devices/capa.sym} 800 640 0 0 {name=C3 value=0.5p m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1200 640 0 0 {name=xvco}
C {devices/capa.sym} 0 960 0 0 {name=CO value=10f m=1}
C {devices/code_shown.sym} 0 1600 0 0 {name=s1
only_toplevel=false
value="* ideal /16 divider (XSPICE): OUT -> dclk, 4 ripple toggle flops, dq3 -> FB
aadc [OUT RSTB] [dclk drstb] adcb
ainv drstb drst dinv
apu dhi dpu
atf0 dhi dclk NULL drst dq0 dqb0 dtff
atf1 dhi dqb0 NULL drst dq1 dqb1 dtff
atf2 dhi dqb1 NULL drst dq2 dqb2 dtff
atf3 dhi dqb2 NULL drst dq3 dqb3 dtff
adac [dq3] [FB] dacb
.model adcb adc_bridge(in_low=0.8 in_high=1.0)
.model dinv d_inverter(rise_delay=10p fall_delay=10p)
.model dpu d_pullup
.model dtff d_tff(clk_delay=50p set_delay=50p reset_delay=50p rise_delay=10p fall_delay=10p)
.model dacb dac_bridge(out_low=0 out_high=1.8 t_rise=100p t_fall=100p)
.tran 50p 12u
* loop filter: C2 = 2p (VCP-gnd), R1 = 20k + C1 = 40p (VCP-gnd), R3 = 10k + C3 = 0.5p (to VCTRL)
* Icp 20 uA, N 16, Kvco 246..328 MHz/V at 160 MHz: fc 0.9..1.2 MHz, PM 59..61 deg, closed-loop -3 dB 1.4..1.9 MHz
* locked window 11..12 us: output frequency (150 VCO periods), VCTRL ripple, static phase error
.meas tran t1 WHEN v(OUT)=0.9 TD=11u RISE=1
.meas tran t2 WHEN v(OUT)=0.9 TD=11u RISE=151
.meas tran fout param='150/(t2-t1)'
.meas tran vcmax MAX v(VCTRL) FROM=11u TO=12u
.meas tran vcmin MIN v(VCTRL) FROM=11u TO=12u
.meas tran vcavg AVG v(VCTRL) FROM=11u TO=12u
.meas tran vcpp param='vcmax-vcmin'
* static phase error: FB rising edge - REF rising edge (positive: FB lags), mean of 5 cycles
.meas tran tr1 WHEN v(REF)=0.9 TD=11.45u RISE=1
.meas tran tr5 WHEN v(REF)=0.9 TD=11.45u RISE=5
.meas tran tf1 WHEN v(FB)=0.9 TD=11.45u RISE=1
.meas tran tf5 WHEN v(FB)=0.9 TD=11.45u RISE=5
.meas tran tpe param='(tf1+tf5-tr1-tr5)/2'
* lock: VCTRL within 5 mV (~1.5 MHz, 1 %) of its final value from this time on
.meas tran vcfin AVG v(VCTRL) FROM=11u TO=12u
.meas tran wup TRIG v(UP) VAL=0.9 TD=11.5u RISE=1 TARG v(UP) VAL=0.9 TD=11.5u FALL=1
.meas tran wdn TRIG v(DN) VAL=0.9 TD=11.5u RISE=1 TARG v(DN) VAL=0.9 TD=11.5u FALL=1
.meas tran idd AVG i(Vdd) FROM=11u TO=12u
"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=REF}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=RSTB}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=IBIAS}
C {devices/lab_pin.sym} 0 260 3 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} -60 310 0 0 {name=l10 lab=REF}
C {devices/lab_pin.sym} -60 330 0 0 {name=l11 lab=FB}
C {devices/lab_pin.sym} 60 310 0 1 {name=l12 lab=UP}
C {devices/lab_pin.sym} 60 330 0 1 {name=l13 lab=DN}
C {devices/lab_pin.sym} 0 380 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 260 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 330 300 0 0 {name=l16 lab=UP}
C {devices/lab_pin.sym} 330 320 0 0 {name=l17 lab=DN}
C {devices/lab_pin.sym} 330 340 0 0 {name=l18 lab=IBIAS}
C {devices/lab_pin.sym} 470 320 0 1 {name=l19 lab=VCP}
C {devices/lab_pin.sym} 400 380 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l21 lab=VCP}
C {devices/lab_pin.sym} 800 350 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l23 lab=VCP}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l24 lab=VZ}
C {devices/lab_pin.sym} 0 610 3 0 {name=l25 lab=VZ}
C {devices/lab_pin.sym} 0 670 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l27 lab=VCP}
C {devices/lab_pin.sym} 400 670 1 0 {name=l28 lab=VCTRL}
C {devices/lab_pin.sym} 800 610 3 0 {name=l29 lab=VCTRL}
C {devices/lab_pin.sym} 800 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 1200 580 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 1130 640 0 0 {name=l32 lab=VCTRL}
C {devices/lab_pin.sym} 1270 640 0 1 {name=l33 lab=OUT}
C {devices/lab_pin.sym} 1200 700 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l35 lab=OUT}
C {devices/lab_pin.sym} 0 990 1 0 {name=l36 lab=0}
