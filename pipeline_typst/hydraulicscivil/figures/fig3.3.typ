// =====================================================================
// 图 3.3 —— 水的 p–T 相图（固 / 液 / 气三相与三相点）
// 原图：figures/fig3.3.png（741×459）
// 青色=固态，蓝色=液态，橙色=气态；三相点位于 611 N/m²、0°C 附近。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 741
#let H = 459
#let k = kit(W, H, wcm: 13.5)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let cyan = rgb("#00b3c6")
#let dblue = rgb("#0074c6")
#let orange = rgb("#ef7c02")
#let dotline = (2.5pt, 3.5pt)

// 相变边界曲线（自三相点出发的三条曲线）
// 升华线：左下端点 → 三相点
#let sublim = ((110, 363), (140, 361), (185, 356), (235, 347), (280, 331),
  (310, 301), (325, 276), (337, 255))
// 熔化线：顶部 → 三相点
#let melt = ((266, 78), (271, 115), (281, 152), (296, 192), (315, 226), (337, 255))
// 汽化线：三相点 → 右上
#let vap = ((337, 255), (360, 248), (400, 238), (450, 225), (500, 210),
  (550, 191), (590, 170), (620, 145), (640, 112), (651, 78))
// 底边左端点
#let p0 = (110, 363)
#let tp = (337, 255)
#let top = 78
#let right = 651

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 三个相区填充 ----------
  // 固态（青）：左边界 → 顶部 → 熔化线 → 三相点 → 升华线 → 左下端点
  let solid = ((63, top), (266, top)) + melt + sublim.rev() + ((110, 363), (63, 363))
  draw.line(..solid.map(p => P(p.at(0), p.at(1))), close: true, fill: cyan, stroke: none)
  // 液态（蓝）：顶部 266..651 → 汽化线反向 → 三相点 → 熔化线反向
  let liquid = ((266, top), (right, top)) + vap.rev() + melt.rev()
  draw.line(..liquid.map(p => P(p.at(0), p.at(1))), close: true, fill: dblue, stroke: none)
  // 气态（橙）：升华线正向 → 三相点 → 汽化线 → 右上 → 右下 → 底
  let gas = sublim + vap + ((right, top), (right, 363), (110, 363))
  draw.line(..gas.map(p => P(p.at(0), p.at(1))), close: true, fill: orange, stroke: none)

  // ---------- 相变边界（粗黑线） ----------
  draw.line(..sublim.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.4pt))
  draw.line(..melt.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.4pt))
  draw.line(..vap.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.4pt))
  // 顶部水平边界
  draw.line(P(63, top), P(right, top), stroke: st(ink, 2.2pt))

  // ---------- 坐标轴 ----------
  arr((63, 363), (63, 28), t: 2.2pt, scale: 1.05)
  arr((63, 363), (688, 363), t: 2.2pt, scale: 1.05)
  txt(38, 40, [p], size: 20pt)
  txt(718, 362, [T], size: 20pt)

  // 三相点虚线
  draw.line(P(63, 255), P(330, 255), stroke: st(ink, 1.6pt, dash: dotline))
  draw.line(P(337, 258), P(337, 363), stroke: st(ink, 1.6pt, dash: dotline))

  // ---------- 文字标注 ----------
  txt(228, 215, [固体], size: 18pt)
  txt(372, 215, [液体], size: 18pt)
  txt(352, 278, [三相点], size: 18pt, anchor: "west")
  txt(400, 322, [气态], size: 18pt)
  txt(310, 392, [0°C], size: 20pt)
  // 左侧纵轴 611 N/m²（旋转文字）
  draw.content(P(22, 258), anchor: "center",
    text(size: 16pt, lang: "zh", region: "cn", rotate(-90deg, reflow: true)[611 N/m²]))
})
