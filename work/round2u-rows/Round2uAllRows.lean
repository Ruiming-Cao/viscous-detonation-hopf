import Round2uGroup00
import Round2uGroup01
import Round2uGroup02
import Round2uGroup03
import Round2uGroup04
import Round2uGroup05
import Round2uGroup06
import Round2uGroup07
import Round2uGroup08
import Round2uGroup09
import Round2uGroup10
import Round2uGroup11
import Round2uGroup12
import Round2uGroup13
import Round2uGroup14
import Round2uGroup15
import Round2uGroup16
import Round2uGroup17
import Round2uGroup18
import Round2uGroup19
import Round2uGroup20
import Round2uGroup21
import Round2uGroup22
import Round2uGroup23
import Round2uGroup24
import Round2uGroup25
import Round2uGroup26
import Round2uGroup27
import Round2uGroup28
import Round2uGroup29
import Round2uGroup30
import Round2uGroup31
import Round2uGroup32
import Round2uGroup33
import Round2uGroup34
import Round2uGroup35
import Round2uGroup36
import Round2uGroup37
import Round2uGroup38
import Round2uGroup39
import Round2uGroup40
import Round2uGroup41
import Round2uGroup42
import Round2uGroup43
import Round2uGroup44
import Round2uGroup45
import Round2uGroup46
import Round2uGroup47
import Round2uGroup48
import Round2uGroup49
import Round2uGroup50
import Round2uGroup51
import Round2uGroup52
import Round2uGroup53
import Round2uGroup54
import Round2uGroup55
import Round2uGroup56
import Round2uGroup57
import Round2uGroup58
import Round2uGroup59
import Round2uGroup60
import Round2uGroup61
import Round2uGroup62
import Round2uGroup63
import Round2uGroup64
import Round2uGroup65
import Round2uGroup66
import Round2uGroup67
import Round2uGroup68
import Round2uGroup69
import Round2uGroup70
import Round2uGroup71
import Round2uGroup72
import Round2uGroup73
import Round2uGroup74
import Round2uGroup75
import Round2uGroup76
import Round2uGroup77
import Round2uGroup78
import Round2uGroup79
import Round2uGroup80
import Round2uGroup81
import Round2uGroup82
import Round2uGroup83
import Round2uGroup84
import Round2uAssembly
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch Set Metric
theorem all_frozen_rows (q : Row) : (∑ j : Row, |coeff q j|) ≤ 8/10^11 := by
  apply rows_of_groups _ q
  intro g t
  fin_cases g
  · exact group00 t
  · exact group01 t
  · exact group02 t
  · exact group03 t
  · exact group04 t
  · exact group05 t
  · exact group06 t
  · exact group07 t
  · exact group08 t
  · exact group09 t
  · exact group10 t
  · exact group11 t
  · exact group12 t
  · exact group13 t
  · exact group14 t
  · exact group15 t
  · exact group16 t
  · exact group17 t
  · exact group18 t
  · exact group19 t
  · exact group20 t
  · exact group21 t
  · exact group22 t
  · exact group23 t
  · exact group24 t
  · exact group25 t
  · exact group26 t
  · exact group27 t
  · exact group28 t
  · exact group29 t
  · exact group30 t
  · exact group31 t
  · exact group32 t
  · exact group33 t
  · exact group34 t
  · exact group35 t
  · exact group36 t
  · exact group37 t
  · exact group38 t
  · exact group39 t
  · exact group40 t
  · exact group41 t
  · exact group42 t
  · exact group43 t
  · exact group44 t
  · exact group45 t
  · exact group46 t
  · exact group47 t
  · exact group48 t
  · exact group49 t
  · exact group50 t
  · exact group51 t
  · exact group52 t
  · exact group53 t
  · exact group54 t
  · exact group55 t
  · exact group56 t
  · exact group57 t
  · exact group58 t
  · exact group59 t
  · exact group60 t
  · exact group61 t
  · exact group62 t
  · exact group63 t
  · exact group64 t
  · exact group65 t
  · exact group66 t
  · exact group67 t
  · exact group68 t
  · exact group69 t
  · exact group70 t
  · exact group71 t
  · exact group72 t
  · exact group73 t
  · exact group74 t
  · exact group75 t
  · exact group76 t
  · exact group77 t
  · exact group78 t
  · exact group79 t
  · exact group80 t
  · exact group81 t
  · exact group82 t
  · exact group83 t
  · exact group84 t
theorem orbit_from_variation (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    {β : ℝ} (hb : 0≤β) (room : (8/10^11:ℝ)+β < 109927979/10^9)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) : HasMatchedOrbit := by
  exact orbit_given_rows reports hb room all_frozen_rows variation
#print axioms all_frozen_rows
#print axioms orbit_from_variation
end HopfSpec.MixedReport.FrozenRows.RowBatch
