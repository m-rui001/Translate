// =====================================================================
// 图 10.7 —— 单个 RNA 聚合酶起始细菌所有转录（CeTZ 手工重绘）
// 原图：fig_10.7.png（1109×706 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1109
#let H = 706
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
  draw.content(P(555, 34), text(size: 8.37pt, weight: "bold", fill: ink)[一种RNA聚合酶启动所有], anchor: "center")
  draw.content(P(555, 82), text(size: 8.37pt, weight: "bold", fill: ink)[细菌RNA转录], anchor: "center")
  draw.content(P(555, 138), text(size: 7.81pt, weight: "bold", fill: ink)[σ-factors aid #text(fill: red, style: "italic")[启动子] recognition in bacteria], anchor: "center")
  // -35 与 Pribnow box 文字
  draw.content(P(135, 198), text(size: 7.26pt, weight: "bold", fill: ink)[“-35”], anchor: "center")
  draw.content(P(300, 198), text(size: 7.26pt, weight: "bold", fill: ink)[“普里布诺盒”], anchor: "center")
  draw.content(P(185, 244), text(size: 6.7pt, weight: "bold", fill: ink)[TTGACA], anchor: "center")
  draw.content(P(432, 244), text(size: 6.7pt, weight: "bold", fill: ink)[TATATT], anchor: "center")
  draw.line(P(240, 264), P(378, 264), stroke: 1pt)
  // 指示线
  draw.line(P(140, 270), P(380, 400), stroke: 0.8pt)
  draw.line(P(480, 270), P(430, 370), stroke: 0.8pt)
  // DNA 与转录泡
  helix(0, 330, 390, 18, 7)
  helix(760, 1109, 390, 18, 7)
  draw.bezier(P(330, 390), P(420, 350), P(520, 350), P(610, 372), stroke: 3pt)
  draw.bezier(P(330, 390), P(430, 455), P(650, 460), P(760, 390), stroke: 3pt)
  draw.bezier(P(610, 372), P(660, 382), P(710, 388), P(760, 390), stroke: 3pt)
  // 两个黄色聚合酶 + 红色 σ 因子
  draw.line(P(352, 402), P(372, 340), P(426, 356), P(410, 420), close: true, fill: yellow, stroke: 1pt)
  draw.circle(P(398, 407), radius: 11 * u, fill: red, stroke: none)
  draw.line(P(604, 378), P(624, 314), P(678, 330), P(662, 394), close: true, fill: yellow, stroke: 1pt)
  draw.circle(P(650, 381), radius: 11 * u, fill: red, stroke: none)
  // 绿色新生 RNA
  draw.bezier(P(478, 326), P(520, 330), P(540, 360), P(570, 348), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(570, 348), P(595, 340), P(610, 360), P(628, 350), stroke: stroke(paint: green, thickness: 3pt))
  // 下方文字
  draw.content(P(555, 496), text(size: 7.81pt, weight: "bold", fill: ink)[Different σ-factors recognize different #text(style: "italic")[大肠杆菌] promoters:], anchor: "center")
  draw.content(P(290, 560), text(size: 7.81pt, weight: "bold", fill: ink)[…TTGACA], anchor: "center")
  draw.content(P(780, 560), text(size: 7.81pt, weight: "bold", fill: ink)[TATATT…], anchor: "center")
  draw.line(P(420, 560), P(690, 560), stroke: 1.8pt)
  draw.content(P(290, 624), text(size: 7.81pt, weight: "bold", fill: ink)[…TTACAC], anchor: "center")
  draw.content(P(780, 624), text(size: 7.81pt, weight: "bold", fill: ink)[TATGTT…], anchor: "center")
  draw.line(P(420, 624), P(690, 624), stroke: 1.8pt)
  draw.content(P(290, 688), text(size: 7.81pt, weight: "bold", fill: ink)[…TAGACA], anchor: "center")
  draw.content(P(780, 688), text(size: 7.81pt, weight: "bold", fill: ink)[TGTCAT…], anchor: "center")
  draw.line(P(420, 688), P(690, 688), stroke: 1.8pt)
})
