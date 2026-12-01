# Dew-Point Evaporative Cooling: MATLAB and COMSOL Modelling

**Deepchand Yadav | MSc Mechanical Engineering with Management | Queen's University Belfast | 2025**

An academic thermal-fluid modelling project investigating indirect evaporative cooling using MATLAB and COMSOL Multiphysics. This project folder brings together the supplied steady-state MATLAB implementation, the native COMSOL model and dissertation figures. The dissertation was consulted as evidence; its full PDF is not redistributed here.

## Project at a glance

- **MATLAB:** a simplified one-dimensional, steady-state primary-air temperature calculation along a channel.
- **COMSOL:** the supplied `.mph` model and a report-based summary of the 2D multiphysics work.
- **Evidence:** geometry, mesh, velocity, temperature and vapour-concentration figures from the dissertation.
- **Scope:** numerical modelling and comparison with published literature. A physical prototype and direct experimental calibration are future work.

The dissertation discusses a wider modelling programme, including transient studies. The MATLAB file distributed here does **not** contain a time-dependent solver or reproduce all dissertation results. Reported dissertation results and results from this particular implementation are distinguished below.

## Engineering problem and my contribution

The project investigated how an indirect evaporative cooler could reduce primary-air temperature through heat and moisture exchange in adjacent channels. The engineering question was how to connect a simpler channel calculation with spatial multiphysics results while understanding the assumptions behind each model.

As the MSc project author, I developed the MATLAB/COMSOL modelling work, examined temperature and transport behaviour, and compared reported predictions with published benchmarks. This was numerical research; I did not build or experimentally validate a physical cooler.

## Why use two model fidelities?

| Approach | Engineering value | Limitation |
|---|---|---|
| Simplified 1D MATLAB calculation | Makes the primary-air energy balance and input assumptions explicit; supports rapid investigation. | The supplied implementation prescribes wall behaviour and does not solve a separate wet-stream balance. |
| Reported 2D COMSOL work | Resolves temperature, velocity and vapour fields to examine local transport behaviour. | Requires compatible software, exact case settings and convergence checks before reproducing the results. |
| Comparison with literature | Provides context for interpreting predicted performance. | Different boundary conditions prevent treating broad agreement as matched experimental validation. |

## Outcomes and practical impact

The supplied MATLAB equations give approximately **21.09 degC outlet temperature from a 38 degC inlet** at their default settings: a **16.91 K modelled reduction**, based on the independent arithmetic cross-check documented below. The 2D figures provide spatial evidence of cooling, flow and moisture transport from the dissertation.

The engineering value is a documented modelling workflow and a basis for selecting what to investigate before a test-rig build. Measured energy savings, physical prototype performance and a validated commercial design are outside the demonstrated scope.

For a concise presentation and technical discussion, see [engineering explanation](docs/engineering-explanation.md). For proposed validation work, see [validation and development plan](docs/validation-plan.md).

## Selected figures

| Geometry | Computational mesh |
|---|---|
| ![COMSOL channel geometry](docs/figures/fig1_comsol_geometry.png) | ![COMSOL computational mesh](docs/figures/fig2_comsol_mesh.png) |

![Primary-air temperature profile supplied with the project](docs/figures/matlab_temperature_profile.png)

| Velocity field | Temperature field |
|---|---|
| ![Velocity distribution](docs/figures/fig4_velocity_distribution.png) | ![Temperature distribution](docs/figures/fig5_temperature_distribution.png) |

| Vapour concentration | Reported transient field |
|---|---|
| ![Vapour concentration](docs/figures/fig6_vapour_concentration.png) | ![Transient channel field at 100 s from the dissertation](docs/figures/fig7_transient_channel_t100s.png) |

Figures are supplied project evidence, not plots regenerated during repository preparation. The filename `fig3_matlab_transient_outlet_temp.png` is retained from the uploaded archive; see [figure provenance](docs/figure-provenance.md) for the distinction between its filename, the report caption and the spatial profile implemented in code.

## Repository contents

```text
matlab/DPEIC1D.m             Original supplied MATLAB implementation
comsol/evaporative_cooling.mph  Original supplied COMSOL model
comsol/README.md             Opening and verification notes
docs/comsol-model.md        Report-based model setup and reported results
docs/figures/               Supplied figures, unchanged
docs/figure-provenance.md   Figure descriptions and source context
docs/technical-review.md   Code/report alignment and known limitations
docs/reference-check.json  Independent arithmetic check of the MATLAB equations
CHANGELOG.md                Documentation corrections in this reviewed package
LICENSE                     Original MIT licence; scope explained below
```

## Run the supplied MATLAB code

Open MATLAB, navigate to `projects/dew-point-evaporative-cooler` and run:

```matlab
addpath('matlab');
result = DPEIC1D();
```

The file uses standard MATLAB functions including `fzero` and plotting functions. It prints Reynolds number, heat-transfer coefficient, outlet temperature, temperature drop and wet-bulb effectiveness, and plots temperature against **channel position**.

