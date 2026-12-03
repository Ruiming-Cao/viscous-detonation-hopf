from pathlib import Path
p = Path("outputs/HopfSpec/HopfSpec/BurntTail.lean")
t = p.read_text(encoding="utf-8")
i = t.index("theorem burnt_tail_chart {")
j = t.index("theorem burnt_trapped_eq_of_projection")
s = t[i:j]
typ,body = s.split(" := by\n",1)
start = body.index("  let e := b.chart hs.ne'")
common = body[body.index("  let η"):body.index("  have hM")]
rest = body[start:].replace("  refine ⟨b,s,hs,R,hmat,hR,hη,model_comparison", "  refine ⟨model_comparison")
prop = typ.split("0 < b.decay ∧ ",1)[1]
new = "def BurntChartAt (a : ℝ) (b : SaddleBlocks) {s : ℝ} (hs : 0 < s) (R : ℝ) : Prop :=\n  "+prop+"\n\n"
new += """theorem burnt_chart_of_residual_bound (a : ℝ) (b : SaddleBlocks) {s R : ℝ} (hs : 0 < s)
    (hl : LipschitzOnWith (Real.toNNReal (b.decay/4)) (chartResidual a (b.chart hs.ne') b.speeds)
      (closedBall 0 R)) : BurntChartAt a b hs R := by
"""+common+"""  have coef : Real.toNNReal (b.decay/4) = K := by
    apply NNReal.eq
    exact Real.coe_toNNReal _ (by change 0 ≤ η/4; positivity)
  have hlip := coef ▸ hl
"""+rest
new += typ+" := by\n"+body[:start]+"""  refine ⟨b,s,hs,R,hmat,hR,hη,burnt_chart_of_residual_bound a b hs ?_⟩
  convert hlip using 1
  apply NNReal.eq
  exact Real.coe_toNNReal _ (by change 0 ≤ η/4; positivity)

"""
t = t[:i]+new+t[j:]
i = t.index("theorem burnt_tail_graph {")
j = t.index("end HopfSpec",i)
s = t[i:j]
typ,body = s.split(" := by\n",1)
prop = typ.split("0 < b.decay ∧\n      ",1)[1]
new = "def BurntGraphAt (a : ℝ) (b : SaddleBlocks) {s : ℝ} (hs : 0 < s) (R : ℝ) : Prop :=\n  "+prop+"\n\n"
new += """theorem burnt_graph_of_chart {a : ℝ} {b : SaddleBlocks} {s R : ℝ} {hs : 0 < s}
    (h : BurntChartAt a b hs R) : BurntGraphAt a b hs R := by
  obtain ⟨hc,wp⟩ := h
"""+body[body.index("  let D"):].replace("⟨b,s,hs,R,hm,hR,hη,W,","⟨W,")
new += typ+""" := by
  obtain ⟨b,s,hs,R,hm,hR,hη,hc,wp⟩ := burnt_tail_chart ha
  exact ⟨b,s,hs,R,hm,hR,hη,burnt_graph_of_chart (a := a) (b := b) (hs := hs) (R := R) ⟨hc,wp⟩⟩

"""
t = t[:i]+new+t[j:]
p.write_bytes(t.encode())
