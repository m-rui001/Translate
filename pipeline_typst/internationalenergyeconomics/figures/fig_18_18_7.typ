// =====================================================================
// 图 18.7 —— Forties 原油目的地结构（2009–2019，单位：'000 b/d）
// 原图：fig_18_18_7.png（880×526 px）
// 结构：双色堆叠柱（下：Atlantic basin 大西洋盆地；上：Asia-Pacific 亚太）。
// 数据：柱高按原图像素量取（总量为两类之和）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 526
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let c-atl = rgb("#8FAADC")
#let c-apa = rgb("#203864")

#let txt(x, y, s, size: 9pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 绘图区：y=55 对应 700，y=445 对应 0
#let ytop = 68
#let ybot = 440
#let yy(v) = ybot - v * (ybot - ytop) / 700

// 年份及两大类数据（单位：'000 b/d）
#let data = (
  (2009, 605, 10),
  (2010, 540, 2),
  (2011, 415, 10),
  (2012, 305, 62),
  (2013, 300, 78),
  (2014, 282, 62),
  (2015, 250, 158),
  (2016, 255, 145),
  (2017, 168, 225),
  (2018, 125, 228),
  (2019, 128, 225),
)

#let x0 = 108
#let dx = 74.5
#let bw = 58

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 标题与单位
  txt(438, 20, "Forties原油目的地", size: 13pt, weight: "bold")
  txt(42, 58, "'000 b/d", size: 10.5pt)

  // 顶部图例
  draw.rect(P(270, 72), P(292, 90), fill: c-atl, stroke: none)
  txt(298, 81, "大西洋盆地", size: 10.5pt, anchor: "west")
  draw.rect(P(468, 72), P(490, 90), fill: c-apa, stroke: none)
  txt(496, 81, "亚太", size: 10.5pt, anchor: "west")

  // 水平网格线与 y 轴刻度（0–700，每 100）
  for k in range(8) {
    let v = k * 100
    draw.line(P(78, yy(v)), P(872, yy(v)), stroke: (paint: rgb("#BFBFBF"), thickness: 0.8pt))
    txt(60, yy(v), str(v), size: 10.5pt, anchor: "east")
  }
  // y 轴线
  draw.line(P(78, 68), P(78, 440), stroke: (paint: luma(80), thickness: 0.9pt))

  // 堆叠柱
  for (i, (yr, atl, apa)) in data.enumerate() {
    let cx = x0 + i * dx
    let y1 = yy(atl)
    let y2 = yy(atl + apa)
    draw.rect(P(cx - bw / 2, y1), P(cx + bw / 2, ybot), fill: c-atl, stroke: (paint: white, thickness: 0.6pt))
    if apa > 0 {
      draw.rect(P(cx - bw / 2, y2), P(cx + bw / 2, y1), fill: c-apa, stroke: (paint: white, thickness: 0.6pt))
    }
    txt(cx, 468, str(yr), size: 10.5pt)
  }
})
