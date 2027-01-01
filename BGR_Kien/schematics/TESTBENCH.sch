v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 140 20 140 140 {lab=VDD}
N 140 20 430 20 {lab=VDD}
N 430 20 430 60 {lab=VDD}
N 140 200 140 340 {lab=0}
N 140 340 280 340 {lab=0}
N 430 290 430 340 {lab=0}
N 280 340 430 340 {lab=0}
N 600 180 690 180 {lab=VREF}
C {schematics/support/oa_vdc.sym} 140 140 0 0 {name=VDD value=2}
C {devices/opin.sym} 690 180 0 0 {name=PIN0 lab=VREF}
C {devices/gnd.sym} 280 340 0 0 {name=I1 lab=0}
C {schematics/BGR.sym} 210 120 0 0 {name=XBGR}
C {schematics/support/oa_net.sym} 140 340 0 0 {name=oa1 lab=0}
C {schematics/support/oa_net.sym} 140 200 0 0 {name=oa2 lab=0}
C {schematics/support/oa_net.sym} 140 140 0 0 {name=oa3 lab=VDD}
C {schematics/support/oa_net.sym} 140 20 0 0 {name=oa4 lab=VDD}
C {schematics/support/oa_net.sym} 280 340 0 0 {name=oa5 lab=0}
C {schematics/support/oa_net.sym} 430 340 0 0 {name=oa6 lab=0}
C {schematics/support/oa_net.sym} 430 290 0 0 {name=oa7 lab=0}
C {schematics/support/oa_net.sym} 430 60 0 0 {name=oa8 lab=VDD}
C {schematics/support/oa_net.sym} 430 20 0 0 {name=oa9 lab=VDD}
C {schematics/support/oa_net.sym} 600 180 0 0 {name=oa10 lab=VREF}
C {schematics/support/oa_net.sym} 690 180 0 0 {name=oa11 lab=VREF}
C {devices/code.sym} 595 237 0 0 {name=SCRIPT1 only_toplevel=false value=".include "../pdk/ngspice/GPDK090_NN.lib"
.options TNOM=27 TEMP=27 RELTOL=1e-4 VNTOL=1e-7 ABSTOL=1e-12 ITL1=500 ITL2=500
.include "../simulation.inc""}
