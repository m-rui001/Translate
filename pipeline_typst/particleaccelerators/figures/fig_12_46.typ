// =====================================================================
// 图 12.47  场分量（EBMULT 模拟，含边缘场）：BY、BZ、EY 沿 s 的分布
// 原图：fig_12_46.png（213×458 px，三个上下排列面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 458, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 458, fill: white, stroke: none)
  let ytop = (20, 140, 260)
  let ybot = (140, 260, 380)
  let labs = ([由], [BZ], [EY])
  let cols = (rgb("#1f4fa8"), rgb("#c02020"), rgb("#2a8a3a"))
  for j in range(0, 3) {
    let y0 = ytop.at(j)
    let y1 = ybot.at(j)
    let cy = (y0 + y1) / 2
    rect(24, y0, 208, y1, fill: none, stroke: 0.6pt)
    ln((24, cy), (208, cy), stroke: st(ink, 0.4pt))
    // 平滑脉冲（硬边 + 边缘场过渡）
    let pts = ()
    for i in range(0, 41) {
      let t = i / 40
      let s = 0.2 + t * 1.0
      let prof = 0.5 * (calc.tanh((s - 0.42) / 0.06) - calc.tanh((s - 0.98) / 0.06))
      let val = (if j == 0 { 1.0 } else if j == 1 { -0.8 } else { 0.6 }) * prof
      pts.push((24 + t * 184, cy - val * 44))
    }
    curve(pts, stroke: st(cols.at(j), 1.0pt))
    txt(28, y0 + 10, labs.at(j), size: 6.5pt, anchor: "left")
    txt(206, y1 + 10, [s (m)], size: 5pt, anchor: "right")
    for (t, l) in ((0.2, [0.2]), (0.6, [0.6]), (1.0, [1.0]), (1.2, [1.2])) {
      txt(24 + (t - 0.2) * 184, y1 + 9, l, size: 4.2pt)
    }
  }
  txt(106, 12, [磁场分量 随 s 变化], size: 6.5pt)
})
