// Rigorous interval cover of the three- and four-hull-vertex cases.
// All endpoint arithmetic below is exact in binary64, except when an
// integer division or square root is proposed and then checked by squaring
// or multiplying exact integers.
'use strict';
const S=2**22, Q=2**15, P=2*Q, N=P/4;
function floorRatio(a,b) {
  let k=Math.floor(a/b);
  while (k*b>a) --k;
  while ((k+1)*b<=a) ++k;
  return k;
}
const ceilRatio=(a,b)=>-floorRatio(-a,b);
function floorRoot(a) {
  let k=Math.floor(Math.sqrt(a));
  while (k*k>a) --k;
  while ((k+1)*(k+1)<=a) ++k;
  return k;
}
function ceilRoot(a) {const k=floorRoot(a);return k+(k*k<a);}
const target=2*S+2*floorRoot(2*S*S);
function trigTable(){
  const cl=new Int32Array(P+1),ch=new Int32Array(P+1);
  const sl=new Int32Array(P+1),sh=new Int32Array(P+1);
  cl[0]=ch[0]=sl[N]=sh[N]=S;
  for(let size=2;size<=N;size*=2){
    const step=N/size;
    for(let i=1;i<=size/2;i+=2){
      let a=i*step,b=2*a,mirror=N-a;
      cl[a]=floorRoot((S*S+S*cl[b])/2);
      ch[a]=ceilRoot((S*S+S*ch[b])/2);
      sl[a]=floorRatio(sl[b]*S,2*ch[a]);
      sh[a]=ceilRatio(sh[b]*S,2*cl[a]);
      if(a!==mirror){cl[mirror]=sl[a];ch[mirror]=sh[a];sl[mirror]=cl[a];sh[mirror]=ch[a];}
    }
  }
  for(let i=0;i<N;i++){
    cl[N+i]=-sh[i];ch[N+i]=-sl[i];sl[N+i]=cl[i];sh[N+i]=ch[i];
    cl[2*N+i]=-ch[i];ch[2*N+i]=-cl[i];sl[2*N+i]=-sh[i];sh[2*N+i]=-sl[i];
    cl[3*N+i]=sl[i];ch[3*N+i]=sh[i];sl[3*N+i]=-ch[i];sh[3*N+i]=-cl[i];
  }
  cl[P]=ch[P]=S; sl[P]=sh[P]=0;
  return [cl,ch,sl,sh];
}
const [cl,ch,sl,sh]=trigTable();
function arcBox(a,b) {
  return [a<=2*N&&b>=2*N?-S:Math.min(cl[a],cl[b]),
          a===0||b===P?S:Math.max(ch[a],ch[b]),
          a<=3*N&&b>=3*N?-S:Math.min(sl[a],sl[b]),
          a<=N&&b>=N?S:Math.max(sh[a],sh[b])];
}
function chord(a,b) {
  return 2*(a<=N&&b>=N?S:Math.max(sh[a],sh[b]));
}
function minProd(a,b,c,d){return Math.min(a*c,a*d,b*c,b*d)}
function outsideArc(p,a,b,c,d){
  // Polygon on the left of the oriented chord; the outward normal bisects
  // the arc from the first boundary point to the second.
  const n=arcBox(a+c,b+d), gap=Math.max(0,c-b);
  return minProd(n[0],n[1],p[0],p[1])+minProd(n[2],n[3],p[2],p[3]) > ch[gap]*S;
}
function upperDistance(a,b) {
  const x=Math.max(a[1]-b[0],b[1]-a[0]),y=Math.max(a[3]-b[2],b[3]-a[2]);
  return Math.min(2*S,ceilRoot(x*x+y*y));
}
const routes=[];
function paths(xs,ys) {
  if(ys.length){for(let z of ys) paths([...xs,z],ys.filter(x=>x!==z));return;}
  if(xs[0]<xs[4]) routes.push(xs.slice(1).map((x,i)=>5*xs[i]+x));
}
paths([],[0,1,2,3,4]);

function cover(k) {
  const box=k===4?[[0,Q/2],[0,3*Q/4],[Q/2,3*Q/4],[-S,S],[-S,S]]:
    [[0,Math.ceil(Q/3)],[Q/2,Math.ceil(2*Q/3)],[-S,S],[-S,S],[-S,S],[-S,S]];
  let count=0,local=0,worst=0,unresolved=0;
  function visit(depth) {
    count++;worst=Math.max(worst,depth);
    const angles=[[0,0],...box.slice(0,k-1)];
    const [lastLo,lastHi]=angles[k-1],gmax=Q-lastLo;
    // Choose the final gap largest, and reflect so the first adjacent gap
    // is no larger than the other adjacent gap.
    if(angles[1][0]>lastHi-angles[k-2][0])return;
    if(angles.some((a,i)=>angles.slice(i+1).some(b=>a[0]>b[1])))return;
    for(let i=0;i<k-1;i++)if(angles[i+1][0]-angles[i][1]>gmax)return;
    const pts=angles.map(([a,b])=>arcBox(2*a,2*b));
    for(let i=k;i<5;i++){
      const j=k-1+2*(i-k),p=[...box[j],...box[j+1]];
      const x=Math.max(0,p[0],-p[1]),y=Math.max(0,p[2],-p[3]);
      if(x*x+y*y>S*S)return;
      if(i===4&&k===3&&pts[3][0]>p[1])return;
      for(let v=0;v<k;v++){
        const [c,d]=v===k-1?[Q,Q]:angles[v+1];
        if(outsideArc(p,...angles[v],c,d))return;
      }
      pts.push(p);
    }
    if(k===4 && angles.every(([a,b],i)=>i*Q/4-Q/128<=a&&b<=i*Q/4+Q/128)
        && pts[4].every(x=>Math.abs(x)<=S/16)) {local++;return;}
    const dist=new Int32Array(25);
    for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){
      let d=upperDistance(pts[i],pts[j]);
      if(j<k)d=Math.min(d,chord(Math.max(0,angles[j][0]-angles[i][1]),angles[j][1]-angles[i][0]));
      dist[i*5+j]=dist[j*5+i]=d;
    }
    for(const [a,b,c,d] of routes)
      if(dist[a]+dist[b]+dist[c]+dist[d]<=target)return;
    let best=-1,split=-1;
    for(let j=0;j<box.length;j++) {
      const w=box[j][1]-box[j][0],weight=j<k-1?6*S/Q:1;
      if(w>1&&w*weight>best){best=w*weight;split=j;}
    }
    if(split<0){if(unresolved++===0) console.log('unresolved',JSON.stringify(box));return;}
    const [a,b]=box[split],m=Math.floor((a+b)/2);
    box[split]=[a,m];visit(depth+1);
    box[split]=[m,b];visit(depth+1);
    box[split]=[a,b];
  }
  visit(0);
  console.log(JSON.stringify({k,count,local,worst,unresolved}));
  if(unresolved)process.exitCode=1;
}
const args=process.argv.slice(2);
for(const arg of args.length?args:['3','4']){
  if(arg!=='3'&&arg!=='4')throw Error('Use 3 or 4 hull vertices');
  cover(Number(arg));
}
