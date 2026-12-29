#!/usr/bin/env bash
# Plays every level with real mouse input. Needs agent-browser and the site on :8123.
ab(){ agent-browser "$@" >/dev/null; }
js(){ agent-browser eval "$1" | tr -d '"\\'; }
px(){ js "(()=>{const s=iso([$1]);return [(s[0]-view[2])*view[0]+1,1-(s[1]-view[3])*view[1]].map((v,i)=>Math.round(v/2*(i?innerHeight:innerWidth))).join(' ')})()"; }
idle(){ for _ in $(seq 80); do [ "$(js "mode!='wait'&&!wick.from&&!wick.path.length&&N.length>0&&G.slice(1).every(g=>g.night||g.v==g.to)")" = true ] && return; sleep .3; done; echo TIMEOUT; }
level(){ for _ in $(seq 80); do [ "$(js "(mode=='play'||mode=='home')&&li==$1")" = true ] && { sleep 1; return; }; sleep .4; done; echo TIMEOUT-LEVEL; }
tapc(){ ab mouse move $(px "$1"); ab mouse down; ab mouse up; idle; }
drag(){ ab mouse move $(px "$1"); ab mouse down; for p in "${@:2}"; do ab mouse move $(px "$p"); sleep .1; done; ab mouse up; idle; }
st(){ js "JSON.stringify({lv:li,mode,wick:wickNode()?.w,v:G.slice(1).map(g=>g.v),lit:lamps.map(l=>l.lit)})"; }
shot(){ ab screenshot "/tmp/play-$1.png"; }
[ -n "$LIB" ] && return
ab eval "load(0);1"; sleep 1
drag 3,.5,-2 4.4,.5,-1.4 5,.5,0 4.4,.5,1.4 3,.5,2
tapc 1,.5,4; st; shot 1a
tapc 3,.5,0; drag 3,.5,2 4.4,.5,1.4 5,.5,0; tapc 9,3.5,1; st; sleep 5; shot 1c; level 1
tapc -1,.5,0; drag -1,.5,0 -1,1.5,0 -1,2.5,0; tapc -9,-1.5,-2; st; shot 2a
tapc -1,2.5,0; drag -1,2.5,0 -1,3.5,0 -1,4.5,0; tapc -1,1.5,-5; st; shot 2b; level 2
drag 4,3,0 4,2.4,1.8 4,0,3; tapc 4,2.5,6; st; shot 3a
tapc 8,.5,0; drag 4,0,3 4,2.4,1.8 4,3,0 4,2.4,-1.8 4,0,-3; tapc 2,-1.5,-6; st
drag 2,-1.5,-6 1,-1.5,-6 0,-1.5,-6; tapc -2,-3.5,-10; st; shot 3b
tapc 0,-1.5,-6; drag 0,-1.5,-6 -1.5,-1.5,-6 -3,-1.5,-6; tapc 0,2.5,2; st; shot 3c; level 3
bash "$(dirname "$0")/play4.sh"