MATLAB and COMSOL were not available in the repository-preparation environment, so native execution and solver reproduction have not been verified here.

### What this MATLAB model calculates

The channel is divided into axial intervals. The primary-air temperature is updated using a local energy balance and a prescribed wall-temperature approximation:

```text
Tw = (1 - approach) * Twb_in + approach * Ta_previous
Ta_next = Ta_previous + h * A_s * (Tw - Ta_previous) / (m_dot_p * cp)
```

A Dittus-Boelter-form correlation provides the base convective coefficient, multiplied by `h_factor`. The model estimates an inlet wet-bulb reference through its enthalpy-balance function.

This implementation has no time variable, time derivative, separate wet-air energy/moisture solution, or explicit regenerative air split. Wall conduction resistance is not separately resolved in the code. Consequently, it is a **simplified steady-state indirect-cooling calculation**, rather than a complete regenerative dew-point cooler model.

### Default configuration: independent arithmetic check

The table below was calculated by translating the supplied equations into Python and solving the same enthalpy-balance root. It is a cross-check of the equations, **not a native MATLAB execution** or independent physical validation. Details are recorded in `docs/reference-check.json`.

| Quantity | Approximate value |
|---|---:|
| Inlet temperature | 38 degC |
| Inlet relative humidity | 20% |
| Primary mass flow | 0.117 kg/s |
| Channel length / height / width | 0.8 / 0.004 / 0.20 m |
| Reynolds number | 62,003 |
| Effective heat-transfer coefficient | 1,489 W/(m2 K) |
| Code's inlet wet-bulb reference | 20.61 degC |
| Outlet temperature | 21.09 degC |
| Temperature reduction | 16.91 K |
| Wet-bulb effectiveness | 97.24% |
| Sensible cooling, m_dot * cp * delta_T | 1.99 kW |

For this default stable recurrence, temperature approaches the prescribed wet-bulb reference from above. This code does **not** support attributing 112% wet-bulb effectiveness to this run. Changing inlet humidity, mass flow or other inputs changes the result; values from different configurations should not be combined.

## COMSOL model and dissertation results

Open [`comsol/evaporative_cooling.mph`](comsol/evaporative_cooling.mph) in a compatible COMSOL installation with the necessary physics modules. The file is supplied as received; its saved studies, solver status and compatibility still need checking in COMSOL.

The dissertation describes a 2D channel model using laminar flow, heat transfer and water-vapour transport. See [COMSOL setup notes](docs/comsol-model.md).

The following values reproduce **Table 4 of the dissertation**, rather than results rerun from the supplied `.mph` file:

| Reported case | Inlet (degC) | Outlet (degC) | Wet-bulb effectiveness |
|---|---:|---:|---:|
| 1D MATLAB, report range | 38 | ~21-22 | 88.5-112% |
| 2D COMSOL, "Validation" | 30 | ~20.2 | ~82.4% |
| 2D COMSOL, "Validation2" | 38 | ~20-22 | ~97.6% |

The report's 1D range is not a baseline result reproduced by the supplied script. In the second COMSOL case, **~16.3 degC is a reported temperature reduction, not the outlet temperature**. These cases use different input conditions and are not a controlled like-for-like model comparison.

## Engineering interpretation and limitations

- Published literature is used as comparison context. Broadly overlapping ranges do not prove quantitative validation at matched boundary conditions.
- The report's claim that both models' entire effectiveness ranges lie within 92-114% is too broad: 82.4% and 88.5% are below 92%.
- Wet-bulb effectiveness above 100% can be a meaningful metric for an appropriate regenerative dew-point cooler, but the distributed MATLAB implementation does not model that mechanism explicitly.
- The MATLAB default Reynolds number is about 62,000. A laminar COMSOL case must have its own geometry and operating conditions checked; it should not be assumed equivalent to that MATLAB baseline.
- The MATLAB wet-bulb helper uses an enthalpy approximation. It is not a complete calibrated psychrometric model.
- Empirical heat-transfer enhancement, idealised wetting and simplified transport assumptions limit physical interpretation.
- No project-specific COP or energy savings are claimed: the supplied MATLAB file does not calculate fan or pump power.

See [technical review](docs/technical-review.md) for the evidence behind these qualifications.

## Next steps

1. Run the supplied MATLAB file in MATLAB and record the output and software version.
2. Open the COMSOL file, verify solver status and record exact boundary conditions for each result.
3. Compare models at matched operating conditions and quantify discrepancies.
4. Add the original transient MATLAB implementation if a separate version exists.
5. Undertake experimental calibration before presenting predictions as measured performance.

## Academic reference and rights

Yadav, D. (2025). *Modelling and Simulation of a Dew-Point Evaporative Cooling (DPEC) System*. MSc dissertation, MEE7012, Queen's University Belfast. 

The dissertation is the source of the reported academic results. The supplied MIT licence is retained for the MATLAB code. The dissertation, report-derived figures and COMSOL model are academic materials; the code licence should not be assumed to grant rights to third-party material cited or reproduced in them.
