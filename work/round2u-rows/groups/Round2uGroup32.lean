import Round2uBatch1024
import Round2uBatch1025
import Round2uBatch1026
import Round2uBatch1027
import Round2uBatch1028
import Round2uBatch1029
import Round2uBatch1030
import Round2uBatch1031
import Round2uBatch1032
import Round2uBatch1033
import Round2uBatch1034
import Round2uBatch1035
import Round2uBatch1036
import Round2uBatch1037
import Round2uBatch1038
import Round2uBatch1039
import Round2uBatch1040
import Round2uBatch1041
import Round2uBatch1042
import Round2uBatch1043
import Round2uBatch1044
import Round2uBatch1045
import Round2uBatch1046
import Round2uBatch1047
import Round2uBatch1048
import Round2uBatch1049
import Round2uBatch1050
import Round2uBatch1051
import Round2uBatch1052
import Round2uBatch1053
import Round2uBatch1054
import Round2uBatch1055
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch
theorem group32 (t : Fin 32) : (∑ j : Row, |coeff (⟨(32*32+t.val)%2708,Nat.mod_lt _ (by decide)⟩:Row) j|) ≤ 8/10^11 := by
  fin_cases t
  · exact r1024
  · exact r1025
  · exact r1026
  · exact r1027
  · exact r1028
  · exact r1029
  · exact r1030
  · exact r1031
  · exact r1032
  · exact r1033
  · exact r1034
  · exact r1035
  · exact r1036
  · exact r1037
  · exact r1038
  · exact r1039
  · exact r1040
  · exact r1041
  · exact r1042
  · exact r1043
  · exact r1044
  · exact r1045
  · exact r1046
  · exact r1047
  · exact r1048
  · exact r1049
  · exact r1050
  · exact r1051
  · exact r1052
  · exact r1053
  · exact r1054
  · exact r1055
end HopfSpec.MixedReport.FrozenRows.RowBatch
