// ============================================================
// 图 12.20 治疗排序概率图（rankogram：各治疗在不同名次的概率）
// 原图：ch12_ch12-0364_0_unnamed-chunk-411-1.png（1344×768）
// 7 种治疗 × 6 个名次，柱色由深到浅表示第 1 名到第 6 名。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 768
#let k = kit(W, H, wcm: 12.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.5cm, height: 12.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 各治疗 6 个名次的概率
#let data = (
  ([cau], (0.0, 0.0, 0.0, 0.0, 0.08, 0.90)),
  ([grp], (0.0, 0.06, 0.33, 0.58, 0.02, 0.0)),
  ([gsh], (0.15, 0.52, 0.30, 0.02, 0.0, 0.0)),
  ([ind], (0.55, 0.42, 0.04, 0.01, 0.0, 0.0)),
  ([tel], (0.42, 0.36, 0.11, 0.08, 0.01, 0.0)),
  ([ush], (0.0, 0.0, 0.02, 0.88, 0.09, 0.0)),
  ([wlc], (0.0, 0.0, 0.0, 0.0, 0.0, 0.95)),
)
#let shades = (rgb("#3a3a3a"), rgb("#5e5e5e"), rgb("#7e7e7e"), rgb("#a4a4a4"), rgb("#c4c4c4"), rgb("#e2e2e2"))
#let gx = (267, 420, 561, 698, 843, 1017, 1175)
#let base = 565
#let scale = 400  // 1.0 → 400px

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 柱 ----
  for gi in range(data.len()) {
    let (nm, vals) = data.at(gi)
    let cx = gx.at(gi)
    for r in range(6) {
      let x = cx - 42 + r * 14
      let h = vals.at(r) * scale
      if h > 0 {
        draw.rect(P(x, base - h), P(x + 12, base), fill: shades.at(r), stroke: st(ink, 0.6pt))
      }
    }
    txt(cx, 590, nm, size: 14pt)
  }

  // ---- 坐标轴 ----
  ln((150, 207), (150, 565), stroke: st(ink, 1.0pt))
  ln((150, 565), (1215, 565), stroke: st(ink, 1.0pt))
  for (v, lab) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8")) {
    ln((140, base - v * scale), (150, base - v * scale), stroke: st(ink, 1.0pt))
    txt(120, base - v * scale, lab, size: 12pt, angle: -90deg)
  }
})
