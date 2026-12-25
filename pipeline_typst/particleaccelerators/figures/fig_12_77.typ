// =====================================================================
// 图 12.80  沿维恩滤波器采样的垂直轨迹（上）以及 E_Y、B_Z 场（下）
// 原图：fig_12_77.png（213×429 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 429, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 429, fill: white, stroke: none)
  // ---- 上：Z 轨迹 ----
  let y0 = 18
  let y1 = 186
  let SX(s) = 26 + s / 60 * (180)
  let ZY(z) = (y0 + y1) / 2 - z * 40
  rect(26, y0, 206, y1, fill: none, stroke: 0.6pt)
  ln((26, ZY(0)), (206, ZY(0)), stroke: st(ink, 0.4pt, dash: "dashed"))
  let cols = (rgb("#c02020"), rgb("#1f4fa8"), rgb("#2a8a3a"), rgb("#c07a10"), rgb("#8a3a8a"))
  for j in range(0, 12) {
    let off = (j - 5.5) * 0.012
    let pts = ()
    for i in range(0, 25) {
      let s = i * 2.5
      let z = off * (1 + 0.02 * s) + 0.004 * calc.sin(s * 0.15 + j)
      pts.push((SX(s), ZY(z)))
    }
    curve(pts, stroke: st(cols.at(calc.rem(j, 5)), 0.5pt))
  }
  txt(28, y0 + 8, [Z (cm) 随 s 变化], size: 6pt, anchor: "left")
  for (s, l) in ((0, [0]), (20, [20]), (40, [40]), (60, [60])) {
    txt(SX(s), y1 + 9, l, size: 5pt)
  }

  // ---- 下：E_Y 与 B_Z 场 ----
  let f0 = 230
  let f1 = 390
  let FY(v) = f1 - v * (f1 - f0)
  rect(26, f0, 206, f1, fill: none, stroke: 0.6pt)
  let prof = ((0, 0), (5, 0.02), (8, 0.2), (11, 0.72), (14, 1.0), (46, 1.0), (49, 0.72), (52, 0.2), (55, 0.02), (60, 0))
  curve(prof.map(p => (SX(p.at(0)), FY(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  curve(prof.map(p => (SX(p.at(0)), FY(p.at(1) * 0.8))), stroke: st(rgb("#2a8a3a"), 0.9pt))
  txt(28, f0 + 8, [E_Y, B_Z], size: 6pt, anchor: "left")
  txt(110, 412, [s (cm)], size: 6pt)
  txt(8, 105, [Z (cm)], size: 5.5pt, angle: -90deg)
  txt(8, 310, [E_Y, B_Z], size: 5.5pt, angle: -90deg)
})
