import Round2uBatch2048
import Round2uBatch2049
import Round2uBatch2050
import Round2uBatch2051
import Round2uBatch2052
import Round2uBatch2053
import Round2uBatch2054
import Round2uBatch2055
import Round2uBatch2056
import Round2uBatch2057
import Round2uBatch2058
import Round2uBatch2059
import Round2uBatch2060
import Round2uBatch2061
import Round2uBatch2062
import Round2uBatch2063
import Round2uBatch2064
import Round2uBatch2065
import Round2uBatch2066
import Round2uBatch2067
import Round2uBatch2068
import Round2uBatch2069
import Round2uBatch2070
import Round2uBatch2071
import Round2uBatch2072
import Round2uBatch2073
import Round2uBatch2074
import Round2uBatch2075
import Round2uBatch2076
import Round2uBatch2077
import Round2uBatch2078
import Round2uBatch2079
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch
theorem group64 (t : Fin 32) : (∑ j : Row, |coeff (⟨(32*64+t.val)%2708,Nat.mod_lt _ (by decide)⟩:Row) j|) ≤ 8/10^11 := by
  fin_cases t
  · exact r2048
  · exact r2049
  · exact r2050
  · exact r2051
  · exact r2052
  · exact r2053
  · exact r2054
  · exact r2055
  · exact r2056
  · exact r2057
  · exact r2058
  · exact r2059
  · exact r2060
  · exact r2061
  · exact r2062
  · exact r2063
  · exact r2064
  · exact r2065
  · exact r2066
  · exact r2067
  · exact r2068
  · exact r2069
  · exact r2070
  · exact r2071
  · exact r2072
  · exact r2073
  · exact r2074
  · exact r2075
  · exact r2076
  · exact r2077
  · exact r2078
  · exact r2079
end HopfSpec.MixedReport.FrozenRows.RowBatch
