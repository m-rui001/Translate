// =====================================================================
// 图 10.4 —— 转录的基本步骤：起始、延伸、终止（CeTZ 手工重绘）
// 原图：fig_10.4.png（1345×1035 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1345
#let H = 1035
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1010C8")
#let gray = rgb("#808080")
#let green = rgb("#157A1E")
#let red = rgb("#F25C5C")
#let navy = rgb("#14148C")
// 红色 RNA 聚合酶团块
#let rnap(cx, cy, s: 1) = {
  draw.rect(P(cx - 30 * s, cy - 42 * s), P(cx + 34 * s, cy + 40 * s), radius: 22 * u, fill: red, stroke: none)
  draw.rect(P(cx - 18 * s, cy - 48 * s), P(cx + 16 * s, cy - 22 * s), radius: 14 * u, fill: red, stroke: none)
  draw.rect(P(cx - 36 * s, cy + 4 * s), P(cx - 16 * s, cy + 38 * s), radius: 10 * u, fill: red, stroke: none)
}
// 双链 DNA 与启动子/基因/终止子
#let dna-row(y, gene-x0, gene-x1, term-x0, term-x1) = {
  draw.line(P(20, y), P(1315, y), stroke: 3pt)
  draw.line(P(20, y + 26), P(1315, y + 26), stroke: 3pt)
  // 启动子
  draw.rect(P(182, y), P(232, y + 28), fill: navy, stroke: 1pt)
  // 待转录区
  draw.rect(P(gene-x0, y + 2), P(gene-x1, y + 26), fill: gray, stroke: 1pt)
  // 终止子
  draw.rect(P(term-x0, y + 2), P(term-x1, y + 26), fill: green, stroke: 1pt)
  // 5'/3' 端虚点
  for k in range(6) {
    draw.circle(P(35 + k * 9, y + 4), radius: 1.8 * u, fill: ink, stroke: none)
    draw.circle(P(35 + k * 9, y + 30), radius: 1.8 * u, fill: ink, stroke: none)
    draw.circle(P(1275 + k * 9, y + 4), radius: 1.8 * u, fill: ink, stroke: none)
    draw.circle(P(1275 + k * 9, y + 30), radius: 1.8 * u, fill: ink, stroke: none)
  }
  draw.content(P(22, y - 2), text(size: 5.42pt, weight: "bold", style: "italic", fill: ink)[5’], anchor: "east")
  draw.content(P(22, y + 28), text(size: 5.42pt, weight: "bold", style: "italic", fill: ink)[3’], anchor: "east")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(672, 55), text(size: 13.25pt, weight: "bold", fill: ink)[转录 – 基本步骤], anchor: "center")
  // ============ 1. 起始 ============
  draw.content(P(40, 172), text(size: 10.24pt, weight: "bold", fill: ink)[1. INITIATION:], anchor: "west")
  draw.content(P(460, 198), text(size: 7.83pt, weight: "bold", fill: red)[a. #text(fill: red, style: "italic")[RNA聚合酶] #text(fill: ink)[结合到] #text(fill: blue, style: "italic")[启动子]], anchor: "west")
  draw.content(P(460, 240), text(size: 7.83pt, weight: "bold", fill: blue)[b. 转录从起始位点开始], anchor: "west")
  dna-row(288, 360, 1190, 1190, 1248)
  rnap(210, 250)
  rnap(395, 250)
  // 起始弯箭头
  draw.line(P(380, 272), P(380, 240), P(405, 240), stroke: stroke(paint: blue, thickness: 2.4pt))
  draw.line(P(395, 232), P(407, 240), P(395, 248), stroke: 2.4pt)
  draw.content(P(190, 345), text(size: 7.83pt, weight: "bold", fill: blue)[启动子], anchor: "center")
  draw.content(P(600, 340), text(size: 9.04pt, weight: "bold", fill: gray)[待转录的DNA], anchor: "center")
  draw.content(P(1218, 360), text(size: 7.83pt, weight: "bold", fill: green)[终止], anchor: "center")
  draw.content(P(1218, 392), text(size: 7.83pt, weight: "bold", fill: green)[位点], anchor: "center")
  // ============ 2. 延伸 ============
  draw.content(P(40, 445), text(size: 10.24pt, weight: "bold", fill: ink)[2. ELONGATION:], anchor: "west")
  dna-row(530, 380, 1190, 1190, 1248)
  // 转录泡（开放 DNA）
  draw.line(P(530, 530), P(610, 480), P(720, 480), P(815, 530), stroke: 2.4pt)
  draw.line(P(530, 556), P(610, 615), P(720, 615), P(815, 556), stroke: 2.4pt)
  draw.line(P(530, 530), P(815, 530), stroke: 1pt)
  rnap(560, 600, s: 0.9)
  // 绿色虚线 RNA
  for k in range(16) {
    draw.circle(P(360 + k * 12, 585 + 4 * calc.sin(k * 0.5)), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(182, 600), text(size: 7.53pt, weight: "bold", fill: blue)[启动子], anchor: "center")
  draw.content(P(330, 632), text(size: 7.83pt, weight: "bold", fill: green)[RNA 5’], anchor: "center")
  // 延伸弯箭头
  draw.line(P(382, 522), P(382, 486), P(412, 486), stroke: stroke(paint: blue, thickness: 2.4pt))
  draw.line(P(402, 478), P(414, 486), P(402, 494), stroke: 2.4pt)
  draw.content(P(1010, 655), text(size: 9.04pt, weight: "bold", fill: ink)[延伸继续], anchor: "center")
  draw.content(P(1010, 700), text(size: 9.04pt, weight: "bold", fill: ink)[5’至3’，直到……], anchor: "center")
  // ============ 3. 终止 ============
  draw.content(P(40, 728), text(size: 10.24pt, weight: "bold", fill: ink)[3. TERMINATION:], anchor: "west")
  dna-row(815, 380, 875, 1120, 1175)
  draw.line(P(875, 815), P(960, 762), P(1075, 762), P(1120, 815), stroke: 2.4pt)
  draw.line(P(875, 841), P(960, 894), P(1075, 894), P(1120, 841), stroke: 2.4pt)
  rnap(955, 872, s: 0.9)
  // 绿色虚线 RNA（长链）
  for k in range(56) {
    let x = 300 + k * 11
    let y = 845 + (if x < 600 { 18 * calc.sin((x - 300) / 60) } else { 70 * calc.exp(-((x - 900) / 260) * ((x - 900) / 260)) })
    draw.circle(P(x, y), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(235, 855), text(size: 7.83pt, weight: "bold", fill: green)[RNA 5’], anchor: "center")
  draw.content(P(1120, 805), text(size: 8.43pt, weight: "bold", fill: green)[3’], anchor: "center")
  draw.content(P(990, 950), text(size: 9.64pt, weight: "bold", fill: ink)[RNA聚合酶到达], anchor: "center")
  draw.content(P(990, 995), text(size: 9.64pt, weight: "bold", style: "italic", fill: green)[终止位点], anchor: "center")
})
