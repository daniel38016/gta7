#!/bin/bash
# GTA 7 - Terminal Shooter - run: bash gta7.sh
# Controls: A/D or arrow keys = move, SPACE = shoot, Q = quit
W=30; H=20
px=$((W/2)); score=0; lives=3; tick=0; speed=6
ex=(); ey=(); bx=(); by=()
cleanup() { tput cnorm; stty echo; printf '\e[0m\n'; }
trap cleanup EXIT
tput civis; stty -echo; clear
while true; do
key=""
IFS= read -rsn1 -t 0.05 key
if [[ $key == $'\e' ]]; then read -rsn2 -t 0.01 rest; key+=$rest; fi
case "$key" in
a|A|$'\e[D') ((px>0)) && ((px--)) ;;
d|D|$'\e[C') ((px<W-1)) && ((px++)) ;;
" ") bx+=($px); by+=($((H-2))) ;;
q|Q) break ;;
esac
((tick++))
nbx=(); nby=()
for i in "${!bx[@]}"; do
y=$((by[i]-1)); hit=0
for j in "${!ex[@]}"; do
if [[ ${ex[j]} -eq ${bx[i]} && ( ${ey[j]} -eq $y || ${ey[j]} -eq ${by[i]} ) ]]; then
unset 'ex[j]' 'ey[j]'; hit=1; ((score+=10)); break
fi
done
ex=("${ex[@]}"); ey=("${ey[@]}")
((hit==0 && y>=0)) && { nbx+=(${bx[i]}); nby+=($y); }
done
bx=("${nbx[@]}"); by=("${nby[@]}")
if ((tick % speed == 0)); then
nex=(); ney=()
for j in "${!ex[@]}"; do
y=$((ey[j]+1))
if ((y>=H-1)); then ((lives--)); else nex+=(${ex[j]}); ney+=($y); fi
done
ex=("${nex[@]}"); ey=("${ney[@]}")
((RANDOM % 2 == 0)) && { ex+=($((RANDOM % W))); ey+=(0); }
((score>0 && score % 100 == 0 && speed>2)) && ((speed--, score+=10))
fi
((lives<=0)) && break
out="\e[H\e[1;36m GTA 7  SCORE: $score   LIVES: $lives   (A/D move, SPACE shoot, Q quit)\e[0m\n"
for ((r=0; r<H; r++)); do
line=""
for ((c=0; c<W; c++)); do
ch=" "
for j in "${!ex[@]}"; do [[ ${ex[j]} -eq $c && ${ey[j]} -eq $r ]] && { ch="\e[31mW\e[0m"; break; }; done
for i in "${!bx[@]}"; do [[ ${bx[i]} -eq $c && ${by[i]} -eq $r ]] && { ch="\e[33m|\e[0m"; break; }; done
((r==H-1 && c==px)) && ch="\e[32mA\e[0m"
line+=$ch
done
out+="|$line|\n"
done
printf "$out"
done
clear
echo "GAME OVER - Final score: $score"
