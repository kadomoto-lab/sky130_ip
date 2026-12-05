v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=CLK}
C {devices/res.sym} 0 0 0 0 {name=RT value=311k m=1}
C {devices/capa.sym} 400 0 0 0 {name=CT value=2p m=1}
C {devices/code_shown.sym} 0 640 0 0 {name=beh
only_toplevel=false
value="* ana_relax_osc stand-in: the same RC relaxation with ideal comparator / thresholds 0.6 / 0.4 VDD
* RT (instance) charges CT (instance) from rm = VDD (q = 1) or 0; vc is the RC node of the real cell
Bea ea 0 V = (0.5+0.5*tanh((V(EN,VSS)-0.5*V(VDD,VSS))/0.05))
* the thresholds follow VDD through a 0.5 us low-pass, as the real ladder's filter
Cvf vf 0 1p
Bvf 0 vf I = 1p*(V(VDD,VSS)-V(vf))/0.5u
Btq tq 0 V = V(ea)*(0.5+0.5*tanh(((0.4+0.2*V(q))*V(vf)-V(vc,VSS))/0.002))
Cq q 0 1p
Bq 0 q I = 1p*(V(tq)-V(q))/3n
Brm rm VSS V = V(VDD,VSS)*V(q)
BhCLK VDD CLK I = V(VDD,CLK)*(max(2*V(q)-1,0)/500+1e-12)
BlCLK CLK VSS I = V(CLK,VSS)*(max(1-2*V(q),0)/500+1e-12)
Bdd VDD VSS I = 19.2e-6*V(ea)*V(VDD,VSS)/1.8+1.5e-9"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=rm}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=vc}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=vc}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=VSS}
