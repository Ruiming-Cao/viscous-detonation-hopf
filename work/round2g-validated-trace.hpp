#include <cstdint>
// Compiled inside the archived translation unit immediately before arc().
// Export the exact p-bit MPFR value as sign, exponent, and unsigned significand.
struct TraceWriter {
    ofstream out;
    mpz_t value;
    TraceWriter():out(std::getenv("TAYLOR_TRACE"),ios::binary){
        if(!out)throw runtime_error("trace open failed");mpz_init(value);
    }
    ~TraceWriter(){mpz_clear(value);}
    void endpoint(mpfr_srcptr v){
        if(!mpfr_number_p(v))throw runtime_error("nonfinite trace endpoint");
        unsigned char b[23]={};
        if(!mpfr_zero_p(v)){
            b[0]=mpfr_sgn(v)>0?1:2;
            const auto exponent=mpfr_get_z_2exp(value,v);
            if(exponent<-1000000L||exponent>1000000L)throw runtime_error("trace exponent out of range");
            const uint32_t bits=static_cast<uint32_t>(exponent);
            for(int j=0;j<4;++j)b[1+j]=static_cast<unsigned char>(bits>>(8*j));
            if(mpz_sizeinbase(value,2)>144)throw runtime_error("trace significand too wide");
            size_t size=0;mpz_export(b+5,&size,-1,1,0,0,value);
        }
        out.write(reinterpret_cast<const char*>(b),sizeof(b));
        if(!out)throw runtime_error("trace write failed");
    }
    void interval(const I& v){endpoint(v.l);endpoint(v.u);}
    template<int N>void state(const State<N>& s){
        for(int k=0;k<4;++k)interval(s[k].v);
        for(int k=0;k<4;++k)for(int j=0;j<N;++j)interval(s[k].d[j]);
    }
};
template<int N>void storeTrace(const State<N>& s){static TraceWriter out;out.state(s);}
