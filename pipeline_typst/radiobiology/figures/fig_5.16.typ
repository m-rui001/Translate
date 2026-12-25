// =====================================================================
// 图 5.16 —— 现代预测性检测（Modern predictive assays）的三大终点
// 原图：fig_5.16.png（617×485 px）
// 纯 CeTZ 手绘：三个代表终点椭圆气泡 + 中央圆角矩形节点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 485
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
}

// 椭圆（折线近似）
#let ellipse(cx, cy, rx, ry, fill, stroke: rgb("#2f2f6e")) = {
  let n = 80
  let pts = ()
  for i in range(n) {
    let a = i / n * 360deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上：Proteins endpoint（浅蓝气泡 + 尖角）
  ellipse(122, 62, 104, 48, rgb("#b5c7e3"))
  draw.line(P(118, 108), P(218, 174), P(160, 108), close: true, fill: rgb("#b5c7e3"), stroke: rgb("#2f2f6e"))
  // 覆盖尖角与椭圆交界处的描边
  draw.line(P(120, 108), P(218, 174), P(160, 108), close: true, fill: rgb("#b5c7e3"), stroke: none)
  T(122, 62, [蛋白质终点], size: 10pt, weight: "bold", fill: white)

  // 右上：DNA endpoint（紫色气泡 + 尖角）
  ellipse(500, 62, 104, 48, rgb("#b04a9d"))
  draw.line(P(452, 108), P(406, 174), P(492, 108), close: true, fill: rgb("#b04a9d"), stroke: rgb("#2f2f6e"))
  draw.line(P(452, 108), P(406, 174), P(492, 108), close: true, fill: rgb("#b04a9d"), stroke: none)
  T(500, 62, [DNA 终点], size: 10pt, weight: "bold", fill: white)

  // 下方：RNA endpoint（蓝色气泡 + 向上尖角）
  ellipse(308, 398, 116, 62, rgb("#5b9bd5"))
  draw.line(P(280, 338), P(308, 266), P(330, 338), close: true, fill: rgb("#5b9bd5"), stroke: rgb("#2f2f6e"))
  draw.line(P(280, 338), P(308, 266), P(330, 338), close: true, fill: rgb("#5b9bd5"), stroke: none)
  T(308, 396, [RNA 终点], size: 10pt, weight: "bold")

  // 中央圆角矩形
  draw.rect(P(160, 170), P(462, 270), fill: rgb("#9b3f8f"), stroke: rgb("#2f2f6e"), radius: 26pt)
  T(311, 220, [现代预测性检测], size: 11pt, weight: "bold")
})
