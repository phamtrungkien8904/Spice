import matplotlib.pyplot as plt
import numpy as np
from PySpice.Spice.Parser import SpiceParser
from PySpice.Unit import *

# Load SPICE netlist
parser = SpiceParser(path="netlist.cir")
circuit = parser.build_circuit()

# Create simulator
simulator = circuit.simulator(
    temperature = 27,
    nominal_temperature = 27
)

# Operating point
op = simulator.operating_point()
print("Operating point:")
for node in op.nodes:
    voltage = float(op[node])
    print(f"V({node}) = {voltage:.6f} V")

# AC analysis
ac = simulator.ac(
    start_frequency = 10,
    stop_frequency = 100000,
    number_of_points = 100,
    variation = 'dec'
)

frequency = np.array(ac.frequency)
vout = np.array(ac.out)

gain = 20 * np.log10(np.abs(vout))
phase = np.angle(vout, deg=True)

plt.figure(figsize=(9,5))
plt.semilogx(frequency, gain)
plt.xlabel("Frequency (Hz)")
plt.ylabel("Gain (dB)")
plt.title("RC Low-Pass Filter")
plt.grid(True, which='both')
plt.savefig("results/bode_plot.png", dpi=300)
plt.show()
