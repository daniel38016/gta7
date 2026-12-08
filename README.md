# GTA 7

**Play it in your browser (no install):** https://daniel38016.github.io/gta7/

A 3D open-city driving game built with JavaScript and three.js, plus a terminal version written in pure Bash.

## 3D browser game (index.html)

Drive the city, grab the green cash and outrun the police. Every pickup raises your wanted level and sends another cop after you. Survive 90 seconds to escape.

| Key | Action |
|---|---|
| W / S or Up / Down | Gas / brake |
| A / D or Left / Right | Steer |

Built with JavaScript and three.js (WebGL): real-time shadows, collision detection, a chase camera and police pursuit AI. Hosted on GitHub Pages.

## Terminal version (gta7.sh)

A small arcade shooter in pure Bash. It runs in a Linux or WSL terminal (Bash 4+) with nothing to install.

```bash
git clone https://github.com/daniel38016/gta7.git
cd gta7
bash gta7.sh
```

| Key | Action |
|---|---|
| A / D or arrow keys | Move |
| Space | Shoot |
| Q | Quit |

Enemies (red W) fall from the top. Shoot them for 10 points each. You start with 3 lives and lose one each time an enemy reaches the bottom. Enemies speed up every 100 points.

## Also in this repo

proc_check.sh prints load average, memory, kernel version and disk usage from /proc.

## Disclaimer

This is an independent hobby project. It is not affiliated with or endorsed by Rockstar Games or the Grand Theft Auto series.
