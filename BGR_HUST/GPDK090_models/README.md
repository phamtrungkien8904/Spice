# GPDK090 ngspice device model library

Derived from the supplied GPDK090 v4.6 Spectre model files, for local simulation.
Include exactly one master library in each top-level circuit:

```spice
.include "GPDK090_models/GPDK090_NN.lib"
```

BGR.cir, Beta_Multiplier.cir and Buffer.cir include this master directly.
There is no redundant model library in BGR_HUST.
For one device only (with no dependencies), use e.g.
```spice
.include "GPDK090_models/gpdk090_nmos2v.lib"
M1 D G S B gpdk090_nmos2v W=1.5u L=2u M=2
```

## Coverage

| Device family | Count | Example |
|---|---:|---|
| MOSFET (1V, HVT, native, 2V) | 8 | M1 D G S B gpdk090_nmos2v W=5u L=2u |
| MOS capacitor | 6 | M1 S G S B gpdk090_nmoscap2v W=5u L=2u |
| Isolated NMOS | 1 | X1 D G S B NW gpdk090_nmos1v_iso |
| BJT | 6 | Q1 C B E gpdk090_vpnp5 8 |
| Junction diode | 9 | X1 A K gpdk090_ndio area=1p pj=4u |
| Poly resistance | 4 | R1 P N gpdk090_resnsppoly L=24u W=250n |
| Diffusion resistance | 4 | X1 P N B gpdk090_resnsndiff L=10u W=1u |
| Well resistance | 2 | R1 P N gpdk090_resnwsti L=10u W=1u |
| Metal resistance | 9 | R1 P N gpdk090_resm1 L=10u W=1u |
| MIM capacitor | 1 | X1 P N gpdk090_mimcap area=25p perim=20u |
| Optional MOSCAP leakage macros | 6 | X1 D G S B hv_ckt_nch W=2u L=2u |
| Optional static leakage macros from age file | 6 | X1 D G S B hv_ckt_nch_age_static W=2u L=2u |

All 50 physical device types and 12 wrappers have individual files.
For poly and diffusion resistors, X instances expose the substrate terminal;
R instances use the simpler sheet-resistance card. Use the master for dependent
subcircuits and to avoid missing diode/MOS definitions.

## Corners

Nominal NN files reside directly in this folder. For SS, FF, SF, FS and all five
high-performance BJT variants, use the matching master ONLY, e.g.:

```spice
.include "GPDK090_models/corners/SS/GPDK090_SS.lib"
.include "GPDK090_models/corners/NN_highPerf/GPDK090_NN_highPerf.lib"
```

These are alternatives, not intended to be included simultaneously. They follow
the associated corner selections in gpdk090.scs (MOS section, BJT/diode scaling,
resistor and capacitor scaling).

## Limitations

Not a qualified replacement for Cadence Spectre or sign-off PDK simulation.
- MOS: BSIM3 3.2 -> ngspice 3.2.4, Level 49. Statistical and Spectre-only parameters
  removed: mvtwl, mbewl, sfvtflag, tlev, tlevc, bforward, breverse, cforward,
  creverse, tcc. Geometry-specific inline wrapper defaults and native gate
  leakage in MOS1V models are not reproduced. Pass AD AS PD PS NRD NRS if known.
- BJT: native SPICE Gummel-Poon; rbmod=spice is represented by normal BJT model.
  Unspecified temperature parameters follow ngspice defaults, mismatch omitted.
- Diodes: junction + geometry-dependent series resistance. Sidewall density
  mapped to ngspice PJ and CJP; the special Spectre temperature/avalanche flags
  are not equivalent; ndio's explicit cjsw*pj expression is represented with
  one perimeter factor, not double-scaled.
- Poly/W/M/Rdiff: sheet-resistance models. Poly X includes approximate body
  capacitance and capacitance TC; other Rdiff/well parasitics and extra noise
  are not matched. The resnsndiff X approximates the original 4 behavioral
  segments and five diode subcircuits; noise is not reproduced.
- MOSCAP macros: B-source expressions translated using the corresponding MOS
  corner constants. The source references conventional MOS constants.
- Aging: _age_static macros use ordinary BSIM3 cards plus the source static
  leakage equations. True Cadence aging/stress models are not ported.
- Verilog-A helper files resd_va, res_polywo, res_va and rnoise_va are not
  separate PDK user devices. The active resd_va I-V topology is approximated;
  standalone helper noise and unused helper functionality are not reproduced.
- Monte Carlo/mismatch, reliability models, simulator-specific numerical
  behavior and external PCell/CDF calculations remain unsupported.
- Model tests are numerical syntax/operating-point smoke tests, not cross-
  simulator accuracy validation. Keep models within authorized local projects.

Tested: every master corner loads in ngspice; all physical device types and
static wrappers smoke-tested with OP and temperature sweep -40 to 120 C
without model-parser warnings. Three existing BGR_HUST circuits also tested.
