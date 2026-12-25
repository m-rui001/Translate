// =====================================================================
// 图 12.15  μ 子收集通道中的样本射线（上游 9 m 漏斗 + 下游 32 m FODO）
// 原图：fig_12_14.png（327×107 px）：左=母 π 介子，右=衰变 μ 子轨迹
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 107, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#let panel(x0, x1, title, decay) = {
  rect(x0, 6, x1, 96, fill: none, stroke: 0.5pt)
  ln((x0, 51), (x1, 51), stroke: st(ink, 0.4pt, dash: "dashed"))
  // 孔径：前 20% 半径 0.3，后段 0.5
  let X(s) = x0 + s / 41 * (x1 - x0)
  curve(((X(0), 51 - 8), (X(9), 51 - 9), (X(12), 51 - 14), (X(41), 51 - 14)), stroke: st(ink, 0.6pt))
  curve(((X(0), 51 + 8), (X(9), 51 + 9), (X(12), 51 + 14), (X(41), 51 + 14)), stroke: st(ink, 0.6pt))
  // 多色轨迹
  let cols = (rgb("#c02020"), rgb("#2a4ac0"), rgb("#2a9a3a"), rgb("#c07a10"), rgb("#8a3a8a"))
  for j in range(0, 5) {
    let amp = (j - 2) * 0.6
    let y0 = 51 + amp * 2
    let pts = ()
    for i in range(0, 22) {
      let s = 41 * i / 21
      if decay and s > (6 + j * 4) { break }
      let y = 51 + (y0 - 51) * calc.cos(s * 0.55) * (1 - 0.2 * s / 41) + amp * 2.0 * calc.sin(s * 0.28)
      pts.push((X(s), y))
    }
    if pts.len() > 1 { curve(pts, stroke: st(cols.at(j), 0.55pt)) }
  }
  txt((x0 + x1) / 2, 2, title, size: 5pt)
  txt((x0 + x1) / 2, 106, [s (m)], size: 4.8pt)
}

#context canvas({
  rect(0, 0, 327, 107, fill: white, stroke: none)
  panel(14, 158, [母 π 介子], false)
  panel(180, 322, [衰变 μ 子], true)
})
