# Zaid Al-Qaisi, portfolio

The source of my portfolio: https://engzaq.github.io/portfolio/

A plain HTML page with no build step and no outside services. The racing line, the lap simulation, the trained steering
network and the fuzzy speed rules all run in the visitor's browser.

| File | What it is |
|---|---|
| `index.html` | The page: text, styles and scripts |
| `track.js` | The hall map from our car's LiDAR, and the racing lines |
| `laps.js` | Laps the real car recorded on 21 December 2026, and that day's map |
| `steer-net.js` | The trained steering network from our AI course project |
| `zaid-alqaisi-cv.pdf` | My CV |
| `fonts/` | Saira and Atkinson Hyperlegible Next, with their licences |
| `set-domain.sh` | Moves the site to its own domain |

To see it locally, run `python3 -m http.server 8000` in this folder and open http://localhost:8000.

The car is a team project with Moatasem and Ahmad: [EngZaq/f1tenth_uj](https://github.com/EngZaq/f1tenth_uj)
