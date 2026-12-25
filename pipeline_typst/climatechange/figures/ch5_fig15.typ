// =====================================================================
// 图 5-15 —— 沉积岩芯的岩性地层、磁性地层与生物地层对比
// 原图：figures/ch5_fig15.png（886×1882）
// 面板 a：岩芯照片与两层火山灰标志层（0.75 Ma、0.88 Ma）；
// 面板 b：同一岩芯 + 磁性地层（Normal/Reversed）与生物地层
// （物种 B 首现、物种 A 末现）。岩芯照片以层理矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 1882
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 13.72cm, height: 26.59cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 岩芯层理纹理（示意图）：在给定矩形内画水平层与裂隙
#let core(x0, y0, x1, y1, seed) = {
  rect(x0, y0, x1, y1, fill: rgb("#8f8f8a"), stroke: st(ink, 1.6pt))
  for i in range(70) {
    let yy = y0 + 8 + i * (y1 - y0 - 16) / 70.0
    let shade = 128 + 26 * calc.sin(i * 1.3 + seed) + 16 * calc.sin(i * 0.47 + seed * 2)
    draw.line(P(x0 + 3, yy), P(x1 - 3, yy + 2 * calc.sin(i * 0.9)), stroke: (paint: rgb(int(calc.round(shade)), int(calc.round(shade)), int(calc.round(shade - 4))), thickness: 3.2pt + 1.8pt * calc.sin(i * 0.61 + seed)))
  }
  // 深浅斑块
  for i in range(24) {
    let yy = y0 + 20 + i * (y1 - y0 - 40) / 24.0
    let xx = x0 + 20 + (x1 - x0 - 40) * (0.5 + 0.4 * calc.sin(i * 2.1 + seed))
    draw.line(P(xx - 26, yy), P(xx + 26, yy + 2), stroke: (paint: rgb("#6f6f6a").transparentize(40%), thickness: 2.2pt))
  }
  // 垂直细裂缝
  for i in range(4) {
    let xx = x0 + 30 + i * (x1 - x0 - 60) / 3.0
    draw.line(P(xx, y0 + 20), P(xx + 3 * calc.sin(seed + i), y1 - 30), stroke: (paint: rgb("#5a5a56").transparentize(50%), thickness: 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部斜排标题
  txt(170, 90, [岩石地层学], size: 19pt, angle: 52deg)
  txt(570, 110, [岩石地层学], size: 19pt, angle: 52deg)
  txt(720, 100, [磁性地层学], size: 19pt, angle: 45deg)
  txt(885, 92, [生物地层学], size: 19pt, angle: 56deg)
  txt(28, 118, [a], size: 17pt, weight: "bold")
  txt(402, 118, [b], size: 17pt, weight: "bold")

  // 面板 a：岩芯
  core(22, 155, 250, 1870, 1.2)
  // 火山灰标志层 1（0.75 Ma，近顶部）与 2（0.88 Ma，近底部）
  rect(24, 196, 248, 214, fill: rgb("#3f3f3c"), stroke: none)
  rect(24, 1784, 248, 1806, fill: rgb("#3f3f3c"), stroke: none)
  // 箭头与文字标注（面板 a 右侧）
  ln((268, 206), (330, 206), stroke: st(ink, 2.0pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(342, 198, [火山灰], size: 20pt, anchor: "west")
  txt(342, 228, [第 1 层：], size: 20pt, anchor: "west")
  txt(342, 258, [0.75 Ma], size: 20pt, anchor: "west")
  ln((268, 1795), (330, 1795), stroke: st(ink, 2.0pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(342, 1745, [火山灰], size: 20pt, anchor: "west")
  txt(342, 1772, [第 2 层：], size: 20pt, anchor: "west")
  txt(342, 1800, [0.88 Ma], size: 20pt, anchor: "west")

  // 面板 b：岩芯
  core(395, 155, 590, 1870, 2.7)
  rect(397, 196, 588, 214, fill: rgb("#3f3f3c"), stroke: none)
  rect(397, 1784, 588, 1806, fill: rgb("#3f3f3c"), stroke: none)
  txt(445, 192, [0.75 Ma], size: 20pt, fill: white)
  txt(445, 1790, [0.88 Ma], size: 20pt, fill: white)

  // 磁性地层柱：上部 Normal（黑），下部 Reversed（白）
  let mag-x0 = 600
  let mag-x1 = 660
  rect(mag-x0, 155, mag-x1, 1870, fill: white, stroke: st(ink, 1.4pt))
  rect(mag-x0, 155, mag-x1, 592, fill: ink, stroke: st(ink, 1.4pt))
  txt((mag-x0 + mag-x1) / 2, 374, [常年], size: 19pt, fill: white, angle: 90deg)
  txt((mag-x0 + mag-x1) / 2, 1230, [反转], size: 19pt, fill: ink, angle: 90deg)

  // 生物地层柱：物种 B 首现与物种 A 末现
  let bio-x0 = 660
  let bio-x1 = 862
  ln((bio-x0, 155), (bio-x0, 1870), stroke: st(ink, 1.6pt))
  ln((bio-x1, 155), (bio-x1, 1870), stroke: st(ink, 1.6pt))
  ln((bio-x0, 155), (bio-x1, 155), stroke: st(ink, 1.6pt))
  ln((bio-x0, 1870), (bio-x1, 1870), stroke: st(ink, 1.6pt))
  // 物种 B 首现：粗竖线自顶部到 ~0.78 Ma，底端横杠
  let bx = 702
  draw.line(P(bx, 165), P(bx, 585), stroke: st(ink, 5.0pt))
  draw.line(P(bx - 18, 585), P(bx + 18, 585), stroke: st(ink, 5.0pt))
  txt(bx - 2, 632, [物种 B], size: 19pt, anchor: "west")
  txt(bx - 2, 670, [第一], size: 19pt, anchor: "west")
  txt(bx - 2, 708, [出现], size: 19pt, anchor: "west")
  // 物种 A 末现：粗竖线自 ~0.79? 向下至底部，顶端横杠
  let ax = 702
  draw.line(P(ax, 1530), P(ax, 1860), stroke: st(ink, 5.0pt))
  draw.line(P(ax - 18, 1530), P(ax + 18, 1530), stroke: st(ink, 5.0pt))
  txt(ax - 2, 1502, [物种 A 最后], size: 19pt, anchor: "west")
  txt(ax - 2, 1538, [出现], size: 19pt, anchor: "west")
})
