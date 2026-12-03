// Reuse the archived interval field and flow, without changing the frozen endpoint report.
#define main archived_endpoint_main
#include "round2g-validated-flow.cpp"
#undef main

int main(int argc,char**argv){
    if(argc!=6)return 2;
    ifstream f(argv[1],ios::binary);array<array<double,4>,325> nodes;
    if(!f.read((char*)nodes.data(),sizeof(nodes)))return 3;
    int begin=stoi(argv[2]),end=stoi(argv[3]),steps=stoi(argv[4]),order=stoi(argv[5]);
    if(begin<416||end>672||begin>=end||steps<1||order<2)return 4;
    Model m;I dt=I(.25)*inv(I(steps)),time=dt;mpfr_set_zero(time.l,0);
    for(int arc=begin;arc<end;++arc){
        State<0> val;array<I,4>x,y,slope;
        for(int k=0;k<4;++k){
            x[k]=I(nodes[arc-352][k]);y[k]=I(nodes[arc-351][k]);
            val[k].v=x[k];slope[k]=I(4)*(y[k]-x[k]);
        }
        I peak(0);int sub=0,dim=0;
        for(int s=0;s<steps;++s){
            auto box=picard(val,m,dt);
            if(mpfr_sgn((m.V+box[0].v).l)<=0||mpfr_sgn((m.gap+box[1].v).l)<=0)return 5;
            auto drift=coeff(box,m,1,I(1));
            State<0> lower;coeff(val,m,order,dt,&lower);auto tail=coeff(box,m,order,dt);
            I t0=I(s)*inv(I(steps)), t1=I(s+1)*inv(I(steps));
            for(int k=0;k<4;++k){
                I d0=val[k].v-((I(1)-t0)*x[k]+t0*y[k]);
                I all=d0+time*(drift[k].v-slope[k]);
                I upper;mpfr_abs(upper.u,all.l,UP);mpfr_max(peak.u,peak.u,upper.u,UP);
                mpfr_max(peak.u,peak.u,all.u,UP);
                val[k]=lower[k]+tail[k];
                I last=val[k].v-((I(1)-t1)*x[k]+t1*y[k]);
                I lb;mpfr_neg(lb.l,last.u,DN);mpfr_max(lb.l,lb.l,last.l,DN);
                if(mpfr_greater_p(lb.l,peak.l)){mpfr_set(peak.l,lb.l,DN);sub=s+1;dim=k;}
            }
        }
        cout<<arc;print(peak);cout<<" "<<sub<<" "<<dim<<"\n";
    }
    return 0;
}
