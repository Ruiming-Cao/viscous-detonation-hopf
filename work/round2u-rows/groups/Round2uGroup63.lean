import Round2uBatch2016
import Round2uBatch2017
import Round2uBatch2018
import Round2uBatch2019
import Round2uBatch2020
import Round2uBatch2021
import Round2uBatch2022
import Round2uBatch2023
import Round2uBatch2024
import Round2uBatch2025
import Round2uBatch2026
import Round2uBatch2027
import Round2uBatch2028
import Round2uBatch2029
import Round2uBatch2030
import Round2uBatch2031
import Round2uBatch2032
import Round2uBatch2033
import Round2uBatch2034
import Round2uBatch2035
import Round2uBatch2036
import Round2uBatch2037
import Round2uBatch2038
import Round2uBatch2039
import Round2uBatch2040
import Round2uBatch2041
import Round2uBatch2042
import Round2uBatch2043
import Round2uBatch2044
import Round2uBatch2045
import Round2uBatch2046
import Round2uBatch2047
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch
theorem group63 (t : Fin 32) : (∑ j : Row, |coeff (⟨(32*63+t.val)%2708,Nat.mod_lt _ (by decide)⟩:Row) j|) ≤ 8/10^11 := by
  fin_cases t
  · exact r2016
  · exact r2017
  · exact r2018
  · exact r2019
  · exact r2020
  · exact r2021
  · exact r2022
  · exact r2023
  · exact r2024
  · exact r2025
  · exact r2026
  · exact r2027
  · exact r2028
  · exact r2029
  · exact r2030
  · exact r2031
  · exact r2032
  · exact r2033
  · exact r2034
  · exact r2035
  · exact r2036
  · exact r2037
  · exact r2038
  · exact r2039
  · exact r2040
  · exact r2041
  · exact r2042
  · exact r2043
  · exact r2044
  · exact r2045
  · exact r2046
  · exact r2047
end HopfSpec.MixedReport.FrozenRows.RowBatch
