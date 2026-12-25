// 图 2.1  离子源区域内的典型束流处理：法拉第杯、串列束流、加速管、偏转器、质量选择器、Einzel 透镜与离子源
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 12.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#let W = 1182
#let H = 1063
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
// 引线与标签
#let label(x1, y1, x2, y2, t, anchor: "west") = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#444"), thickness: 0.45pt),
    mark: (end: "stealth", fill: rgb("#444"), scale: 0.35))
  draw.content(P(x2 + 4, y2), anchor: anchor, text(8.5pt)[#t])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 真空室/加速管外壳轮廓（淡灰线）
  let g = rgb("#8a8a8a")
  draw.line(P(20, 150), P(120, 150), P(120, 120), P(260, 120), P(260, 150), P(420, 150), P(420, 190),
    P(560, 190), P(560, 150), P(660, 150), P(660, 220), P(760, 220), P(760, 160), P(900, 160),
    P(900, 130), P(980, 130), stroke: (paint: g, thickness: 0.5pt))
  draw.line(P(20, 430), P(160, 430), P(160, 470), P(330, 470), P(330, 410), P(480, 410), P(480, 450),
    P(640, 450), P(640, 400), P(760, 400), P(760, 360), P(900, 360), stroke: (paint: g, thickness: 0.5pt))
  // 法拉第杯（顶部）
  draw.rect(P(300, 60), P(372, 145), stroke: (paint: rgb("#444"), thickness: 0.6pt), fill: rgb("#f2f2f2"))
  draw.line(P(300, 145), P(372, 145), stroke: 0.6pt)
  draw.line(P(314, 60), P(314, 30), P(358, 30), P(358, 60), stroke: (paint: rgb("#444"), thickness: 0.6pt))
  label(372, 88, 420, 88, [法拉第杯])
  // 串列束流入口（上行水平粗束流）
  draw.line(P(40, 236), P(230, 236), stroke: (paint: black, thickness: 3pt))
  draw.line(P(230, 236), P(360, 236), stroke: (paint: black, thickness: 3pt))
  draw.content(P(100, 196), anchor: "center", text(9pt, weight: "bold")[串列])
  draw.content(P(100, 226), anchor: "center", text(9pt, weight: "bold")[束流])
  // 主加速管（水平向右的长管）
  draw.rect(P(250, 216), P(920, 256), stroke: (paint: rgb("#333"), thickness: 0.7pt), fill: rgb("#e9e9e9"))
  for k in range(12) {
    draw.line(P(300 + k * 52, 216), P(300 + k * 52, 256), stroke: 0.4pt)
  }
  // 竖直段：从偏转点向下至离子源
  draw.line(P(230, 246), P(230, 700), stroke: (paint: black, thickness: 4pt))
  // 倾斜偏转磁铁（左上）
  draw.rect(P(190, 220), P(260, 250), stroke: (paint: rgb("#333"), thickness: 0.6pt), fill: rgb("#d8d8d8"))
  draw.line(P(196, 244), P(252, 226), stroke: 0.5pt)
  // 下方各级：预加速管、质量选择器、Einzel 透镜、离子源
  // 梯度电极（两侧对称的三角形/弧形电极对）
  for k in range(4) {
    let y = 520 + k * 46
    draw.line(P(150, y), P(205, y + 12), P(150, y + 24), stroke: (paint: rgb("#333"), thickness: 0.6pt))
    draw.line(P(310, y), P(255, y + 12), P(310, y + 24), stroke: (paint: rgb("#333"), thickness: 0.6pt))
  }
  // 质量选择器（波纹盒）
  draw.rect(P(140, 690), P(320, 770), stroke: (paint: rgb("#333"), thickness: 0.6pt), fill: none)
  for k in range(6) {
    draw.line(P(150 + k * 28, 690), P(165 + k * 28, 730), P(150 + k * 28, 770), stroke: 0.4pt)
  }
  // Einzel 透镜与底部离子源
  draw.rect(P(150, 800), P(310, 840), stroke: (paint: rgb("#333"), thickness: 0.6pt), fill: rgb("#ececec"))
  draw.line(P(200, 840), P(200, 900), stroke: 0.6pt)
  draw.line(P(230, 840), P(230, 900), stroke: (paint: black, thickness: 2.5pt))
  draw.line(P(260, 840), P(260, 900), stroke: 0.6pt)
  draw.rect(P(150, 900), P(310, 980), stroke: (paint: rgb("#333"), thickness: 0.6pt), fill: rgb("#e2e2e2"))
  draw.line(P(150, 980), P(310, 980), stroke: 0.6pt)
  // 标注引线
  label(700, 240, 730, 330, [加速管])
  label(650, 420, 760, 380, [阀])
  label(560, 300, 750, 300, [校正磁铁])
  label(230, 430, 520, 430, [偏转器])
  label(230, 520, 480, 560, [预加速管])
  label(230, 700, 480, 680, [质量选择器])
  label(230, 820, 480, 800, [艾因策尔透镜])
  label(230, 880, 480, 880, [离子束])
  label(230, 950, 480, 950, [离子源])
})
