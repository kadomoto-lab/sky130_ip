v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=VCTRL}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=OUT}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_vco_cs stand-in: XSPICE controlled oscillator, f(VCTRL) table of the real VCO at tt 27 C
* temperature: the curve turns about ~0.95 V as the real one (f(0.6 V) -0.151 MHz/C, f(1.6 V) +0.285 MHz/C)
Bf fc 0 V = max(pwl(V(VCTRL,VSS), 0, 0.05067, 0.2, 0.05067, 0.4, 0.05082, 0.5, 0.05228, 0.6, 0.06092, 0.7, 0.08182, 0.8, 0.11072, 0.9, 0.1446, 1, 0.17788, 1.1, 0.214, 1.2, 0.2467, 1.3, 0.27289, 1.4, 0.28825, 1.5, 0.29708, 1.6, 0.3025, 1.7, 0.30606, 1.8, 0.30854) + 1e-3*(temper-27)*(-0.151+0.436*(max(V(VCTRL,VSS),0.6)-0.6)), 0.001)*(0.5+0.5*tanh((V(VDD,VSS)-0.9)/0.05))+1e-4
aosc fc od oscm
adac [od] [oa] dacm
BhOUT VDD OUT I = V(VDD,OUT)*(max(2*V(oa)-1,0)/300+1e-12)
BlOUT OUT VSS I = V(OUT,VSS)*(max(1-2*V(oa),0)/300+1e-12)
* supply current ~ f (0.655 uA/MHz: 100 uA at 145 MHz with the 20 fF test load, as the real VCO)
Bdd VDD VSS I = 0.655e-3*V(fc)*min(V(VDD,VSS)/1.8,1.2)
* r0: the node the testbenches set with .ic in the real ring
Rr0 r0 VSS 1e6
CO OUT VSS 2f
CC VCTRL VSS 5f
.model oscm d_osc(cntl_array=[0 1] freq_array=[0 1e9] duty_cycle=0.51 init_phase=0 rise_delay=1e-12 fall_delay=1e-12)
.model dacm dac_bridge(out_low=0 out_high=1 out_undef=0.5 input_load=1e-15 t_rise=40e-12 t_fall=40e-12)"}
