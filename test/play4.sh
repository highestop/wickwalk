#!/usr/bin/env bash
# Level four with real mouse input, including moves that must be refused.
LIB=1 . "$(dirname "$0")/play.sh"
want(){ local got; got=$(js "$2"); [ "$got" = "$3" ] && echo "ok   $1" || echo "FAIL $1: $got (wanted $3)"; }
W="wickNode()?.w.join()"
ab eval "load(3);1"; sleep 1.5
tapc 0,.5,3; drag 0,.5,-2 1.4,.5,-1.4 2,.5,0 1.4,.5,1.4 0,.5,2
tapc 0,.5,2; want "lamp 1 lit on the arm" "lamps[0].lit" true; shot 4a
tapc -2,.5,2; drag 0,.5,2 1.4,.5,1.4 2,.5,0 1.4,.5,-1.4 0,.5,-2 -1.4,.5,-1.4 -2,.5,0; want "arm points west" "G[1].v" 2; shot 4b
tapc -2,.5,1; want "standing on a night tile" "G[wick.g].night" true
drag -2,.5,0 -1.4,.5,-1.4 0,.5,-2; want "light refuses to leave" "G[1].v" 2
tapc -5,.5,1; want "lamp 2 lit on the lift" "lamps[1].lit" true
drag -5,.5,1 -5,1.5,1 -5,3,1 -5,4.5,1; want "counterweight sank" "G[3].v" 0
tapc -5,1.5,-4; want "lamp 3 lit" "lamps[2].lit" true; shot 4c
tapc 0,1.5,-5; want "crossed the upper night tiles" "$W" 0,1,-5
drag -5,4.5,1 -5,3,1 -5,1.5,1 -5,.5,1; tapc 5,4.5,-2; want "aboard the counterweight" "wick.g" 3
drag 5,4.5,-2 5,3,-2 5,1.5,-2 5,.5,-2; tapc 7,1.5,1; want "all lamps lit" "lamps.every(l=>l.lit)" true; shot 4d
tapc 3,.5,0; want "stops where the light ends" "$W" 4,0,0
tapc 7,1.5,1; drag -2,.5,0 -1.4,.5,-1.4 0,.5,-2 1.4,.5,-1.4 2,.5,0; tapc 0,.5,0; want "back on the arm" "$W" 0,0,0; shot 4e
drag 2,.5,0 1.4,.5,1.4 0,.5,2; tapc -2,.5,2; want "back at the start" "$W" -2,0,2
drag 0,.5,2 1.4,.5,1.4 2,.5,0 1.4,.5,-1.4 0,.5,-2 -1.4,.5,-1.4 -2,.5,0
drag -5,4.5,1 -5,3.5,1 -5,2.5,1; want "lift at half height" "G[2].v+','+G[3].v" 2,2; shot 4f
tapc -6,-1.5,1; want "sky lantern" "mode" fly; sleep 3; shot 4g; level 0; want "ending" "mode" home
agent-browser errors
