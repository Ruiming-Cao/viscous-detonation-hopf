import Round2xLite
namespace HopfSpec.LiteRows
def packed2704 : Nat := (lite_pack "r2704.bin" 1 2708)[0]!
set_option maxHeartbeats 0
set_option maxRecDepth 30000
private def extent (k : Nat) := ((atWord packed2704 k).natAbs : Int)
theorem envelope2704 : ∀ t : Fin 20, extent (2398+t.val) ≤ 2^1023 := by decide +kernel
theorem factors600 : ∀ t : Fin 4, ∀ c : Fin 4,
    let n:=600+t.val
    let b:=blockWord n
    (2^1023:Int)*((atWord b c.val).natAbs+(atWord b (4+c.val)).natAbs+
        (atWord b (8+c.val)).natAbs+(atWord b (12+c.val)).natAbs+unit)*
        (weight n).natAbs * 100000 ≤ weight (2704/4)*unit^2 := by decide +kernel
end HopfSpec.LiteRows

