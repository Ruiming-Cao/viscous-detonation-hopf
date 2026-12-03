#include <array>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <iostream>
using State=std::array<long double,20>;
constexpr long double v=.256021309485055003498814297118603833582974626736103141536735L,
 t=.96832212045398236870799567124513561938662795882489318787260L, k=9.05296050884127102025293829440273163973209668406474831955308L,
 q=.62L,p=.2L*.0623L, a0=20*(1-2*v+p),a1=20*v*(v-1-p), e0=1.5L*v-1-p;
State rhs(const State& y) {
 const auto u=y[0],e=y[1],z=y[2],j=y[3],vol=v+u,gap=t-.0664L+e;
 const long double act=gap>0 ? std::exp(-2.5L/gap) : 0, da=gap>0 ? (2.5L/(gap*gap))*act : 0;
 const auto S=e+q*(z+j),b=20*vol*vol;
 State f{};
 f[0]=a0*u-4*e-20*u*u;
 f[1]=a1*u-20*v*S+20*u*(e0*u-S+u*u/2);
 f[2]=b*j;f[3]=k*act*z-f[2];
 long double A[4][4]={{a0-40*u,-4,0,0},{a1+20*(2*e0*u-S+1.5L*u*u),-20*vol,-20*q*vol,-20*q*vol},
  {40*vol*j,0,0,b},{-40*vol*j,k*z*da,k*act,-b}};
 for(int a=0;a<4;++a) for(int l=0;l<4;++l) for(int n=0;n<4;++n) f[4+4*a+l]+=A[a][n]*y[4+4*n+l];
 return f;
}
State plus(const State& a,const State& b,long double h){State r=a;for(int i=0;i<20;++i)r[i]+=h*b[i];return r;}
int main(int argc,char**argv){
 if(argc!=2) return 2;
 const int n=std::atoi(argv[1]); const long double h=.25L/n;
 std::ifstream centers("work/round2f-centers.f64le",std::ios::binary),weights("work/round2d-radii.f64le",std::ios::binary);
 centers.seekg(320*4*8);weights.seekg(672*8);
 std::cout<<std::setprecision(22);
 for(int j=0;j<4;++j){
   std::array<double,4>x{};double w; centers.read((char*)x.data(),32);weights.read((char*)&w,8);
   if(!centers||!weights)return 3;
   for(int c=-1;c<16;++c){
     State y{};
     for(int a=0;a<4;++a){y[a]=(long double)x[a]+(c<0?0:(c>>a&1)?w:-w);y[4+4*a+a]=1;}
     for(int s=0;s<n;++s){auto f=rhs(y),g=rhs(plus(y,f,h/2)),h1=rhs(plus(y,g,h/2)),r=rhs(plus(y,h1,h));
       for(int a=0;a<20;++a)y[a]+=h/6*(f[a]+2*g[a]+2*h1[a]+r[a]);}
     std::cout<<j<<" "<<c;for(int a=4;a<20;++a)std::cout<<" "<<y[a]; std::cout<<"\n";
   }
 }
}
