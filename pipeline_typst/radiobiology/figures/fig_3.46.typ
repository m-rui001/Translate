// =====================================================================
// 图 3.46 —— 膜连接：隧道纳米管（TNT）连接细胞的显微图像示意
// 原为 fig_3.46.png（617×511 px，图中英文标注 TNT / Gondola / EP bridge）。
// 重绘为中文标注的荧光显微图像示意；Gondola 按细胞器校正为高尔基体。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 617
#set page(width: W * 1cm, height: 511 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let c-yellow = rgb("#ffe04a")
#let c-bg = rgb("#171717")

#let spot(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(617, 511), fill: c-bg, stroke: none)

  // ---------- 细胞体的荧光斑驳背景 ----------
  // 左侧细胞（中下）
  for i in range(110) {
    let a = i * 2.399
    let rr = 6 + calc.rem(i * 17, 92)
    let x = 145 + rr * calc.cos(a) * 1.15
    let y = 330 + rr * calc.sin(a) * 0.72
    let g = 70 + calc.rem(i * 29, 170)
    spot(x, y, 1.4 + calc.rem(i * 7, 5) * 0.7, rgb(g, g, g))
  }
  // 右上细胞
  for i in range(120) {
    let a = i * 2.399
    let rr = 6 + calc.rem(i * 19, 96)
    let x = 488 + rr * calc.cos(a) * 1.1
    let y = 150 + rr * calc.sin(a) * 0.68
    let g = 70 + calc.rem(i * 31, 175)
    spot(x, y, 1.4 + calc.rem(i * 5, 5) * 0.7, rgb(g, g, g))
  }
  // 底部细胞
  for i in range(90) {
    let a = i * 2.399
    let rr = 6 + calc.rem(i * 13, 80)
    let x = 420 + rr * calc.cos(a) * 1.25
    let y = 438 + rr * calc.sin(a) * 0.55
    let g = 60 + calc.rem(i * 23, 160)
    spot(x, y, 1.5 + calc.rem(i * 7, 4) * 0.8, rgb(g, g, g))
  }
  // 右侧细胞边缘
  for i in range(40) {
    let a = i * 2.399
    let rr = 4 + calc.rem(i * 11, 38)
    let x = 585 + rr * calc.cos(a) * 0.6
    let y = 230 + rr * calc.sin(a) * 1.0
    spot(x, y, 1.6, rgb(150 + calc.rem(i * 7, 70), 150 + calc.rem(i * 7, 70), 150 + calc.rem(i * 7, 70)))
  }

  // ---------- 隧道纳米管（TNT） ----------
  draw.line(P(200, 300), P(405, 205), P(470, 186), stroke: (paint: rgb("#e8e8e8"), thickness: 2.4pt))
  // 管上亮点
  for (x, y, r) in ((235, 285, 3), (270, 268, 2.5), (305, 252, 3), (340, 235, 2.2), (375, 220, 3), (410, 204, 2.8), (440, 193, 3.2)) {
    spot(x, y, r, rgb("#f4f4f4"))
  }
  // TNT 与两侧细胞连接处
  spot(200, 300, 7, rgb("#d8d8d8"))
  spot(470, 186, 10, rgb("#f0f0f0"))

  // 高尔基体（亮点）
  spot(482, 182, 13, rgb("#fafafa"))
  spot(486, 179, 6, rgb("#ffffff"))

  // ---------- EP 桥 ----------
  draw.line(P(335, 400), P(430, 425), P(540, 448), stroke: (paint: rgb("#dcdcdc"), thickness: 2pt))
  for (x, y, r) in ((360, 407, 2.6), (392, 417, 3), (425, 425, 2.4), (458, 433, 3), (492, 440, 2.6), (522, 446, 3)) {
    spot(x, y, r, rgb("#eeeeee"))
  }
  spot(335, 400, 6, rgb("#dddddd"))
  spot(540, 448, 7, rgb("#e8e8e8"))

  // ---------- 中文标注与箭头 ----------
  // TNT
  T(250, 66, [隧道纳米管（TNT）], size: 13pt, fill: c-yellow, weight: "bold")
  draw.line(P(250, 86), P(310, 250), stroke: 1.6pt + c-yellow)
  draw.line(P(310, 250), P(296, 240), stroke: 1.6pt + c-yellow)
  draw.line(P(310, 250), P(308, 235), stroke: 1.6pt + c-yellow)
  // 高尔基体
  T(505, 86, [高尔基体], size: 13pt, fill: c-yellow, weight: "bold")
  draw.line(P(505, 104), P(486, 168), stroke: 1.6pt + c-yellow)
  draw.line(P(486, 168), P(479, 156), stroke: 1.6pt + c-yellow)
  draw.line(P(486, 168), P(492, 156), stroke: 1.6pt + c-yellow)
  // EP 桥
  T(225, 445, [EP 桥], size: 13pt, fill: c-yellow, weight: "bold")
  draw.line(P(270, 438), P(352, 406), stroke: 1.6pt + c-yellow)
  draw.line(P(352, 406), P(340, 406), stroke: 1.6pt + c-yellow)
  draw.line(P(352, 406), P(343, 414), stroke: 1.6pt + c-yellow)

  // 比例尺
  draw.line(P(470, 480), P(590, 480), stroke: 4pt + white)
  T(530, 498, [5 µm], size: 9pt, fill: white)
})
