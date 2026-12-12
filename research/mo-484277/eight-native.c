/* Independent fixed-point cover for eight disk points. Compile with
   cc -O3 -std=c99 eight-native.c -lm -o eight-native.
   The standard prototypes are given here so a minimal clang runtime suffices. */
extern int printf(const char *, ...);
extern int atoi(const char *);
extern double sqrt(double);
extern void exit(int);
typedef long long I;
#ifdef TAYLOR_AUDIT
enum { S=524288, Q=8192, P=2*Q, N=P/4, AX=8, KMAX=7, LEFT=3 };
#else
enum { S=1048576, Q=16384, P=2*Q, N=P/4, AX=8, KMAX=7, LEFT=4 };
#endif
static int cl[P+1],ch[P+1],sl[P+1],sh[P+1],dist[64],dp[2048],cut;
static int tri[168][4],quad[280][7],five[280][9],parts[840][3],nt,nq,nf,np;
static unsigned long long visits,local;
static int hull,dims,deepest;
typedef struct {int lo[13],hi[13];} Box;
typedef struct {int x0,x1,y0,y1;} Rect;
typedef struct {int lo[AX],hi[AX];} Shadow;
static int max(int a,int b){return a>b?a:b;}
static int min(int a,int b){return a<b?a:b;}
static int floor_div(I a,I b){
    I q=a>=0?a/b:-((-a+b-1)/b);
    if(q>2147483647)return 2147483647;
    if(q< -2147483647)return -2147483647;
    return (int)q;
}
static int ceil_div(I a,I b){return -floor_div(-a,b);}
static int iroot(I z){
    int r=(int)sqrt((double)z);
    while((I)r*r>z)--r;
    while((I)(r+1)*(r+1)<=z)++r;
    return r;
}
static int up_root(I z){int r=iroot(z);return r+((I)r*r<z);}
#ifdef TAYLOR_AUDIT
static I pos_ceil(I a,I d){return (a+d-1)/d;}
static void trig_first(int i,int sine,int *low,int *high){
    const I F=1LL<<29;
    I factor=2LL*i*(F/P),x0=factor*31415926/10000000,x1=pos_ceil(factor*31415927,10000000);
    I p=sine?x0:F,q=sine?x1:F,bot=p,top=q;
    for(int j=1;j<=13;j++){
        int d=2*j+sine;
        p=((p*x0/F)*x0/F)/((d-1)*d);
        q=pos_ceil(pos_ceil(pos_ceil(q*x1,F)*x1,F),(d-1)*d);
        if(j&1){bot-=q;if(j<13)top-=p;}else{bot+=p;top+=q;}
    }
    if(bot<0)exit(2);
    *low=(int)(bot/(F/S));*high=(int)pos_ceil(top,F/S);
}
#endif
static void table(void){
    cl[0]=ch[0]=sl[N]=sh[N]=S;
#ifdef TAYLOR_AUDIT
    for(int i=1;i<N;i++){trig_first(i,0,&cl[i],&ch[i]);trig_first(i,1,&sl[i],&sh[i]);}
#else
    for(int size=2;size<=N;size*=2){
        int step=N/size;
        for(int i=1;i<=size/2;i+=2){
            int a=i*step,b=2*a,v=N-a;
            cl[a]=iroot(((I)S*S+(I)S*cl[b])/2);
            ch[a]=up_root(((I)S*S+(I)S*ch[b])/2);
            sl[a]=floor_div((I)sl[b]*S,2*ch[a]);sh[a]=ceil_div((I)sh[b]*S,2*cl[a]);
            if(a!=v){cl[v]=sl[a];ch[v]=sh[a];sl[v]=cl[a];sh[v]=ch[a];}
        }
    }
#endif
    for(int i=0;i<N;i++){
        cl[N+i]=-sh[i];ch[N+i]=-sl[i];sl[N+i]=cl[i];sh[N+i]=ch[i];
        cl[2*N+i]=-ch[i];ch[2*N+i]=-cl[i];sl[2*N+i]=-sh[i];sh[2*N+i]=-sl[i];
        cl[3*N+i]=sl[i];ch[3*N+i]=sh[i];sl[3*N+i]=-ch[i];sh[3*N+i]=-cl[i];
    }
    cl[P]=ch[P]=S;cut=S+12*sl[P/14];
}
static int nbits(int a){int r=0;for(;a;a&=a-1)r++;return r;}
static void plans(void){
    for(int mask=0;mask<256;mask++){
        int n=nbits(mask);
        if(n!=3&&n!=4&&(LEFT==4||n!=5))continue;
        for(int i=0;i<8;i++)if(mask&(1<<i)){
            int rem[4],k=0;
            for(int j=0;j<8;j++)if(i!=j&&(mask&(1<<j)))rem[k++]=j;
            if(n==3){int *p=tri[nt++];p[0]=8*mask+i;p[1]=8*rem[0]+rem[1];p[2]=8*i+rem[0];p[3]=8*i+rem[1];}
            else if(n==4){
                int *p=quad[nq++];p[0]=8*mask+i;
                for(int a=0;a<3;a++){p[2*a+1]=8*(mask^(1<<i))+rem[a];p[2*a+2]=8*i+rem[a];}
            }else{
                int *p=five[nf++];p[0]=8*mask+i;
                for(int a=0;a<4;a++){p[2*a+1]=8*(mask^(1<<i))+rem[a];p[2*a+2]=8*i+rem[a];}
            }
            if(n==LEFT&&(LEFT!=4||(mask&1)))for(int j=0;j<8;j++)if(!(mask&(1<<j))){
                int *q=parts[np++];q[0]=8*mask+i;q[1]=8*i+j;q[2]=8*(255^mask)+j;
            }
        }
    }
    if(nt!=168||nq!=280||np!=(LEFT==4?560:840)||nf!=(LEFT==4?0:280))exit(2);
}
static void shadow_arc(int a,int b,int phase,int *lo,int *hi){
    int l=(a-phase+P)%P, r=l+b-a,end=r%P;
    *lo=((l<=P/2&&P/2<=r)||(l<=3*P/2&&3*P/2<=r))?-S:min(cl[l],cl[end]);
    *hi=(l==0||r>=P)?S:max(ch[l],ch[end]);
}
static I minprod(int a,int b,int c,int d){
    if(a>=0)return c>=0?(I)a*c:(I)b*c;
    if(b<=0)return d<=0?(I)b*d:(I)a*d;
    I x=(I)a*d,y=(I)b*c;return x<y?x:y;
}
static void tighten(int *p,int *q,int l,int h,I rhs){
    if(l>0)*q=min(*q,ceil_div(rhs,rhs>=0?l:h));
    if(h<0)*p=max(*p,-ceil_div(rhs,rhs>=0?-h:-l));
}
static int angular(Box *z,int *lo,int *hi){
    int k=hull;
    lo[0]=hi[0]=0;
    for(int i=1;i<k;i++){lo[i]=z->lo[i-1];hi[i]=z->hi[i-1];}
    for(int pass=0;pass<2;pass++){
        hi[1]=min(hi[1],hi[k-1]-lo[k-2]);hi[k-2]=min(hi[k-2],hi[k-1]-lo[1]);lo[k-1]=max(lo[k-1],lo[1]+lo[k-2]);
        for(int j=1;j<k;j++){
            hi[j-1]=min(hi[j-1],hi[j]);lo[j]=max(lo[j],lo[j-1]);
            hi[j]=min(hi[j],Q+hi[j-1]-lo[k-1]);hi[k-1]=min(hi[k-1],Q+hi[j-1]-lo[j]);
            lo[j-1]=max(lo[j-1],lo[j]+lo[k-1]-Q);
        }
        for(int j=0;j<k;j++)if(lo[j]>hi[j])return 0;
    }
    for(int j=1;j<k;j++){
        for(int i=0;i<j;i++)if(lo[i]>hi[j])return 0;
        z->lo[j-1]=lo[j];z->hi[j-1]=hi[j];
    }
    lo[k]=hi[k]=Q;return 1;
}
static int enclose(Box *z,int *lo,int *hi,Shadow *pr,Rect *box){
    int k=hull;Shadow hullPr;
    for(int j=0;j<AX;j++){
        hullPr.lo[j]=S;hullPr.hi[j]=-S;
        for(int i=0;i<k;i++){
            shadow_arc(2*lo[i],2*hi[i],j*P/(2*AX),&pr[i].lo[j],&pr[i].hi[j]);
            hullPr.lo[j]=min(hullPr.lo[j],pr[i].lo[j]);hullPr.hi[j]=max(hullPr.hi[j],pr[i].hi[j]);
        }
    }
    Rect normal[KMAX];I support[KMAX];
    for(int i=0;i<k;i++){
        box[i]=(Rect){pr[i].lo[0],pr[i].hi[0],pr[i].lo[4],pr[i].hi[4]};
        int l=lo[i]+lo[i+1],r=hi[i]+hi[i+1];
        shadow_arc(l,r,0,&normal[i].x0,&normal[i].x1);
        shadow_arc(l,r,N,&normal[i].y0,&normal[i].y1);
        support[i]=(I)S*ch[max(0,lo[i+1]-hi[i])];
    }
    for(int i=k;i<8;i++){
        int a=k-1+2*(i-k);
        Rect v={max(z->lo[a],hullPr.lo[0]),min(z->hi[a],hullPr.hi[0]),max(z->lo[a+1],hullPr.lo[4]),min(z->hi[a+1],hullPr.hi[4])};
        if(i>k)v.x0=max(v.x0,box[i-1].x0);
        if(v.x0>v.x1||v.y0>v.y1)return 0;
        for(int j=0;j<k;j++){
            Rect u=normal[j];
            tighten(&v.x0,&v.x1,u.x0,u.x1,support[j]-minprod(u.y0,u.y1,v.y0,v.y1));if(v.x0>v.x1)return 0;
            tighten(&v.y0,&v.y1,u.y0,u.y1,support[j]-minprod(u.x0,u.x1,v.x0,v.x1));if(v.y0>v.y1)return 0;
        }
        int x=max(0,max(v.x0,-v.x1)),y=max(0,max(v.y0,-v.y1));
        if((I)x*x+(I)y*y>(I)S*S)return 0;
        int xmax=up_root((I)S*S-(I)y*y),ymax=up_root((I)S*S-(I)x*x);
        v.x0=max(v.x0,-xmax);v.x1=min(v.x1,xmax);v.y0=max(v.y0,-ymax);v.y1=min(v.y1,ymax);
        for(int j=0;j<AX;j++){
            int s=j*P/(2*AX);
            I low=minprod(cl[s],ch[s],v.x0,v.x1)+minprod(sl[s],sh[s],v.y0,v.y1);
            I neg=minprod(-ch[s],-cl[s],v.x0,v.x1)+minprod(-sh[s],-sl[s],v.y0,v.y1);
            pr[i].lo[j]=max(hullPr.lo[j],floor_div(low,S));pr[i].hi[j]=min(hullPr.hi[j],-floor_div(neg,S));
            if(pr[i].lo[j]>pr[i].hi[j])return 0;
        }
        box[i]=v;z->lo[a]=v.x0;z->hi[a]=v.x1;z->lo[a+1]=v.y0;z->hi[a+1]=v.y1;
    }
    return 1;
}
static int shortest(void){
    for(int j=0;j<nt;j++){int *p=tri[j];dp[p[0]]=dist[p[1]]+min(dist[p[2]],dist[p[3]]);}
    for(int j=0;j<nq;j++){int *p=quad[j];dp[p[0]]=min(dp[p[1]]+dist[p[2]],min(dp[p[3]]+dist[p[4]],dp[p[5]]+dist[p[6]]));}
    for(int j=0;j<nf;j++){
        int *p=five[j];
        dp[p[0]]=min(min(dp[p[1]]+dist[p[2]],dp[p[3]]+dist[p[4]]),min(dp[p[5]]+dist[p[6]],dp[p[7]]+dist[p[8]]));
    }
    int best=0x7fffffff,key=-1;
    for(int j=0;j<np;j++){int *p=parts[j],n=dp[p[0]]+dist[p[1]]+dp[p[2]];if(n<=cut)return -1;if(n<best){key=j;best=n;}}
    return key;
}
static void chain(int idx,int *out,int step){
    int mask=idx/8,end=idx%8;
    for(;;){
        *out=end;mask^=1<<end;if(!mask)break;
        out+=step;
        int best=0x7fffffff,nxt=-1;
        for(int j=0;j<8;j++)if(mask&(1<<j)){
            int rem=mask^(1<<j),len=dist[8*end+j];
            if(rem&&!(rem&(rem-1))){int h=0;while(!(rem&(1<<h)))h++;len+=dist[8*j+h];}
            else if(rem)len+=dp[8*mask+j];
            if(len<best){best=len;nxt=j;}
        }
        end=nxt;
    }
}
static int tangent(const int *lo,const int *hi,const int *path){
    I R=0;int fixed=0,coef[8]={0};
    for(int i=1;i<8;i++){
        int a=path[i-1],b=path[i];if(a>b){int t=a;a=b;b=t;}
        if(b>=hull){fixed+=dist[8*a+b];continue;}
        int l=max(0,lo[b]-hi[a]),h=hi[b]-lo[a],t=LEFT==4?(2*l+h)/3:(l+2*h)/3;
        /* Any boundary chord is concave in the ordered angular difference,
           including nonconsecutive pairs. */
        fixed+=2*sh[t];coef[a]-=cl[t];coef[b]+=cl[t];
        R+=(I)(ch[t]-cl[t])*(h-t)-(I)cl[t]*t;
    }
    for(int j=0;j<hull;j++)R+=(I)coef[j]*(coef[j]>=0?hi[j]:lo[j]);
    return fixed+(R>=0?ceil_div(710*R,113*Q):ceil_div(666*R,106*Q));
}
/* Jointly convex Cartesian edge sums attain a maximum over a product of
   rectangles at rectangle corners. A block can alternatively use an
   independent edge cap. Partition the path using the cheaper bounds. */
