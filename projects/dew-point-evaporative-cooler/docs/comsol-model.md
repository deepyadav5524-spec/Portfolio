# COMSOL model: supplied file and report context

The native model is supplied at [`../comsol/evaporative_cooling.mph`](../comsol/evaporative_cooling.mph). These notes summarise the dissertation; they are not an inspection or rerun of the saved solver configuration.

## Geometry and physics described in the dissertation

- 2D wet/dry air-channel cross-section with a separating wall and water-film domain.
- Channel length: 0.8 m; channel height: 4 mm; wall thickness: 0.4 mm.
- Coupled laminar flow, heat transfer in solids and fluids, and transport of diluted species for water vapour.
- Inlet flow, temperature and humidity conditions; pressure outlets; no-slip solid walls; thermal and mass-transfer coupling at relevant interfaces.
- Reported mesh: approximately 276,000 elements, 190,048 vertices and average element quality 0.83, with interface refinement.

![Geometry](figures/fig1_comsol_geometry.png)
![Mesh](figures/fig2_comsol_mesh.png)

## Reported numerical studies

The dissertation describes stationary and time-dependent studies. It discusses flow-field initialisation, coupled heat/mass transfer and time-dependent solution. Exact study definitions, solver tolerances, convergence status and software requirements must be checked in the native model.

The report discusses behaviour over both 10 s and 100 s. Avoid treating 10 s as a universally established equilibrium time. It is also not justified to state generally that very small time steps cause round-off problems without case-specific evidence.

## Reported case results

Transcribed from dissertation Table 4, printed page 18:

| Case | Inlet | Outlet | Temperature drop | Wet-bulb effectiveness | Dew-point effectiveness |
|---|---:|---:|---:|---:|---:|
| Validation | 30 degC | ~20.2 degC | ~9.8 K | ~82.4% | ~64.5% |
| Validation2 | 38 degC | ~20-22 degC | ~16.3 K | ~97.6% | ~70.3% |

The reported outlet range and reported temperature drop are approximate values reproduced from the table; do not treat them as a newly reconciled numerical dataset. In particular, 16.3 is a temperature drop, not the second case's outlet temperature.

These values have not been reproduced from the supplied model during repository preparation. Direct experimental validation remains future work.

## Checks before claiming reproduction

1. Record COMSOL version and required physics modules.
2. Inspect geometry units, channel width/out-of-plane assumptions and material properties.
3. Distinguish air conductivity from separating-wall conductivity; the old README's single value of 0.026 W/(m K) must not be assigned to the wall without checking.
4. Record each stream's flow, temperature and humidity; check the corresponding Reynolds number.
5. Inspect mesh statistics and any mesh-independence study.
6. Review solver convergence and energy/mass balance before interpreting fields.
7. Export numeric data for comparison at matching conditions.
