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

Place these files in `assets/` using exactly these names. Any missing image shows a labelled placeholder until added.

| File | Content |
|---|---|
| machine-filling.png | Filling machine — liquid filling station |
| machine-wick.png | Filling machine — wick pressing |
| machine-bung.png | Filling machine — bung pressing |
| machine-roller.png | Filling machine — roller capping |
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
