// Binary128 Taylor integration with four first derivatives. This independent
// numerical replay evaluates the original field separately at every entry.
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <quadmath.h>
#include <stdexcept>
#include <vector>

using Real = __float128;
struct Jet {
    Real v = 0;
    std::array<Real,4> d{};
    Jet() = default;
    Jet(Real value) : v(value) {}
};
Jet operator+(Jet x, const Jet& y) {
    x.v += y.v;
    for (int j=0; j<4; ++j) x.d[j] += y.d[j];
    return x;
}
Jet operator-(Jet x, const Jet& y) {
    x.v -= y.v;
    for (int j=0; j<4; ++j) x.d[j] -= y.d[j];
    return x;
}
Jet operator*(const Jet& x, const Jet& y) {
    Jet z(x.v*y.v);
    for (int j=0; j<4; ++j) z.d[j] = x.d[j]*y.v+x.v*y.d[j];
    return z;
}
Jet operator*(Real a, Jet x) {
    x.v *= a;
    for (Real& d : x.d) d *= a;
    return x;
}
Jet inverse(const Jet& x) {
    Jet y(1/x.v);
    for (int j=0; j<4; ++j) y.d[j] = -y.v*y.v*x.d[j];
    return y;
}
Jet exponential(const Jet& x) {
    Jet y(expq(x.v));
    for (int j=0; j<4; ++j) y.d[j] = y.v*x.d[j];
    return y;
}
using Series = std::vector<Jet>;
using State = std::array<Jet,4>;
struct Coefficients {
    Real V,T,k;
    const Real pressure=623.Q/50000, heat=31.Q/50, ignition=83.Q/1250;
};
Jet product(const Series& x, const Series& y, int n) {
    Jet sum;
    for (int i=0; i<=n; ++i) sum = sum+x[i]*y[n-i];
    return sum;
}
State advance(const State& start, const Coefficients& b, int order, Real width) {
    std::array<Series,4> y;
    for (int j=0; j<4; ++j) {
        y[j].resize(order+1);
        y[j][0]=start[j];
    }
    const auto& [u,e,z,j]=y;
    Series inv(order), burn(order), uu(order), v2(order), energy(order);
    const Real a00=20*(1-2*b.V+b.pressure), a10=20*b.V*(b.V-1-b.pressure);
    for (int n=0; n<order; ++n) {
        if (n==0) {
            if (b.T+e[0].v-b.ignition<=0) throw std::domain_error("outside hot chart");
            inv[0]=inverse(e[0]+Jet(b.T-b.ignition));
            burn[0]=exponential(-2.5Q*inv[0]);
        } else {
            Jet tail, slope;
            for (int i=1; i<=n; ++i) tail=tail+e[i]*inv[n-i];
            inv[n]=-1.Q*(inv[0]*tail);
            for (int i=1; i<=n; ++i) slope=slope+((Real)i*inv[i])*burn[n-i];
            burn[n]=(-2.5Q/n)*slope;
        }
        uu[n]=product(u,u,n);
        v2[n]=uu[n]+(2*b.V)*u[n]+Jet(n==0?b.V*b.V:0);
        energy[n]=(1.5Q*b.V-1-b.pressure)*u[n]-e[n]-b.heat*(z[n]+j[n])+0.5Q*uu[n];
        Jet species=20.Q*product(v2,j,n);
        std::array<Jet,4> f={a00*u[n]-4.Q*e[n]-20.Q*uu[n],
            a10*u[n]-20*b.V*(e[n]+b.heat*(z[n]+j[n]))+20.Q*product(u,energy,n),
            species, b.k*product(burn,z,n)-species};
        for (int k=0; k<4; ++k) y[k][n+1]=(width/(n+1))*f[k];
    }
    State end{};
    for (int k=0; k<4; ++k)
        for (int n=order; n>=0; --n) end[k]=end[k]+y[k][n];
    return end;
}
void write_real(Real x) {
    char buf[80];
    quadmath_snprintf(buf,sizeof(buf),"%.35Qe",x);
    std::printf(" %s",buf);
}
int main(int argc, char** argv) {
    if (argc!=8) return 2;
    std::ifstream centers(argv[1],std::ios::binary), blocks(argv[2],std::ios::binary);
    std::array<std::array<double,4>,325> nodes;
    std::array<std::array<double,16>,324> matrices;
    if (!centers.read((char*)nodes.data(),sizeof(nodes)) ||
        !blocks.read((char*)matrices.data(),sizeof(matrices))) return 3;
    const Coefficients coeff{strtoflt128(argv[3],nullptr), strtoflt128(argv[4],nullptr),
                             strtoflt128(argv[5],nullptr)};
    int steps=std::stoi(argv[6]), order=std::stoi(argv[7]);
    if (order<1 || steps<1) return 4;
    for (int i=64; i<320; ++i) {
        State val{};
        for (int k=0; k<4; ++k) {val[k].v=nodes[i][k]; val[k].d[k]=1;}
        for (int h=0; h<steps; ++h) val=advance(val,coeff,order,0.25Q/steps);
        std::printf("%d",352+i);
        for (int k=0;k<4;++k) write_real(val[k].v-nodes[i+1][k]);
        for (int k=0;k<4;++k)
            for (int j=0;j<4;++j) write_real(val[k].d[j]-matrices[i][4*k+j]);
        std::puts("");
    }
    return 0;
}
