// 图 7.5：流道内浓度边界层发展示意（c(x,z)、壁面浓度 c_w、入口浓度 c_in 与速度型 w(x)）
// 流道高 l、长 h；壁面处 D ∂c_w/∂x = j/nF，对称面/上边界 ∂c/∂x = 0。原图 1238 × 517 px
#set page(width: 15cm, height: 15 * 517 / 1238 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1238
#let H = 517
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

#let _arrow(a, b, thickness: 2.8pt, scale: 1.45) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
#let _darrow(a, b, thickness: 2.8pt, scale: 1.45) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 流道（浅蓝矩形）
  draw.rect(P(150, 190), P(1135, 420), fill: c-blue, stroke: 2.4pt + c-ink)

  // 速度分布 w(x)（抛物线，自左壁向右凸出）
  let prof = range(0, 31).map(i => {
    let t = i / 30
    (150 + 250 * 4 * t * (1 - t), 190 + 230 * t)
  })
  draw.line(..prof.map(((a, b)) => P(a, b)), stroke: 3.0pt + c-ink)
  // 竖直虚线（平均速度位置）
  draw.line(P(300, 190), P(300, 420),
    stroke: (paint: c-ink, thickness: 2.6pt, dash: (12pt, 9pt)))
  draw.content(P(296, 132), text(size: 20pt)[$〈w〉$], anchor: "center")
  draw.content(P(478, 300), text(size: 20pt, style: "italic")[w(x)], anchor: "center")

  // 入口浓度与 x/z 小坐标
  draw.content(P(75, 310), text(size: 20pt)[$c_"in"$], anchor: "center")
  _arrow(P(150, 370), P(150, 300), thickness: 2.6pt, scale: 1.25)
  draw.content(P(122, 272), text(size: 20pt, style: "italic")[x], anchor: "center")
  _arrow(P(160, 420), P(222, 420), thickness: 2.6pt, scale: 1.25)
  draw.content(P(252, 428), text(size: 20pt, style: "italic")[z], anchor: "center")

  // 浓度边界层剖面 c(x,z)：自底部壁面向流道内部发展
  draw.bezier(P(720, 420), P(720, 190), P(725, 350), P(733, 250), stroke: 3.2pt + c-ink)
  // 壁面处加粗箭头（沿下壁面由左向右）
  _arrow(P(515, 418), P(700, 418), thickness: 4.6pt, scale: 1.6)
  draw.content(P(558, 382), text(size: 19pt)[$c_"w"$], anchor: "center")
  draw.content(P(640, 282), text(size: 21pt)[$c(x, z)$], anchor: "center")

  // 上边界条件 ∂c/∂x = 0 与箭头
  draw.content(P(885, 65), text(size: 21pt)[$partial c \/ partial x = 0$], anchor: "center")
  _arrow(P(900, 240), P(900, 108), thickness: 2.8pt, scale: 1.45)

  // 壁面通量公式
  draw.content(P(905, 300), text(size: 21pt)[$D frac(partial c_"w", partial x) = j \/ n F$], anchor: "center")

  // 尺寸标注 h（底部双向）与 l（右侧双向）
  _darrow(P(150, 448), P(1135, 448), thickness: 2.8pt, scale: 1.45)
  draw.content(P(675, 470), text(size: 22pt, style: "italic")[h], anchor: "center")
  _darrow(P(1160, 190), P(1160, 420), thickness: 2.8pt, scale: 1.45)
  draw.content(P(1195, 305), text(size: 22pt, style: "italic")[l], anchor: "center")
})
