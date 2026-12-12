/* Decide A399821(9)>=B within the reflected prefix components supplied by
   roots.py. Compile with clang -O3 -march=native native.c -o tuple-search. */
#if __has_include(<stdio.h>)
#include <stdio.h>
#include <stdlib.h>
#else
/* The portable Lean Windows toolchain provides a CRT but omits C headers. */
extern int printf(const char *,...);
extern int fprintf(void *,const char *,...);
extern void *fopen(const char *,const char *);
extern int fclose(void *);
extern int fscanf(void *,const char *,...);
extern int fflush(void *);
extern int atoi(const char *);
extern void exit(int);
#endif
typedef unsigned long long U;
enum{W=64,MAX=4096,NP=150,MAXP=1024,QP=16,MAXN=1200};
typedef struct{U w[W+1];} Bits;
typedef struct{int idx,num;U opt[QP];} Dom;
typedef struct{unsigned short residue,lo,hi;} Branch;
static int B,ps[NP],total,root,stop,wit[MAXN],nwit;
static U nodes,limit;
static unsigned short rem[NP][MAX];
static Bits masks[NP][MAXP];
static int pc(U x){return __builtin_popcountll(x);}
static int low(U x){return __builtin_ctzll(x);}
static U ones(int n){return n==64?~0ULL:(1ULL<<n)-1;}
static int positions(const Bits *s,int *x){
    int n=0;
    for(int j=0;j<W;j++)for(U a=s->w[j];a;a&=a-1)x[n++]=64*j+low(a);
    return n;
}
static void project(const Bits *s,int p,int span,U *out){
    int q=(p+63)/64;for(int j=0;j<q;j++)out[j]=0;
    for(int z=0;z<span;z+=p){
        int j=z>>6,b=z&63;
        for(int i=0;i<q&&j+i<W;i++){
            U a=s->w[j+i]>>b;
            if(b)a|=s->w[j+i+1]<<(64-b);
            out[i]|=a;
        }
    }
    if(p&63)out[q-1]&=ones(p&63);
}
static int cutchild(const Bits *s,int idx,int r,int l,int h,Bits *t){
    if(l>h)return 0;
    int n=0;
    for(int j=0;j<W;j++){
        U a=0;
        if(j>=l/64&&j<=h/64){
            a=s->w[j]&~masks[idx][r].w[j];
            if(j==l/64)a&=~0ULL<<(l&63);
            if(j==h/64)a&=ones((h&63)+1);
        }
        if(t)t->w[j]=a;
        n+=pc(a);
    }
    if(t)t->w[W]=0;
    return n;
}
static void edges(const int *x,int n,const int *art,int na,int idx,int *L,int *H){
    const int p=ps[idx],D=n-B;
    for(int r=0;r<p;r++){L[r]=x[0];H[r]=x[n-1];}
    for(int h=0;h<na;h++){
        int j=art[h],r=rem[idx][x[j]];
        if(j<D)L[r]=x[j]+1;
        else if(j>=B&&x[j]-1<H[r])H[r]=x[j]-1;
    }
}
static int rec(const Bits *s,const int *active,int count);
static int decision(const Bits *s,const int *active,int count){
    if(++nodes>limit){stop=1;return 0;}
    static int x[MAXN],art[MAXN];
    int n=positions(s,x),na=0,D=n-B,span=x[n-1]+1;
    Bits force={{0}};
    if(D<0)return 0;
    for(int j=0;j<n;j++){
        int critical=D==0||j==0||j==n-1||x[j+1]-x[j-1]>9;
        if(!critical)continue;
        art[na++]=j;
        if(j>=D&&j<B)force.w[x[j]/64]|=1ULL<<(x[j]&63);
    }
    static Dom domains[NP];
    int m=0,pending[NP];
    for(int h=0;h<count;h++){
        int idx=active[h],p=ps[idx],nw=(p+63)/64;U occ[QP];
        project(s,p,span,occ);
        int full=1;
        for(int j=0;j<nw;j++)if(occ[j]!=(j==nw-1&&p%64?ones(p%64):~0ULL)){full=0;break;}
        if(!full)continue;
        Dom *d=domains+m;d->idx=idx;d->num=0;
        project(&force,p,span,d->opt);
        for(int j=0;j<nw;j++){
            d->opt[j]=~d->opt[j]&occ[j];d->num+=pc(d->opt[j]);
        }
        if(!d->num)return 0;
        int v=m++;
        /* Insert the narrowest domains first. */
        while(v&&domains[v-1].num>domains[v].num){Dom tmp=domains[v-1];domains[v-1]=domains[v];domains[v]=tmp;v--;}
    }
    if(!m){nwit=B;for(int i=0;i<B;i++)wit[i]=2*(x[i]-x[0]);return 1;}
    static int choices[MAXP],L[MAXP],H[MAXP],good[MAXP];
    int selected=-1,nb=1000000,which[12],nm=0,bestloss=0;
    Bits covered={{0}};
    for(int h=0;h<m&&h<10;h++){
        Dom *d=&domains[h];int idx=d->idx,p=ps[idx],wc=(p+63)/64;
        int ng=0,minraw=MAXN,minfresh=MAXN,mincut=MAXN;
        Bits now={{0}};
        edges(x,n,art,na,idx,L,H);
        for(int j=0;j<wc;j++)for(U opts=d->opt[j];opts;opts&=opts-1){
            int r=64*j+low(opts);Bits t;
            int newN=cutchild(s,idx,r,L[r],H[r],&t);
            if(newN<B)continue;
            good[ng++]=r;
            int lost=0,fresh=0,freshcut=0;
            for(int w=x[0]/64;w<=x[n-1]/64;w++){
                U hit=s->w[w]&masks[idx][r].w[w];
                now.w[w]|=hit;
                lost+=pc(hit);
                fresh+=pc(hit&~covered.w[w]);
                freshcut+=pc(s->w[w]&~t.w[w]&~covered.w[w]);
            }
            if(lost<minraw)minraw=lost;
            if(fresh<minfresh)minfresh=fresh;
            if(freshcut<mincut)mincut=freshcut;
        }
        if(!ng)return 0;
        if(bestloss+mincut>D)return 0;
        if(ng<nb){selected=idx;nb=ng;for(int j=0;j<ng;j++)choices[j]=good[j];}
        for(int z=0;z<nm;z++)minraw-=(x[n-1]-x[0])/(p*ps[which[z]])+1;
        bestloss+=minraw>minfresh?minraw:minfresh;
        which[nm++]=idx;
        for(int w=x[0]/64;w<=x[n-1]/64;w++)covered.w[w]|=now.w[w];
        /* Charging the j-th participating prime costs at most one pair
           intersection for each earlier one, CRT bounding every such pair. */
        if(bestloss>D)return 0;
        if(nb==1)break;
        if(h>=3&&d->num>nb+8)break;
    }
    int ma=0;for(int h=0;h<m;h++)if(domains[h].idx!=selected)pending[ma++]=domains[h].idx;
    edges(x,n,art,na,selected,L,H);
    /* A recursive child can reuse the large transient arrays above. */
    Branch branches[nb];
    for(int j=0;j<nb;j++){
        int r=choices[j];branches[j]=(Branch){r,L[r],H[r]};
    }
    for(int j=0;j<nb;j++){
        Bits t;Branch a=branches[j];cutchild(s,selected,a.residue,a.lo,a.hi,&t);
        if(rec(&t,pending,ma))return 1;
        if(stop)return 0;
    }
    return 0;
}
#ifdef TUPLE_CACHE
enum{SLOTS=65536};
static Bits failed[SLOTS];
static int used_slot[SLOTS];
static U hits;
#endif
static int rec(const Bits *s,const int *active,int count){
#ifdef TUPLE_CACHE
    U key=0x9e3779b97f4a7c15ULL;
    for(int w=0;w<W;w++)key=(key^s->w[w])*0x100000001b3ULL;
    unsigned slot=(unsigned)(key^(key>>32))&(SLOTS-1);
    if(used_slot[slot]){
        int j=0;while(j<W&&failed[slot].w[j]==s->w[j])j++;
        if(j==W){hits++;return 0;}
    }
#endif
    int result=decision(s,active,count);
#ifdef TUPLE_CACHE
    if(!result&&!stop){failed[slot]=*s;used_slot[slot]=1;}
#endif
    return result;
}
int main(int argc,char **argv){
    if(argc<6)return 2;
    B=atoi(argv[1]);int split=atoi(argv[2]);limit=(U)atoi(argv[4])*1000000ULL;
    if(B>900||B<750||split<17)return 2;
    for(int p=split+1;p<=B;p++){
        int prime=1;for(int a=2;a*a<=p;a++)if(p%a==0){prime=0;break;}
        if(!prime)continue;
        int k=total++;ps[k]=p;
        for(int x=0;x<MAX;x++){int r=x%p;rem[k][x]=r;masks[k][r].w[x/64]|=1ULL<<(x&63);}
    }
    void *in=fopen(argv[3],"r");int nr=0;
    if(!in||fscanf(in,"%d",&nr)!=1)return 2;
    int active[NP];for(int i=0;i<total;i++)active[i]=i;
    for(root=0;root<nr;root++){
        int n,prev=-1;Bits s={{0}};
        if(fscanf(in,"%d",&n)!=1||n>=MAXN||n< B||n>=2*B)return 2;
        for(int j=0;j<n;j++){
            int x;if(fscanf(in,"%d",&x)!=1||x<0||x>=MAX||(j&&(x<=prev||x-prev>9)))return 2;
            s.w[x/64]|=1ULL<<(x&63);prev=x;
        }
        if(rec(&s,active,total)){
            void *out=fopen(argv[5],"w");if(!out)return 2;
            for(int j=0;j<nwit;j++)fprintf(out,"%d%c",wit[j],j+1==nwit?'\n':' ');
            fclose(out);printf("witness B=%d root=%d nodes=%llu\n",B,root,nodes);return 0;
        }
        if(stop){printf("INCOMPLETE root %d/%d nodes %llu\n",root,nr,nodes);return 3;}
        if((root+1)%500==0){printf("finished %d/%d nodes %llu\n",root+1,nr,nodes);fflush(0);}
    }
    printf("INFEASIBLE B=%d roots=%d nodes=%llu\n",B,nr,nodes);return 0;
}
