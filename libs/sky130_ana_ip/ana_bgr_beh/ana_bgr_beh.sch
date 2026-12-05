v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=VREF}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_bgr stand-in: 1.149 V at 27 C (tt), parabolic TC (-2.3 mV at -40 / 125 C), 1.1 mV/V line
Bvg vg VSS V = 1.1492-3.4e-7*(temper-42)*(temper-42)+0.0011*(V(VDD,VSS)-1.8)
* on a supply ramp it follows VDD - 0.115 V until the reference is reached; nothing below ~1 V
Bvr vr VSS V = 0.5*(V(vg,VSS)+V(VDD,VSS)-0.115-sqrt((V(vg,VSS)-V(VDD,VSS)+0.115)*(V(vg,VSS)-V(VDD,VSS)+0.115)+1e-4))*(0.5+0.5*tanh((V(VDD,VSS)-1.0)/0.04))
* output resistance ~100 kOhm (R2), supply coupling for the PSRR at 100 kHz (-51 dB)
Rout vr VREF 100k
Cps VDD VREF 0.045p
Bdd VDD VSS I = 16.7e-6*(1+0.05*(V(VDD,VSS)-1.8))*(0.5+0.5*tanh((V(VDD,VSS)-1.0)/0.05))"}
