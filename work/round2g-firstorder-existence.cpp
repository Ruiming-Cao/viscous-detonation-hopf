// Diagnostic for first-order propagation. All interval and model operations
// come from the frozen solver; its original CLI starts at order two.
#define main archived_solver_main
#include "round2g-validated-flow.cpp"
#undef main

int main(int argc, char **argv) {
    if (argc != 7) return 2;
    ifstream c(argv[1], ios::binary), r(argv[2], ios::binary);
    array<array<double,4>,325> xy;
    array<double,677> w;
    if (!c.read((char*)xy.data(),sizeof(xy)) || !r.read((char*)w.data(),sizeof(w))) return 3;
    const int first=stoi(argv[3]), last=stoi(argv[4]), steps=stoi(argv[5]), whole=stoi(argv[6]);
    if (first<416 || first>=last || last>672 || steps<1 || (whole!=0 && whole!=1)) return 4;
    Model m;
    const I h=I(.25)*inv(I(steps));
    for(int i=first;i<last;++i){
        try {
            State<0> x;
            const I err=whole ? hull(I(-w[i]),I(w[i])) : I(0);
            for(int k=0;k<4;++k) x[k].v=I(xy[i-352][k])+err;
            I minV(10000),minGap(10000);
            for(int s=0;s<steps;++s){
                const auto box=picard(x,m,h);
                const auto vol=m.V+box[0].v, gap=m.gap+box[1].v;
                if(mpfr_sgn(vol.l)<=0 || mpfr_sgn(gap.l)<=0) throw domain_error("physical boundary");
                mpfr_min(minV.l,minV.l,vol.l,DN);
                mpfr_min(minGap.l,minGap.l,gap.l,DN);
                const auto slope=coeff(box,m,1,I(1));
                for(int k=0;k<4;++k) x[k]=x[k]+h*slope[k];
            }
            char a[96],b[96];
            mpfr_snprintf(a,sizeof(a),"%.48RDe",minV.l);
            mpfr_snprintf(b,sizeof(b),"%.48RDe",minGap.l);
            cout<<i<<" "<<a<<" "<<b<<"\n";
        } catch(const exception&e){cerr<<i<<" "<<e.what()<<"\n";return 1;}
    }
    return 0;
}
