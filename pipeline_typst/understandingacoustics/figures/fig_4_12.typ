// =====================================================================
// 图 4.12 —— 表 A.1 常见截面的几何性质（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_12.png（1120×672 px）
//
// 扫描书页表格：三行（Square、Rectangle、Hollow rectangle）× 四列
// （截面图形、面积与形心距离、惯性矩与回转半径、塑性截面模量与形状系数），
// 右侧书眉：802 / Formulas for Stress and Strain / [APP. A。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 672
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 0.9pt)
#let thin = stroke(paint: ink, thickness: 0.6pt)

// 表格文字（衬线小字）
#let tx(x, y, s, ..rest) = {
  let p = rest.pos()
  let size = if p.len() > 0 { p.at(0) } else { 6.5pt }
  let anchor = if p.len() > 1 { p.at(1) } else { "west" }
  let style = if p.len() > 2 { p.at(2) } else { "normal" }
  let weight = if p.len() > 3 { p.at(3) } else { "regular" }
  draw.content(P(x, y), text(s, size: size, fill: ink, font: ("Times New Roman",), style: style, weight: weight), anchor: anchor)
}
// 数学公式
#let eq(x, y, body, ..rest) = {
  let p = rest.pos()
  let size = if p.len() > 0 { p.at(0) } else { 8pt }
  let anchor = if p.len() > 1 { p.at(1) } else { "west" }
  draw.content(P(x, y), text(size: size, fill: ink, font: ("Times New Roman",), body), anchor: anchor)
}

