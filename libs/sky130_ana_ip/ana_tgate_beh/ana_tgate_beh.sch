v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=A}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=B}
C {devices/iopin.sym} -160 120 0 0 {name=p5 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_tgate stand-in: a conductance between A and B switched by EN at VDD / 2
Bten ten 0 V = (0.5+0.5*tanh((V(EN,VSS)-0.5*V(VDD,VSS))/0.05))
* on: 590 Ohm (the real switch's mid-rail peak at tt 27 C; lower towards the rails)
* off: the LVT switch's subthreshold leakage, fitted to tb_ana_tgate_off at tt -40 / 27 / 125 C
*      (3.4 pA / 1.0 nA / 0.24 uA with 1.8 V across), saturating above ~0.1 V across
Bsw A B I = V(A,B)*V(ten)/590 + (1-V(ten))*exp(-22.8214+0.0826445*temper-1.75954e-4*temper*temper)*tanh(V(A,B)/0.05) + 1e-12*V(A,B)
CA A VSS 10f
CB B VSS 10f
CE EN VSS 2f"}
