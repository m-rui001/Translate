// =====================================================================
// 图 10.5 —— 操纵子多基因共转录为一条多顺反子 mRNA（CeTZ 手工重绘）
// 原图：fig_10.5.jpeg（1343×999 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1343
#let H = 999
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1414C8")
#let green = rgb("#159A2B")
#let yellow = rgb("#F2C21A")
// 沿 x 的双螺旋正弦链
#let helix(x0, x1, y, amp, freq) = {
  let n = 70
  for k in range(2) {
    let prev = (x0, y + amp * calc.sin(k * 3.14159))
    for i in range(1, n + 1) {
      let x = x0 + (x1 - x0) * i / n
      let ny = y + amp * calc.sin(k * 3.14159 + (x - x0) / (x1 - x0) * freq * 6.28318)
      draw.line(P(prev.at(0), prev.at(1)), P(x, ny), stroke: 3pt)
      prev = (x, ny)
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(670, 48), text(size: 11.82pt, weight: "bold", fill: ink)[操纵子的多个基因是], anchor: "center")
  draw.content(P(670, 118), text(size: 11.82pt, weight: "bold", fill: ink)[一起转录，之后], anchor: "center")
  draw.content(P(670, 190), text(size: 11.82pt, weight: "bold", fill: ink)[作为一个单元翻译：], anchor: "center")
  // 左右双螺旋
  helix(0, 470, 470, 22, 8)
  helix(1160, 1343, 470, 22, 6)
  // 转录泡蓝线
  draw.bezier(P(465, 470), P(560, 400), P(700, 400), P(742, 430), stroke: 3pt)
  draw.bezier(P(465, 470), P(560, 525), P(760, 545), P(880, 525), stroke: 3pt)
  draw.bezier(P(880, 525), P(1020, 505), P(1130, 515), P(1180, 470), stroke: 3pt)
  draw.bezier(P(742, 430), P(850, 400), P(1000, 405), P(1160, 470), stroke: 3pt)
  // 基因框
  draw.rect(P(66, 338), P(730, 420), stroke: 3pt)
  draw.rect(P(68, 340), P(276, 418), fill: rgb("#D81616"), stroke: 1pt)
  draw.rect(P(278, 340), P(496, 418), fill: rgb("#B8B4E8"), stroke: 1pt)
  draw.rect(P(498, 340), P(728, 418), fill: white, stroke: 1pt)
  draw.content(P(172, 382), text(size: 8.73pt, weight: "bold", fill: ink)[gene1], anchor: "center")
  draw.content(P(388, 382), text(size: 8.73pt, weight: "bold", fill: ink)[gene2], anchor: "center")
  draw.content(P(613, 382), text(size: 8.73pt, weight: "bold", fill: ink)[gene3], anchor: "center")
  // RNA 聚合酶（黄色梯形）
  draw.line(P(1008, 348), P(1058, 355), P(1112, 412), P(1040, 435), close: true, fill: yellow, stroke: 1.4pt)
  // 绿色新生 RNA 及其上的 mRNA 片段框（旋转约 -38°）
  draw.bezier(P(730, 445), P(780, 470), P(820, 480), P(860, 500), stroke: 3pt)
  draw.line(P(860, 500), P(140, 850), stroke: stroke(paint: green, thickness: 5pt))
  // 旋转的 mRNA1/2/3 框（视觉逆时针 38°，手工计算旋转坐标）
  let ca = calc.cos(38deg)
  let sa = calc.sin(38deg)
  let cx = 485
  let cy = 665
  let RP(x, y) = P(cx + x * ca + y * sa, cy - x * sa + y * ca)
  let bw = 132
  let bh = 78
  // 三个相邻片段的多边形
  for (k, fillc, lab) in ((0, rgb("#F2711A"), "mRNA1"), (1, rgb("#B8B4E8"), "mRNA2"), (2, white, "mRNA3")) {
    let x0 = -bw + k * bw
    let x1 = x0 + bw
    draw.line(RP(x0, -bh / 2), RP(x1, -bh / 2), RP(x1, bh / 2), RP(x0, bh / 2), close: true, fill: fillc, stroke: 2.4pt)
    draw.content(P(cx + ((x0 + x1) / 2) * ca, cy - ((x0 + x1) / 2) * sa), text(size: 8.73pt, weight: "bold", fill: ink, rotate(-38deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(80, 945), text(size: 12.33pt, weight: "bold", fill: ink)[5’], anchor: "center")
})
