# Deepchand Yadav — Engineering Portfolio

Static portfolio site (HTML/CSS/JS, no build step) showcasing mechanical design, production engineering and simulation work.

## Structure

```text
index.html      Page content
styles.css      Styling (dark default, light toggle)
script.js       Navigation, filtering, lightbox, image placeholders
assets/         Project images (see list below)
netlify.toml    Netlify config (publishes the repo root)
```

## Images

Files in `assets/` (names are case-sensitive on Netlify). If an image is missing, its figure is hidden automatically.

| File | Content |
|---|---|
| machine-layout.png | Filling machine — process layout flowchart |
| machine-filling.png | Filling machine — Station 1, liquid filling |
| machine-wick.png | Filling machine — Station 2, wick pressing |
| machine-bung.png | Filling machine — Station 3, bung pressing |
| machine-roller.png | Filling machine — Station 4, roller capping |
| machine-front.png | Filling machine — front view |
| machine-back.png | Filling machine — rear view |
| paperplate-machine.png | Paper plate making machine — team prototype |
| dpec-geometry.png | Dissertation Fig. 1 — COMSOL geometry |
| dpec-mesh.png | Dissertation Fig. 2 — mesh |
| dpec-matlab.png | Dissertation Fig. 3 — MATLAB temperature profile |
| dpec-velocity.png | Dissertation Fig. 4 — velocity field |
| dpec-temperature.png | Dissertation Fig. 5 — temperature field |
| dpec-vapour.png | Dissertation Fig. 6 — vapour concentration |
| cubesat-stress.jpeg | CubeSat Case 1b equivalent stress |
| cubesat-deformation.jpeg | CubeSat Case 1b total deformation |
| certificate-solidworks.png | Udemy SolidWorks certificate |
| certificate-autocad.png | Udemy AutoCAD certificate |
| certificate-chilled-water.png | Udemy chilled water certificate |

## Local preview

Open `index.html` in a browser, or run `python -m http.server` in this folder and visit http://localhost:8000.

## Deploy

Netlify → Add new site → Import an existing project → GitHub → select this repo. Leave the build command empty; publish directory is `.` (already set in `netlify.toml`). Every push to `main` redeploys automatically.

## Detailed engineering projects

- [Semi-automatic liquid filling machine](projects/semi-automatic-liquid-filling-machine/): design rationale, four-station prototype, personal contribution, photographs and proposed verification plan.
- [Dew-point evaporative cooler](projects/dew-point-evaporative-cooler/): MATLAB code, native COMSOL model, numerical results, assumptions and validation roadmap.

## Manufacturing development and quality

- [STULZ process improvement](projects/manufacturing-process-improvement/README.md)
- [Arora NDT applications](projects/ndt-application-engineering/README.md)
- [Independent AS9100 learning exercise](projects/quality-engineering-as9100/README.md)
- [Electroforming desk study](projects/electroforming-process-study/README.md)
