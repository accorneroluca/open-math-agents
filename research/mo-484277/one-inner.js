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
const n=Number(process.argv[2]),m=n-1;
if(![8,9,10,11].includes(n))throw Error('Use 8 through 11 points');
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
const target=n===8?S+12*sl[Math.floor(P/14)]:Math.floor(S*(n===9?6525:6591)/1000);
function restrict(p,idx,l,h,r){
  if(l>0)p[idx+1]=Math.min(p[idx+1],ceilRatio(r,r>=0?l:h));
  if(h<0)p[idx]=Math.max(p[idx],-ceilRatio(r,r>=0?-h:-l));
}
function hullClip(p,normals){
  for(const [nx,ny,h] of normals){
    restrict(p,0,...nx,h-minProd(...ny,p[2],p[3]));
    if(p[0]>p[1])return false;
    restrict(p,2,...ny,h-minProd(...nx,p[0],p[1]));
    if(p[2]>p[3])return false;
  }
  const x=Math.max(0,p[0],-p[1]),y=Math.max(0,p[2],-p[3]);
  if(x*x+y*y>S*S)return false;
  const xmax=ceilRoot(S*S-y*y),ymax=ceilRoot(S*S-x*x);
  p[0]=Math.max(p[0],-xmax);p[1]=Math.min(p[1],xmax);
  p[2]=Math.max(p[2],-ymax);p[3]=Math.min(p[3],ymax);
  return true;
}
function tangentSides(ang){
  const k=ang.length,anchors=[],slope=[],errors=[],constant=[];
  for(let i=0;i<k;i++){
    const a=ang[i],b=i===k-1?[Q,Q]:ang[i+1];
    const lo=Math.max(0,b[0]-a[1]),hi=Math.min(Q/2,b[1]-a[0]);
    const t=Math.floor((lo+hi)/2);
    anchors.push(t);slope.push(cl[t]);constant.push(2*sh[t]);
    errors.push((ch[t]-cl[t])*(hi-t));
  }
  const one=new Int32Array(k),two=new Int32Array(k*k);
  function get(i,j){
    let c=0,R=0;
    for(let v=0;v<k;v++){
      const prev=(v+k-1)%k;
      const l=v===i||v===j?0:slope[v],h=prev===i||prev===j?0:slope[prev];
      R+=(h-l)*ang[v][Number(h>=l)];
      if(v!==i&&v!==j){
        R+=errors[v]-slope[v]*anchors[v];c+=constant[v];
        if(v===k-1)R+=slope[v]*Q;
      }
    }
    return c+(R>=0?ceilRatio(710*R,113*Q):ceilRatio(666*R,106*Q));
  }
  for(let i=0;i<k;i++){
    one[i]=get(i,-1);
    for(let j=0;j<i;j++)two[i*k+j]=get(i,j);
  }
  one.double=two;
  return one;
}
function cover(k){
  const last=Math.ceil(Q*(k-1)/k),root=Array.from({length:k-1},(_,i)=>i===0?[0,Math.ceil(Q/3)]:i===k-2?[Q/2,last]:[0,last]);
  for(let i=k;i<n;i++)root.push([-S,S],[-S,S]);
  let count=0,local=0,worst=0;
  function visit(base,depth){
    count++;worst=Math.max(worst,depth);
    if(count%5000000===0)console.log('progress',k,count);
    const box=base.map(iv=>iv.slice()),ang=[[0,0],...box.slice(0,k-1)],f=ang[1],l=ang[k-1],v=ang[k-2];
    for(let pass=0;pass<3;pass++){
      f[1]=Math.min(f[1],l[1]-v[0]);v[1]=Math.min(v[1],l[1]-f[0]);l[0]=Math.max(l[0],f[0]+v[0]);
      for(let j=0;j<k-1;j++){
        const a=ang[j],b=ang[j+1];
        a[1]=Math.min(a[1],b[1]);b[0]=Math.max(b[0],a[0]);
        b[1]=Math.min(b[1],Q+a[1]-l[0]);l[1]=Math.min(l[1],Q+a[1]-b[0]);a[0]=Math.max(a[0],b[0]+l[0]-Q);
      }
      if(ang.some(([a,b])=>a>b))return;
    }
    for(let i=1;i<k;i++)for(let j=0;j<i;j++)if(ang[j][0]>ang[i][1])return;
    const pts=ang.map(([a,b])=>arcBox(2*a,2*b));
    const bounds=[Math.min(...pts.map(p=>p[0])),Math.max(...pts.map(p=>p[1])),
                  Math.min(...pts.map(p=>p[2])),Math.max(...pts.map(p=>p[3]))];
    const normals=ang.map(([a,b],i)=>{
      const [c,d]=i===k-1?[Q,Q]:ang[i+1],normal=arcBox(a+c,b+d);
      return [normal.slice(0,2),normal.slice(2),S*ch[Math.max(0,c-b)]];
    });
    for(let i=k;i<n;i++){
      const idx=k-1+2*(i-k),x=box[idx],y=box[idx+1];
      const p=[Math.max(x[0],bounds[0],i>k?pts[i-1][0]:-S),Math.min(x[1],bounds[1]),Math.max(y[0],bounds[2]),Math.min(y[1],bounds[3])];
      if(p[0]>p[1]||p[2]>p[3]||!hullClip(p,normals))return;
      pts.push(p);x[0]=p[0];x[1]=p[1];y[0]=p[2];y[1]=p[3];
    }
    if(n===8&&ang.every(([a,b],i)=>48*(i*Q-m*a)<=m*Q&&48*(m*b-i*Q)<=m*Q)
        && pts[m].every(z=>Math.abs(z)<=S/8)){local++;return;}
    const remaining=tangentSides(ang);
    const spokes=pts.slice(0,k).map((u,i)=>upperDistance(u,pts[k]));
    for(let i=0;i<k;i++)if(remaining[i]+Math.min(spokes[i],spokes[(i+1)%k])<=target)return;
    for(let i=0;i<k;i++)for(let j=0;j<i;j++)
      if(remaining.double[i*k+j]+Math.min(spokes[i]+spokes[(i+1)%k],spokes[j]+spokes[(j+1)%k],
          spokes[i]+spokes[j],spokes[(i+1)%k]+spokes[(j+1)%k])<=target)return;
    let score=-1,key=-1;
    for(let i=0;i<box.length;i++){
      const width=box[i][1]-box[i][0],weight=i<k-1?6*S:Q;
      if(width>1&&width*weight>score){score=width*weight;key=i;}
    }
    if(key<0)throw Error('Unresolved '+JSON.stringify(box));
    const [a,b]=box[key],mid=Math.floor((a+b)/2);
    box[key]=[a,mid];visit(box,depth+1);
    box[key]=[mid,b];visit(box,depth+1);
  }
  visit(root,0);
  console.log(JSON.stringify({k,count,local,worst,unresolved:0}));
}
cover(m);
