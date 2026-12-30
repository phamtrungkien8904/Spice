* Source: BGR_HUST / TEST Spectre NN.
.control
set wr_singlescale
set wr_vecnames
set numdgt=15
op
print v(vref) i(vdd) > ../results/operating_point.txt
dc temp -50 125 1
meas dc vref_27 find v(vref) at=27
let vref_max = vecmax(v(vref))
let vref_min = vecmin(v(vref))
let ppm_per_c = 1e6*(vref_max-vref_min)/(vref_27*175)
print vref_27 vref_max vref_min ppm_per_c > ../results/temperature_summary.txt
wrdata ../results/data/temperature_sweep.dat v(vref)
set temp=27
dc VDD 0 2 0.01
wrdata ../results/data/supply_sweep.dat v(vref)
.endc
