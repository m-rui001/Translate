// =====================================================================
// 图 10.8 —— σ 因子只在起始阶段发挥作用（CeTZ 手工重绘）
// 原图：fig_10.8.jpeg（849×497 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 849
#let H = 497
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1414E8")
#let red = rgb("#E01A1A")
#let yellow = rgb("#F2C21A")
#let green = rgb("#1A9A2A")
#let helix(x0, x1, y, amp, freq) = {
  let n = 70
  for k in range(2) {
    let prev = (x0, y + amp * calc.sin(k * 3.14159))
    for i in range(1, n + 1) {
      let x = x0 + (x1 - x0) * i / n
      let ny = y + amp * calc.sin(k * 3.14159 + (x - x0) / (x1 - x0) * freq * 6.28318)
      draw.line(P(prev.at(0), prev.at(1)), P(x, ny), stroke: 2.6pt)
      prev = (x, ny)
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(425, 34), text(size: 8.86pt, weight: "bold", fill: ink)[σ因子仅在……中起作用], anchor: "center")
  draw.content(P(425, 82), text(size: 8.86pt, weight: "bold", fill: ink)[在起始过程中], anchor: "center")
  draw.content(P(48, 190), text(size: 7.81pt, weight: "bold", fill: ink)[“-35”], anchor: "west")
  draw.content(P(206, 190), text(size: 7.81pt, weight: "bold", fill: ink)[“普里布诺盒”], anchor: "west")
  draw.content(P(68, 232), text(size: 7.29pt, weight: "bold", fill: ink)[TTGACA], anchor: "west")
  draw.content(P(368, 232), text(size: 7.29pt, weight: "bold", fill: ink)[TATATT], anchor: "west")
  draw.line(P(142, 250), P(360, 250), stroke: 1.8pt)
  draw.line(P(90, 262), P(160, 405), stroke: 1.8pt)
  draw.line(P(460, 258), P(262, 408), stroke: 1.8pt)
  // DNA 与转录泡
  helix(0, 165, 415, 18, 4)
  helix(640, 849, 415, 18, 4)
  draw.bezier(P(160, 415), P(250, 370), P(350, 365), P(430, 378), stroke: 3pt)
  draw.bezier(P(160, 415), P(250, 480), P(520, 490), P(640, 415), stroke: 3pt)
  draw.bezier(P(430, 378), P(500, 392), P(580, 412), P(640, 415), stroke: 3pt)
  // 聚合酶 + σ 因子
  draw.line(P(188, 430), P(208, 362), P(262, 378), P(246, 442), close: true, fill: yellow, stroke: 1pt)
  draw.circle(P(236, 428), radius: 11 * u, fill: red, stroke: none)
  draw.line(P(452, 402), P(472, 336), P(526, 352), P(510, 416), close: true, fill: yellow, stroke: 1pt)
  draw.circle(P(500, 402), radius: 11 * u, fill: red, stroke: none)
  // 绿色 RNA
  draw.bezier(P(292, 342), P(340, 346), P(380, 392), P(420, 368), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(420, 368), P(450, 352), P(470, 380), P(490, 372), stroke: stroke(paint: green, thickness: 3pt))
  // σ 因子离开的虚线弯箭头 + 红色椭圆
  draw.bezier(P(545, 405), P(590, 380), P(610, 320), P(660, 286), stroke: (paint: ink, thickness: 2pt, dash: (3pt, 3pt)))
  draw.line(P(650, 294), P(665, 284), P(653, 272), stroke: 2pt)
  draw.circle(P(712, 280), radius: 14 * u, fill: red, stroke: none)
  draw.content(P(665, 332), text(size: 7.29pt, weight: "bold", fill: ink)[σ因子很快], anchor: "center")
  draw.content(P(665, 368), text(size: 7.29pt, weight: "bold", fill: ink)[掉落], anchor: "center")
})
