v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=UP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=DN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUT}
C {devices/iopin.sym} -160 150 0 0 {name=p6 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_cp stand-in: UP sources, DN sinks 1.97 x the bias current; compliance ~0.15 V from each rail
* IBIAS: an nMOS-diode-like input (0.85 V at 10 uA, as the real pin at tt 27 C)
Bib IBIAS VSS I = (111e-6*pow(max(V(IBIAS,VSS)-0.55,0),2)) + 1e-12*V(IBIAS,VSS)
Bsu su 0 V = (0.5+0.5*tanh((V(UP,VSS)-0.5*V(VDD,VSS))/0.05))
Bsd sd 0 V = (0.5+0.5*tanh((V(DN,VSS)-0.5*V(VDD,VSS))/0.05))
Bup VDD OUT I = 1.97*(111e-6*pow(max(V(IBIAS,VSS)-0.55,0),2))*V(su)*tanh(max(V(VDD,OUT),0)/0.15)
Bdn OUT VSS I = 1.97*(111e-6*pow(max(V(IBIAS,VSS)-0.55,0),2))*V(sd)*tanh(max(V(OUT,VSS),0)/0.15)
* the always-on sources, replica buffer and bias: ~70 uA at IBIAS 10 uA
Bdd VDD VSS I = 5*(111e-6*pow(max(V(IBIAS,VSS)-0.55,0),2))
Rlk OUT VSS 1e13
CO OUT VSS 50f
CU UP VSS 3f
CDN DN VSS 3f"}
