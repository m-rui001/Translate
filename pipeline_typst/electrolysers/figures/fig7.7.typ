// 图 7.7：流道—扩散层—催化层—隔膜截面中的反应物浓度分布与传质阻力（Sh^-1、k^-1）
// 左侧曲线：流道内浓度 c_m 恒定 → 扩散层线性降至 c_w → 催化层陡降至 c_r；右侧标注 Sherwood 数与反应速率常数阻力。原图 1016 × 1061 px
#set page(width: 12.5cm, height: 12.5 * 1061 / 1016 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1016
#let H = 1061
#let CW = 12.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")
#let c-gray = rgb("#e6e6e6")
#let c-line = rgb("#6ea6ce")

#let _arrow(a, b, thickness: 2.8pt, scale: 1.4) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 层状结构（自下而上：流道 → 扩散层 → 催化层 → 隔膜），x: 350..700 ----
  // 底部流道（白色）
  draw.rect(P(350, 720), P(700, 960), fill: white, stroke: 2.6pt + c-ink)
  draw.content(P(525, 840), text(size: 18pt, rotate(-90deg, reflow: true)[流道]), anchor: "center")
  // 扩散层（浅蓝）
  draw.rect(P(350, 470), P(700, 720), fill: c-blue, stroke: 2.6pt + c-ink)
  draw.content(P(525, 595), text(size: 18pt, rotate(-90deg, reflow: true)[扩散层]), anchor: "center")
  // 催化层（薄灰）
  draw.rect(P(350, 400), P(700, 470), fill: c-gray, stroke: 2.6pt + c-ink)
  draw.content(P(525, 436), text(size: 17pt)[催化剂层], anchor: "center")
  // 隔膜（顶部白色）
  draw.rect(P(350, 90), P(700, 400), fill: white, stroke: 2.6pt + c-ink)
  draw.content(P(525, 245), text(size: 22pt)[膜], anchor: "center")

  // ---- 左侧浓度分布曲线（自下而上：c_m → c_w → c_r）----
  // 流道内：c_m 恒定（竖直段 x=260）
  draw.line(P(260, 960), P(260, 720), stroke: 3.2pt + c-line)
  // 扩散层内：线性下降（由 c_m 到 c_w，曲线在 x-y 图上是连接 (260,720)→(290,470)）
  draw.line(P(260, 720), P(290, 470), stroke: 3.2pt + c-line)
  // 催化层内：陡降至 c_r
  draw.line(P(290, 470), P(240, 400), stroke: 3.2pt + c-line)
  // 隔膜内：恒定 c_r
  draw.line(P(240, 400), P(240, 90), stroke: 3.2pt + c-line)
  // 层内水平引线（表示对应浓度水平）
  draw.line(P(240, 720), P(350, 720), stroke: (paint: c-line, thickness: 1.6pt, dash: (8pt, 6pt)))
  draw.line(P(290, 470), P(350, 470), stroke: (paint: c-line, thickness: 1.6pt, dash: (8pt, 6pt)))

  // 浓度标注
  draw.content(P(160, 840), text(size: 24pt)[$c_"m"$], anchor: "center")
  draw.content(P(150, 560), text(size: 24pt)[$c_"w"$], anchor: "center")
  draw.content(P(130, 385), text(size: 24pt)[$c_"r"$], anchor: "center")

  // ---- 右侧传质阻力标注 ----
  draw.content(P(820, 520), text(size: 26pt)[$"Sh"^(-1)$], anchor: "center")
  _arrow(P(765, 548), P(708, 590), thickness: 2.6pt, scale: 1.3)
  draw.content(P(856, 340), text(size: 26pt)[$k^(-1)$], anchor: "center")
  _arrow(P(770, 372), P(706, 422), thickness: 2.6pt, scale: 1.3)

  // 底部入口箭头（反应物由流道流入）
  _arrow(P(70, 900), P(150, 900), thickness: 3.0pt, scale: 1.4)
})
