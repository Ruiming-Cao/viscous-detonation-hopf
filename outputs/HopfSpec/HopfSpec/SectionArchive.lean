import HopfSpec.CommonSection

noncomputable section
open Set Metric
namespace HopfSpec

/-- Cell 315 of the archived left collocation polynomial, with original binary64
coefficients represented as exact rationals. The left mesh uses (ξ+200)/200. -/
def sectionArchiveCell : ArcCubic :=
  ⟨(7175735406276991/72057594037927936),(3602879701896397/36028797018963968),
   ![(-3710015683093201/2787593149816327892691964784081045188247552),(-8886658392382681/2787593149816327892691964784081045188247552),(7563546024907655/1393796574908163946345982392040522594123776),(4928194287933851/2787593149816327892691964784081045188247552)],
   ![(-1023869105798373/22300745198530623141535718272648361505980416),(-613122407012425/5575186299632655785383929568162090376495104),(8349378296050735/44601490397061246283071436545296723011960832),(340013783643805/5575186299632655785383929568162090376495104)],
   ![(-6137852938903425/5708990770823839524233143877797980545530986496),(-3675523703634421/1427247692705959881058285969449495136382746624),(1564142080703505/356811923176489970264571492362373784095686656),(1019151075749707/713623846352979940529142984724747568191373312)],
   ![(-4598877704937297/365375409332725729550921208179070754913983135744),(-5507881724397543/182687704666362864775460604089535377456991567872),(4687826973962493/91343852333181432387730302044767688728495783936),(1527228236610559/91343852333181432387730302044767688728495783936)]⟩

def sectionArchiveQ (i : Fin 4) : ℚ :=
  let k := sectionArchiveCell
  let h := 1/10-k.lo
  ((k.a i*h+k.b i)*h+k.c i)*h+k.d i

def sectionArchivePoint : ProfilePoint := fun i => (sectionArchiveQ i : ℝ)

theorem section_archive_data :
    sectionArchiveCell.lo ≤ 1/10 ∧ 1/10 < sectionArchiveCell.hi ∧
    ∀ i, |sectionArchiveQ i| ≤ 1/10^30 := by decide +kernel

theorem section_archive_size : ‖sectionArchivePoint‖ ≤ 1/10^30 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 1/10^30)).mpr
  intro i
  change |(sectionArchiveQ i : ℝ)| ≤ _
  have h : ((|sectionArchiveQ i| : ℚ) : ℝ) ≤ ((1/10^30 : ℚ) : ℝ) := Rat.cast_le.mpr (section_archive_data.2.2 i)
  simpa only [Rat.cast_abs,Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using h

/-- A quantitative test for identifying a later downstream target by an enclosure
relative to the archived state. Only the scalar projection is matched. -/
theorem common_downstream_projection (d : FirstJoinData) (cert : UpstreamControl d)
    {z : ℝ} (hz : z ∈ fastFiber 1) {q : ProfilePoint} (hq : ‖q-sectionArchivePoint‖ ≤ 2/10^17) :
    ∃! t, t ∈ fastFiber 0 ∧ sectionFast d z t=fastPhysical d.modes q := by
  have tri := norm_add_le (q-sectionArchivePoint) sectionArchivePoint
  rw [sub_add_cancel] at tri
  have bd := fast_physical_bound d.graph.1 q
  apply common_fast_targets d cert hz
  linarith only [tri,section_archive_size,hq,bd]

theorem common_archived_projection (d : FirstJoinData) (cert : UpstreamControl d)
    {z : ℝ} (hz : z ∈ fastFiber 1) :
    ∃! t, t ∈ fastFiber 0 ∧ sectionFast d z t=fastPhysical d.modes sectionArchivePoint :=
  common_downstream_projection d cert hz (by rw [sub_self,norm_zero]; norm_num)

theorem base_common_section_realization :
    ∃ d : FirstJoinData, UpstreamControl d ∧ ∀ z ∈ fastFiber 1, ∀ a : ℝ, |a| ≤ 8/10^16 →
      ∃! t, t ∈ fastFiber 0 ∧ sectionFast d z t=a ∧
        ∃ w, solvesOn (fun _ => profileField leftParam) w 0 4 ∧
          w 0=d.left 0 ![t,z] ∧ fastPhysical d.modes (w 4-burntPoint)=a := by
  obtain ⟨d,cert,realize⟩ := base_fast_section_certificate
  refine ⟨d,cert,?_⟩
  intro z hz a ha
  obtain ⟨t,hit,unique⟩ := common_fast_targets d cert hz ha
  obtain ⟨w,ode,entry,terminal⟩ := realize z hz t hit.1
  exact ⟨t,⟨hit.1,hit.2,w,ode,entry,terminal.trans hit.2⟩,fun s hs => unique s ⟨hs.1,hs.2.1⟩⟩

end HopfSpec
