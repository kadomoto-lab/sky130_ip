v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value="PWL(0 0 50u 0.9 50.05u 1.8 51u 1.8 51.05u 0.918 85u 1.53 85.05u 1.0 87u 1.0 87.05u 1.566 100u 1.8 300u 1.8 300.05u 1.2 300.2u 1.2 300.25u 1.8 400u 1.8 400.05u 0.9 402u 0.9 402.05u 1.8 700u 1.8)" savecurrent=false}
C {sky130_ana_ip/ana_por/ana_por.sym} 400 0 0 0 {name=X1}
C {devices/capa.sym} 0 320 0 0 {name=CR value=100f m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim only_toplevel=false value=".tran 10n 700u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -60 3 0 {name=l3 lab=vdd}
C {devices/lab_pin.sym} 400 60 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 470 0 0 1 {name=l5 lab=rst_n}
C {devices/lab_pin.sym} 0 290 3 0 {name=l6 lab=rst_n}
C {devices/lab_pin.sym} 0 350 1 0 {name=l7 lab=0}
