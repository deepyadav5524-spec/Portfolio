# Technical alignment review

This review separates what is implemented in the supplied MATLAB code from claims in the submitted dissertation and original repository description. The dissertation and MATLAB file are intentionally unchanged.

## Steady state versus transient

`DPEIC1D.m` iterates over axial index `i`, constructs `x = linspace(0, cfg.L, Nx)`, and plots temperature against `x`. It contains no time stepping or time-dependent state equation. The README therefore describes this file as steady state. Transient results described elsewhere in the dissertation are not reproducible from this file alone.

## Wet-bulb limit in this implementation

Substitution of the wall-temperature formula into the axial balance gives:

```text
Ta_next - Twb_in = (1 - beta) * (Ta_previous - Twb_in)
beta = h * A_s * (1 - approach) / (m_dot_p * cp)
```

For the defaults, beta is approximately 0.04443. Since it lies between zero and one, temperature approaches `Twb_in` monotonically from above. Under these defaults, effectiveness cannot exceed 100%. A numerical overshoot under a different unstable discretisation would not demonstrate physical dew-point cooling.

## Independent arithmetic check

The equations were translated into Python; SciPy's `brentq` solved the same enthalpy-balance equation on the bracket [0, 38] degC. Native MATLAB `fzero` execution was not performed. The equivalent calculation gives approximately:

- Wet-bulb reference: 20.61035 degC.
- Outlet temperature: 21.09023 degC.
- Effectiveness: 0.972405.
- Cooling duty using the default 0.117 kg/s: 1.99031 kW.

The previous README combined a 1.45 kW value from a report case using a different mass flow with defaults using 0.117 kg/s. These values are now separated.

## Additional scope qualifications

- No separate wet-stream balance, regenerative extraction ratio or explicit separating-wall conduction resistance is implemented in the MATLAB file.
- Calling the implementation a fully coupled counter-flow model overstates the supplied code.
- The code uses a Dittus-Boelter-form correlation and an empirical enhancement factor. Correlation validity and model calibration need further assessment for the intended channel configuration.
- The wet-bulb root is based on an enthalpy approximation, not a full validated psychrometric calculation.
- COMSOL laminar-flow assumptions cannot be justified by the MATLAB baseline Reynolds number of about 62,000. Model conditions must be assessed separately.
- Table 4 in the dissertation contains separate conditions. Comparison by broad ranges is not matched-condition validation.
- Reported effectiveness of 82.4% or 88.5% is outside a 92-114% literature interval; the claim that all values lie inside it has been removed.
- The prior COMSOL notes mislabelled a 16.3 K temperature drop as an outlet temperature and listed an unverified wall conductivity. Both are corrected or qualified.

## Verification status

File contents and documentation references were checked. The original MATLAB bytes, dissertation bytes and figure bytes are retained. The COMSOL model was copied from the earlier supplied file. Neither MATLAB nor COMSOL was available for native execution. No claim of solver convergence verification or physical validation is made by this review.
