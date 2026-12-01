# Explaining the project as an engineer

## A concise introduction

I led a five-person team developing a semi-automatic machine for liquid mosquito-repellent bottles. We integrated filling, wick pressing, bung insertion and roller capping into a four-station workstation. I contributed to SolidWorks models, technical drawings, fixtures, the BOM, assembly and testing. The project gave me experience connecting CAD design with workshop fabrication and the practical requirements of locating and assembling small components.

## The design reasoning

**Start with the operation.** A bottle, bung and wick need different support and tooling. Explain what each station must achieve before discussing the actuator or CAD software.

**Explain the interfaces.** The fixture positions the workpiece; the nozzle, pressing tool or rollers must act relative to that location. Misalignment can affect filling, insertion or closure, so location and guidance matter across the system.

**Explain the manufacturing decisions.** Mounts, support structures and bolted connections must be practical to fabricate and assemble. Drawings and the master BOM connect the CAD assembly to workshop work and purchased components.

**Explain the trade-off.** Manual transfer reduced the complexity of the prototype architecture, while making operation dependent on the user. Describe this as an architectural choice, not a proven economic optimisation.

**Finish with evidence and the next decision.** The team built and assembled the machine. Further development should start with a clear test plan and repeatability measurements before adding automation.

## Questions worth preparing for

| Question | What to explain |
|---|---|
| What did you personally design? | Name the specific parts you remember and show the corresponding drawing or image. Distinguish your contribution from the team's. |
| Why semi-automatic? | Manual positioning/transfer plus assisted operations; explain the prototype complexity trade-off. |
| How did you choose fixtures and fasteners? | Location, support, assembly access, expected loads and the calculations actually undertaken. Do not invent tolerances or a safety factor. |
| How fast is it? | Separate fill time from complete-cycle time; acknowledge that repeat-run throughput is not established here. |
| What would you improve? | Guarding, repeatable positioning, clear acceptance criteria, then data-led station development. |

## Technical scope

The report contains component and fastener calculations. Rechecking the load cases, units, material allowables, boundary assumptions and calculations is a prerequisite to reusing the design. Reported dimensions and calculations are evidence of project work, not an independently certified machine design.
