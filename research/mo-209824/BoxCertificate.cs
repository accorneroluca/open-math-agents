// Compile with csc /optimize+ BoxCertificate.cs. Run: BoxCertificate lowH highH numerator denominator [nodeBudget] [oneW].
// PASS certifies all relevant lattice polygons in the indicated reduced rectangle. OPEN and LIMIT never certify it.
using System;
using System.Collections.Generic;

class BoxCertificate {
    struct Pt {
        public int X,Y,Id;
        public Pt(int x,int y,int i){X=x;Y=y;Id=i;}
    }
    struct Dir {
        public int A,B,C,D;
        public Dir(int a,int b,int c,int d){A=a;B=b;C=c;D=d;}
    }
    // The following primitive row normals have integer complementary coordinates.
    static Dir[] dirs={new Dir(0,1,1,0),new Dir(1,0,0,-1),
        new Dir(1,-1,0,-1),new Dir(1,1,0,-1),new Dir(1,2,0,-1),
        new Dir(2,1,1,0),new Dir(1,-2,0,-1),new Dir(2,-1,-1,0)};
    int w,h,num,den,low,high,words,kMin,jMax;
    long nodes,budget;
    Pt[] grid;
    int[][] ys,xs;
    int[] cuts;
    bool exhausted;
    static int Floor(int a,int b){int q=a/b;return a<0&&a%b!=0?q-1:q;}
    static int Ceil(int a,int b){return -Floor(-a,b);}
    static int Cross(Pt a,Pt b,Pt c){return (b.X-a.X)*(c.Y-a.Y)-(b.Y-a.Y)*(c.X-a.X);}
    static bool Has(ulong[] mask,int i){return (mask[i>>6]&(1UL<<(i&63)))!=0;}
    static void Add(ulong[] mask,int i){mask[i>>6]|=1UL<<(i&63);}
    static void Del(ulong[] mask,int i){mask[i>>6]&=~(1UL<<(i&63));}
    static int Area(Pt[] poly){
        int s=0; for(int i=0;i<poly.Length;i++){Pt a=poly[i],b=poly[(i+1)%poly.Length];s+=a.X*b.Y-a.Y*b.X;} return s;
    }
    static int With(Pt[] poly,int area,Pt p){
        for(int i=0;i<poly.Length;i++)area-=Math.Min(0,Cross(poly[i],poly[(i+1)%poly.Length],p));
        return area;
    }
    static Pt[] Hull(Pt[] sorted){
        int n=sorted.Length;if(n<2)return sorted;
        Pt[] a=new Pt[2*n];int j=0;
        for(int i=0;i<n;i++){while(j>=2&&Cross(a[j-2],a[j-1],sorted[i])<=0)j--;a[j++]=sorted[i];}
        int bottom=j;
        for(int i=n-2;i>=0;i--){while(j>bottom&&Cross(a[j-2],a[j-1],sorted[i])<=0)j--;a[j++]=sorted[i];}
        Array.Resize(ref a,j-1);return a;
    }
    Pt[] GetPoints(ulong[] mask){
        var ps=new List<Pt>();foreach(Pt p in grid)if(Has(mask,p.Id))ps.Add(p);return ps.ToArray();
    }
    static void Range(Pt[] ps,int[] values,out int lo,out int hi){
        lo=int.MaxValue;hi=int.MinValue;
        foreach(Pt p in ps){lo=Math.Min(lo,values[p.Id]);hi=Math.Max(hi,values[p.Id]);}
    }
    static void Improve(ref int[] best,List<int> candidate){
        if(best==null||candidate.Count<best.Length)best=candidate.ToArray();
    }
    struct Side { public int X,Y,Lo,Hi; }
    static int Det(int a,int b,int x,int y){return a*y-b*x;}
    static bool Exact(Pt[] polygon,int limit){
        int D=0,bx=0,by=0;
        for(int i=0;i<polygon.Length;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++){
            Pt a=polygon[i],b=polygon[j],c=polygon[k];int area=Math.Abs(Cross(a,b,c));
            if(area<=D)continue;D=area;
            bx=limit*(Math.Abs(b.X-a.X)+Math.Abs(c.X-a.X))/D;
            by=limit*(Math.Abs(b.Y-a.Y)+Math.Abs(c.Y-a.Y))/D;
        }
        if(D<=0)return true;if(D>limit)return false;
        var sides=new List<Side>();
        for(int y=0;y<=by;y++)for(int x=y==0?1:-bx;x<=bx;x++){
            int lo=int.MaxValue,hi=int.MinValue;
            foreach(Pt p in polygon){int t=Det(x,y,p.X,p.Y);lo=Math.Min(lo,t);hi=Math.Max(hi,t);}
            if(hi-lo<=limit)sides.Add(new Side{X=x,Y=y,Lo=lo,Hi=hi});
        }
        for(int i=0;i<sides.Count;i++)for(int j=0;j<i;j++){
            Side u=sides[i],v=sides[j];int n=Det(u.X,u.Y,v.X,v.Y);
            if(n<0){Side t=u;u=v;v=t;n=-n;}
            if(n<D||n>limit||u.Hi-u.Lo>n||v.Hi-v.Lo>n)continue;
            for(int b=u.Hi-n;b<=u.Lo;b++)for(int c=-v.Lo-n;c<=-v.Hi;c++){
                if((c*u.X+b*v.X)%n==0&&(c*u.Y+b*v.Y)%n==0)return true;
            }
        }
        return false;
    }
    int OuterBox(Pt[] polygon,int current){
        for(int d=0;d<dirs.Length;d++){
            int y0,y1;Range(polygon,ys[d],out y0,out y1);int H=y1-y0;if(H==0)return 0;
            int xb=0,xt=0;foreach(Pt p in polygon){if(ys[d][p.Id]==y0)xb=xs[d][p.Id];if(ys[d][p.Id]==y1)xt=xs[d][p.Id];}
            for(int step=-1;step<=1;step++){
                int s=xt-xb+step,l=int.MaxValue,r=int.MinValue;
                foreach(Pt p in polygon){int t=H*xs[d][p.Id]-s*(ys[d][p.Id]-y0);l=Math.Min(l,t);r=Math.Max(r,t);}
                current=Math.Min(current,H*(Ceil(r,H)-Floor(l,H)));
            }
        }return current;
    }
    bool OnFace(Pt p,int f){
        switch(f){case 0:return p.Y==0;case 1:return p.X-p.Y==h-jMax;case 2:return p.X==h;
            case 3:return p.Y==w;case 4:return p.X-p.Y==-kMin;default:return p.X==0;}
    }
    static int Pair(Pt a,Pt b){return a.X*b.Y-a.Y*b.X;}
    // Minimum area of an inscribed polygon choosing one point in a known interval on
    // every face. Its signed area is affine in each separate contact. A required
    // face with several fixed contacts contributes both endpoints of their segment.
    static int ContactBound(Pt[] first,Pt[] last,bool[] fixedFace){
        int best=int.MaxValue;
        // Dynamic programming on a cycle with at most two choices per face.
        for(int s=0;s<(fixedFace[0]||first[0].Id==last[0].Id?1:2);s++){
            Pt start=s==0?first[0]:last[0];
            int[] cost={fixedFace[0]?Pair(first[0],last[0]):0,int.MaxValue};
            Pt[] prev={fixedFace[0]?last[0]:start,start};
            for(int i=1;i<6;i++){
                Pt[] q={first[i],last[i]};int[] next={int.MaxValue,int.MaxValue};
                for(int j=0;j<(fixedFace[i]||first[i].Id==last[i].Id?1:2);j++){
                    for(int t=0;t<2;t++)if(cost[t]!=int.MaxValue)
                        next[j]=Math.Min(next[j],cost[t]+Pair(prev[t],q[j]));
                    if(fixedFace[i])next[j]+=Pair(first[i],last[i]);
                }
                prev=q;if(fixedFace[i])prev[0]=last[i];cost=next;
            }
            for(int t=0;t<2;t++)if(cost[t]!=int.MaxValue)best=Math.Min(best,cost[t]+Pair(prev[t],start));
        }return best;
    }
    bool Witness(Pt[] inner,Pt[] outer,Pt[] pool,int limit,ref int[] best){
        // Completing a triangle of inner vertices always gives integer corners.
        // It often covers near-triangular branches in a direction of large coefficients.
        for(int i=0;i<inner.Length;i++)for(int j=0;j<inner.Length;j++)for(int k=j+1;k<inner.Length;k++){
            if(i==j||i==k)continue;Pt o=inner[i],a=inner[j],b=inner[k];int area=Cross(o,a,b);
            if(area<0){Pt t=a;a=b;b=t;area=-area;}if(area==0||area>limit)continue;
            bool contains=true;foreach(Pt p in inner){int u=Cross(o,a,p),v=Cross(o,p,b);
                if(u<0||u>area||v<0||v>area){contains=false;break;}}
            if(!contains)continue;
            int n=0;foreach(Pt p in pool){
                int u=Cross(o,a,p),v=Cross(o,p,b);
                if(u<0||u>area||v<0||v>area){cuts[n++]=p.Id;if(best!=null&&n>=best.Length)break;}
            }
            if(n==0)return true;
            if(best==null||n<best.Length){best=new int[n];Array.Copy(cuts,best,n);}
        }
        for(int d=0;d<dirs.Length;d++){
            int l0,l1,i0,i1;Range(outer,ys[d],out l0,out l1);Range(inner,ys[d],out i0,out i1);
            int[] starts={l0,i0},ends={l1,i1};
            for(int si=0;si<2;si++)for(int ei=0;ei<2;ei++){
                if((si>0&&i0==l0)||(ei>0&&i1==l1))continue;
                int y0=starts[si],y1=ends[ei],height=y1-y0;
                if(height<=0)continue;
                int length=limit/height;if(length<=0)continue;
                int leftX=0,rightX=0;
                foreach(Pt p in inner){if(ys[d][p.Id]==i0)leftX=xs[d][p.Id];if(ys[d][p.Id]==i1)rightX=xs[d][p.Id];}
                if(i1==i0)continue;
                int span=i1-i0;
                int s0=Ceil(height*(rightX-leftX-length),span),s1=Floor(height*(rightX-leftX+length),span);
                for(int s=s0;s<=s1;s++){
                    int lo=int.MaxValue,hi=int.MinValue;
                    foreach(Pt p in inner){int t=height*xs[d][p.Id]-s*(ys[d][p.Id]-y0);lo=Math.Min(lo,t);hi=Math.Max(hi,t);}
                    int c0=Ceil(hi-height*length,height),c1=Floor(lo,height);if(c0>c1)continue;
                    bool whole=y0==l0&&y1==l1;
                    int olo=int.MaxValue,ohi=int.MinValue;
                    foreach(Pt p in outer){int t=height*xs[d][p.Id]-s*(ys[d][p.Id]-y0);olo=Math.Min(olo,t);ohi=Math.Max(ohi,t);}
                    if(whole&&Math.Max(c0,Ceil(ohi-height*length,height))<=Math.Min(c1,Floor(olo,height)))return true;
                    // Bound the effort per slope. Every tested intercept gives a valid cut.
                    int cm=Math.Max(c0,Math.Min(c1,Floor(olo+ohi-height*length,2*height)));
                    int[] origins={cm,c0,c1};
                    for(int j=0;j<origins.Length;j++){
                        int c=origins[j];if(j>0&&(c==origins[0]||(j==2&&c==origins[1])))continue;
                        int n=0;
                        foreach(Pt p in pool){
                            int y=ys[d][p.Id],t=height*xs[d][p.Id]-s*(y-y0)-height*c;
                            if(y<y0||y>y1||t<0||t>height*length){
                                cuts[n++]=p.Id;if(best!=null&&n>=best.Length)break;
                            }
                        }
                        if(n==0)return true;
                        if(best==null||n<best.Length){best=new int[n];Array.Copy(cuts,best,n);}
                    }
                }
            }
        }
        return false;
    }
    bool Check(ulong[] required,ulong[] available,int cap){
        if(++nodes>budget){exhausted=true;return false;}
        var inner=Hull(GetPoints(required));int A=Area(inner);if(A>cap)return true;
        int maxL=-1,minR=w+1,maxB=-1,minT=h+1;
        foreach(Pt p in inner){
            if(p.X==0)maxL=Math.Max(maxL,p.Y);if(p.X==h)minR=Math.Min(minR,p.Y);
            if(p.Y==0)maxB=Math.Max(maxB,p.X);if(p.Y==w)minT=Math.Min(minT,p.X);
        }
        if(maxL>=minR||maxB>=minT)return true;
        var kept=new List<Pt>();var mask=(ulong[])available.Clone();
        foreach(Pt p in grid)if(Has(mask,p.Id)){
            if(With(inner,A,p)>cap ||(p.X==0&&p.Y>=minR)||(p.X==h&&p.Y<=maxL)||
                (p.Y==0&&p.X>=minT)||(p.Y==w&&p.X<=maxB)){Del(mask,p.Id);continue;}
            kept.Add(p);
        }
        Pt[] pool=kept.ToArray(),outer=Hull(pool);if(Area(outer)<low)return true;
        int minA=Math.Max(low,A);int[] best=null;
        var first=new Pt[6];var last=new Pt[6];var fixedFace=new bool[6];
        for(int s=0;s<6;s++){
            var choices=new List<int>();var req=new List<int>();
            foreach(Pt p in pool){
                if(!OnFace(p,s))continue;
                if(Has(required,p.Id))req.Add(p.Id);choices.Add(p.Id);
            }
            if(choices.Count==0)return true;
            if(req.Count==0)Improve(ref best,choices);else{fixedFace[s]=true;choices=req;}
            first[s]=grid[choices[0]];last[s]=grid[choices[choices.Count-1]];
            if(s>=3){Pt swap=first[s];first[s]=last[s];last[s]=swap;}
        }
        minA=Math.Max(minA,ContactBound(first,last,fixedFace));if(minA>cap)return true;
        int tighter=Math.Min(cap,Ceil(2*den*OuterBox(outer,w*h),num)-1);if(minA>tighter)return true;
        if(tighter+2<cap&&inner.Length>=3)return Check(required,mask,tighter);
        cap=tighter;
        if(inner.Length>=3&&Witness(inner,outer,pool,num*minA/(2*den),ref best))return true;
        if(best==null){
            int id=-1,raised=-1;
            foreach(Pt p in outer)if(!Has(required,p.Id)&&With(inner,A,p)>raised){id=p.Id;raised=With(inner,A,p);}
            if(id<0){
                if(Exact(inner,num*minA/(2*den)))return true;
                Console.Write("Uncovered hull:");foreach(Pt p in inner)Console.Write(" ({0},{1})",p.X,p.Y);
                Console.WriteLine();return false;
            }
            var next=(ulong[])required.Clone();Add(next,id);
            if(!Check(next,mask,cap))return false;
            Del(mask,id);return Check(required,mask,cap);
        }
        foreach(int id in best){
            if(Has(required,id))throw new Exception("cut already met");
            var next=(ulong[])required.Clone();Add(next,id);
            if(!Check(next,mask,cap))return false;
            Del(mask,id);
        }
        return true;
    }
    BoxCertificate(int W,int H,int N,int D,long B){
        w=W;h=H;num=N;den=D;budget=B;
        low=Ceil(3*w*h,4);high=Math.Min(Ceil(2*w*h*den,num)-1,Ceil(4*w*den,num-2*den)-1);
        grid=new Pt[(w+1)*(h+1)];cuts=new int[grid.Length];words=(grid.Length+63)/64;
        for(int x=0;x<=h;x++)for(int y=0;y<=w;y++){int i=x*(w+1)+y;grid[i]=new Pt(x,y,i);}
        ys=new int[dirs.Length][];xs=new int[dirs.Length][];
        for(int d=0;d<dirs.Length;d++){
            Dir v=dirs[d];ys[d]=new int[grid.Length];xs[d]=new int[grid.Length];
            if(Math.Abs(v.C*v.B-v.A*v.D)!=1)throw new Exception("nonunimodular coordinates");
            foreach(Pt p in grid){ys[d][p.Id]=v.A*p.X+v.B*p.Y;xs[d][p.Id]=v.C*p.X+v.D*p.Y;}
        }
    }
    string Run(){
        if(low>high)return "PASS";
        // Under a half-turn (k,j) maps to (w-j,w-k). Choose k+j<=w.
        for(kMin=0;kMin<=w;kMin++)for(jMax=0;jMax<=kMin&&kMin+jMax<=w;jMax++){
            var all=new ulong[words];foreach(Pt p in grid)
                if(-kMin<=p.X-p.Y&&p.X-p.Y<=h-jMax)Add(all,p.Id);
            if(!Check(new ulong[words],all,high))return exhausted?"LIMIT":"OPEN";
        }
        return "PASS";
    }
    static int Main(string[] args){
        int L=int.Parse(args[0]),H=int.Parse(args[1]),n=int.Parse(args[2]),d=int.Parse(args[3]);
        long b=args.Length>4?long.Parse(args[4]):10000000;
        int W=args.Length>5?int.Parse(args[5]):0;
        if(L<1||H>40||d<1||n<=2*d||n>1000||W>H)throw new ArgumentException();
        int code=0;
        for(int h=L;h<=H;h++)for(int w=W>0?W:1;w<=(W>0?W:h);w++){
            if(w>h)continue;var c=new BoxCertificate(w,h,n,d,b);string r=c.Run();
            Console.WriteLine("{0} x {1}: {2}  {3} nodes",w,h,r,c.nodes);
            if(r!="PASS")code=Math.Max(code,r=="OPEN"?1:2);
        }
        return code;
    }
}
