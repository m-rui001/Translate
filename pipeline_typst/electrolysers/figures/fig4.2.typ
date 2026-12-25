// 图 4.2：锂离子在石墨层间的插层/脱嵌示意（“摇椅电池”）。
// 三层石墨烯层片（灰色带）在右侧向上弯曲，黑色空心圆代表 Li⁺。
// 原图 864 × 277 px
#set page(width: 11cm, height: 11 * 277 / 864 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 864
#let H = 277
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-gray = rgb("#a2a2a2")

// 由中心线上的像素点生成等厚度带（上下各偏 half 像素），返回闭合多边形点列
#let _band(center, half: 16) = {
  let top = ()
  let bot = ()
  for (x, y) in center {
    top.push(P(x, y - half))
    bot.push(P(x, y + half))
  }
  (..top, ..bot.rev())
}

// 向左的实心箭头（像素坐标）
#let _left-arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.4pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 0.95)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 石墨烯层片（三条灰色带） ============
  // 第一层（最上）：左段水平，右段向上弯并水平
  draw.line(.._band(((40, 182), (120, 182), (150, 179), (180, 171), (210, 160),
    (240, 149), (270, 133), (300, 111), (330, 90), (360, 76),
    (390, 66), (420, 61), (450, 60), (480, 59), (496, 59))),
    close: true, fill: c-gray, stroke: none)
  // 第二层（中间）：右段较晚弯曲，末端与第一层平行
  draw.line(.._band(((40, 229), (180, 229), (240, 227), (270, 226), (300, 219),
    (320, 208), (340, 196), (360, 187), (390, 177), (420, 172),
    (450, 171), (480, 171), (493, 170))),
    close: true, fill: c-gray, stroke: none)
  // 第三层（最下）：水平带，底部被画面边缘裁切
  draw.rect(P(40, 261), P(491, 277), fill: c-gray, stroke: none)

  // ============ 插层的 Li⁺（黑色空心圆） ============
  for c in ((343, 143.5), (405.5, 120.5), (468, 112), (392.5, 227), (460.5, 224)) {
    draw.circle(P(c.at(0), c.at(1)), radius: 25.5 * u, fill: white, stroke: 3.0pt + c-ink)
  }

  // ============ 标注与箭头 ============
  // 指向第一/二层石墨烯的标注
  _left-arrow(627, 513, 55)
  draw.content(P(712, 52), text(size: 16pt)[石墨], anchor: "center")
  draw.content(P(700, 108), text(size: 16pt)[层], anchor: "center")
  // 指向 Li⁺ 圆圈的标注
  _left-arrow(627, 513, 215)
  draw.content(P(677, 215), text(size: 16pt)[Li#super[+]], anchor: "center")
})
