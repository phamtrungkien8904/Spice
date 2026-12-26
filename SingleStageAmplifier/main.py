import numpy as np
import matplotlib.pyplot as plt
from pathlib import Path

from PySpice.Spice.Parser import SpiceParser
from PySpice.Unit import *

Path("results").mkdir(exist_ok=True)
 
VDD=5.0
STEP=0.01

parser=SpiceParser(path="netlist.cir")
circuit = parser.build_circuit()

simulator = circuit.simulator(temperature = 27,nominal_temperature = 27)
op = simulator.operating_point()

for node in op.nodes:
    print(f"V({node}) = {float(op[node]):.6f} V")


analysis = simulator.dc(VIN=slice(0, VDD, STEP))

vin = np.array(analysis.sweep)
vout = np.array(analysis.out)
 
idrain = (VDD - vout)/10e3
gain = np.gradient(vout,vin)

data = np.column_stack((vin,vout,idrain * 1e3,gain))
np.savetxt(
    "results/voltage_sweep.csv",
    data,
    delimiter=",",
    header="Vin_V, Vout_V, Id_mA, Gain_V_per_V",
    comments=""
    )

plt.figure(figsize=(9,6))
plt.plot(vin, vout, linewidth=2)

plt.xlabel("Vin (V)")
plt.ylabel("Vout (V)")
plt.title("Single Stage Amplifier")
plt.xlim(0,VDD)
plt.ylim(0,1.05*VDD)
plt.grid(True)
plt.savefig("results/Transfer_Characteristic.png", dpi=300)
plt.show()
