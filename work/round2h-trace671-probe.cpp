#define main archived_main
#include "round2g-validated-flow.cpp"
#undef main
int main(int argc,char**argv) {
    if(argc!=2)return 2;
    ifstream f(argv[1],ios::binary); array<double,4>x;
    f.seekg(319*4*8);f.read((char*)x.data(),32);
    State<0> s;
    for(int j=0;j<4;++j)s[j].v=I(x[j]);
    Model m; I h=I(.25)*inv(I(32));auto box=picard(s,m,h);
    for(const I* v:{&m.V,&m.T,&m.k,&m.p,&m.q,&m.ig,&m.gap,&m.a00,&m.a10,&m.eg,&m.V2})print(*v);
    cout<<"\n";
    for(auto v:box)print(v.v);cout<<"\n";
    for(int i=1;i<=22;++i) {
        auto a=coeff(box,m,i,h);
        for(auto v:a)print(v.v);
        cout<<"\n";
    }
}
