.control
set hcopydevtype=svg
set color0=white
set color1=black
set color2=blue

op
print v(vref) i(vdd)

dc temp -50 125 1
hardcopy ../results/temperature_sweep.svg v(vref) title "VREF vs Temperature" xlabel "Temperature (C)" ylabel "VREF (V)"
meas dc vref_27 find v(vref) at=27
* Temperature span is 175 C.
let ppm_per_c = 1e6*(vecmax(v(vref))-vecmin(v(vref)))/(vref_27*175)
print vref_27 ppm_per_c

set temp=27
dc VDD 0 2 0.01
hardcopy ../results/supply_sweep.svg v(vref) title "VREF vs VDD" xlabel "VDD (V)" ylabel "VREF (V)"
.endc
