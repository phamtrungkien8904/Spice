"""Export ngspice sweep data to publication-ready PNG figures."""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

results = Path(__file__).resolve().parent / "results"
plt.rcParams.update({
    "font.size": 11,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.grid": True,
    "grid.alpha": 0.25,
    "lines.linewidth": 1.7,
    "figure.facecolor": "white",
})

temperature, vref = np.loadtxt(results / "temperature_sweep.dat", skiprows=1, unpack=True)
fig, ax = plt.subplots(figsize=(7, 4.5), layout="constrained")
ax.plot(temperature, vref * 1e3, color="#b91c1c", label=r"$V_{REF}$")
ax.set(xlabel="Temperature (°C)", ylabel=r"$V_{REF}$ (mV)")
ax.legend()
fig.savefig(results / "temperature_sweep.png", dpi=300)
plt.close(fig)

vdd, vprbg, vrefu, vref = np.loadtxt(results / "supply_sweep.dat", skiprows=1, unpack=True)
fig, ax = plt.subplots(figsize=(7, 4.5), layout="constrained")
ax.plot(vdd, vprbg, label=r"$V_{PRBG}$", color="#2563eb")
ax.plot(vdd, vrefu, label=r"$V_{REFU}$", color="#0d9488")
ax.plot(vdd, vref, label=r"$V_{REF}$", color="#b91c1c")
ax.set(xlabel=r"$V_{DD}$ (V)", ylabel="Voltage (V)")
ax.legend()
fig.savefig(results / "supply_sweep.png", dpi=300)
plt.close(fig)

print("PNG figures saved in results/")
