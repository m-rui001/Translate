// =====================================================================
// 图 4.34 —— 真实全尺寸部件、实物模型与网络模型的参数不确定性
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-34.png（871×854 px）
// 上部：真实全尺寸部件（悬臂柱），标出 F_c、EI、l、φD 的均值±偏差；
// 左下：实物模型（带撇号的缩小模型）；
// 右下：网络模型（虚线轮廓）；斜向箭头分别标出“系数不确定性”与“模型不确定性”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 871
#set page(width: 14cm, height: 854 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#c8c8c8")

// 固定端地面斜剖线
#let ground(x0, x1, y, depth: 14, step: 11) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.3pt + c-ink)
  let x = x0 + 5
  while x < x1 {
    draw.line(P(x, y), P(x - 9, y + depth), stroke: 1.0pt + c-ink)
    x += step
  }
}

// 点划中心线
#let centerline(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: c-ink, thickness: 0.7pt, dash: (14pt, 4pt, 2pt, 4pt)))
}

// 竖直双箭头尺寸线
#let vdim(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 0.9pt + c-ink)
  draw.line(P(x, y0), P(x - 5, y0 + 11), P(x + 5, y0 + 11), close: true, fill: c-ink, stroke: none)
  draw.line(P(x, y1), P(x - 5, y1 - 11), P(x + 5, y1 - 11), close: true, fill: c-ink, stroke: none)
}

// 水平尺寸箭头（指向 x1 端）
#let hdim(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 0.9pt + c-ink)
  let dir = if x1 > x0 { 1 } else { -1 }
  draw.line(P(x1, y), P(x1 - dir * 11, y - 5), P(x1 - dir * 11, y + 5), close: true, fill: c-ink, stroke: none)
}

