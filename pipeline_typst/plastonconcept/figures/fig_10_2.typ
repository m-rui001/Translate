// =====================================================================
// 图 10.2 —— 循环载荷下裂纹尖端位错发射、对称滑移与裂纹再锐化示意
// 原图：figures/fig_10_2.png（885×731）
// (a) 裂纹尖端逐阶段演化（位错发射→对称滑移/钝化→再锐化）；
// (b) 循环载荷下位错累积、滑移面开裂与裂纹扩展
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 885
#let H = 731
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")

#let blue = rgb("#2a6eb5")
#let boxstroke = rgb("#8aa9cf")
#let red = rgb("#e03020")

// 蓝色说明框
#let bbox(x0, y0, x1, y1, lines, size: 10.8pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: boxstroke + 0.9pt)
  let n = lines.len()
  let lh = (size / 1pt) * 2.7  // 以像素为单位的行距
  for i in range(0, n) {
    txt((x0 + x1) / 2, (y0 + y1) / 2 + (i - (n - 1) / 2) * lh, lines.at(i), size: size, fill: blue, weight: "bold", font: "Arial")
  }
}

// 带位错符号的滑移线：沿 from→to 均匀布置垂直短粗线
#let slip(from, to, n: 5, th: 1.5pt, tick: 13) = {
  let (x0, y0) = from
  let (x1, y1) = to
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  draw.line(P(x0, y0), P(x1, y1), stroke: black + th)
  for i in range(0, n) {
    let t = (i + 0.7) / (n + 0.2)
    let x = x0 + dx * t
    let y = y0 + dy * t
    draw.line(P(x - nx * tick * 0.55, y - ny * tick * 0.55), P(x + nx * tick * 0.55, y + ny * tick * 0.55), stroke: black + 1.5pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左侧演化序列 =================
  txt(18, 26, [(a)], size: 15pt, font: "Arial")

  // 初始裂纹
  bbox(50, 19, 219, 58, ([初始阶段],), size: 11pt)
  txt(272, 38, [裂纹], size: 12pt, font: "Arial")
  draw.line(P(247, 22), P(410, 42), stroke: black + 1.6pt)
  draw.line(P(247, 57), P(408, 46), stroke: black + 1.6pt)

  // 红色虚线（原始裂纹面位置）
  draw.line(P(410, 14), P(410, 608), stroke: (paint: red, thickness: 1.5pt, dash: "dashed"))

  // 阶段 1：位错发射
  bbox(14, 137, 235, 226, ([裂纹尖端], [位错发射]), size: 10.8pt)
  arrow((310, 68), (310, 108), stroke: black + 4.5pt, fill: black, head: 16, wing: 10)
  draw.line(P(270, 132), P(408, 142), stroke: black + 1.6pt)
  slip((408, 140), (478, 65), n: 5)
  // 对称滑移（虚线）
  draw.line(P(248, 174), P(405, 188), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(248, 214), P(408, 188), stroke: black + 1.6pt)

  // 阶段 2：对称滑移 / 裂纹钝化
  bbox(12, 315, 233, 381, ([对称滑移], [（裂纹钝化）]), size: 10.8pt)
  arrow((310, 228), (310, 268), stroke: black + 4.5pt, fill: black, head: 16, wing: 10)
  draw.line(P(270, 275), P(408, 296), stroke: black + 1.6pt)
  draw.line(P(270, 400), P(408, 340), stroke: black + 1.6pt)
  draw.line(P(247, 310), P(408, 340), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(247, 352), P(408, 340), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  // 第二滑移系
  draw.line(P(408, 296), P(437, 347), stroke: black + 1.5pt)
  slip((437, 347), (500, 442), n: 5)
  slip((500, 442), (456, 548), n: 4)
  draw.line(P(456, 548), P(455, 600), stroke: black + 1.5pt)
  draw.line(P(408, 600), P(487, 443), stroke: black + 1.5pt)

  // 红色实线（新裂纹尖端位置）与 Δa
  draw.line(P(454, 292), P(454, 670), stroke: red + 1.2pt)
  arrow((410, 626), (452, 626), stroke: red + 1.2pt, fill: red, head: 11, wing: 5)
  draw.line(P(410, 620), P(410, 632), stroke: red + 1.2pt)
  txt(430, 610, [$Delta a$], size: 12pt, fill: red, font: "Arial")

  // 阶段 3：裂纹再锐化
  bbox(22, 547, 220, 620, ([裂纹尖端], [再锐化]), size: 10.8pt)
  arrow((310, 452), (310, 492), stroke: black + 4.5pt, fill: black, head: 16, wing: 10)
  draw.line(P(250, 568), P(455, 600), stroke: black + 1.6pt)
  draw.line(P(250, 612), P(455, 600), stroke: black + 1.6pt)
  slip((455, 600), (520, 710), n: 5)

  // ================= (b) 右侧循环载荷下裂纹扩展 =================
  txt(585, 26, [(b)], size: 15pt, font: "Arial")
  bbox(672, 20, 848, 60, ([初始阶段],), size: 11pt)
  txt(790, 106, [裂纹], size: 12pt, font: "Arial")
  // 右侧裂纹（伸向图右边界，原图同样被裁到边界）
  draw.line(P(778, 88), P(885, 104), stroke: black + 1.6pt)
  draw.line(P(778, 131), P(885, 105), stroke: black + 1.6pt)

  bbox(567, 185, 875, 272, ([位错累积], [“循环加载”期间]), size: 10.8pt)
  draw.line(P(778, 288), P(885, 298), stroke: black + 1.6pt)
  draw.line(P(778, 315), P(885, 300), stroke: black + 1.6pt)

  bbox(608, 378, 875, 418, ([滑移面开裂],), size: 10.8pt)
  draw.line(P(778, 448), P(885, 470), stroke: black + 1.6pt)
  draw.line(P(778, 478), P(885, 455), stroke: black + 1.6pt)

  bbox(695, 574, 847, 610, ([裂纹扩展],), size: 10.8pt)
  draw.line(P(778, 635), P(885, 648), stroke: black + 1.6pt)
  draw.line(P(778, 668), P(885, 652), stroke: black + 1.6pt)
})
