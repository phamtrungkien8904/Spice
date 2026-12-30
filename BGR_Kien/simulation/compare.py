#!/usr/bin/env python3
"""Compare ngspice sweep points with the saved Spectre PSF ASCII reference."""

import argparse
import csv
import math
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.ticker import AutoMinorLocator

ROOT = Path(__file__).resolve().parent.parent
REFERENCE = ROOT / "results/reference/spectre"


def read_psf(path, sweep, output="OUT"):
    section = path.read_text().split("\nVALUE\n", 1)[1]
    columns = {sweep: [], output: []}
    for line in section.splitlines():
        match = re.fullmatch(r'"([^"]+)"\s+(\S+)', line)
        if match and match[1] in columns:
            columns[match[1]].append(float(match[2]))
    if len(columns[sweep]) != len(columns[output]):
        raise ValueError(f"Unpaired PSF values in {path.name}")
    return np.array([columns[sweep], columns[output]]).T


def read_sweep(path, spectre_file, sweep, expected_grid):
    raw = np.loadtxt(path, skiprows=1, ndmin=2)
    native = read_psf(REFERENCE / spectre_file, sweep)
    for label, samples in [("ngspice", raw), ("Spectre", native)]:
        if samples.shape != (len(expected_grid), 2) or not np.isfinite(samples).all():
            raise ValueError(f"{label}: invalid point count or values in {path.name}")
        if not np.allclose(samples[:, 0], expected_grid, rtol=0, atol=1e-9):
            raise ValueError(f"{label}: unexpected sweep grid in {path.name}")
    return raw[:, 1], native[:, 1]


def tempco(values, grid):
    room_temp = values[np.flatnonzero(grid == 27)[0]]
    return 1e6 * np.ptp(values) / ((grid[-1] - grid[0]) * room_temp)


def style_axes(ax):
    ax.spines[["top", "right"]].set_visible(False)
    ax.grid(axis="y", color="#D8E2EA", linewidth=.75)
    ax.tick_params(labelsize=9)
    ax.xaxis.set_minor_locator(AutoMinorLocator())


def save_sweep(folder, stem, title, context, xlabel, x, ngspice, spectre, scale=1):
    error_uv = (ngspice - spectre) * 1e6
    with (folder / "data" / f"{stem}.csv").open("w", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow([xlabel, "ngspice_vref_v", "spectre_vref_v", "delta_uv"])
        writer.writerows((f"{a:.6g}", f"{b:.12g}", f"{c:.12g}", f"{d:.9g}")
                         for a, b, c, d in zip(x, ngspice, spectre, error_uv))

    with plt.rc_context({
        "font.family": "DejaVu Sans", "svg.fonttype": "none",
        "axes.edgecolor": "#93A4B1", "axes.labelcolor": "#25384A",
        "xtick.color": "#425465", "ytick.color": "#425465",
        "text.color": "#182B3C", "figure.facecolor": "white",
    }):
        fig, (ax, delta) = plt.subplots(2, 1, figsize=(8.4, 5.2), sharex=True,
                                       gridspec_kw={"height_ratios": [2.8, 1]})
        fig.subplots_adjust(left=.115, right=.965, bottom=.12, top=.80, hspace=.16)
        fig.text(.115, .945, title, fontsize=20, fontweight="bold", va="top")
        fig.text(.115, .874, context, fontsize=10, color="#4D6375", va="top")
        for axis in (ax, delta):
            style_axes(axis)
        ax.plot(x, ngspice * scale, color="#097A8A", lw=2.8, label="Xschem / ngspice")
        ax.plot(x, spectre * scale, color="#45287B", lw=1.45, ls=(0, (4, 3)),
                label="Virtuoso / Spectre")
        ax.set_ylabel("Vref (mV)" if scale == 1000 else "Vref (V)")
        ax.set_xlim(x[0], x[-1])
        ax.legend(loc="lower right" if scale == 1 else "upper right", frameon=True,
                  framealpha=.95, edgecolor="#D8E2EA", fontsize=9)
        delta.axhline(0, color="#95A7B5", lw=.8)
        delta.plot(x, error_uv, color="#AD5724", lw=1.45)
        delta.set_ylabel("ΔVref (µV)")
        delta.set_xlabel(xlabel)
        delta.set_ylim(min(-4, np.min(error_uv) - 3), max(4, np.max(error_uv) + 4))
        fig.savefig(folder / "plots" / f"{stem}.svg")
        plt.close(fig)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--results", type=Path, default=ROOT / "results")
    folder = parser.parse_args().results
    (folder / "plots").mkdir(parents=True, exist_ok=True)
    specs = (
        ("supply_sweep", "supply_up.dc", "vsup", np.arange(201) * .01,
         "Vref vs. VDD", "NN corner · 27 °C · VDD swept upward in 10 mV steps", "VDD (V)", 1),
        ("temperature_sweep", "temperature.dc", "temp", np.arange(-50, 126),
         "Vref vs. temperature", "NN corner · VDD = 2 V · Temperature swept in 1 °C steps", "Temperature (°C)", 1000),
    )
    summary_lines = []
    for stem, psf, key, grid, title, context, xlabel, scale in specs:
        ngspice, spectre = read_sweep(folder / "data" / f"{stem}.dat", psf, key, grid)
        save_sweep(folder, stem, title, context, xlabel, grid, ngspice, spectre, scale)
        differences = ngspice - spectre
        worst = np.argmax(np.abs(differences))
        summary_lines.append(
            f"{title} | {len(grid)} points | max |delta| {abs(differences[worst])*1e6:.2f} µV "
            f"at {grid[worst]:g} | RMS {math.sqrt(np.mean(differences**2))*1e6:.2f} µV"
        )
        if key == "temp":
            room = np.flatnonzero(grid == 27)[0]
            summary_lines.append(f"Vref at 2 V, 27 °C | ngspice {ngspice[room]:.9f} V | Spectre {spectre[room]:.9f} V")
            summary_lines.append(f"Box temperature coefficient | ngspice {tempco(ngspice, grid):.4f} ppm/°C "
                                 f"| Spectre {tempco(spectre, grid):.4f} ppm/°C")
    summary = "\n".join(summary_lines) + "\n"
    (folder / "comparison.txt").write_text(summary)
    print(summary, end="")


if __name__ == "__main__":
    main()