static int mixed_bound(const Rect *box,const int *path,int tangent_full){
    int C[7][4][4],cost[8],base=tangent_full;
    for(int i=1;i<8;i++){
        int j=path[i-1],k=path[i];if(j<hull&&k<hull)continue;
        base-=dist[8*j+k];
        Rect a=box[j],b=box[k];
        for(int s=0;s<4;s++)for(int t=0;t<4;t++){
            int x=((s&1)?a.x1:a.x0)-((t&1)?b.x1:b.x0),y=((s&2)?a.y1:a.y0)-((t&2)?b.y1:b.y0);
            C[i-1][s][t]=up_root((I)x*x+(I)y*y);
        }
    }
    cost[0]=0;for(int j=1;j<8;j++)cost[j]=0x3fffffff;
    for(int begin=0;begin<7;begin++){
        int a=path[begin],b=path[begin+1],best=cost[begin];
        if(a<hull&&b<hull){cost[begin+1]=min(cost[begin+1],best);continue;}
        cost[begin+1]=min(cost[begin+1],best+dist[8*a+b]);
        int old[4]={0};
        for(int end=begin;end<7;end++){
            if(path[end]<hull&&path[end+1]<hull)break;
            int next[4],upper=0;
            for(int t=0;t<4;t++){
                next[t]=max(max(old[0]+C[end][0][t],old[1]+C[end][1][t]),max(old[2]+C[end][2][t],old[3]+C[end][3][t]));
                upper=max(upper,next[t]);
            }
            for(int t=0;t<4;t++)old[t]=next[t];
            cost[end+1]=min(cost[end+1],best+upper);
        }
    }
    return base+cost[7];
}
static void visit(Box z,int depth){
    visits++;deepest=max(deepest,depth);
    int k=hull,lo[8],hi[8];Shadow pr[8];Rect box[8];
    if(!angular(&z,lo,hi)||!enclose(&z,lo,hi,pr,box))return;
    if(k==7){
        int yes=1;
        for(int i=0;i<7;i++)yes&=48*(i*Q-7*lo[i])<=7*Q&&48*(7*hi[i]-i*Q)<=7*Q;
        if(yes&&box[7].x0>=-S/8&&box[7].x1<=S/8&&box[7].y0>=-S/8&&box[7].y1<=S/8){local++;return;}
    }
    for(int i=0;i<8;i++)for(int j=0;j<i;j++){
        int highest=0;I square=4LL*S*S;
        for(int t=0;t<4;t++){
            int x=max(pr[i].hi[t]-pr[j].lo[t],pr[j].hi[t]-pr[i].lo[t]);
            int y=max(pr[i].hi[t+4]-pr[j].lo[t+4],pr[j].hi[t+4]-pr[i].lo[t+4]);
            highest=max(highest,max(x,y));I a=(I)x*x+(I)y*y;if(a<square)square=a;
        }
        int d=min(up_root(square),ceil_div((I)highest*S,cl[P/32]));
        if(i<k){int a=max(0,lo[i]-hi[j]),b=hi[i]-lo[j];d=min(d,2*((a<=N&&N<=b)?S:max(sh[a],sh[b])));}
        dist[8*i+j]=dist[8*j+i]=d;
    }
    int which=shortest();if(which<0)return;
    int path[8];chain(parts[which][0],path+LEFT-1,-1);chain(parts[which][2],path+LEFT,1);
    int *sel=parts[which],joint=min(tangent(lo,hi,path),dp[sel[0]]+dist[sel[1]]+dp[sel[2]]);
    if(joint<=cut||mixed_bound(box,path,joint)<=cut)return;
    int key=-1;I score=-1;
    for(int i=0;i<dims;i++){
        int width=z.hi[i]-z.lo[i];I weight=i<k-1?(LEFT==4?5:6)*S:Q;
        if(width>1&&width*weight>score){score=width*weight;key=i;}
    }
    if(key<0){printf("unresolved\n");exit(1);}
    int a=z.lo[key],b=z.hi[key],mid=(a+b)/2; /* use floor also on negatives */
    if(a+b<0&&(a+b)%2)--mid;
    z.hi[key]=mid;visit(z,depth+1);z.hi[key]=b;z.lo[key]=mid;visit(z,depth+1);
}
static void cover(int k){
    if(k<3||k>7)exit(2);
    hull=k;dims=k-1+2*(8-k);visits=local=0;deepest=0;Box z={{0},{0}};
    int last=(Q*(k-1)+k-1)/k;
    for(int i=0;i<k-1;i++){z.lo[i]=i==k-2?Q/2:0;z.hi[i]=i==0?(Q+2)/3:last;}
    for(int i=k-1;i<dims;i++){z.lo[i]=-S;z.hi[i]=S;}
    visit(z,0);printf("k=%d cells=%llu local=%llu depth=%d unresolved=0\n",k,visits,local,deepest);
}
int main(int argc,char **argv){
    table();plans();if(argc==1)for(int k=3;k<=6;k++)cover(k);
    for(int i=1;i<argc;i++)cover(atoi(argv[i]));
    return 0;
}
