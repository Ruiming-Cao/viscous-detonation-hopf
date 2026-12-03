import Round2sPolyCore
import Round2sHotRate
import Round2sNodes

namespace HopfSpec.HotPoly
open ColdPoly hiding Curve

/-- Normalized volume, energy, total species minus one, flux, and ignition fit. -/
structure Curve where
  a : List ℤ
  b : List ℤ
  n : List ℤ
  j : List ℤ
  e : List ℤ

def den : ℤ := denom * 10^21
def rateNum : ℤ := 9052960508841271020253
def errA (c : Curve) : List ℤ :=
  scale (10^21) (plus (scale (128*50000*D^2) (diff c.a))
    (plus (scale (20*49377*D^2) c.a) (plus (scale (20*50000*D) (prod c.a c.a))
      (scale (20*10000*D^2) c.b))))
def errB (c : Curve) : List ℤ :=
  let force := plus (scale 25000 (prod c.a c.a))
    (plus (scale (-50000*D) c.b) (plus (scale (-623*D) c.a) (scale (-31000*D) c.n)))
  scale (10^21) (plus (scale (128*50000*D^2) (diff c.b)) (scale (-20) (prod (plus [D] c.a) force)))
def flux (c : Curve) := scale (20*50000) (prod (prod (plus [D] c.a) (plus [D] c.a)) c.j)
def errZ (c : Curve) := scale (10^21) (plus (scale (128*50000*D^2) (plus (diff c.n) (scale (-1) (diff c.j)))) (scale (-1) (flux c)))
def errJ (c : Curve) := plus (scale (10^21) (plus (scale (128*50000*D^2) (diff c.j)) (flux c)))
  (scale (-50000*rateNum*D) (prod c.e (plus [D] (plus c.n (scale (-1) c.j)))))

def band (p : List ℤ) (lo hi m : ℤ) : Prop :=
  lo*D≤m*(p.headD 0-l1 p.tail) ∧ m*(p.headD 0+l1 p.tail)≤hi*D
instance (p lo hi m) : Decidable (band p lo hi m) := inferInstanceAs (Decidable (_ ∧ _))
def small (p : List ℤ) : Prop := (2*10^24)*l1 p≤den
instance (p) : Decidable (small p) := inferInstanceAs (Decidable (_ ≤ _))
def DataOK (c : Curve) : Prop :=
  small (errA c) ∧ small (errB c) ∧ small (errZ c) ∧ small (errJ c) ∧
  band c.a (-45) 10 100 ∧ band c.b (-623) 2577 10000 ∧ band c.n (-2) 2 100 ∧ band c.j (-1) 15 100
instance (c) : Decidable (DataOK c) := inferInstanceAs (Decidable (_ ∧ _))

def endpointQ (c : Curve) (r : ℤ) : Fin 4 → ℚ :=
  let d := (D:ℚ)
  ![1+(ival c.a r:ℚ)/d,623/10000+(ival c.b r:ℚ)/d,
    1+(ival c.n r:ℚ)/d-(ival c.j r:ℚ)/d,(ival c.j r:ℚ)/d]
end HopfSpec.HotPoly
