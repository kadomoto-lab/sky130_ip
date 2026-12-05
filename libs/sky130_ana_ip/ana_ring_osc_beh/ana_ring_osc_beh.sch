v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=OUT}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_ring_osc stand-in: 417 MHz at 1.8 V 27 C (447 / 385 MHz at -40 / 125 C, tt), 55 % duty
Bf fc 0 V = 1e-3*(428.284418-0.433843676*temper+7.26146632e-4*temper*temper)*max(V(VDD,VSS)-0.5,0)/1.3+1e-4
aosc fc od oscm
Benn enn 0 V = V(EN,VSS)/max(V(VDD,VSS),0.2)
aadc [enn] [ed] adcm
aand [od ed] q andm
adac [q] [qa] dacm
BhOUT VDD OUT I = V(VDD,OUT)*(max(2*V(qa)-1,0)/400+1e-12)
BlOUT OUT VSS I = V(OUT,VSS)*(max(1-2*V(qa),0)/400+1e-12)
Bea ea 0 V = (0.5+0.5*tanh((V(EN,VSS)-0.5*V(VDD,VSS))/0.05))
* internal supply current ~ f (107 uA at 417 MHz; the load current comes through the output)
Bdd VDD VSS I = 107e-6*V(ea)*V(fc)/0.417*pow(V(VDD,VSS)/1.8,2)+1.3e-9
.model oscm d_osc(cntl_array=[0 1] freq_array=[0 1e9] duty_cycle=0.553 init_phase=0 rise_delay=1e-12 fall_delay=1e-12)
.model adcm adc_bridge(in_low=0.49 in_high=0.51 rise_delay=1e-12 fall_delay=1e-12)
.model andm d_and(rise_delay=1e-12 fall_delay=1e-12)
.model dacm dac_bridge(out_low=0 out_high=1 out_undef=0.5 input_load=1e-15 t_rise=40e-12 t_fall=40e-12)"}
