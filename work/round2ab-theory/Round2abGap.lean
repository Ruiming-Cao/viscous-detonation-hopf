import Round2abModes

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec.ParamModes

theorem neighborhood_gap {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    ∀ᶠ a in 𝓝 leftParam, posRoot a+5<b.gp ∧ b.gn+1/4<negRoot a ∧
      0<posRoot a ∧ negRoot a<0 := by
  obtain ⟨g,_,gn,r,_⟩ := base_mode_separation hm
  have vb := burntVolume_certified
  have m : b.m ≤ 3/2 := by
    rw [(mass_chem_eq hm).1]
    have v : 0≤zndVolume 0 := by linarith only [vb.1]
    have v' : zndVolume 0 ≤ 26/100 := by linarith only [vb.2]
    have sq := pow_le_pow_left₀ v v' 2
    norm_num [mass,diffusivity] at sq ⊢
    linarith only [sq]
  have ub : b.m*b.k ≤12 := (mul_le_mul_of_nonneg_left (base_fast_rate_entry hm)
    b.m_pos.le).trans (by linarith only [m])
  have n : -(9/2:ℝ)<b.rn := by
    by_contra! hn
    have rp : 3≤b.rp := by linarith only [m,b.chem_sum,hn]
    have pr := mul_le_mul rp (show 9/2≤ -b.rn by linarith only [hn]) (by norm_num) b.rp_pos.le
    nlinarith only [pr,b.chem_prod,ub]
  obtain ⟨p,q⟩ := roots_eq hm
  have hp : posRoot leftParam<b.gp-5 := by rw [←p]; linarith only [g,r]
  have hn : b.gn+1/4<negRoot leftParam := by rw [←q]; linarith only [gn,n]
  have hs := roots_smooth (a:=leftParam) (by norm_num [leftParam])
  have cp := hs.1.continuousAt
  have cn := hs.2.continuousAt
  have e₁ : ∀ᶠ a in 𝓝 leftParam, posRoot a < b.gp-5 := cp (Iio_mem_nhds hp)
  have e₂ : ∀ᶠ a in 𝓝 leftParam, b.gn+1/4 < negRoot a := cn (Ioi_mem_nhds hn)
  have e₃ : ∀ᶠ a in 𝓝 leftParam, 0 < posRoot a := cp (Ioi_mem_nhds (p ▸ b.rp_pos))
  have e₄ : ∀ᶠ a in 𝓝 leftParam, negRoot a < 0 := cn (Iio_mem_nhds (q ▸ b.rn_neg))
  filter_upwards [e₁,e₂,e₃,e₄]
    with a h1 h2 h3 h4
  exact ⟨by linarith,h2,h3,h4⟩

#print axioms neighborhood_gap
end HopfSpec.ParamModes
