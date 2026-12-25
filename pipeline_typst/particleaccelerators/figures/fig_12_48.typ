// =====================================================================
// 图 12.49  场导数 ∂BY/∂Z 与 ∂BZ/∂Y（EBMULT 模拟，含边缘场）
// 原图：fig_12_48.png（213×457 px，三个上下排列面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 457, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 457, fill: white, stroke: none)
  let ys = ((20, 140), (160, 280), (300, 420))
  let labs = ([∂由/∂Z], [∂BZ/∂Y], [∂BZ/∂Y + ∂由/∂Z])
  let cols = (rgb("#1f4fa8"), rgb("#c02020"), rgb("#2a8a3a"))
  for j in range(0, 3) {
    let y0 = ys.at(j).at(0)
    let y1 = ys.at(j).at(1)
    let cy = (y0 + y1) / 2
    rect(24, y0, 208, y1, fill: none, stroke: 0.6pt)
    ln((24, cy), (208, cy), stroke: st(ink, 0.4pt))
    for jj in range(0, 2) {
      let pts = ()
      for i in range(0, 41) {
        let t = i / 40
        let s = 0.2 + t * 1.0
        let das = (calc.exp(-((s - 0.42) / 0.05) * ((s - 0.42) / 0.05)) - calc.exp(-((s - 0.98) / 0.05) * ((s - 0.98) / 0.05)))
        let val = (if jj == 0 { 1 } else { -0.9 }) * das * (if j == 2 { 0.45 } else { 0.9 })
        pts.push((24 + t * 184, cy - val * 44))
      }
      curve(pts, stroke: st(cols.at(jj), 0.8pt, dash: if jj == 0 { none } else { "dashed" }))
    }
    txt(28, y0 + 10, labs.at(j), size: 6pt, anchor: "left")
    txt(206, y1 + 10, [s (m)], size: 5pt, anchor: "right")
  }
  txt(106, 12, [磁场导数 随 s 变化], size: 6.5pt)
})
