// Independent seven-point interval proof. Trig bounds are integer Taylor
// enclosures. Subset dynamic programming bounds Hamilton paths.
'use strict';
const S=2**20, T=2**13, quarter=T/4, n=7, m=6, target=6*S-1;
const F=2n**50n, B=BigInt(S);
const ceilDiv=(a,b)=>(a+b-1n)/b; // nonnegative integers
const xlo=[],xhi=[],ylo=[],yhi=[];

function polynomial(x0,x1,sine){
  // Bound positive term magnitudes at every stage, for x in [x0/F,x1/F].
  let low=sine?x0:F,high=sine?x1:F,sumLo=low,sumHi=high;
  for(let j=1;j<=13;j++){
    const degree=BigInt(2*j+Number(sine)), den=F*F*(degree-1n)*degree;
    low=low*x0*x0/den;
    high=ceilDiv(high*x1*x1,den);
    if(j%2){sumLo-=high;if(j!==13)sumHi-=low;}
    else {sumLo+=low;sumHi+=high;}
  }
  // Lower sum ends at the negative term j=13, upper sum at j=12.
  if(sumLo<0n)throw Error('negative first-quadrant Taylor lower bound');
  return [Number(sumLo*B/F),Number(ceilDiv(sumHi*B,F))];
}
for(let i=0;i<quarter;i++){
  let c,s;
  if(i===0){c=[S,S];s=[0,0];}
  else{
    const base=2n*BigInt(i)*F, den=10000000n*BigInt(T);
    const lo=base*31415926n/den, hi=ceilDiv(base*31415927n,den);
    c=polynomial(lo,hi,false);s=polynomial(lo,hi,true);
    if(c[0]<0||s[0]<0)throw Error('first-quadrant floor needs a sign check');
  }
  for(let q=0;q<4;q++){
    const t=i+q*quarter;
    xlo[t]=c[0];xhi[t]=c[1];ylo[t]=s[0];yhi[t]=s[1];
    [c,s]=[[-s[1],-s[0]],c];
  }
}
xlo[T]=xhi[T]=S;ylo[T]=yhi[T]=0;
function arc(a,b){
  return [a<=2*quarter&&b>=2*quarter?-S:Math.min(xlo[a],xlo[b]),
    a===0||b===T?S:Math.max(xhi[a],xhi[b]),
    a<=3*quarter&&b>=3*quarter?-S:Math.min(ylo[a],ylo[b]),
    a<=quarter&&b>=quarter?S:Math.max(yhi[a],yhi[b])];
}
function ceilRoot(z){
  let v=Math.floor(Math.sqrt(z));
  while(v*v<z) v++;
  while(v>0&&(v-1)*(v-1)>=z)v--;
  return v;
}
function outside(a,b,p){
  const u=a[0]-p[1],v=a[1]-p[0],w=a[2]-p[3],x=a[3]-p[2];
  const h=b[0]-p[1],j=b[1]-p[0],k=b[2]-p[3],l=b[3]-p[2];
  return Math.max(u*k,u*l,v*k,v*l)<Math.min(w*h,w*j,x*h,x*j);
}
function boundary(lo,hi){
  const c=lo<=2*quarter&&hi>=2*quarter?-S:Math.min(xlo[lo],xlo[hi]);
  return ceilRoot(2*S*S-2*S*c);
}
const dp=new Int32Array(n*(1<<n)),edges=new Int32Array(n*n);
// Expand the routine Held--Karp recurrence once; its integer sums fit int32.
const rows=[];
for(let mask=1;mask<1<<n;mask++)for(let end=0;end<n;end++){
  if(!(mask>>end&1))continue;
  const prev=mask^(1<<end);
  if(!prev)continue;
  const pred=[];
  for(let j=0;j<n;j++)if(prev>>j&1)pred.push('d['+(n*prev+j)+']+e['+(n*j+end)+']');
  rows.push('d['+(n*mask+end)+']='+ (pred.length===1?pred[0]:'Math.min('+pred.join(',')+')')+';');
}
rows.push('return Math.min('+Array.from({length:n},(_,i)=>'d['+(n*((1<<n)-1)+i)+']').join(',')+');');
const shortest=new Function('d','e',rows.join('\n'));

function cover(k){
  const last=Math.ceil(T*(k-1)/k);
  const box=Array.from({length:k-1},(_,j)=>j===0?[0,Math.ceil(T/3)]:
    j===k-2?[T/2,last]:[0,last]);
  for(let j=k;j<n;j++)box.push([-S,S],[-S,S]);
  let visits=0,local=0;
  function rec(){
    visits++;
    const angle=[[0,0],...box.slice(0,k-1)];
    for(let i=1;i<k;i++)for(let j=0;j<i;j++)if(angle[j][0]>angle[i][1])return;
    if(angle[1][0]>angle[k-1][1]-angle[k-2][0])return;
    for(let i=1;i<k;i++)if(angle[i][0]-angle[i-1][1]>T-angle[k-1][0])return;
    const pts=angle.map(iv=>arc(...iv));
    for(let i=k;i<n;i++){
      const idx=k-1+2*(i-k), p=[...box[idx],...box[idx+1]];
      if(i>k&&pts[i-1][0]>p[1])return;
      const x=Math.max(0,p[0],-p[1]),y=Math.max(0,p[2],-p[3]);
      if(x*x+y*y>S*S)return;
      for(let j=0;j<k;j++)if(outside(pts[j],pts[(j+1)%k],p))return;
      pts.push(p);
    }
    if(k===m&&angle.every(([a,b],i)=>96*(i*T-m*a)<=m*T&&96*(m*b-i*T)<=m*T)
        && pts[m].every(z=>Math.abs(z)<=S/16)){local++;return;}
    for(let i=0;i<n;i++)for(let j=0;j<i;j++){
      const a=pts[i],b=pts[j],dx=Math.max(a[1]-b[0],b[1]-a[0]),dy=Math.max(a[3]-b[2],b[3]-a[2]);
      let d=Math.min(2*S,ceilRoot(dx*dx+dy*dy));
      if(i<k)d=Math.min(d,boundary(Math.max(0,angle[i][0]-angle[j][1]),angle[i][1]-angle[j][0]));
      edges[i*n+j]=edges[j*n+i]=d;
    }
    if(shortest(dp,edges)<=target)return;
    let best=-1,j=-1;
    for(let i=0;i<box.length;i++){
      const w=box[i][1]-box[i][0],weight=i<k-1?5*S:T;
      if(w>1&&w*weight>best){best=w*weight;j=i;}
    }
    if(j<0)throw Error('Unresolved '+JSON.stringify(box));
    const [a,b]=box[j],mid=Math.floor((a+b)/2);
    box[j]=[a,mid];rec();box[j]=[mid,b];rec();box[j]=[a,b];
  }
  rec();
  console.log(JSON.stringify({k,visits,local,unresolved:0}));
}
const cases=process.argv.slice(2).map(Number);
for(const k of cases.length?cases:[3,4,5,6]){
  if(!Number.isInteger(k)||k<3||k>6)throw Error('Hull size 3 to 6 required');
  cover(k);
}
