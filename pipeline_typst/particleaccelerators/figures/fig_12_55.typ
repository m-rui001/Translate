// =====================================================================
// 图 12.56  沿 μ 子收集通道漏斗部分的参考 300 MeV/c π 轨迹（Y vs s）
// 原图：fig_12_55.png（213×142 px）zpop 输出
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 142, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 142, fill: white, stroke: none)
  let x0 = 24
  let x1 = 208
  let y0 = 18
  let y1 = 124
  let SX(s) = x0 + s / 9 * (x1 - x0)
  let YY(y) = (y0 + y1) / 2 - y * 40
  // 孔径轮廓
  curve(((SX(0), YY(0.03)), (SX(2), YY(0.12)), (SX(5), YY(0.22)), (SX(9), YY(0.30))), stroke: st(ink, 0.7pt))
  curve(((SX(0), YY(-0.03)), (SX(2), YY(-0.12)), (SX(5), YY(-0.22)), (SX(9), YY(-0.30))), stroke: st(ink, 0.7pt))
  // 多条参考轨迹
  let cols = (rgb("#c02020"), rgb("#1f4fa8"), rgb("#2a8a3a"), rgb("#c07a10"), rgb("#8a3a8a"))
  for j in range(0, 5) {
    let yy0 = (j - 2) * 0.06
    let pts = ()
    for i in range(0, 25) {
      let s = 9 * i / 24
      let y = yy0 * (1 + 0.4 * s) + 0.03 * calc.sin(s * 2.4 + j)
      pts.push((SX(s), YY(y)))
    }
    curve(pts, stroke: st(cols.at(j), 0.6pt))
  }
  ln((x0, YY(0)), (x1, YY(0)), stroke: st(ink, 0.5pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (3, [3]), (6, [6]), (9, [9])) {
    ln((SX(s), y1), (SX(s), y1 - 4), stroke: 0.5pt)
    txt(SX(s), y1 + 9, l, size: 5pt)
  }
  txt((x0 + x1) / 2, 139, [s (m)], size: 5.5pt)
  txt(8, 70, [Y (cm)], size: 5pt, angle: -90deg)
  txt(x0 + 3, y0 + 8, [300 MeV/c π], size: 4.8pt, anchor: "left")
})
