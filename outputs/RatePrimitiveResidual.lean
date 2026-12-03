import RatePrimitiveData
import RateVolumeIntegral

namespace HopfSpec.RatePrimitiveData
open RateVolume

private theorem zpoly_value (t : ℝ) : eval zpoly t = Zt t := by
  norm_num [zpoly,eval,Zt,Z,V]; ring

private theorem hpoly_value (t : ℝ) : eval hpoly t = H t := by
  norm_num [hpoly,eval,H,G,V,gammaG,freshEnergy,ignitionTemp]; ring

private theorem dzpoly_value (t : ℝ) : eval (diff zpoly) t = Zt' t := by
  norm_num [zpoly,eval,diff,plus,Zt',Z',V]; ring

private theorem dhpoly_value (t : ℝ) : eval (diff hpoly) t = 36623/250000-2*t/125 := by
  norm_num [hpoly,eval,diff,plus]; ring

theorem cleared_residual {t : ℝ} (ht : |t|≤1) :
    |Zt t*(H t)^2*P' t - (5/2)*Zt t*(36623/250000-2*t/125)*P t - Zt' t*(H t)^2|
      ≤ 1/10^23 := by
  have h := residual_ok ht
  have ident : eval residual t =
      Zt t*(H t)^2*P' t - (5/2)*Zt t*(36623/250000-2*t/125)*P t - Zt' t*(H t)^2 := by
    simp only [residual,eval_plus,eval_prod,zpoly_value,hpoly_value,dzpoly_value,dhpoly_value,
      P,P']
    norm_num [eval]; ring
  rwa [ident] at h

theorem H_hasDeriv (t : ℝ) : HasDerivAt H (36623/250000-2*t/125) t := by
  have f : eval hpoly = H := funext hpoly_value
  simpa only [f,dhpoly_value] using hasDeriv_eval hpoly t

#print axioms cleared_residual
end HopfSpec.RatePrimitiveData
