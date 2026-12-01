# Explaining the cooling project as an engineer

## A concise introduction

My MSc project investigated dew-point/indirect evaporative cooling through MATLAB and COMSOL modelling. I used a simpler 1D approach to investigate the channel temperature behaviour and a 2D multiphysics model to examine spatial heat, flow and moisture transport. The main outcome was a modelling study with reported cooling predictions and a clear need for matched-condition comparison and experimental validation. It was a simulation project, not a physically built HVAC product.

## Explain the mechanism

The primary air is cooled across a separating wall. Evaporation on the adjacent wet side provides the cooling mechanism; moisture is intended to remain on that side rather than being added directly to the primary stream.

The supplied MATLAB file approximates this behaviour using a prescribed wall-temperature relationship. It does not explicitly solve the full wet channel or a regenerative air split. Explain that simplification before calling it a complete dew-point cooler model.

## Explain the governing calculation

For each axial interval, the MATLAB implementation applies:

\[
\dot m_p c_p (T_{p,i+1}-T_{p,i}) = h A_s (T_{w,i}-T_{p,i}).
\]

The code prescribes the wall reference as:

\[
T_{w,i}=(1-a)T_{wb,in}+aT_{p,i},
\]

where `a` is the code's approach parameter. The coefficient combines a Dittus-Boelter-form correlation with an empirical multiplier. These assumptions affect the result and need assessment for the intended geometry and flow regime.

Wet-bulb effectiveness is calculated as:

\[
\varepsilon_{wb}=\frac{T_{in}-T_{out}}{T_{in}-T_{wb,in}}.
\]

For the stable default recurrence in this particular script, temperature approaches the prescribed wet-bulb reference from above. The script therefore does not reproduce a reported 112% effectiveness result.

## Explain the result with its conditions

An engineering answer includes the inputs, result and qualification together:

> At the supplied script's defaults of 38 degC inlet temperature, 20% relative humidity and 0.117 kg/s primary mass flow, an independent calculation of the same equations gives about 21.09 degC outlet temperature. This is a numerical cross-check rather than a native MATLAB run or an experimental measurement.

Keep the separate COMSOL cases separate. Their inlet conditions differ, so their outlet temperatures cannot establish that one modelling approach is more accurate than another.

## Questions worth preparing for

| Question | Engineering answer |
|---|---|
| Why MATLAB and COMSOL? | Simpler energy-balance investigation plus spatial multiphysics detail, with different assumptions and verification requirements. |
| Is the MATLAB code transient? | The supplied file is steady state in channel position. The dissertation describes broader transient work that this file alone does not reproduce. |
| Was it validated? | Compared with literature; a quantitative comparison at matched conditions and physical calibration remain necessary. |
| What is the energy saving? | No verified saving is available. Fan/pump power and a defined reference system are needed. |
| What would you improve first? | Native solver reproduction, matched inputs, convergence and conservation checks, then experimental comparison. |

## What the project demonstrates

Thermal-fluid reasoning, numerical implementation, multiphysics model interpretation and critical assessment of results. A credible explanation includes what the available model can establish and what evidence the next engineering decision requires.
