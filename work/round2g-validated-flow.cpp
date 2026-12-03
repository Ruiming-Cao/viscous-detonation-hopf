// Taylor inclusion with outward MPFR arithmetic, including the variational system.
#include <mpfr.h>
#include <array>
#include <vector>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <algorithm>
#include <cstdlib>
#include <string>
using namespace std;
constexpr auto DN=MPFR_RNDD, UP=MPFR_RNDU;
struct I {
    mpfr_t l,u;
    I(double x=0){mpfr_init2(l,144);mpfr_init2(u,144);mpfr_set_d(l,x,DN);mpfr_set_d(u,x,UP);}
    I(const I& x):I(){mpfr_set(l,x.l,DN);mpfr_set(u,x.u,UP);}
    I(I&& x) noexcept:I(){mpfr_swap(l,x.l);mpfr_swap(u,x.u);}
    I& operator=(I x){mpfr_swap(l,x.l);mpfr_swap(u,x.u);return *this;}
    ~I(){mpfr_clear(l);mpfr_clear(u);}
    bool zero()const{return mpfr_zero_p(l)&&mpfr_zero_p(u);}
};
I decimal(const char* a,const char* b){
    I y;if(mpfr_set_str(y.l,a,10,DN)!=0 || mpfr_set_str(y.u,b,10,UP)!=0)throw runtime_error("invalid decimal");
    if(mpfr_greater_p(y.l,y.u))throw runtime_error("inverted interval");return y;
}
I operator+(const I&x,const I&y){I z;mpfr_add(z.l,x.l,y.l,DN);mpfr_add(z.u,x.u,y.u,UP);return z;}
I operator-(const I&x,const I&y){I z;mpfr_sub(z.l,x.l,y.u,DN);mpfr_sub(z.u,x.u,y.l,UP);return z;}
I operator*(const I&x,const I&y){
    I z; if(x.zero()||y.zero())return z;
    if(mpfr_sgn(x.l)>=0){
        mpfr_mul(z.l,mpfr_sgn(y.l)>=0?x.l:x.u,y.l,DN);
        mpfr_mul(z.u,mpfr_sgn(y.u)>=0?x.u:x.l,y.u,UP);
    }else if(mpfr_sgn(x.u)<=0){
        mpfr_mul(z.l,mpfr_sgn(y.u)>=0?x.l:x.u,y.u,DN);
        mpfr_mul(z.u,mpfr_sgn(y.l)>=0?x.u:x.l,y.l,UP);
    }else if(mpfr_sgn(y.l)>=0){
        mpfr_mul(z.l,x.l,y.u,DN);mpfr_mul(z.u,x.u,y.u,UP);
    }else if(mpfr_sgn(y.u)<=0){
        mpfr_mul(z.l,x.u,y.l,DN);mpfr_mul(z.u,x.l,y.l,UP);
    }else{
        I other;
        mpfr_mul(z.l,x.u,y.l,DN);mpfr_mul(other.l,x.l,y.u,DN);
        mpfr_mul(z.u,x.l,y.l,UP);mpfr_mul(other.u,x.u,y.u,UP);
        mpfr_min(z.l,z.l,other.l,DN);mpfr_max(z.u,z.u,other.u,UP);
    }
    return z;
}
I inv(const I&x){
    if(mpfr_sgn(x.l)<=0)throw domain_error("hot-chart inverse not bounded away from zero");
    I z;mpfr_ui_div(z.l,1,x.u,DN);mpfr_ui_div(z.u,1,x.l,UP);return z;
}
I expo(const I&x){I z;mpfr_exp(z.l,x.l,DN);mpfr_exp(z.u,x.u,UP);return z;}
I grow(const I& a,const I& b){
    I y,r;mpfr_min(y.l,a.l,b.l,DN);mpfr_max(y.u,a.u,b.u,UP);
    mpfr_sub(r.u,y.u,y.l,UP);mpfr_div_2ui(r.u,r.u,3,UP);
    mpfr_set_ui_2exp(r.l,1,-128,UP);mpfr_add(r.u,r.u,r.l,UP);
    mpfr_sub(y.l,y.l,r.u,DN);mpfr_add(y.u,y.u,r.u,UP);return y;
}
bool within(const I& a,const I& b){return mpfr_greater_p(a.l,b.l)&&mpfr_less_p(a.u,b.u);}
I hull(const I&a,const I&b){I z;mpfr_min(z.l,a.l,b.l,DN);mpfr_max(z.u,a.u,b.u,UP);return z;}
template<int N>struct Jet {I v;array<I,N>d{};Jet()=default;explicit Jet(const I&a):v(a){}};
template<int N>Jet<N> operator+(const Jet<N>&x,const Jet<N>&y){
    Jet<N> z(x.v+y.v);for(int j=0;j<N;++j)z.d[j]=x.d[j]+y.d[j];return z;}
