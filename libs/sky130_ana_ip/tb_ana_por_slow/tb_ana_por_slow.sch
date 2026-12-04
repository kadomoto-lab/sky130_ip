v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_por/ana_por.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value="PWL(0 0 2m 1.8 3m 1.8 3.1m 1.0 3.3m 1.0 3.4m 1.8 4m 1.8)" savecurrent=false}
C {devices/capa.sym} 800 0 0 0 {name=CL value=100f m=1}
C {devices/res.sym} 0 320 0 0 {name=RH1 value=1Meg m=1}
C {devices/res.sym} 400 320 0 0 {name=RH2 value=1Meg m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 200n 4m
.meas tran trel WHEN v(rst_n)=v(vh) RISE=1 TD=0.67m
.meas tran vrel FIND v(vdd) WHEN v(rst_n)=v(vh) RISE=1 TD=0.67m
.meas tran vfall FIND v(vdd) WHEN v(rst_n)=v(vh) FALL=1 TD=2.5m
.meas tran rstmax MAX v(rst_n) FROM=0.67m TO=1.22m
.meas tran dipmax MAX v(rst_n) FROM=3.12m TO=3.3m
.meas tran trel2 WHEN v(rst_n)=v(vh) RISE=1 TD=3.15m
.meas tran idd FIND i(vdd) AT=2.9m"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 70 0 0 1 {name=l3 lab=rst_n}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l6 lab=rst_n}
C {devices/lab_pin.sym} 800 30 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l8 lab=vdd}
C {devices/lab_pin.sym} 0 350 1 0 {name=l9 lab=vh}
C {devices/lab_pin.sym} 400 290 3 0 {name=l10 lab=vh}
C {devices/lab_pin.sym} 400 350 1 0 {name=l11 lab=0}
