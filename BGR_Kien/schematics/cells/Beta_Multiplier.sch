v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 590 280 680 280 {}
N 50 10 50 -110 {}
N 50 250 50 140 {}
N 50 140 50 70 {}
N 50 460 50 310 {}
T {VDD} 90 33 0 0 0.23 0.23 {layer=1}
N 70 40 100 40 {}
T {VSS} 680 273 0 0 0.23 0.23 {layer=1}
N 90 340 90 280 {}
N 50 140 140 140 {}
N 180 110 180 30 {}
N 180 190 180 170 {}
N 50 310 50 280 {}
N 50 460 310 460 {}
N 50 -110 310 -110 {}
N 180 190 310 190 {}
N 310 190 310 -10 {}
N 310 310 310 280 {}
N 310 250 310 210 {}
N 310 -40 310 -70 {}
N 310 460 310 310 {}
N 310 -70 310 -110 {}
N 310 210 310 190 {}
T {VDD} 630 373 0 0 0.23 0.23 {layer=1}
N 90 340 420 340 {}
N 350 280 420 280 {}
N 420 340 420 280 {}
N 310 210 450 210 {}
N 420 280 450 280 {}
N 450 280 450 210 {}
N 180 30 460 30 {}
N 350 -40 460 -40 {}
N 460 30 460 -40 {}
N 450 280 550 280 {}
N 460 -40 550 -40 {}
N 310 460 590 460 {}
N 310 -110 590 -110 {}
N 460 30 590 30 {}
N 590 250 590 40 {}
N 590 460 590 410 {}
N 180 140 260 140 {}
N 590 -70 590 -110 {}
N 590 30 590 -10 {}
N 590 350 590 310 {}
N 590 -40 590 -70 {}
N 590 40 590 30 {}
N 610 380 640 380 {}
T {VDD} 460 -117 0 0 0.23 0.23 {layer=1}
T {VSS} 460 453 0 0 0.23 0.23 {layer=1}
N 590 40 720 40 {}
N 720 40 720 -40 {}
N 720 -40 770 -40 {}
N 590 -110 810 -110 {}
N 810 110 810 -10 {}
N 810 -70 810 -110 {}
N 810 -40 810 -70 {}
N 720 40 870 40 {}
N 870 40 870 -40 {}
N 870 -40 920 -40 {}
N 810 -110 960 -110 {}
N 960 110 960 -10 {}
N 960 -70 960 -110 {}
N 960 -40 960 -70 {}
T {VSS} 260 133 0 0 0.23 0.23 {layer=1}
N 590 460 1050 460 {}
N 960 -110 1050 -110 {}
T {VG_S3} 100 133 0 0 0.23 0.23 {layer=1}
N 590 -260 600 -260 {}
N 600 -190 600 -230 {}
N 540 -190 590 -190 {}
N 540 -190 540 -230 {}
N 540 -230 550 -230 {}
N 590 -190 600 -190 {}
N 590 -190 590 -200 {}
N 600 -230 600 -260 {}
N 590 -230 600 -230 {}
N 540 -230 540 -270 {}
N 540 -270 590 -270 {}
N 590 -260 590 -270 {}
T {VDD} 570 -277 0 0 0.23 0.23 {layer=1}
N 800 -260 810 -260 {}
N 810 -200 810 -230 {}
N 800 -200 810 -200 {}
N 810 -230 810 -260 {}
N 800 -230 810 -230 {}
N 750 -230 760 -230 {}
N 750 -230 750 -270 {}
N 750 -270 800 -270 {}
N 800 -260 800 -270 {}
N 760 -190 760 -230 {}
N 760 -190 800 -190 {}
N 800 -190 800 -200 {}
T {VSS} 770 -277 0 0 0.23 0.23 {layer=1}
C {schematics/cells/resnsppoly_pcell_4.sym} 590 350 0 0 {name=XR_PTAT segL=24u segW=250n}
C {schematics/cells/resnsppoly_pcell_23.sym} 50 10 0 0 {name=XR0 segL=24u segW=250n}
C {pdk/symbols/gpdk090_nmos2v.sym} 760 -230 0 0 {name=M0 as=450f ad=450f ps=3.6u pd=3.6u w=1.5u l=2u m=4}
C {pdk/symbols/gpdk090_nmos2v.sym} 550 280 0 0 {name=M3 as=450f ad=450f ps=3.6u pd=3.6u w=1.5u l=2u m=8}
C {pdk/symbols/gpdk090_nmos2v.sym} 350 280 0 1 {name=M1 as=450f ad=450f ps=3.6u pd=3.6u w=1.5u l=2u m=2}
C {pdk/symbols/gpdk090_nmos2v.sym} 90 280 0 1 {name=MS1 as=450f ad=450f ps=3.6u pd=3.6u w=1.5u l=2u m=6}
C {pdk/symbols/gpdk090_nmos2v.sym} 140 140 0 0 {name=MS3 as=450f ad=450f ps=3.6u pd=3.6u w=1.5u l=2u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 920 -40 0 0 {name=MB1 as=1.8p ad=1.8p ps=12.6u pd=12.6u w=6u l=2u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 770 -40 0 0 {name=MB2 as=1.8p ad=1.8p ps=12.6u pd=12.6u w=6u l=2u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 350 -40 0 1 {name=M4 as=1.8p ad=1.8p ps=12.6u pd=12.6u w=6u l=2u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 550 -40 0 0 {name=M2 as=1.8p ad=1.8p ps=12.6u pd=12.6u w=6u l=2u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 550 -230 0 0 {name=M5 as=1.8p ad=1.8p ps=12.6u pd=12.6u w=6u l=2u m=4}
C {devices/opin.sym} 960 110 1 0 {name=PIN5 lab=IBIAS_P}
C {devices/opin.sym} 810 110 1 0 {name=PIN4 lab=IBIAS_N}
C {devices/iopin.sym} 1050 460 0 1 {name=PIN1 lab=VSS}
C {devices/iopin.sym} 1050 -110 0 1 {name=PIN0 lab=VDD}
C {schematics/support/oa_net.sym} 50 460 0 0 {name=oa1 lab=VSS}
C {schematics/support/oa_net.sym} 50 310 0 0 {name=oa2 lab=VSS}
C {schematics/support/oa_net.sym} 50 280 0 0 {name=oa3 lab=VSS}
C {schematics/support/oa_net.sym} 50 250 0 0 {name=oa4 lab=VG_S3}
C {schematics/support/oa_net.sym} 50 140 0 0 {name=oa5 lab=VG_S3}
C {schematics/support/oa_net.sym} 50 70 0 0 {name=oa6 lab=VG_S3}
C {schematics/support/oa_net.sym} 50 10 0 0 {name=oa7 lab=VDD}
C {schematics/support/oa_net.sym} 50 -110 0 0 {name=oa8 lab=VDD}
C {schematics/support/oa_net.sym} 70 40 0 0 {name=oa9 lab=VDD}
C {schematics/support/oa_net.sym} 90 340 0 0 {name=oa10 lab=net58}
C {schematics/support/oa_net.sym} 90 280 0 0 {name=oa11 lab=net58}
C {schematics/support/oa_net.sym} 100 40 0 0 {name=oa12 lab=VDD}
C {schematics/support/oa_net.sym} 140 140 0 0 {name=oa13 lab=VG_S3}
C {schematics/support/oa_net.sym} 180 190 0 0 {name=oa14 lab=net58}
C {schematics/support/oa_net.sym} 180 170 0 0 {name=oa15 lab=net58}
C {schematics/support/oa_net.sym} 180 140 0 0 {name=oa16 lab=VSS}
C {schematics/support/oa_net.sym} 180 110 0 0 {name=oa17 lab=net62}
C {schematics/support/oa_net.sym} 180 30 0 0 {name=oa18 lab=net62}
C {schematics/support/oa_net.sym} 260 140 0 0 {name=oa19 lab=VSS}
C {schematics/support/oa_net.sym} 310 460 0 0 {name=oa20 lab=VSS}
C {schematics/support/oa_net.sym} 310 310 0 0 {name=oa21 lab=VSS}
C {schematics/support/oa_net.sym} 310 280 0 0 {name=oa22 lab=VSS}
C {schematics/support/oa_net.sym} 310 250 0 0 {name=oa23 lab=net58}
C {schematics/support/oa_net.sym} 310 210 0 0 {name=oa24 lab=net58}
C {schematics/support/oa_net.sym} 310 190 0 0 {name=oa25 lab=net58}
C {schematics/support/oa_net.sym} 310 -10 0 0 {name=oa26 lab=net58}
C {schematics/support/oa_net.sym} 310 -40 0 0 {name=oa27 lab=VDD}
C {schematics/support/oa_net.sym} 310 -70 0 0 {name=oa28 lab=VDD}
C {schematics/support/oa_net.sym} 310 -110 0 0 {name=oa29 lab=VDD}
C {schematics/support/oa_net.sym} 350 280 0 0 {name=oa30 lab=net58}
C {schematics/support/oa_net.sym} 350 -40 0 0 {name=oa31 lab=net62}
C {schematics/support/oa_net.sym} 420 340 0 0 {name=oa32 lab=net58}
C {schematics/support/oa_net.sym} 420 280 0 0 {name=oa33 lab=net58}
C {schematics/support/oa_net.sym} 450 280 0 0 {name=oa34 lab=net58}
C {schematics/support/oa_net.sym} 450 210 0 0 {name=oa35 lab=net58}
C {schematics/support/oa_net.sym} 460 30 0 0 {name=oa36 lab=net62}
C {schematics/support/oa_net.sym} 460 -40 0 0 {name=oa37 lab=net62}
C {schematics/support/oa_net.sym} 540 -190 0 0 {name=oa38 lab=VDD}
C {schematics/support/oa_net.sym} 540 -230 0 0 {name=oa39 lab=VDD}
C {schematics/support/oa_net.sym} 540 -270 0 0 {name=oa40 lab=VDD}
C {schematics/support/oa_net.sym} 550 280 0 0 {name=oa41 lab=net58}
C {schematics/support/oa_net.sym} 550 -40 0 0 {name=oa42 lab=net62}
C {schematics/support/oa_net.sym} 550 -230 0 0 {name=oa43 lab=VDD}
C {schematics/support/oa_net.sym} 590 460 0 0 {name=oa44 lab=VSS}
C {schematics/support/oa_net.sym} 590 410 0 0 {name=oa45 lab=VSS}
C {schematics/support/oa_net.sym} 590 350 0 0 {name=oa46 lab=net63}
C {schematics/support/oa_net.sym} 590 310 0 0 {name=oa47 lab=net63}
C {schematics/support/oa_net.sym} 590 280 0 0 {name=oa48 lab=VSS}
C {schematics/support/oa_net.sym} 590 250 0 0 {name=oa49 lab=net62}
C {schematics/support/oa_net.sym} 590 40 0 0 {name=oa50 lab=net62}
C {schematics/support/oa_net.sym} 590 30 0 0 {name=oa51 lab=net62}
C {schematics/support/oa_net.sym} 590 -10 0 0 {name=oa52 lab=net62}
C {schematics/support/oa_net.sym} 590 -40 0 0 {name=oa53 lab=VDD}
C {schematics/support/oa_net.sym} 590 -70 0 0 {name=oa54 lab=VDD}
C {schematics/support/oa_net.sym} 590 -110 0 0 {name=oa55 lab=VDD}
C {schematics/support/oa_net.sym} 590 -190 0 0 {name=oa56 lab=VDD}
C {schematics/support/oa_net.sym} 590 -200 0 0 {name=oa57 lab=VDD}
C {schematics/support/oa_net.sym} 590 -230 0 0 {name=oa58 lab=VDD}
C {schematics/support/oa_net.sym} 590 -260 0 0 {name=oa59 lab=VDD}
C {schematics/support/oa_net.sym} 590 -270 0 0 {name=oa60 lab=VDD}
C {schematics/support/oa_net.sym} 600 -190 0 0 {name=oa61 lab=VDD}
C {schematics/support/oa_net.sym} 600 -230 0 0 {name=oa62 lab=VDD}
C {schematics/support/oa_net.sym} 600 -260 0 0 {name=oa63 lab=VDD}
C {schematics/support/oa_net.sym} 610 380 0 0 {name=oa64 lab=VDD}
C {schematics/support/oa_net.sym} 640 380 0 0 {name=oa65 lab=VDD}
C {schematics/support/oa_net.sym} 680 280 0 0 {name=oa66 lab=VSS}
C {schematics/support/oa_net.sym} 720 40 0 0 {name=oa67 lab=net62}
C {schematics/support/oa_net.sym} 720 -40 0 0 {name=oa68 lab=net62}
C {schematics/support/oa_net.sym} 750 -230 0 0 {name=oa69 lab=VSS}
C {schematics/support/oa_net.sym} 750 -270 0 0 {name=oa70 lab=VSS}
C {schematics/support/oa_net.sym} 760 -190 0 0 {name=oa71 lab=VSS}
C {schematics/support/oa_net.sym} 760 -230 0 0 {name=oa72 lab=VSS}
C {schematics/support/oa_net.sym} 770 -40 0 0 {name=oa73 lab=net62}
C {schematics/support/oa_net.sym} 800 -190 0 0 {name=oa74 lab=VSS}
C {schematics/support/oa_net.sym} 800 -200 0 0 {name=oa75 lab=VSS}
C {schematics/support/oa_net.sym} 800 -230 0 0 {name=oa76 lab=VSS}
C {schematics/support/oa_net.sym} 800 -260 0 0 {name=oa77 lab=VSS}
C {schematics/support/oa_net.sym} 800 -270 0 0 {name=oa78 lab=VSS}
C {schematics/support/oa_net.sym} 810 110 0 0 {name=oa79 lab=IBIAS_N}
C {schematics/support/oa_net.sym} 810 -10 0 0 {name=oa80 lab=IBIAS_N}
C {schematics/support/oa_net.sym} 810 -40 0 0 {name=oa81 lab=VDD}
C {schematics/support/oa_net.sym} 810 -70 0 0 {name=oa82 lab=VDD}
C {schematics/support/oa_net.sym} 810 -110 0 0 {name=oa83 lab=VDD}
C {schematics/support/oa_net.sym} 810 -200 0 0 {name=oa84 lab=VSS}
C {schematics/support/oa_net.sym} 810 -230 0 0 {name=oa85 lab=VSS}
C {schematics/support/oa_net.sym} 810 -260 0 0 {name=oa86 lab=VSS}
C {schematics/support/oa_net.sym} 870 40 0 0 {name=oa87 lab=net62}
C {schematics/support/oa_net.sym} 870 -40 0 0 {name=oa88 lab=net62}
C {schematics/support/oa_net.sym} 920 -40 0 0 {name=oa89 lab=net62}
C {schematics/support/oa_net.sym} 960 110 0 0 {name=oa90 lab=IBIAS_P}
C {schematics/support/oa_net.sym} 960 -10 0 0 {name=oa91 lab=IBIAS_P}
C {schematics/support/oa_net.sym} 960 -40 0 0 {name=oa92 lab=VDD}
C {schematics/support/oa_net.sym} 960 -70 0 0 {name=oa93 lab=VDD}
C {schematics/support/oa_net.sym} 960 -110 0 0 {name=oa94 lab=VDD}
C {schematics/support/oa_net.sym} 1050 460 0 0 {name=oa95 lab=VSS}
C {schematics/support/oa_net.sym} 1050 -110 0 0 {name=oa96 lab=VDD}