// 截面示意图的轴/尺寸线小工具
#let dim-h(x0, x1, y, lab) = {
  draw.line(P(x0, y), P(x1, y), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.35))
  draw.line(P(x0, y - 5), P(x0, y + 5), stroke: thin)
  draw.line(P(x1, y - 5), P(x1, y + 5), stroke: thin)
  draw.content(P((x0 + x1) / 2, y - 6), text(size: 6pt, fill: ink, lab), anchor: "center")
}
#let dim-v(x, y0, y1, lab) = {
  draw.line(P(x, y0), P(x, y1), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.35))
  draw.line(P(x - 5, y0), P(x + 5, y0), stroke: thin)
  draw.line(P(x - 5, y1), P(x + 5, y1), stroke: thin)
  draw.content(P(x - 10, (y0 + y1) / 2), text(size: 6pt, fill: ink, lab), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题与说明 =================
  tx(8, 14, "表 A.1", 9pt, "west", "normal", "bold")
  tx(102, 14, "截面性质", 9pt, "west", "normal", "bold")
  tx(8, 34, "符号说明：A = 面积（长度²）；y = 至边缘纤维的距离（长度）；I = 惯性矩（长度⁴）；r = 回转半径（长度）；Z = 塑性截面模量（长度³）；SF = 形状系数。", 6.2pt)
  tx(8, 46, "Z 与 SF 的应用见第 8.15 节。", 6.2pt)

  // ================= 表格线 =================
  draw.line(P(10, 68), P(1110, 68), stroke: st)
  draw.line(P(10, 170), P(1110, 170), stroke: thin)
  draw.line(P(10, 318), P(1110, 318), stroke: thin)
  draw.line(P(10, 472), P(1110, 472), stroke: thin)
  draw.line(P(10, 668), P(1110, 668), stroke: stroke(paint: ink, thickness: 2pt))
  for x in (196, 530, 854) {
    draw.line(P(x, 68), P(x, 668), stroke: thin)
  }
  // 右侧书眉（旋转文字）
  draw.content(P(1108, 20), text(size: 7pt, fill: ink, rotate(90deg, reflow: true)[802]), anchor: "center")
  draw.content(P(1108, 290), text(size: 7pt, fill: ink, rotate(90deg, reflow: true)[Formulas for Stress and Strain]), anchor: "center")
  draw.content(P(1108, 640), text(size: 7pt, fill: ink, rotate(90deg, reflow: true)[\[附录 A\]]), anchor: "center")

  // ================= 表头 =================
  tx(12, 116, "截面形式", 6.8pt)
  tx(362, 102, "面积及形心至边缘", 6.8pt, "center")
  tx(362, 116, "的距离", 6.8pt, "center")
  tx(692, 98, "关于中心轴的惯性矩、", 6.8pt, "center")
  tx(692, 112, "惯性积与回转半径", 6.8pt, "center")
  tx(980, 86, "塑性截面模量、", 6.8pt, "center")
  tx(980, 100, "形状系数及塑性", 6.8pt, "center")
  tx(980, 114, "中性轴位置", 6.8pt, "center")

  // ================= 第 1 行：Square =================
  tx(12, 192, "1. 正方形", 6.8pt)
  // 示意图：正方形 + 轴 + 斜线
  draw.rect(P(52, 228), P(142, 304), stroke: st, fill: none)
  draw.line(P(97, 208), P(97, 324), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.line(P(38, 286), P(158, 286), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.line(P(52, 286), P(142, 252), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.content(P(104, 204), text(size: 6pt, fill: ink, $Y$), anchor: "center")
  draw.content(P(160, 282), text(size: 6pt, fill: ink, $X$), anchor: "center")
  draw.content(P(97, 334), text(size: 6pt, fill: ink, $x_c$), anchor: "center")
  draw.content(P(150, 300), text(size: 6pt, fill: ink, $y_c$), anchor: "center")
  dim-v(28, 228, 304, $d$)
  dim-h(52, 142, 322, $a$)
  // 公式列 2
  eq(202, 196, $A = a^2$, 8pt)
  eq(202, 224, $y_c = x_c = a/2$, 8pt)
  eq(202, 276, $y_p = 0.707 a csc(pi/4 - x)$, 8pt)
  // 公式列 3
  eq(536, 196, $I_x = I_y = I_z = 1/12 a^4$, 8pt)
  eq(536, 224, $r_x = r_y = r_z = 0.2887 a$, 8pt)
  // 公式列 4
  eq(860, 196, $Z_x = Z_y = 0.25 a^3$, 8pt)
  eq(860, 224, $S F_x = S F_y = 1.5$, 8pt)

  // ================= 第 2 行：Rectangle =================
  tx(12, 346, "2. 矩形", 6.8pt)
  // 示意图：矩形 b×d
  draw.rect(P(58, 368), P(122, 462), stroke: st, fill: none)
  draw.line(P(90, 356), P(90, 478), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.line(P(40, 440), P(146, 440), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.content(P(98, 354), text(size: 6pt, fill: ink, $Y$), anchor: "center")
  draw.content(P(152, 436), text(size: 6pt, fill: ink, $X$), anchor: "center")
  draw.content(P(108, 356), text(size: 6pt, fill: ink, $x_c$), anchor: "center")
  draw.content(P(132, 454), text(size: 6pt, fill: ink, $y_c$), anchor: "center")
  dim-v(30, 368, 462, $d$)
  dim-h(58, 122, 490, $b$)
  // 公式列 2
  eq(202, 350, $A = b d$, 8pt)
  eq(202, 380, $y_c = d/2$, 8pt)
  eq(202, 408, $x_c = b/2$, 8pt)
  // 公式列 3
  eq(536, 350, $I_x = 1/12 b d^3$, 8pt)
  eq(536, 380, $I_y = 1/12 d b^3$, 8pt)
  eq(536, 408, $I_x > I_y quad "if" d > b$, 8pt)
  eq(536, 438, $r_x = 0.2887 d$, 8pt)
  eq(536, 462, $r_y = 0.2887 b$, 8pt)
  // 公式列 4
  eq(860, 350, $Z_x = 0.25 b d^2$, 8pt)
  eq(860, 378, $Z_y = 0.25 d b^2$, 8pt)
  eq(860, 408, $S F_x = S F_y = 1.5$, 8pt)

  // ================= 第 3 行：Hollow rectangle =================
  tx(12, 500, "3. 空心矩形", 6.8pt)
  // 外矩形
  draw.rect(P(58, 518), P(140, 640), stroke: st, fill: none)
  // 内矩形
  draw.rect(P(84, 538), P(118, 612), stroke: st, fill: none)
  // 轴
  draw.line(P(92, 504), P(92, 654), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.line(P(44, 580), P(162, 580), stroke: thin, mark: (end: "stealth", scale: 0.4))
  draw.content(P(100, 502), text(size: 6pt, fill: ink, $Y$), anchor: "center")
  draw.content(P(168, 576), text(size: 6pt, fill: ink, $X$), anchor: "center")
  draw.content(P(112, 504), text(size: 6pt, fill: ink, $x_c$), anchor: "center")
  draw.content(P(146, 602), text(size: 6pt, fill: ink, $y_c$), anchor: "center")
  dim-v(30, 518, 640, $d$)
  dim-v(74, 538, 612, $d_1$)
  dim-h(58, 140, 658, $b$)
  dim-h(84, 118, 636, $b_1$)
  // 公式列 2
  eq(202, 504, $A = b d - b_1 d_1$, 8pt)
  eq(202, 534, $y_c = d/2$, 8pt)
  eq(202, 562, $x_c = b/2$, 8pt)
  // 公式列 3
  eq(536, 504, $I_x = (b d^3 - b_1 d_1^3) / 12$, 8pt)
  eq(536, 546, $I_y = (d b^3 - d_1 b_1^3) / 12$, 8pt)
  eq(536, 588, $r_x = (I_x / A)^(1/2)$, 8pt)
  eq(536, 622, $r_y = (I_y / A)^(1/2)$, 8pt)
  // 公式列 4
  eq(860, 504, $Z_x = (b d^2 - b_1 d_1^2) / 4$, 8pt)
  eq(860, 534, $S F_x = (Z_x d) / (2 I_x)$, 8pt)
  eq(860, 566, $Z_y = (d b^2 - d_1 b_1^2) / 4$, 8pt)
  eq(860, 598, $S F_y = (Z_y b) / (2 I_y)$, 8pt)
})
