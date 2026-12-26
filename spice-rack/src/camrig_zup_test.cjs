// camrig.js + camrig_zup.js together, no Max:  cd spice-rack/runtime && node ../src/camrig_zup_test.cjs
const fs=require('fs'),vm=require('vm'),assert=require('assert');
const read=f=>fs.readFileSync(f,'utf8');
function mkRig(){const out=[];let now=1000;const ctx={outlet:(i,...a)=>out.push([i,...a.flat()]),error:m=>{throw Error(m)},Date:{now:()=>now},messagename:''};
  vm.createContext(ctx);vm.runInContext(read('camrig.js'),ctx);
  return{ctx,out,run:n=>{for(let i=0;i<n;i++){now+=16;ctx.bang();}},send:(name,...a)=>{if(typeof ctx[name]==='function')ctx[name](...a);else{ctx.messagename=name;ctx.anything(...a);}}};}
function mkAd(){const out=[];const ctx={outlet:(i,...a)=>out.push([i,...a.flat()]),arrayfromargs:(...a)=>a.reduce((r,x)=>r.concat(typeof x==='object'?Array.from(x):[x]),[]),messagename:'',arguments:[]};
  vm.createContext(ctx);vm.runInContext(read('camrig_zup.js'),ctx);return{ctx,out};}
// wire: rig outlet 0 -> adapter; adapter outlet 1 -> rig
const rig=mkRig(),ad=mkAd(),cam={q:[0,0,0,1],p:[0,0,0]};
let camaz=null,lens=null;
function pump(){ // route messages
  let moved=true;
  while(rig.out.length||ad.out.length){
    const m=rig.out.shift(); if(m){ if(m[0]===0){ const [,name,...a]=m; if(name==='quat')ad.ctx.quat(...a); else if(name==='position')ad.ctx.position(...a); else {ad.ctx.messagename=name; ad.ctx.anything.apply(null,a);} } }
    const n=ad.out.shift(); if(n){ const [o,name,...a]=n; if(o===0){ if(name==='quat')cam.q=a; else if(name==='position')cam.p=a; else if(name==='lens_angle')lens=a[0]; } else if(o===1){ rig.send(name,...a);} else if(o===2){camaz=name;} }
  }
}
const tick=n=>{for(let i=0;i<n;i++){rig.run(1);pump();}};
const rot=(q,v)=>{const[x,y,z,w]=q,[a,b,c]=v;const t=[2*(y*c-z*b),2*(z*a-x*c),2*(x*b-y*a)];return[a+w*t[0]+(y*t[2]-z*t[1]),b+w*t[1]+(z*t[0]-x*t[2]),c+w*t[2]+(x*t[1]-y*t[0])];};
const fwd=()=>rot(cam.q,[0,0,-1]), up=()=>rot(cam.q,[0,1,0]);
const near=(a,b,e,m)=>assert(Math.abs(a-b)<e,`${m||''}: ${a} vs ${b}`);

rig.send('fixeddt',0.016667); ad.ctx.pot(1.01); ad.ctx.floor(-0.88); pump();
ad.ctx.init(); pump(); tick(400);   // glide to the home view
let f=fwd(), u=up();
assert(f[2]<-0.5&&f[1]>0.5,'3/4 view looks down and toward +y: '+f);
near(Math.hypot(...cam.p),2.6,0.05,'2.6 from the pivot'); near(cam.p[1],-2.6*Math.cos(40*Math.PI/180),0.05,'camera on the -y side'); assert(cam.p[2]>1.5,'camera above');
assert(u[2]>0.5,'up is +z'); near(Math.hypot(...f),1,1e-6,'unit forward');
assert(camaz!==null&&Math.abs(camaz)<1,'camaz ~0 on the -y side: '+camaz);
// walk mode: eye height, forward = view direction projected on the floor, walls stop us
rig.send('mode','walk'); rig.send('teleport',0,-0.88+1.65,2.6,0,0); tick(5);
f=fwd(); near(f[1],1,1e-6,'level view faces +y'); near(f[2],0,1e-6); near(cam.p[2],-0.88+1.65,1e-6,'walk eye height above the floor');
rig.send('keydown',119); tick(30); const y1=cam.p[1]; assert(y1>-2.6+0.5,'W moves toward the pot (+y)'); near(cam.p[0],0,1e-6);
tick(300); assert(Math.hypot(cam.p[0],cam.p[1])>1.01+0.3-0.05,'stopped by the pot wall: '+cam.p); rig.send('keyup',119);
assert(Math.abs(camaz)<1);
// strafe right = +x when facing +y
rig.send('teleport',0,-0.88+1.65,3.0,0,0); tick(5); const x0=cam.p[0]; rig.send('keydown',100); tick(30); rig.send('keyup',100); assert(cam.p[0]>x0+0.3,'D strafes right (+x)');
// yaw 90 left: camera faces -x, azimuth around the pot becomes +/-90
rig.send('teleport',3.0,-0.88+1.65,0,90,0); tick(60); near(Math.abs(camaz),90,2,'camaz follows the player: '+camaz); f=fwd(); assert(f[0]<-0.9||f[0]>0.9,'faces along x');
// floor bounds
rig.send('teleport',0,-0.88+1.65,3.0,0,0); tick(5); rig.send('keydown',115); tick(600); rig.send('keyup',115); assert(cam.p[1]>-3.7-1e-6&&cam.p[1]<-3.0,'floor edge stops S: '+cam.p[1]);
// fly mode through the same conversion
rig.send('mode','fly'); rig.send('teleport',0,0.5,2,0,-30); tick(40); f=fwd(); assert(f[2]<-0.3&&f[1]>0.7,'fly looks down: '+f);
// lens passthrough
rig.send('lens',50); pump(); assert(lens===50,'lens_angle passes through');
console.log('camrig + zup adapter: ALL PASSED');
