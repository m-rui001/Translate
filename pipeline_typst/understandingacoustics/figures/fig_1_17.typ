// 图 1.17：相速度（左）与相速度平方的倒数（右）随温度的变化及线性拟合
// 重新排布：为纵轴刻度、纵轴标题和横轴刻度留出页内边距，避免文字被裁切或相互压叠
#set page(width: 14cm, height: 6.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 950
#let H = 420
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let navy = rgb("#2f2a5a")

#let diamond(x, y) = {
  let s = 7 * u
  let (px, py) = P(x, y)
  draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, fill: navy, stroke: 1pt + luma(30))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左面板：相速度 =====
  draw.rect(P(76, 4), P(456, 352), stroke: 1.6pt + luma(60))
  // y 轴刻度 0..6000
  for k in range(0, 7) {
    let y = 352 - k / 6 * 348
    draw.line(P(68, y), P(76, y), stroke: 1.2pt + ink)
    draw.content(P(62, y), anchor: "east", text(size: 10pt, fill: ink)[#(if k == 0 { "0" } else if k == 6 { "6,000" } else { str(k * 1000) })])
  }
  // 数据点与拟合线
  let pts = ((160, 15), (164, 105), (168, 148), (172, 183), (182, 220), (200, 243), (222, 262),
    (252, 272), (288, 282), (330, 292))
  draw.line(P(158 + 68, 20), P(342 + 68, 300), stroke: 2pt + ink)
  for (x, y) in pts {
    diamond(x + 68, y)
  }
  draw.content(P(12, 178), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[相速度（m/s）]))

  // ===== 右面板：相速度倒数平方 =====
  draw.rect(P(596, 4), P(932, 352), stroke: 1.6pt + luma(60))
  // y 轴刻度 0.E+00 .. 3.E-07
  for k in range(0, 4) {
    let y = 352 - k / 3 * 334
    let lab = if k == 0 { "0.E+00" } else { str(k) + ".E-07" }
    draw.content(P(588, y), anchor: "east", text(size: 10pt, fill: ink)[#lab])
  }
  // 拟合线与数据点
  draw.line(P(600, 60), P(850, 305), stroke: 2pt + ink)
  for (x, y) in ((590, 52), (612, 78), (630, 98), (648, 118), (670, 145), (692, 170), (720, 198),
    (745, 222), (770, 242), (792, 262), (815, 278), (838, 302)) {
    diamond(x + 10, y)
  }
  // 右面板轴标题（单行竖排，位于两面板空隙中，不压刻度）
  draw.content(P(500, 178), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[相速度平方的倒数（s²/m²）]))
  // x 轴刻度标签
  draw.content(P(572, 372), anchor: "center", text(size: 9.5pt, fill: ink)[3.05E-09])
  draw.content(P(700, 372), anchor: "center", text(size: 9.5pt, fill: ink)[6.05E-09])
  draw.content(P(830, 372), anchor: "center", text(size: 9.5pt, fill: ink)[8.05E-09])
})
