v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=VBN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=VBP}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=IOUT_N0}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=IOUT_N1}
C {devices/opin.sym} -160 180 0 0 {name=p7 lab=IOUT_P0}
C {devices/opin.sym} -160 210 0 0 {name=p8 lab=IOUT_P1}
C {devices/vsource.sym} 0 0 0 0 {name=Vk value=1 savecurrent=false}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=MVBN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=4 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=MVBP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=8 L=4 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/code_shown.sym} 0 960 0 0 {name=beh
only_toplevel=false
value="* ana_ibias_bmr stand-in: the reference current as a function of temperature, supply and start-up
* (tt: 6.82 / 8.47 / 10.71 uA at -40 / 27 / 125 C, +3.3 % from VDD 1.6 to 2.0 V, starts at VDD ~1.35 V),
* times V(k) (instance Vk, value 1: vary it with conditions for the resistor spread, 0.65 .. 1.75)
Bir iref 0 V = 1e-6*(7.81909714+0.0244720756*temper-1.07588218e-5*temper*temper)*V(k,VSS)*(1+0.081*(V(VDD,VSS)-1.8))*(0.5+0.5*tanh((V(VDD,VSS)-1.34)/0.03))
* VBN / VBP: the reference current through diodes of the real mirror sizes (nfet 8/4, pfet 8/4 x 2)
Bvn VDD VBN I = V(iref)
Bvp VBP VSS I = V(iref)
Bn0 IOUT_N0 VSS I = 1.0065*V(iref)*tanh(max(V(IOUT_N0,VSS),0)/0.1)*(1+0.01*(V(IOUT_N0,VSS)-0.9))
Bn1 IOUT_N1 VSS I = 1.0065*V(iref)*tanh(max(V(IOUT_N1,VSS),0)/0.1)*(1+0.01*(V(IOUT_N1,VSS)-0.9))
Bp0 VDD IOUT_P0 I = 0.9987*V(iref)*tanh(max(V(VDD,IOUT_P0),0)/0.1)*(1+0.01*(V(VDD,IOUT_P0)-0.9))
Bp1 VDD IOUT_P1 I = 0.9987*V(iref)*tanh(max(V(VDD,IOUT_P1),0)/0.1)*(1+0.01*(V(VDD,IOUT_P1)-0.9))
Rk k VSS 1e9"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=k}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l3 lab=VBN}
C {devices/lab_pin.sym} 380 0 0 0 {name=l4 lab=VBN}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l6 lab=VSS}
C {devices/lab_pin.sym} 20 350 1 0 {name=l7 lab=VBP}
C {devices/lab_pin.sym} -20 320 0 0 {name=l8 lab=VBP}
C {devices/lab_pin.sym} 20 290 3 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l10 lab=VDD}