template<int N>Jet<N> operator-(const Jet<N>&x,const Jet<N>&y){
    Jet<N> z(x.v-y.v);for(int j=0;j<N;++j)z.d[j]=x.d[j]-y.d[j];return z;}
template<int N>Jet<N> operator*(const Jet<N>&x,const Jet<N>&y){
    Jet<N> z(x.v*y.v);for(int j=0;j<N;++j)z.d[j]=x.d[j]*y.v+x.v*y.d[j];return z;}
template<int N>Jet<N> operator*(const I&a,const Jet<N>&x){
    Jet<N> z(a*x.v);for(int j=0;j<N;++j)z.d[j]=a*x.d[j];return z;}
template<int N>Jet<N> inverse(const Jet<N>&x){
    Jet<N> z(inv(x.v));if constexpr(N){I fac=I(-1)*z.v*z.v;for(int j=0;j<N;++j)z.d[j]=fac*x.d[j];}return z;}
template<int N>Jet<N> exponential(const Jet<N>&x){
    Jet<N> z(expo(x.v));for(int j=0;j<N;++j)z.d[j]=z.v*x.d[j];return z;}
struct Model{
    I V=decimal(".256021309485055003498814297118",".256021309485055003498814297119");
    I T=decimal(".9683221204539823687079956712",".9683221204539823687079956713");
    I k=decimal("9.05296050884126","9.05296050884129");
    I p=decimal(".01246",".01246"),q=decimal(".62",".62"),ig=decimal(".0664",".0664");
    I gap=T-ig,V2=V*V,a00=I(20)*(I(1)-I(2)*V+p),a10=I(20)*V*(V-I(1)-p),eg=I(1.5)*V-I(1)-p;
};
template<int N>using State=array<Jet<N>,4>;
template<int N>using Poly=vector<Jet<N>>;
template<int N>Jet<N> prod(const Poly<N>&x,const Poly<N>&y,int n){
    Jet<N> z;for(int i=0;i<=n;++i)z=z+x[i]*y[n-i];return z;}
// Return scaled order p coefficient at any admissible initial state.
// If lower is given, set it to the sum of the coefficients of orders <p.
template<int N>State<N> coeff(const State<N>&start,const Model&m,int p,const I&h,State<N>*lower=nullptr){
    array<Poly<N>,4> y;for(int j=0;j<4;++j){y[j].resize(p+1);y[j][0]=start[j];}
    const auto&[u,e,z,j]=y; Poly<N> invg(p),burn(p),uu(p),v2(p),en(p);
    for(int n=0;n<p;++n){
        if(n==0){invg[0]=inverse(e[0]+Jet<N>(m.gap));burn[0]=exponential(I(-2.5)*invg[0]);}
        else{Jet<N>s,t;for(int l=1;l<=n;++l){s=s+e[l]*invg[n-l];}
            invg[n]=I(-1)*(invg[0]*s);
            t=Jet<N>();for(int l=1;l<=n;++l)t=t+I(l)*invg[l]*burn[n-l];
            burn[n]=(I(-2.5)*inv(I(n)))*t;}
        uu[n]=prod(u,u,n);v2[n]=uu[n]+(I(2)*m.V)*u[n]+Jet<N>(n==0?m.V2:I(0));
        en[n]=m.eg*u[n]-e[n]-m.q*(z[n]+j[n])+I(.5)*uu[n];
        auto dz=I(20)*prod(v2,j,n);
        State<N> f={m.a00*u[n]-I(4)*e[n]-I(20)*uu[n],
          m.a10*u[n]-(I(20)*m.V)*(e[n]+m.q*(z[n]+j[n]))+I(20)*prod(u,en,n),
          dz,m.k*prod(burn,z,n)-dz};
        I fac=h*inv(I(n+1));for(int k=0;k<4;++k)y[k][n+1]=fac*f[k];
    }
    State<N> last;for(int k=0;k<4;++k){
        last[k]=y[k][p];if(lower)for(int n=p-1;n>=0;--n)(*lower)[k]=(*lower)[k]+y[k][n];}
    return last;
}
template<int N>State<N> picard(const State<N>&x,const Model&m,const I&h){
    I time=h;mpfr_set_zero(time.l,0);State<N> box=x;
    for(int it=0;it<64;++it){
        auto f=coeff(box,m,1,I(1));State<N> proposed;bool ok=it>0;
        for(int j=0;j<4;++j){
            proposed[j]=x[j]+time*f[j];ok=ok&&within(proposed[j].v,box[j].v);
            for(int k=0;k<N;++k)ok=ok&&within(proposed[j].d[k],box[j].d[k]);}
        if(ok)return box;
        for(int j=0;j<4;++j){
          if(!within(proposed[j].v,box[j].v))box[j].v=grow(proposed[j].v,box[j].v);
          for(int k=0;k<N;++k)if(!within(proposed[j].d[k],box[j].d[k]))box[j].d[k]=grow(proposed[j].d[k],box[j].d[k]);}
    }
    throw runtime_error("Picard inclusion failed");
}
void print(const I&v){if(!mpfr_number_p(v.l)||!mpfr_number_p(v.u)||mpfr_greater_p(v.l,v.u))throw runtime_error("invalid result");
    char a[96],b[96];mpfr_snprintf(a,sizeof(a),"%.48RDe",v.l);mpfr_snprintf(b,sizeof(b),"%.48RUe",v.u);
    cout<<" "<<a<<" "<<b;}
