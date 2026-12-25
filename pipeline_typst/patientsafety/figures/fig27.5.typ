// =====================================================================
// 图 27.5 —— Lynch 综合征临床工作的线性概念化：设想中的转诊流程
// 原图：fig27.5.png（616×120 px）
// 三个深蓝色圆角框由浅灰箭头依次连接：Screen → High risk → Refer
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 616
#let PH = 120
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色：深蓝框体、米白外缘、浅灰箭头、白色文字
#let c-blue = rgb("#1f4e79")
#let c-edge = rgb("#e9e7d8")
#let c-arrow = rgb("#b3b7bb")

#context canvas({
  // 白色满幅底板，固定画布 bbox
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 三个圆角矩形（先画米白粗外框，再画深蓝内框）
  let box(x1, x2, label) = {
    draw.rect(P(x1, 8), P(x2, 112), radius: 10 * u, fill: c-edge, stroke: none)
    draw.rect(P(x1 + 7, 15), P(x2 - 7, 105), radius: 7 * u, fill: c-blue, stroke: none)
    draw.content(P((x1 + x2) / 2, 60), text(fill: white, size: 13pt)[#label], anchor: "center")
  }
  box(10, 160, [Screen])
  box(231, 381, [High risk])
  box(452, 602, [Refer])

  // 两个向右的粗箭头（灰色多边形，位于框间空隙）
  let arrow(x1, x2) = {
    let y = 60
    let stem = 14 // 箭杆半高
    draw.line(
      P(x1, y - stem), P(x2 - 15, y - stem), P(x2 - 15, y - stem * 2.1),
      P(x2, y), P(x2 - 15, y + stem * 2.1), P(x2 - 15, y + stem),
      P(x1, y + stem),
      fill: c-arrow, stroke: none, close: true,
    )
  }
  arrow(176, 214)
  arrow(397, 435)
})
