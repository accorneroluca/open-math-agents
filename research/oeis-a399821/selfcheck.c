/* Compare the pruned native search with direct enumeration on small inputs. */
#define main threshold_main
#include "native.c"
#undef main

static unsigned long state=0x456789ab;
static unsigned long randword(void){
    state=(1664525*state+1013904223)&0xffffffffUL;
    return state;
}
static int plain(const int *x,int n,const int *active,int count){
    if(n<B)return 0;
    if(!count)return 1;
    int p=ps[active[0]],occupied[32]={0};
    for(int j=0;j<n;j++)occupied[x[j]%p]=1;
    for(int r=0;r<p;r++)if(!occupied[r])return plain(x,n,active+1,count-1);
    for(int r=0;r<p;r++){
        int buffer[60],k=0;
        for(int j=0;j<n;j++)if(x[j]%p!=r){
            if(k&&x[j]-buffer[k-1]>9){
                if(k>=B&&plain(buffer,k,active+1,count-1))return 1;
                k=0;
            }
            buffer[k++]=x[j];
        }
        if(k>=B&&plain(buffer,k,active+1,count-1))return 1;
    }
    return 0;
}
int main(void){
    int small[]={11,13,17,19,23,29,31},active[7];
    for(int i=0;i<7;i++){
        int p=small[i];ps[i]=p;active[i]=i;
        for(int x=0;x<MAX;x++){int r=x%p;rem[i][x]=r;masks[i][r].w[x/64]|=1ULL<<(x&63);}
    }
    int yes=0,no=0;
    for(int t=0;t<4000;t++){
        int x[60],n=24+randword()%31;Bits s={{0}};
        x[0]=randword()%83;
        for(int j=1;j<n;j++)x[j]=x[j-1]+1+randword()%9;
        for(int j=0;j<n;j++)s.w[x[j]/64]|=1ULL<<(x[j]&63);
        B=n-(randword()%9);limit=10000000;nodes=0;stop=0;
        int want=plain(x,n,active,7),have=rec(&s,active,7);
        if(stop||want!=have){printf("mismatch at %d target %d %d %d\n",t,B,want,have);return 1;}
        if(have)yes++;else no++;
    }
    printf("matched 4000 decisions (%d feasible, %d infeasible)\n",yes,no);
    return 0;
}
