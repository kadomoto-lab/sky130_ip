v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=RST_N}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_por stand-in: detector with hysteresis (release at VDD 1.446 V, brown-out at 1.273 V, tt 27 C)
Bdet det 0 V = (0.5+0.5*tanh((V(VDD,VSS)-1.446+0.173*V(h))/0.004))
Ch h 0 1p
Bh 0 h I = 1p*(V(det)-V(h))/10n
* delay: c charges with tau while detected (release 11.4 us at 27 C, 12.7 / 10.0 us at -40 / 125 C)
* and discharges in ~50 ns otherwise (a brown-out or an outage gives a full delay again)
Cc c 0 1p
Bc 0 c I = 1p*(V(h)*(1-V(c))/((11.72e-6-0.01667e-6*(temper-27))/0.6931)-(1-V(h))*V(c)/50n)
Bq q 0 V = (0.5+0.5*tanh((V(c)-0.5)/0.03))
BhRST_N VDD RST_N I = V(VDD,RST_N)*(max(2*V(q)-1,0)/1000+1e-12)
BlRST_N RST_N VSS I = V(RST_N,VSS)*(max(1-2*V(q),0)/1000+1e-12)
Bdd VDD VSS I = 3.1e-6*V(VDD,VSS)/1.8"}
