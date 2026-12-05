v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=REF}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=FB}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=UP}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=DN}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_pfd stand-in: tri-state PFD, two D = 1 flip-flops reset together (XSPICE)
Brn rn 0 V = V(REF,VSS)/max(V(VDD,VSS),0.2)
Bfn fn 0 V = V(FB,VSS)/max(V(VDD,VSS),0.2)
aadc [rn fn] [rd fd] adcm
apu one pum
aup one rd NULL rst upd NULL dffm
adn one fd NULL rst dnd NULL dffm
* reset: UP AND DN after 150 ps, plus the flip-flops' 80 ps reset delay: ~0.23 ns pulses (tt 27 C)
aand [upd dnd] rst andm
adac [upd dnd] [upa dna] dacm
BhUP VDD UP I = V(VDD,UP)*(max(2*V(upa)-1,0)/300+1e-12)
BlUP UP VSS I = V(UP,VSS)*(max(1-2*V(upa),0)/300+1e-12)
BhDN VDD DN I = V(VDD,DN)*(max(2*V(dna)-1,0)/300+1e-12)
BlDN DN VSS I = V(DN,VSS)*(max(1-2*V(dna),0)/300+1e-12)
CU UP VSS 5f
CD DN VSS 5f
.model adcm adc_bridge(in_low=0.49 in_high=0.51 rise_delay=1e-12 fall_delay=1e-12)
.model pum d_pullup(load=1e-15)
.model dffm d_dff(clk_delay=100e-12 set_delay=1e-12 reset_delay=80e-12 ic=0 rise_delay=1e-12 fall_delay=1e-12)
.model andm d_and(rise_delay=150e-12 fall_delay=50e-12 input_load=1e-15)
.model dacm dac_bridge(out_low=0 out_high=1 out_undef=0.5 input_load=1e-15 t_rise=50e-12 t_fall=50e-12)"}
