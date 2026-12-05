v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VIN}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=VREF}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=VSENSE}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=VOUT}
C {devices/code_shown.sym} 0 320 0 0 {name=beh
only_toplevel=false
value="* ana_ldo stand-in: a three-pole loop macro-model with the real cell's protection behaviour (tt 27 C)
* IBIAS: an nMOS-diode-like input (~1.0 V at 5 uA); bias OK above ~2.5 uA (and VIN above ~1.5 V)
Bib IBIAS VSS I = 31.25e-6*pow(max(V(IBIAS,VSS)-0.6,0),2)+1e-12*V(IBIAS,VSS)
Bibv ibv 0 V = 31.25e-6*pow(max(V(IBIAS,VSS)-0.6,0),2)
Ben en 0 V = (0.5+0.5*tanh((V(ibv)-2.5e-6)/0.4e-6))*(0.5+0.5*tanh((V(VIN,VSS)-1.5)/0.1))
* feedback divider (11 x 40 kOhm from VSENSE, tap fb at 7/11, as the real cell)
Rd1 VSENSE fb 160k
Rd2 fb VSS 280k
* soft start: 1.2 uA into 10 pF once biased (VOUT ramps in ~10 us), emptied without bias
Css ss VSS 10p
Bssc VIN ss I = 1.2e-6*V(en)*tanh(max(V(VIN,ss),0)/0.1)
Bssd ss VSS I = (1-V(en))*V(ss,VSS)/100k
* the loop follows min(VREF, ss); 2.2 mV/V of VIN on the reference (3.5 mV/V line regulation, PSRR ~-49 dB)
Bre re 0 V = 0.5*(V(VREF,VSS)+V(ss,VSS)-sqrt(pow(V(VREF,ss),2)+1e-6))+0.0022*(V(VIN,VSS)-3.3)
* error amplifier: 10 uS into 1.48 GOhm || 1 pF (79.5 dB loop gain, ~1 MHz unity gain), clamped to 0 .. VIN
Bea VSS ea I = 2e-6*tanh(5*(V(re)-V(fb,VSS)))
Rea ea VSS 1.48e9
Cea ea VSS 1p
Bcl ea VSS I = 1e-3*(max(V(ea,VIN),0)-max(-V(ea,VSS),0))+(1-V(en))*V(ea,VSS)*1e-4
* follower pole (~8 MHz)
Ref ea ef 10k
Cef ef VSS 2p
* pass device: 0.04 S from ef to VOUT (25 Ohm open-loop: the load-step undershoot), sources only, current limit 52.6 mA at VOUT = 0 (45 mA at 1.8 V),
* scaled with IBIAS; nothing without bias
Bps VIN VOUT I = V(en)*tanh(max(V(VIN,VOUT),0)/0.2)*0.5*(max(0.04*V(ef,VOUT),0)+(0.0526-0.0039*V(VOUT,VSS))*V(ibv)/5e-6-sqrt(pow(max(0.04*V(ef,VOUT),0)-(0.0526-0.0039*V(VOUT,VSS))*V(ibv)/5e-6,2)+1e-8))
* the internal minimum load (bleed, 160 uA) and the quiescent current of the amplifiers and bias (VIN)
Bbl VOUT VSS I = 160e-6*V(en)*tanh(max(V(VOUT,VSS),0)/0.1)
Bq VIN VSS I = 73e-6*V(en)+5e-9*V(VIN,VSS)"}
