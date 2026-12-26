# Semi-Automatic Liquid Filling and Assembly Machine

**Deepchand Yadav | Mechanical design and team leadership | BE Mechanical Engineering | 2021-2022**

An industry-sponsored, five-person team project to design and fabricate a four-station machine for liquid mosquito-repellent bottles. The work brought together mechanical design, jigs and fixtures, pneumatic pressing, powered roller capping, fabrication and prototype testing.

**Status:** assembled team prototype. Bottles are moved manually between stations; this is a semi-automatic machine, with no claim of automatic conveyance or PLC sequencing.

![Assembled team prototype, front view](images/machine-front.png)

## The engineering problem

Small-scale bottle packaging involves several different operations: filling, assembling a wick and bung, inserting that assembly into the bottle and closing the cap. Each operation needs suitable part positioning and tooling. The project explored how these operations could be brought into one compact workstation with modular fixtures and assisted pressing/capping.

The design objective was a practical machine that could be fabricated and assembled by the team, rather than a fully automated production line.

## My contribution

- Led a five-member team through design, fabrication, assembly and prototype testing.
- Contributed to approximately 20 custom mechanical components, including fixtures, mounting arrangements and support structures.
- Produced SolidWorks parts and assemblies, technical/fabrication drawings, assembly layouts and a master Bill of Materials.
- Applied DFM/DFA considerations, load/stress calculations and fastener selection to component and assembly decisions.
- Contributed to fabrication, assembly, troubleshooting and testing with the team.

The machine and photographs are collective project outputs. My leadership and design contribution do not imply that I individually designed or fabricated every part.

## How the machine works

| Station | Operation | Main engineering consideration |
|---|---|---|
| 1. Liquid filling | Bottle is located on a fixture and filled through the nozzle arrangement. | Bottle/nozzle positioning and control of fill quantity. |
| 2. Wick pressing | Pneumatic pressing inserts the wick into the bung. | Guiding the small parts and supporting them during insertion. |
| 3. Bung insertion | A guided press seats the wick-and-bung assembly in the filled bottle. | Bottle support, alignment and insertion force. |
| 4. Roller capping | A motor-driven roller arrangement forms the cap around the bottle neck. | Roller alignment, bottle location and closure consistency. |

Containers are positioned and transferred manually. The project report describes foot-pedal actuation of the pneumatic operations.

![Four-station process layout](images/machine-layout.png)

## Design decisions and their rationale

| Decision | Engineering rationale | Trade-off or next check |
|---|---|---|
| Manual transfer between stations | Keeps the prototype architecture simpler than a conveyor-based line. | Output depends on operator transfer and positioning. |
| Dedicated jigs and fixtures | Locate components relative to the nozzle, pressing tools and rollers. | Repeatability and changeover need measured verification. |
| Pneumatic pressing | Provides assisted linear motion for insertion operations. | Force, stroke, alignment and isolation require appropriate controls. |
| Powered roller capping | Applies rotary motion to the closure operation. | Closure quality must be checked against the chosen bottle and cap. |
| Bolted mounting and adjustable arrangements | Supports assembly, access and potential tooling changes. | Every product change requires renewed fit, force and process checks. |

These explain the design intent; they are not measured cost or productivity comparisons.

## Outcomes and impact

**Demonstrated:** a four-station concept progressed from CAD and documentation to a fabricated and assembled team prototype. The deliverables connected component design, fixture positioning, BOM preparation and workshop assembly in one project.

**Practical value:** the machine illustrates how mechanical tooling and assisted operations can be integrated into a small packaging workstation. Its modular arrangements provide a starting point for future product-specific development.

**Performance evidence:** the report mentions a 45 mL fill in about 3 seconds and describes a wider operation sequence taking 1-2 minutes. These statements refer to different scopes. No repeat-trial dataset is included here, so neither is treated as a validated overall production rate. No percentage labour saving, accuracy improvement or commercial throughput is claimed.

## Project photographs

| Filling station | Wick pressing |
|---|---|
| ![Filling station](images/machine-filling.png) | ![Wick pressing station](images/machine-wick.png) |

| Bung insertion | Roller capping |
|---|---|
| ![Bung insertion station](images/machine-bung.png) | ![Roller capping station](images/machine-roller.png) |

![Rear view of the team prototype](images/machine-back.png)

## Verification and future development

The next development cycle should establish a measured baseline before optimising the machine:

1. Review guarding, pinch points, electrical arrangements and pneumatic isolation before trials.
2. Define bottle, cap, wick, bung and liquid requirements, including acceptance criteria for each station.
3. Measure fill variation, insertion quality, closure quality, transfer time and station cycle time over repeat runs.
4. Improve fixture location and adjustment based on observed variation.
5. Evaluate automated transfer only after individual station performance is stable.

See [verification plan](docs/verification-plan.md) for proposed measurements and [engineering explanation](docs/engineering-explanation.md) for a concise presentation of the project.

## Files and evidence

```text
README.md                         Engineering case study
docs/engineering-explanation.md   Design reasoning and interview explanation
docs/verification-plan.md         Proposed trials and acceptance process
images/                          Existing portfolio project photographs
```

The native CAD assemblies, fabrication drawings and original BOM are not included in this upload. The project therefore documents the engineering work and prototype evidence; it is not a complete fabrication-release package.

**Published project paper:** [Design and Fabrication of Semi-Automatic Liquid Filling Machine](https://www.ijirset.com/upload/2022/april/145_Design_NC.pdf). The team report was also consulted when preparing this description. Original report calculations have not been independently revalidated for manufacturing release.

**Portfolio:** [Detailed machine case study](https://portfoliodeepchand.netlify.app/#machine-case)

This is team academic/industry-sponsored work. No blanket open-source licence is applied to the team design or third-party publication.

## Retrospective manufacturing quality documentation

- [Preliminary PFMEA](docs/pfmea.md)
- [Proposed control plan](docs/control-plan.md)

These are retrospective development exercises, not original production-approved documents.
