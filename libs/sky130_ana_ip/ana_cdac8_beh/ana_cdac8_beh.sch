v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VREFP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=VIN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=SAMPLE}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=D0}
C {devices/ipin.sym} -300 150 0 0 {name=p6 lab=D1}
C {devices/ipin.sym} -300 180 0 0 {name=p7 lab=D2}
C {devices/ipin.sym} -300 210 0 0 {name=p8 lab=D3}
C {devices/ipin.sym} -300 240 0 0 {name=p9 lab=D4}
C {devices/ipin.sym} -300 270 0 0 {name=p10 lab=D5}
C {devices/ipin.sym} -300 300 0 0 {name=p11 lab=D6}
C {devices/ipin.sym} -300 330 0 0 {name=p12 lab=D7}
C {devices/iopin.sym} -160 360 0 0 {name=p13 lab=TOP}
C {devices/iopin.sym} -160 390 0 0 {name=p14 lab=VREFN}
C {devices/iopin.sym} -160 420 0 0 {name=p15 lab=VSS}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_cdac8 stand-in: the same charge redistribution with ideal switches (no transistors)
Bss ss 0 V = (0.5+0.5*tanh((V(SAMPLE,VSS)-0.5*V(VDD,VSS))/0.03))
* bootstrapped sample switch: 150 Ohm at 27 C (114 .. 195 Ohm over -40 .. 125 C, as the real switch)
Bsw VIN TOP I = V(VIN,TOP)*(V(ss)/(150*(1+0.0028*(temper-27)))+1e-12)
* hold pedestal: 4 fF from a node that falls after the switch opened (-1.4 mV, as the real switch)
Bgi gi VSS V = V(VDD,VSS)*(0.5+0.5*tanh((V(SAMPLE,VSS)-0.35*V(VDD,VSS))/0.03))
Cinj gi TOP 4f
* top-plate parasitic (0.5 unit): 1 LSB = 7.04 mV at VREF 1.8 V, as the real DAC
Cpar TOP VSS 10f
Bs0 s0 0 V = (0.5+0.5*tanh((V(D0,VSS)-0.5*V(VDD,VSS))/0.03))
Bp0 VREFP b0 I = V(VREFP,b0)*((1-V(s0))*0.0001+1e-12)
Bn0 VREFN b0 I = V(VREFN,b0)*(V(s0)*0.0001+1e-12)
C0 b0 TOP 20f
CD0 D0 VSS 3f
Bs1 s1 0 V = (0.5+0.5*tanh((V(D1,VSS)-0.5*V(VDD,VSS))/0.03))
Bp1 VREFP b1 I = V(VREFP,b1)*((1-V(s1))*0.0002+1e-12)
Bn1 VREFN b1 I = V(VREFN,b1)*(V(s1)*0.0002+1e-12)
C1 b1 TOP 40f
CD1 D1 VSS 3f
Bs2 s2 0 V = (0.5+0.5*tanh((V(D2,VSS)-0.5*V(VDD,VSS))/0.03))
Bp2 VREFP b2 I = V(VREFP,b2)*((1-V(s2))*0.0004+1e-12)
Bn2 VREFN b2 I = V(VREFN,b2)*(V(s2)*0.0004+1e-12)
C2 b2 TOP 80f
CD2 D2 VSS 3f
Bs3 s3 0 V = (0.5+0.5*tanh((V(D3,VSS)-0.5*V(VDD,VSS))/0.03))
Bp3 VREFP b3 I = V(VREFP,b3)*((1-V(s3))*0.0008+1e-12)
Bn3 VREFN b3 I = V(VREFN,b3)*(V(s3)*0.0008+1e-12)
C3 b3 TOP 160f
CD3 D3 VSS 3f
Bs4 s4 0 V = (0.5+0.5*tanh((V(D4,VSS)-0.5*V(VDD,VSS))/0.03))
Bp4 VREFP b4 I = V(VREFP,b4)*((1-V(s4))*0.0016+1e-12)
Bn4 VREFN b4 I = V(VREFN,b4)*(V(s4)*0.0016+1e-12)
C4 b4 TOP 320f
CD4 D4 VSS 3f
Bs5 s5 0 V = (0.5+0.5*tanh((V(D5,VSS)-0.5*V(VDD,VSS))/0.03))
Bp5 VREFP b5 I = V(VREFP,b5)*((1-V(s5))*0.0032+1e-12)
Bn5 VREFN b5 I = V(VREFN,b5)*(V(s5)*0.0032+1e-12)
C5 b5 TOP 640f
CD5 D5 VSS 3f
Bs6 s6 0 V = (0.5+0.5*tanh((V(D6,VSS)-0.5*V(VDD,VSS))/0.03))
Bp6 VREFP b6 I = V(VREFP,b6)*((1-V(s6))*0.0064+1e-12)
Bn6 VREFN b6 I = V(VREFN,b6)*(V(s6)*0.0064+1e-12)
C6 b6 TOP 1280f
CD6 D6 VSS 3f
Bs7 s7 0 V = (0.5+0.5*tanh((V(D7,VSS)-0.5*V(VDD,VSS))/0.03))
Bp7 VREFP b7 I = V(VREFP,b7)*((1-V(s7))*0.0128+1e-12)
Bn7 VREFN b7 I = V(VREFN,b7)*(V(s7)*0.0128+1e-12)
C7 b7 TOP 2560f
CD7 D7 VSS 3f"}
