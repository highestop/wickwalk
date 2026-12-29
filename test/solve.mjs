// Explores every reachable state of every level. Fails if a level is unsolvable, can strand
// the player, or has mechanisms that come to rest inside each other or the scenery.
import {readFileSync} from 'node:fs';
const src=readFileSync(new URL('../site/index.html',import.meta.url),'utf8').match(/\/\/#region logic[\s\S]*?\/\/#endregion/)[0];
const {LEVELS,build,graph,lampAt,locked,place}=new Function(src+'\n;return{LEVELS,build,graph,lampAt,locked,place}')();
const eq=(a,b)=>a.every((c,i)=>c===b[i]);
let bad=0;
for(const L of LEVELS){
  const G=build(L),cache={};
  const pose=v=>v.forEach((x,i)=>G[i+1].v=x);
  const at=(v,lit)=>cache[v+'|'+lit]??=(pose(v),graph(G,L.lamps.filter((_,i)=>lit>>i&1).map(l=>lampAt(G,l))));
  const onLamp=(n,l)=>l.g?n.g===l.g&&n.i===l.c:eq(n.w,l);
  const all=2**L.lamps.length-1,v0=L.mech.map(m=>m.at);
  const norm=(v,lit,g,i)=>{ // a state is a walkable island, named by its first tile
    const N=at(v,lit),n=N.find(n=>n.g===g&&n.i===i);if(!n)return null;
    const c=[n];for(const x of c)for(const m of x.near)if(!c.includes(m))c.push(m);
    return{v,lit,c,id:[v,lit,c.map(x=>x.g*100+x.i).sort((a,b)=>a-b)[0]].join('|')};
  };
  const s0=at(v0,0).find(n=>eq(n.w,L.start)),first=norm(v0,0,s0.g,s0.i);first.d=0;first.log=[];
  const seen=new Map([[first.id,first]]),q=[first],back=new Map(),wins=[];let hidden=0;
  for(let h=q.shift();h;h=q.shift()){
    if(h.done)continue;h.done=1;
    if(h.lit===all&&h.c.some(n=>eq(n.w,L.goal)))wins.push(h);
    const go=(s,cost,msg)=>{
      if(!s){hidden++;return}
      if(!back.has(s.id))back.set(s.id,[]);back.get(s.id).push(h.id);
      const o=seen.get(s.id);if(o&&o.d<=h.d+cost)return;
      s.d=h.d+cost;s.log=[...h.log,msg];seen.set(s.id,s);cost?q.push(s):q.unshift(s);
    };
    L.lamps.forEach((l,i)=>{const n=!(h.lit>>i&1)&&h.c.find(n=>onLamp(n,l));if(n)go(norm(h.v,h.lit|1<<i,n.g,n.i),0,`light ${i+1}`)});
    for(const n of h.c)L.mech.forEach((m,i)=>{
      const lit=L.lamps.filter((_,k)=>h.lit>>k&1);if(locked(G,lit,n.g,i+1))return;
      for(let x=m.lo;x<=m.hi;x++)if(x!==h.v[i]){
        const v=[...h.v];v[i]=x;if(m.link)v[m.link-1]=m.lo+m.hi-x;
        const riding=n.g===i+1||n.g===m.link;
        go(norm(v,h.lit,n.g,n.i),1,`mech${i+1} -> ${x}${riding?' (riding)':''}`);
      }
    });
  }
  const ok=new Set(wins.map(w=>w.id));for(const id of ok)for(const b of back.get(id)||[])ok.add(b);
  const stuck=[...seen.keys()].filter(id=>!ok.has(id));
  // cells that share a place in any resting pose
  let clash=0;const poses=new Set([...seen.values()].map(s=>s.v+''));
  for(const p of poses){pose(p.split(',').map(Number));const u=new Set();for(const g of G)for(const c of g.cells){const k=place(g,c).map(Math.round)+'';if(u.has(k))clash++;u.add(k)}}
  const best=wins.sort((a,b)=>a.d-b.d)[0];
  console.log(`${L.en}: ${best?'OK':'UNSOLVABLE'} moves=${best?.d} states=${seen.size} stranded=${stuck.length} hiddenWick=${hidden} clash=${clash}`);
  if(process.argv.includes('-v')&&best)console.log('  '+best.log.join('\n  '),'\n  winning poses:',[...new Set(wins.map(w=>w.v+''))].join(' / '));
  if(!best||stuck.length||clash)bad=1;
  if(stuck.length)console.log('  stranded e.g.',stuck.slice(0,4));
}
process.exit(bad);
