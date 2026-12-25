// =====================================================================
// 图 13.18  DIPOLE-M 等磁场线与五种动量 π 介子轨迹（Y(X) 实验室系）
// 原图：fig_13_28.png（213×149 px，zpop 输出叠加 ZGOUBI.map）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 149, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 149, fill: white, stroke: none)
  // 磁铁区域：蓝色等场线点阵（梯形区域）
  for i in range(0, 30) {
    for j in range(0, 20) {
      let x = 62 + i * 3.6
      let y = 16 + j * 4.5 + 0.25 * (i - 15)
      if y > 10 and y < 132 and x < 182 {
        circle(x, y, 0.65, fill: rgb("#7098d8"), stroke: none)
      }
    }
  }
  // 五条不同动量 π 轨迹：由左侧水平入射，在磁场内偏转，出射后分开
  let cols = (rgb("#1f4fa8"), rgb("#2a8a3a"), rgb("#c02020"), rgb("#c07a10"), rgb("#8a3a8a"))
  for j in range(0, 5) {
    let y_in = 74 + (j - 2) * 0.8
    let bend = 24 + j * 5
    let pts = ((8, y_in), (40, y_in), (62, y_in), (90, y_in - bend * 0.35), (122, y_in - bend * 0.9),
               (150, y_in - bend * 1.35), (188, y_in - bend * 1.65 - j * 3))
    curve(pts, stroke: st(cols.at(j), 0.75pt))
  }
  // 坐标轴
  ln((8, 138), (204, 138), stroke: st(ink, 0.5pt))
  ln((8, 138), (8, 12), stroke: st(ink, 0.5pt))
  txt(204, 144, [X], size: 6pt)
  txt(14, 14, [Y], size: 6pt)
  txt(100, 144, [lab 参考系], size: 4.8pt)
})
