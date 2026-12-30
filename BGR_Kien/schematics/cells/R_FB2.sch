v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {VDD} 550 273 0 0 0.23 0.23 {layer=1}
N 520 280 570 280 {}
N 500 340 500 310 {}
N 500 250 500 220 {}
C {schematics/cells/resnsppoly_pcell_01.sym} 500 250 0 0 {name=XR0 segL=5u segW=250n}
C {devices/iopin.sym} 450 360 0 0 {name=PIN3 lab=VDD}
C {devices/iopin.sym} 500 340 1 1 {name=PIN4 lab=OUT}
C {devices/iopin.sym} 500 220 1 0 {name=PIN5 lab=IN}
C {schematics/support/oa_net.sym} 500 340 0 0 {name=oa1 lab=OUT}
C {schematics/support/oa_net.sym} 500 310 0 0 {name=oa2 lab=OUT}
C {schematics/support/oa_net.sym} 500 250 0 0 {name=oa3 lab=IN}
C {schematics/support/oa_net.sym} 500 220 0 0 {name=oa4 lab=IN}
C {schematics/support/oa_net.sym} 520 280 0 0 {name=oa5 lab=VDD}
C {schematics/support/oa_net.sym} 570 280 0 0 {name=oa6 lab=VDD}
