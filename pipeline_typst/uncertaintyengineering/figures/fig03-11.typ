// =====================================================================
// 图 3.11 —— 过程时间特性分类：定常、准定常、谐波、周期、瞬态、时变
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-11.png（985×502 px）
// 画面：多个相互重叠的区域：时不变、定常、准定常、谐波、周期/循环、瞬态、时变；
// 斜向箭头表示“复杂度递增”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 985
#set page(width: 14cm, height: 502 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 椭圆区域
#let oval(cx, cy, rx, ry, stroke: 1.3pt + ink) = {
  let pts = ()
  for i in range(0, 49) {
    let t = 2 * calc.pi * i / 48
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(985, 502), fill: white, stroke: none)

  // 最外层：时变
  oval(540, 260, 400, 210)
  // 中间：周期/循环
  oval(430, 250, 230, 165)
  // 内层：定常
  oval(360, 235, 150, 115)
  // 准定常（交叠于定常右侧）
  oval(540, 235, 150, 115)
  // 谐波（周期内部偏右）
  oval(590, 260, 105, 105)
  // 瞬态（右上外部区域）
  oval(790, 150, 110, 75)
  // 时不变（左下）
  oval(210, 250, 130, 100)

  // 标签
  draw.content(P(110, 55), text(size: 12pt)[时变], anchor: "center")
  draw.content(P(105, 460), text(size: 12pt)[时不变], anchor: "center")
  draw.content(P(250, 185), text(size: 12pt)[定常], anchor: "center")
  draw.content(P(390, 330), text(size: 11pt)[准定常], anchor: "center")
  draw.content(P(630, 235), text(size: 12pt)[谐波], anchor: "center")
  draw.content(P(360, 465), text(size: 11pt)[周期 / 循环], anchor: "center")
  draw.content(P(805, 100), text(size: 12pt)[瞬态], anchor: "center")

  // 复杂度递增箭头
  draw.line(P(300, 430), P(820, 260), stroke: 1.2pt + ink)
  draw.line(P(820, 260), P(805, 258), P(812, 274), close: true, fill: ink, stroke: none)
  draw.content(P(650, 470), text(size: 11pt)[复杂度递增], anchor: "center")
})
