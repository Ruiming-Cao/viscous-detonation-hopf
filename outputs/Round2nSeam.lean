import Round2nArcData
import Round2mArcData
namespace HopfSpec.Round2nArc
open PhysicalMatching
theorem seam_505 :
    dst (Round2mArc.index18 17) = src (index2 0) ∧
    src (index2 0) = 505 ∧ dst (index2 0) = src (index2 1) ∧
    dst (index2 1) = 507 := by decide +kernel
end HopfSpec.Round2nArc