template<int N>void arc(int index,const double*x,const double*y,const double*J,double rho,
                       int steps,int order,const Model&m){
    State<N> val;I err=hull(I(-rho),I(rho));
    for(int k=0;k<4;++k){val[k].v=I(x[k]);if constexpr(N==4){val[k].v=val[k].v+err;val[k].d[k]=I(1);}}
    I h=I(.25)*inv(I(steps)),minV(10000),minGap(10000);double maxGapLower=0;int worstStep=0,worstIndex=0;
    for(int s=0;s<steps;++s){
        auto box=picard(val,m,h);State<N> low;
        I vol=m.V+box[0].v, gap=m.gap+box[1].v;
        if(mpfr_sgn(vol.l)<=0||mpfr_sgn(gap.l)<=0)throw domain_error("physical Picard box crosses a boundary");
        mpfr_min(minV.l,minV.l,vol.l,DN);mpfr_min(minGap.l,minGap.l,gap.l,DN);
        coeff(val,m,order,h,&low);auto tail=coeff(box,m,order,h);
        for(int j=0;j<4;++j){val[j]=low[j]+tail[j];
            if constexpr(N==0){
              I tau=I(s+1)*inv(I(steps)), chord=(I(1)-tau)*I(x[j])+tau*I(y[j]), dif=val[j].v-chord;
              double d=max(mpfr_get_d(dif.l,DN),-mpfr_get_d(dif.u,UP));
              if(d>maxGapLower){maxGapLower=d;worstStep=s+1;worstIndex=j;}
            }}
    }
    cout<<index;
    if constexpr(N==0)for(int k=0;k<4;++k)print(val[k].v-I(y[k]));
    else for(int k=0;k<4;++k)for(int j=0;j<4;++j)print(val[k].d[j]-I(J[4*k+j]));
    // maxGapLower is a *lower* bound on the sup over this segment; emit it exactly.
    print(I(maxGapLower));cout<<" "<<worstStep<<" "<<worstIndex<<"\n";
    char vbuf[90],tbuf[90];mpfr_snprintf(vbuf,sizeof(vbuf),"%.48RDe",minV.l);
    mpfr_snprintf(tbuf,sizeof(tbuf),"%.48RDe",minGap.l);cerr<<index<<" "<<vbuf<<" "<<tbuf<<"\n";
}
int main(int argc,char**argv){
    if(argc!=9)return 2;ifstream c(argv[1],ios::binary),j(argv[2],ios::binary),r(argv[3],ios::binary);
    array<array<double,4>,325> xy;array<array<double,16>,324> js;array<double,677> w;
    if(!c.read((char*)xy.data(),sizeof(xy))||!j.read((char*)js.data(),sizeof(js))||!r.read((char*)w.data(),sizeof(w)))return 3;
    int start=stoi(argv[4]),stop=stoi(argv[5]),steps=stoi(argv[6]),order=stoi(argv[7]),vars=stoi(argv[8]);
    if(start<416||stop>672||start>=stop||steps<1||order<2||!(vars==0||vars==4))return 4;
    Model m;for(int i=start;i<stop;++i){try{
        if(vars==0)arc<0>(i,xy[i-352].data(),xy[i-351].data(),js[i-352].data(),w[i],steps,order,m);
        else arc<4>(i,xy[i-352].data(),xy[i-351].data(),js[i-352].data(),w[i],steps,order,m);
    }catch(const exception&e){cerr<<"arc "<<i<<": "<<e.what()<<"\n";return 1;}}
    return 0;
}

