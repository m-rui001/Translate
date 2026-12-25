// =====================================================================
// 图 11.4 —— FCC 密排球中 Thompson 四面体的滑移/孪生几何与尺寸关系
// 原图：figures/fig_11_4.png（1018×595）
// (a) 未变形堆垛中的四面体；(b) 滑移后堆垛与四面体；(c)(d) 孤立四面体及其高度/边长尺寸
// 说明：球体与四面体为矢量示意近似（保留晶体几何、颜色与尺寸标注）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1018
#let H = 595
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let lblue = rgb("#8fb3e8")
#let dblue = rgb("#6d8fd0")

// 密排球（白灰色球体 + 深色轮廓）
#let ball(x, y, r) = {
  circ(x, y, r, fill: rgb("#f1f1f1"), stroke: rgb("#555555") + 1.1pt)
  circ(x - r * 0.18, y - r * 0.2, r * 0.55, fill: rgb("#fbfbfb"), stroke: none)
}

// 双向尺寸箭头（浅蓝）
#let dim(a, b, head: 8, wing: 4) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0, y0), P(x1, y1), stroke: rgb("#7fa8d8") + 1.0pt)
  ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing), (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), fill: rgb("#7fa8d8"), stroke: none)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing), (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), fill: rgb("#7fa8d8"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  txt(10, 26, [(a)], size: 16pt, weight: "bold")
  // 坐标三轴
  let ax = black + 1.8pt
  draw.line(P(42, 165), P(42, 96), stroke: ax)
  ln(((42, 86), (35, 104), (49, 104)), fill: black, stroke: none)
  draw.line(P(42, 165), P(104, 157), stroke: ax)
  ln(((114, 156), (96, 150), (97, 163)), fill: black, stroke: none)
  draw.line(P(42, 165), P(22, 198), stroke: ax)
  ln(((16, 205), (30, 192), (23, 187)), fill: black, stroke: none)
  txt(42, 73, [111], size: 12.5pt)
  txt(148, 156, [-12-1], size: 12.5pt)
  txt(42, 222, [10-1], size: 12.5pt)

  // 密排球体
  for (x, y, r) in (
    (245, 110, 55), (340, 92, 53), (428, 128, 52), (472, 185, 44),
    (188, 238, 48), (280, 268, 55), (372, 285, 52), (446, 270, 46), (330, 180, 50),
  ) {
    ball(x, y, r)
  }

  // 绿色 Thompson 四面体
  let g = rgb("#6fcf83").transparentize(20%)
  ln(((258, 120), (392, 122), (416, 250), (290, 256)), fill: g, stroke: none)
  ln(((258, 120), (290, 256), (300, 150)), fill: g, stroke: none)
  // 蓝色四面体（左侧）
  let b = rgb("#5b8fd6").transparentize(28%)
  ln(((185, 232), (262, 120), (300, 150), (290, 256)), fill: b, stroke: none)
  ln(((185, 232), (290, 256), (300, 150)), fill: b, stroke: none)
  // 粗黑棱线
  let tk = black + 2.2pt
  let tetA = (
    ((185, 232), (262, 120)), ((185, 232), (290, 256)), ((262, 120), (290, 256)),
    ((262, 120), (392, 122)), ((392, 122), (416, 250)), ((416, 250), (290, 256)),
    ((290, 256), (392, 122)), ((262, 120), (416, 250)), ((262, 120), (300, 150)),
    ((300, 150), (416, 250)), ((300, 150), (290, 256)), ((185, 232), (300, 150)),
  )
  for (p, q) in tetA {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }

  // ================= (b) =================
  txt(560, 26, [(b)], size: 16pt, weight: "bold")
  for (x, y, r) in (
    (790, 105, 52), (880, 95, 52), (962, 125, 48), (932, 188, 48),
    (612, 222, 50), (700, 268, 53), (800, 278, 54), (885, 276, 50), (965, 255, 46), (845, 180, 48),
  ) {
    ball(x, y, r)
  }
  // 滑移前空位（虚线圆）与滑移箭头
  draw.line(P(700, 80), P(758, 84), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // 用多段短划近似虚线圆
  let nseg = 36
  for i in range(0, nseg) {
    if calc.rem(i, 2) == 0 {
      let a0 = 2 * calc.pi * i / nseg
      let a1 = 2 * calc.pi * (i + 0.9) / nseg
      draw.line(P(700 + 56 * calc.cos(a0), 140 + 56 * calc.sin(a0)), P(700 + 56 * calc.cos(a1), 140 + 56 * calc.sin(a1)), stroke: (paint: black, thickness: 1.5pt, dash: "dashed"))
    }
  }
  // 空心滑移箭头
  ln(((745, 150), (745, 160), (772, 160), (772, 168), (790, 155), (772, 142), (772, 150)), fill: white, stroke: black + 1.3pt)

  // 紫色/蓝色四面体
  ln(((640, 238), (710, 228), (840, 250), (760, 235)), fill: rgb("#7b7fd0").transparentize(25%), stroke: none)
  ln(((640, 238), (762, 150), (840, 250)), fill: rgb("#7b8fd8").transparentize(30%), stroke: none)
  // 绿色四面体（滑移后右移）
  let g2 = rgb("#c9e06a").transparentize(20%)
  ln(((762, 150), (958, 128), (940, 258), (840, 250)), fill: g2, stroke: none)
  ln(((762, 150), (840, 250), (800, 190)), fill: g2, stroke: none)
  let tetB = (
    ((640, 238), (762, 150)), ((640, 238), (840, 250)), ((762, 150), (840, 250)),
    ((762, 150), (958, 128)), ((958, 128), (940, 258)), ((940, 258), (840, 250)),
    ((840, 250), (958, 128)), ((762, 150), (940, 258)), ((762, 150), (800, 190)),
    ((800, 190), (940, 258)), ((800, 190), (840, 250)), ((640, 238), (800, 190)),
  )
  for (p, q) in tetB {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }

  // ================= (c) 孤立四面体（正立） =================
  txt(10, 400, [(c)], size: 16pt, weight: "bold")
  let pA = (250, 452)
  let pB = (180, 555)
  let pC = (330, 568)
  let pD = (415, 563)
  let pT = (395, 445)
  // 可见面
  ln(((pB, pC, pA)), fill: dblue.transparentize(15%), stroke: none)
  ln(((pC, pD, pA)), fill: rgb("#7f79c8").transparentize(15%), stroke: none)
  ln(((pA, pC, pB)), fill: rgb("#6f9fd8").transparentize(20%), stroke: none)
  // 虚线后棱
  let dsh = (paint: black, thickness: 1.6pt, dash: "dashed")
  draw.line(P(pA.at(0), pA.at(1)), P(pT.at(0), pT.at(1)), stroke: dsh)
  draw.line(P(pT.at(0), pT.at(1)), P(pD.at(0), pD.at(1)), stroke: dsh)
  draw.line(P(pB.at(0), pB.at(1)), P(pD.at(0), pD.at(1)), stroke: dsh)
  draw.line(P(pC.at(0), pC.at(1)), P(pT.at(0), pT.at(1)), stroke: dsh)
  // 实线棱
  for (p, q) in ((pA, pB), (pA, pC), (pA, pD), (pB, pC), (pC, pD)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: black + 2.2pt)
  }
  // 尺寸：斜边 √2/2 aγ
  dim((150, 522), (232, 430))
  txt(176, 470, [$frac(sqrt(2), 2) a_gamma$], size: 13pt, rot: -50deg)
  // 尺寸：高 1/√3 aγ
  draw.line(P(pA.at(0), pA.at(1)), P(455, 453), stroke: rgb("#7fa8d8") + 0.7pt)
  draw.line(P(pD.at(0), pD.at(1)), P(455, 563), stroke: rgb("#7fa8d8") + 0.7pt)
  dim((448, 460), (448, 558))
  txt(478, 512, [$frac(1, sqrt(3)) a_gamma$], size: 13pt)

  // ================= (d) 孤立四面体（扁平） =================
  txt(560, 400, [(d)], size: 16pt, weight: "bold")
  let qA = (772, 462)
  let qB = (615, 555)
  let qC = (748, 568)
  let qD = (852, 562)
  let qT = (882, 452)
  ln(((qB, qC, qA)), fill: rgb("#8f8fd8").transparentize(18%), stroke: none)
  ln(((qC, qD, qA)), fill: dblue.transparentize(18%), stroke: none)
  draw.line(P(qA.at(0), qA.at(1)), P(qT.at(0), qT.at(1)), stroke: dsh)
  draw.line(P(qT.at(0), qT.at(1)), P(qD.at(0), qD.at(1)), stroke: dsh)
  draw.line(P(qB.at(0), qB.at(1)), P(qD.at(0), qD.at(1)), stroke: dsh)
  draw.line(P(qC.at(0), qC.at(1)), P(qT.at(0), qT.at(1)), stroke: dsh)
  for (p, q) in ((qA, qB), (qA, qC), (qA, qD), (qB, qC), (qC, qD)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: black + 2.2pt)
  }
  draw.line(P(qA.at(0), qA.at(1)), P(918, 466), stroke: rgb("#7fa8d8") + 0.7pt)
  draw.line(P(qD.at(0), qD.at(1)), P(918, 562), stroke: rgb("#7fa8d8") + 0.7pt)
  dim((930, 468), (930, 560))
  txt(958, 514, [$frac(1, sqrt(3)) a_gamma$], size: 13pt)
})
