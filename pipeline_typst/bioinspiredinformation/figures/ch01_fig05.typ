// =====================================================================
//  图 ch01_fig05 —— 神经系统（动作电位脉冲序列，0.1–100 m/s）与计算机（方波，<1 ns，
//  2.5×10^8 m/s ≈ c0）的速度对比示意
//  原图：figures/ch01_fig05.png（685×549），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, mblue, green

#let W = 685
#let kit = kit(685, 549, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 549 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#2e75b6")
#let gcol = rgb("#4ea72e")
#let ag = rgb("#b9b9b9")

// 尖峰脉冲序列的基线，y 向下
#let base(x0, x1, y, col, t) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(col, t))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 549), fill: white, stroke: none)

  // ================= 上半：神经系统 =================
  txt(58, 16, [神经系统], size: 13pt)
  // --- 脉冲序列 1（低频）---
  let sp1 = ((80, 118), (95, 112), (105, 108), (110, 62), (116, 90), (122, 112), (128, 100), (133, 62), (139, 108),
    (146, 115), (155, 110), (162, 62), (168, 112), (176, 114), (184, 62), (190, 112), (198, 115), (206, 62),
    (212, 108), (218, 114), (238, 112))
  draw.catmull(..sp1.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.2pt))
  // --- 脉冲序列 2（中频）---
  let sp2 = ((325, 120), (340, 114), (348, 56), (354, 92), (360, 114), (366, 58), (372, 104), (378, 114),
    (386, 58), (392, 112), (400, 114), (408, 58), (414, 110), (422, 114), (430, 58), (436, 108),
    (444, 114), (452, 58), (458, 108), (466, 114), (474, 58), (480, 110), (490, 114))
  draw.catmull(..sp2.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.2pt))
  // --- 脉冲序列 3（高频）---
  let pts = ((535, 118), (545, 112))
  for k in range(12) {
    let x = 550 + k * 9.5
    pts.push((x, 48))
    pts.push((x + 3, 100))
    pts.push((x + 5, 114))
  }
  pts.push((662, 112))
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.0pt))

  // --- 单个动作电位放大 ---
  let zoom = ((160, 232), (168, 230), (173, 222), (176, 170), (180, 162), (184, 168), (188, 205), (194, 220), (206, 226), (230, 228))
  draw.catmull(..zoom.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.0pt))
  // 放大虚线（从序列 1 的第 2 个尖峰引出）
  draw.line(P(150, 106), P(168, 190), stroke: st(ink, 1.0pt, dash: "dashed"))
  draw.line(P(170, 106), P(230, 192), stroke: st(ink, 1.0pt, dash: "dashed"))
  // 100 mV 标尺
  draw.line(P(132, 156), P(132, 240), stroke: st(ink, 0.8pt))
  draw.line(P(126, 156), P(138, 156), stroke: st(ink, 0.8pt))
  draw.line(P(126, 240), P(138, 240), stroke: st(ink, 0.8pt))
  txt(98, 190, [100 mV], size: 9.5pt)
  // 3.5 ms 标尺
  draw.line(P(160, 260), P(262, 260), stroke: st(ink, 0.8pt))
  draw.line(P(160, 253), P(160, 267), stroke: st(ink, 0.8pt))
  draw.line(P(262, 253), P(262, 267), stroke: st(ink, 0.8pt))
  txt(210, 280, [3.5 ms], size: 9.5pt)

  // --- Speed 大箭头 ---
  txt(406, 158, [速度], size: 10pt)
  let bigarrow(x0, x1, y, th, col) = {
    let ym = y
    draw.line(
      P(x0, ym - th * 0.32), P(x1 - 22, ym - th * 0.32), P(x1 - 22, ym - th * 0.5),
      P(x1, ym), P(x1 - 22, ym + th * 0.5), P(x1 - 22, ym + th * 0.32), P(x0, ym + th * 0.32),
      close: true, stroke: st(col, 1.4pt), fill: white,
    )
  }
  bigarrow(322, 518, 214, 92, ag)
  txt(420, 214, [0.1 m/s –100 m/s], size: 11pt)

  // ================= 下半：计算机 =================
  txt(52, 318, [计算机], size: 13pt)
  // --- 方波脉冲序列 ---
  let sq = ((160, 376), (160, 312), (172, 312), (172, 376), (184, 376), (184, 312), (196, 312), (196, 376),
    (208, 376), (208, 312), (220, 312), (220, 376), (232, 376), (232, 312), (244, 312), (244, 376),
    (256, 376), (256, 312), (268, 312), (268, 376), (308, 376))
  draw.line(..sq.map(p => P(p.at(0), p.at(1))), stroke: st(gcol, 2.0pt), stroke-linejoin: "miter")
  // --- 单脉冲放大 ---
  let sq2 = ((158, 508), (158, 414), (290, 414), (290, 508))
  draw.line(..sq2.map(p => P(p.at(0), p.at(1))), stroke: st(gcol, 2.2pt), stroke-linejoin: "miter")
  draw.line(P(222, 376), P(158, 414), stroke: st(ink, 1.0pt, dash: "dashed"))
  draw.line(P(222, 376), P(290, 414), stroke: st(ink, 1.0pt, dash: "dashed"))
  // 0.5 V 标尺
  draw.line(P(124, 414), P(124, 508), stroke: st(ink, 0.8pt))
  draw.line(P(118, 414), P(130, 414), stroke: st(ink, 0.8pt))
  draw.line(P(118, 508), P(130, 508), stroke: st(ink, 0.8pt))
  txt(80, 460, [0.5 V], size: 9.5pt)
  // < 1 ns 标尺
  draw.line(P(158, 534), P(290, 534), stroke: st(ink, 0.8pt))
  draw.line(P(158, 527), P(158, 541), stroke: st(ink, 0.8pt))
  draw.line(P(290, 527), P(290, 541), stroke: st(ink, 0.8pt))
  txt(222, 552, [< 1 ns], size: 9.5pt)
  // 大箭头
  bigarrow(322, 518, 466, 92, ag)
  txt(420, 460, [2.5 × $10^8$ m/s ≈ $c_0$], size: 11pt)
})
