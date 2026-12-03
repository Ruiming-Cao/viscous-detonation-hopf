import Round2iArcBounds

namespace HopfSpec.Round2iCertified
open Round2iArc Round2hTaylor Round2iChain

/-- The archived entry, strict tube and exit bounds have already been discharged.
These are the only two finite Taylor recurrences needed for each actual passage. -/
theorem passage_from_checks (s : Fin 32)
    (ca : dualCheck physical (table s 0) (dir s 0) (1/128) 16 64 17=true)
    (cb : dualCheck physical (table s 1) (dir s 1) (1/128) 16 64 18=true) : Pass s :=
  pass_of_tables s physical_valid ca cb (strict s) (end_state s)
    (end_columns s) (inlet_state s) (inlet_columns s)

#print axioms passage_from_checks
end HopfSpec.Round2iCertified
