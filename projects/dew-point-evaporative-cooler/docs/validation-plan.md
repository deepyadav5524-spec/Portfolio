# Validation and future development

**Status: proposed work.** This plan is separate from the completed dissertation evidence and supplied code.

| Stage | Work | Evidence to retain |
|---|---|---|
| Reproduce the baseline | Run `matlab/DPEIC1D.m` in MATLAB; open the native COMSOL model with the required modules. | Software versions, exact inputs, solver logs, outputs and configuration. |
| Check the numerical formulation | Review units, channel geometry, flow regime, heat-transfer correlation and prescribed wall relationship. | Assumptions and justification for each modelling choice. |
| Establish convergence | Refine axial discretisation and COMSOL mesh; assess solver tolerance and transient step sensitivity where applicable. | A convergence table using the same physical case and defined comparison quantities. |
| Check conservation | Evaluate energy and mass balances for each implementation within its actual scope. | Balance residuals and the terms included or excluded. |
| Compare like with like | Match geometry, stream flow rates, humidity, temperatures and boundary conditions. | Outlet temperatures, field comparisons and discrepancy metrics under matched inputs. |
| Validate physically | Measure temperature, humidity, flow rate and pressure drop on a test rig. | Instrument uncertainty, repeated measurements, calibration data and model errors. |
| Assess system performance | Measure fan/pump power and water consumption; define a comparison cooling system. | Cooling duty, power boundary, water use and clearly defined efficiency metrics. |

Further model development could add a separately solved wet-stream balance, explicit separating-wall resistance and a regenerative extraction formulation. Each addition should be verified on a documented baseline before claiming improved predictive accuracy.

The goal is to reduce uncertainty and support a design decision. More complex modelling alone does not establish better accuracy.
