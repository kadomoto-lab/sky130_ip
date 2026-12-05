v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=CLK}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=INP}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=INN}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUTP}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=OUTN}
C {devices/iopin.sym} -160 180 0 0 {name=p7 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_comp_strongarm stand-in: the sign of INP - INN (static offset +0.08 mV) latched at the rising CLK edge
Bdv dv 0 V = V(INP,INN)-80e-6
Bcn cn 0 V = V(CLK,VSS)/max(V(VDD,VSS),0.2)
aadd [dv] [dd] adcd
aadc [cn] [cd] adcm
aff dd cd NULL NULL q qb dffc
adac [q qb] [qa qba] dacm
BhOUTP VDD OUTP I = V(VDD,OUTP)*(max(2*V(qa)-1,0)/300+1e-12)
BlOUTP OUTP VSS I = V(OUTP,VSS)*(max(1-2*V(qa),0)/300+1e-12)
BhOUTN VDD OUTN I = V(VDD,OUTN)*(max(2*V(qba)-1,0)/300+1e-12)
BlOUTN OUTN VSS I = V(OUTN,VSS)*(max(1-2*V(qba),0)/300+1e-12)
* supply: 78 fF switched per clock cycle (25 uW at 100 MHz, as the real latch)
Bpw VDD VSS I = 39e-15*abs(ddt(V(CLK,VSS)))
CIP INP VSS 5f
CIN INN VSS 5f
CCK CLK VSS 5f
.model adcd adc_bridge(in_low=-1e-7 in_high=1e-7 rise_delay=1e-12 fall_delay=1e-12)
.model adcm adc_bridge(in_low=0.49 in_high=0.51 rise_delay=1e-12 fall_delay=1e-12)
.model dffc d_dff(clk_delay=240e-12 set_delay=1e-12 reset_delay=1e-12 ic=0 rise_delay=1e-12 fall_delay=1e-12)
.model dacm dac_bridge(out_low=0 out_high=1 out_undef=0.5 input_load=1e-15 t_rise=190e-12 t_fall=30e-12)"}
