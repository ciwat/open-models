const fs=require('fs'),vm=require('vm'),assert=require('assert');
function mk(){const out=[];const sb={outlet:(n,...a)=>out.push([n,...a]),post(){}};vm.createContext(sb);vm.runInContext(fs.readFileSync('../runtime/camkeys.js','utf8'),sb);return{sb,out};}
const sum=(out,k)=>out.filter(o=>o[0]===0&&o[1]===k).reduce((a,o)=>a+o[2],0);
let {sb,out}=mk();
const K=c=>c.charCodeAt(0);
sb.key(K('w'));for(let i=0;i<60;i++)sb.bang();
assert(sum(out,'ty')>0.5&&Math.abs(sum(out,'tx'))<1e-6,'W moves +y at az 0');
out.length=0;sb.keyup(K('w'));sb.bang();assert(out.length===0,'keyup stops');
sb.az(90);sb.key(K('w'));for(let i=0;i<60;i++)sb.bang();assert(sum(out,'tx')<-0.5,'W at az 90 moves -x');
sb.keyup(K('w'));out.length=0;sb.az(0);
sb.key(K('d'));sb.bang();assert(sum(out,'tx')>0,'D strafes right');sb.keyup(K('d'));
out.length=0;sb.key(K('E'));sb.bang();const up1=sum(out,'tz');out.length=0;sb.keyup(K('e'));sb.key(K('e'));sb.bang();assert(up1>2.5*sum(out,'tz'),'shift boosts 3x');sb.keyup(K('e'));
out.length=0;sb.key(K('l'));sb.bang();assert(sum(out,'az')>0,'L orbits');sb.keyup(K('l'));
sb.key(K('i'));out.length=0;sb.bang();assert(sum(out,'tilt')<0);sb.keyup(K('i'));
sb.key(K('r'));out.length=0;sb.bang();assert(sum(out,'dist')<0,'R zoom in');sb.keyup(K('r'));
out.length=0;sb.key(K('h'));assert(out.some(o=>o[0]===1),'H home');
sb.key(K('w'));sb.key(27);out.length=0;sb.bang();assert(out.length===0,'ESC clears');
sb.enable(0);sb.key(K('w'));sb.bang();assert(out.length===0,'disabled');sb.enable(1);
out.length=0;sb.mouse(100,100,1,0,0,0);sb.mouse(150,120,1,0,0,0);sb.bang();assert(sum(out,'az')<0&&sum(out,'tilt')>0,'drag orbits');
sb.mouse(0,0,0,0,0,0);out.length=0;sb.mouse(100,100,1,0,0,1);sb.mouse(150,100,1,0,0,1);sb.bang();assert(sum(out,'tx')<0,'shift-drag pans');
sb.mouseidle();sb.anything();

// ---- walk mode ----
{
  let t=1e6; let {sb,out}=mk(); sb.Date=class{getTime(){t+=16.7;return Math.floor(t);}}; const K=c=>c.charCodeAt(0);
  sb.floor(-0.88); sb.pot(1.16); sb.eye(1.5); sb.az(0);
  sb.walk(1);
  const P=()=>{const o=out.filter(o=>o[0]===2&&o[1]==='position').pop();return{x:o[2],y:o[3],z:o[4]};};
  const L=()=>{const o=out.filter(o=>o[0]===2&&o[1]==='lookat').pop();return{x:o[2],y:o[3],z:o[4]};};
  const run=n=>{for(let i=0;i<n;i++)sb.bang();};
  const p0=P(); assert(Math.abs(p0.z-(-0.88+1.5))<0.03,'eye height above floor'); assert(p0.y<-1.5,'spawns on the camera side');
  assert(L().z<p0.z,'starts looking slightly down');
  run(5); assert(Math.hypot(P().x-p0.x,P().y-p0.y)<0.01,'idle stays put');
  sb.key(K('w')); run(60); let q=P(); assert(q.y>p0.y+0.1,'W walks toward the cauldron');
  run(400); q=P(); assert(Math.hypot(q.x,q.y)>=1.16-1e-6&&Math.hypot(q.x,q.y)<1.19,'stops at the pot wall');
  sb.keyup(K('w'));
  sb.key(K('s')); run(60); sb.keyup(K('s')); const a1=P(); run(4); const a2=P();
  assert(Math.hypot(a2.x-a1.x,a2.y-a1.y)>0.0005,'inertia on release'); run(200); const a3=P(); run(10); assert(Math.hypot(P().x-a3.x,P().y-a3.y)<1e-4,'comes to rest');
  // mouselook
  sb.mouse(100,100,1,0,0,0); sb.mouse(160,100,1,0,0,0); sb.bang(); let l=L(),p=P();
  assert(l.x>p.x,'dragging right turns right'); sb.mouse(0,0,0,0,0,0);
  sb.mouse(100,100,1,0,0,0); sb.mouse(100,40,1,0,0,0); sb.bang(); l=L();p=P(); assert(l.z>p.z,'dragging up looks up'); sb.mouse(0,0,0,0,0,0);
  sb.mouse(100,100,1,0,0,0); for(let i=0;i<40;i++) sb.mouse(100,-900-i,1,0,0,0); sb.bang(); l=L();p=P();
  assert(Math.atan2(l.z-p.z,Math.hypot(l.x-p.x,l.y-p.y))<=85.01*Math.PI/180,'pitch clamped'); sb.mouse(0,0,0,0,0,0);
  // shift runs faster
  const dist=(cap)=>{sb.walk(0);sb.walk(1);const s0=P();sb.key(K(cap?'W':'w'));run(18);const e=P();sb.keyup(K('w'));return Math.hypot(e.x-s0.x,e.y-s0.y);};
  assert(dist(true)>1.5*dist(false),'shift runs');
  // crouch / stand
  const e0=P().z; sb.key(K('q')); run(60); sb.keyup(K('q')); assert(P().z<e0-0.3,'Q crouches');
  sb.key(K('e')); run(200); sb.keyup(K('e')); assert(P().z>e0+0.3,'E stands taller');
  assert(out.some(o=>o[0]===3&&o[1]==='camaz'),'camaz emitted');
  sb.walk(0); out.length=0; sb.key(K('w')); sb.bang(); assert(!out.some(o=>o[0]>=2),'orbit mode silent on walk outlets');
}
console.log('camkeys: ALL PASSED');
