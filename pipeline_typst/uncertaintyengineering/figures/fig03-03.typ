// =====================================================================
// 图 3.3 —— 系统的串联/并联变换与多端构件表示
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-03.png（982×702 px）
// 画面：三幅子图 (a)(b)(c)：
//   (a) 串联结构 θ_k = A_k θ_(k+1)；
//   (b) 并联求和 θ_i = θ_o Σ_(k=1)^N A_k；
//   (c) 乘积形式 θ_i = θ_o Π_(m=1)^M A_m；
// 每幅均标出“环境 / 系统 / 系统边界 / 系统的输入 θ_i / 系统的输出 θ_o”
// 与构件 A_k 的多端连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 982
#set page(width: 14cm, height: 702 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

// 系统虚线边界与标签
#let boundary(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(x0 + 15, y0 - 12), text(size: 8.5pt)[系统], anchor: "center")
  draw.content(P(x0 + 10, y1 + 22), text(size: 8.5pt)[环境], anchor: "center")
  draw.content(P((x0 + x1) / 2, y1 + 22), text(size: 8.5pt)[系统边界], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(982, 702), fill: white, stroke: none)

  // ================= (a) 串联 =================
  boundary(120, 60, 560, 220)
  // 构件方框 A_k
  draw.rect(P(250, 95), P(370, 160), stroke: 1.1pt + ink)
  draw.content(P(310, 128), text(size: 10pt)[$A_k$], anchor: "center")
  arr(40, 128, 250, 128)
  arr(370, 128, 540, 128)
  draw.content(P(40, 100), text(size: 9pt)[$theta_i$], anchor: "center")
  draw.content(P(40, 150), text(size: 8.5pt)[输入], anchor: "center")
  draw.content(P(540, 100), text(size: 9pt)[$theta_o$], anchor: "center")
  draw.content(P(540, 150), text(size: 8.5pt)[输出], anchor: "center")
  draw.content(P(310, 272), text(size: 10pt)[$theta_k = A_k theta_(k+1)$], anchor: "center")
  draw.content(P(310, 320), text(size: 10pt)[(a)], anchor: "center")
  draw.content(P(55, 350), text(size: 8pt)[构件表示为多端], anchor: "center")

  // ================= (b) 并联求和 =================
  boundary(140, 390, 610, 570)
  // 输入节点
  draw.circle(P(200, 480), radius: 6 * u, fill: ink, stroke: none)
  // 两个并联构件
  draw.rect(P(300, 410), P(400, 455), stroke: 1.1pt + ink)
  draw.content(P(350, 432), text(size: 10pt)[$A_1$], anchor: "center")
  draw.rect(P(300, 505), P(400, 550), stroke: 1.1pt + ink)
  draw.content(P(350, 527), text(size: 10pt)[$A_N$], anchor: "center")
  // 分支与汇合
  draw.line(P(200, 480), P(250, 480), stroke: 1.0pt + ink)
  draw.line(P(250, 480), P(250, 432), P(300, 432), stroke: 1.0pt + ink)
  draw.line(P(250, 480), P(250, 527), P(300, 527), stroke: 1.0pt + ink)
  draw.line(P(400, 432), P(480, 432), P(480, 480), stroke: 1.0pt + ink)
  draw.line(P(400, 527), P(480, 527), P(480, 480), stroke: 1.0pt + ink)
  arr(480, 480, 580, 480)
  arr(60, 480, 190, 480)
  draw.content(P(60, 455), text(size: 9pt)[$theta_i$], anchor: "center")
  draw.content(P(60, 505), text(size: 8.5pt)[输入], anchor: "center")
  draw.content(P(580, 455), text(size: 9pt)[$theta_o$], anchor: "center")
  draw.content(P(580, 505), text(size: 8.5pt)[输出], anchor: "center")
  draw.content(P(380, 622), text(size: 10pt)[$theta_i = theta_o sum_(k=1)^N A_k$], anchor: "center")
  draw.content(P(380, 665), text(size: 10pt)[(b)], anchor: "center")

  // ================= (c) 乘积形式 =================
  boundary(680, 390, 930, 570)
  draw.circle(P(730, 480), radius: 6 * u, fill: ink, stroke: none)
  draw.rect(P(780, 430), P(850, 475), stroke: 1.1pt + ink)
  draw.content(P(815, 452), text(size: 10pt)[$A_1$], anchor: "center")
  draw.rect(P(780, 490), P(850, 535), stroke: 1.1pt + ink)
  draw.content(P(815, 512), text(size: 10pt)[$A_M$], anchor: "center")
  draw.line(P(730, 480), P(755, 480), stroke: 1.0pt + ink)
  draw.line(P(755, 480), P(755, 452), P(780, 452), stroke: 1.0pt + ink)
  draw.line(P(755, 480), P(755, 512), P(780, 512), stroke: 1.0pt + ink)
  draw.line(P(850, 452), P(875, 452), P(875, 480), stroke: 1.0pt + ink)
  draw.line(P(850, 512), P(875, 512), P(875, 480), stroke: 1.0pt + ink)
  arr(875, 480, 930, 480)
  arr(640, 480, 720, 480)
  draw.content(P(640, 455), text(size: 9pt)[$theta_i$], anchor: "center")
  draw.content(P(640, 505), text(size: 8.5pt)[输入], anchor: "center")
  draw.content(P(935, 455), text(size: 9pt)[$theta_o$], anchor: "center")
  draw.content(P(935, 505), text(size: 8.5pt)[输出], anchor: "center")
  draw.content(P(810, 622), text(size: 10pt)[$theta_i = theta_o product_(m=1)^M A_m$], anchor: "center")
  draw.content(P(810, 665), text(size: 10pt)[(c)], anchor: "center")
})
