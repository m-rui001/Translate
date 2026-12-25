// =====================================================================
// 图 26.9 —— 某能源指标年度变化（1971–2018，3D 柱状图）
// 原图：fig_26_26_9.png（412×233 px）
// 说明：六根蓝色 3D 柱，纵轴 0–200（步长 50）；数值按原图柱高量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let W0 = 412
#let H0 = 233
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 绘图区：y=22（200）..187（0）
#let ytop = 22
#let ybot = 187
#let ymax = 200
#let yy(v) = ybot - v * (ybot - ytop) / ymax

#let data = (
  ("1971", 120), ("1980", 125), ("1990", 110),
  ("2000", 155), ("2010", 205), ("2018", 205),
)
#let centers = (85, 132, 179, 226, 273, 320)
#let bw = 20
#let c-front = rgb("#4472C4")
#let c-top = rgb("#7EA6E0")
#let c-side = rgb("#2F5597")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度
  for k in range(5) {
    let v = k * 50
    draw.line(P(42, yy(v)), P(385, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.7pt))
    txt(30, yy(v), str(v), size: 9.5pt, anchor: "east")
  }
  // 左侧坐标轴
  draw.line(P(42, ytop - 8), P(42, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))

  // 3D 柱：正面矩形 + 顶面平行四边形 + 右侧面
  let dx = 4
  let dy = 4
  for (i, (yr, v)) in data.enumerate() {
    let cx = centers.at(i)
    let yt = yy(v)
    // 右侧面
    draw.line(P(cx + bw / 2, yt), P(cx + bw / 2 + dx, yt - dy), P(cx + bw / 2 + dx, ybot - dy), P(cx + bw / 2, ybot), close: true, fill: c-side, stroke: none)
    // 顶面
    draw.line(P(cx - bw / 2, yt), P(cx - bw / 2 + dx, yt - dy), P(cx + bw / 2 + dx, yt - dy), P(cx + bw / 2, yt), close: true, fill: c-top, stroke: none)
    // 正面
    draw.rect(P(cx - bw / 2, yt), P(cx + bw / 2, ybot), fill: c-front, stroke: none)
    txt(cx, 207, yr, size: 10pt)
  }
})
