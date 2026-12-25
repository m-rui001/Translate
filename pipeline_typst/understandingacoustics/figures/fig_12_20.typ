// 图 12.20 传声器振膜前后声压几何：上为完整结构（前振膜/后腔/后网罩），下为简化等效
#set page(width: 12.2cm, height: 14.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 658
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gray = luma(200)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 上图 =====
  let cx = 262
  let cy = 250
  draw.circle(P(cx, cy), radius: 195 * u, stroke: 1.5pt + ink)
  // 前振膜（左侧灰色竖条）
  draw.rect(P(118, 115), P(132, 370), fill: gray, stroke: 1.4pt + ink)
  // 后网罩（右侧斜纹矩形）
  draw.rect(P(352, 190), P(418, 325), fill: white, stroke: 1.4pt + ink)
  for k in range(8) {
    let y = 202 + k * 16
    draw.line(P(354, y), P(416, y - 10), stroke: 0.9pt + ink)
  }
  // 标签与 Δℓ 弧
  draw.content(P(55, 340), anchor: "center", text(size: 11pt)[$hat(p)_"front"$])
  draw.content(P(258, 285), anchor: "center", text(size: 11pt)[$hat(p)_"back"$])
  draw.content(P(475, 340), anchor: "center", text(size: 11pt)[$hat(p)_"rear"$])
  let arc = ()
  for k in range(30) {
    let t = k / 29
    let x = 135 + (430 - 135) * t
    let y = 95 - 70 * t * t
    arc.push(P(x, y))
  }
  draw.line(..arc, stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(285, 40), anchor: "center", text(size: 11pt)[$Delta ell$])
  // ===== 下图 =====
  let cy2 = 545
  draw.circle(P(cx, cy2), radius: 190 * u, stroke: 1.5pt + ink)
  // 顶部平板
  draw.rect(P(130, 505), P(390, 520), fill: gray, stroke: 1.4pt + ink)
  // 底部斜纹网罩
  draw.rect(P(200, 700), P(300, 810), fill: white, stroke: 1.4pt + ink)
  for k in range(6) {
    let y = 712 + k * 16
    draw.line(P(202, y), P(298, y - 8), stroke: 0.9pt + ink)
  }
})