// 粗黑斜箭头（大箭头头部）
#let big-arrow(x0, y0, x1, y1) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hx = x1 - ux * 26
  let hy = y1 - uy * 26
  draw.line(P(x0, y0), P(hx, hy), stroke: 2.6pt + c-ink)
  draw.line(P(x1, y1), P(hx - uy * 11, hy + ux * 11), P(hx + uy * 11, hy - ux * 11), close: true, fill: c-ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(871, 854), fill: white, stroke: none)

  // ===================== 上部：真实全尺寸部件 =====================
  // 顶部载荷 F_c
  draw.line(P(399, 22), P(399, 55), stroke: 1.2pt + c-ink)
  draw.line(P(399, 60), P(393, 47), P(405, 47), close: true, fill: c-ink, stroke: none)
  draw.content(P(415, 22), text(size: 10.5pt)[$F_c = overline(F)_c + delta F_c$], anchor: "west")
  // 柱体（虚线边界 + 中心线）
  draw.rect(P(378, 58), P(430, 360), fill: white, stroke: 1.2pt + c-ink)
  centerline(399, 40, 380)
  ground(330, 530, 360)
  // EI 标注与引线
  draw.content(P(112, 130), text(size: 10.5pt)[$E I = overline(E) I + delta E I$], anchor: "west")
  draw.line(P(238, 136), P(384, 165), stroke: 0.9pt + c-ink)
  draw.circle(P(390, 166), radius: 4 * u, fill: c-ink, stroke: none)
  // l 标注与尺寸线
  draw.content(P(452, 188), text(size: 10.5pt)[$l = overline(l) + delta l$], anchor: "west")
  vdim(495, 62, 360)
  draw.line(P(430, 62), P(502, 62), stroke: 0.8pt + c-ink)
  draw.line(P(430, 360), P(502, 360), stroke: 0.8pt + c-ink)
  // φD 标注与横向尺寸箭头
  draw.content(P(120, 255), text(size: 10.5pt)[$phi D = overline(D) + delta D$], anchor: "west")
  hdim(285, 375, 265)
  hdim(535, 433, 265)
  draw.content(P(410, 392), text(size: 10.5pt)[真实全尺寸], anchor: "center")
  draw.content(P(410, 416), text(size: 10.5pt)[部件], anchor: "center")

  // 统计不确定性（左斜箭头）与模型不确定性（右斜箭头）
  draw.line(P(205, 345), P(268, 368), stroke: 0.9pt + c-ink)
  draw.content(P(198, 355), text(size: 10.5pt, rotate(-38deg, reflow: true)[统计]), anchor: "center")
  draw.content(P(222, 382), text(size: 10.5pt, rotate(-38deg, reflow: true)[不确定性]), anchor: "center")
  big-arrow(280, 345, 330, 302)

  draw.content(P(676, 376), text(size: 10.5pt, rotate(38deg, reflow: true)[模型]), anchor: "center")
  draw.content(P(704, 416), text(size: 10.5pt, rotate(38deg, reflow: true)[不确定性]), anchor: "center")
  big-arrow(665, 385, 612, 342)

  // ===================== 左下：实物模型 =====================
  // 顶部 F'_c
  draw.line(P(76, 514), P(76, 562), stroke: 1.2pt + c-ink)
  draw.line(P(76, 568), P(70, 555), P(82, 555), close: true, fill: c-ink, stroke: none)
  draw.content(P(92, 512), text(size: 10.5pt)[$F'_c = overline(F)'_c + delta F'_c$], anchor: "west")
  draw.rect(P(64, 565), P(87, 743), fill: white, stroke: 1.2pt + c-ink)
  centerline(75.5, 548, 755)
  ground(32, 118, 743)
  // EI' 引线与标注
  draw.content(P(170, 612), text(size: 10.5pt)[$E I' = overline(E) I' + delta E I'$], anchor: "west")
  draw.line(P(166, 618), P(82, 632), stroke: 0.9pt + c-ink)
  draw.circle(P(79, 634), radius: 4 * u, fill: c-ink, stroke: none)
  // l' 尺寸线与标注
  vdim(112, 568, 743)
  draw.line(P(87, 568), P(118, 568), stroke: 0.8pt + c-ink)
  draw.line(P(87, 743), P(118, 743), stroke: 0.8pt + c-ink)
  draw.content(P(145, 652), text(size: 10.5pt)[$l = overline(l)' + delta l'$], anchor: "west")
  // φD' 标注与尺寸箭头
  draw.content(P(128, 690), text(size: 10.5pt)[$phi D' = overline(D)' + delta D'$], anchor: "west")
  hdim(42, 62, 720)
  hdim(120, 89, 720)
  draw.content(P(30, 838), text(size: 10.5pt)[实物模型], anchor: "west")

  // ===================== 右下：网络模型 =====================
  // 顶部 F_c
  draw.line(P(742, 432), P(742, 474), stroke: 1.2pt + c-ink)
  draw.line(P(742, 479), P(736, 466), P(748, 466), close: true, fill: c-ink, stroke: none)
  draw.content(P(760, 452), text(size: 10.5pt)[$F_c$], anchor: "west")
  // 虚线轮廓（左右边界 + 顶底）
  draw.line(P(700, 480), P(700, 740), stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.line(P(790, 480), P(790, 740), stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.line(P(700, 480), P(790, 480), stroke: 0.9pt + c-ink)
  centerline(742, 462, 752)
  ground(655, 835, 740)
  // EI 标注与引线
  draw.content(P(800, 520), text(size: 10.5pt)[$E I$], anchor: "west")
  draw.line(P(796, 528), P(748, 545), stroke: 0.9pt + c-ink)
  draw.circle(P(745, 547), radius: 4 * u, fill: c-ink, stroke: none)
  // l 尺寸线
  vdim(842, 480, 740)
  draw.line(P(790, 480), P(849, 480), stroke: 0.8pt + c-ink)
  draw.line(P(790, 740), P(849, 740), stroke: 0.8pt + c-ink)
  draw.content(P(856, 588), text(size: 10.5pt)[$l$], anchor: "west")
  // φD 标注与尺寸箭头（与横向尺寸线同高）
  draw.content(P(816, 668), text(size: 10.5pt)[$phi D$], anchor: "west")
  hdim(652, 698, 670)
  hdim(838, 792, 670)
  draw.content(P(680, 838), text(size: 10.5pt)[网络模型], anchor: "west")
})
