// =====================================================================
// 图 26.5 —— 人均能耗与人均 GDP 轨迹（2000 → 2018）
// 原图：fig_26_26_5.png（870×474? 实际 870×322 左右）
// 左：CIS、China、Europe、North America（大尺度）；
// 右：Africa、Rest Asia、Middle East、Pacific（小尺度放大）。
// 点与带箭头轨迹按原图位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 312
#let u = W / W0
#let P(x, y) = (x * u, -y * u * 1.083)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-pt = rgb("#4472C4")
#let dot(x, y) = draw.circle(P(x, y), radius: 4.5 * u * 1cm, fill: c-pt, stroke: none)
// 箭头（从 a 到 b，b 处带实心箭头）
#let arr(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c-pt, thickness: 1pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(b.at(0), b.at(1)),
    P(b.at(0) - ux * 10 - uy * 5, b.at(1) - uy * 10 + ux * 5),
    P(b.at(0) - ux * 10 + uy * 5, b.at(1) - uy * 10 - ux * 5),
    close: true, fill: c-pt, stroke: none)
}

// 左面板：x=44..434 对应 0..60；y=270(0)..18(0.8)
#let Lx(v) = 44 + v * (434 - 44) / 60
#let Ly(v) = 270 - v * (270 - 18) / 0.8
// 右面板：x=470..850 对应 0..40；y=270(0)..18(0.2)
#let Rx(v) = 470 + v * (850 - 470) / 40
#let Ry(v) = 270 - v * (270 - 18) / 0.2

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左面板网格 ============
  for k in range(7) {
    let v = k * 10
    draw.line(P(Lx(v), 18), P(Lx(v), 270), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(Lx(v), 288, str(v), size: 8pt)
  }
  for k in range(5) {
    let v = k * 0.2
    draw.line(P(44, Ly(v)), P(434, Ly(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(36, Ly(v), if k == 0 { "0" } else { str(calc.round(v * 10) / 10) }, size: 8pt, anchor: "east")
  }
  draw.rect(P(44, 18), P(434, 270), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  // 左面板：轨迹与文字
  dot(Lx(2.8), Ly(0.72)); arr((Lx(2.9), Ly(0.71)), (Lx(9.2), Ly(0.41)))
  txt(Lx(8.5), Ly(0.55), "独联体", size: 8.5pt)
  dot(Lx(2.5), Ly(0.31)); arr((Lx(2.6), Ly(0.30)), (Lx(9.5), Ly(0.19)))
  txt(Lx(7.6), Ly(0.20), "中国", size: 8.5pt)
  dot(Lx(24.5), Ly(0.115)); arr((Lx(24.6), Ly(0.114)), (Lx(31.5), Ly(0.078)))
  txt(Lx(29.0), Ly(0.165), "欧洲", size: 8.5pt)
  dot(Lx(47.5), Ly(0.12)); arr((Lx(47.6), Ly(0.119)), (Lx(57.5), Ly(0.083)))
  txt(Lx(53.0), Ly(0.165), "北美", size: 8.5pt)
  txt(Lx(53.0), Ly(0.130), "美洲", size: 8.5pt)

  // ============ 右面板网格 ============
  for k in range(5) {
    let v = k * 10
    draw.line(P(Rx(v), 18), P(Rx(v), 270), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(Rx(v), 288, str(v), size: 8pt)
  }
  for k in range(5) {
    let v = k * 0.05
    draw.line(P(470, Ry(v)), P(850, Ry(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(462, Ry(v), if k == 0 { "0" } else { str(calc.round(v * 100) / 100) }, size: 8pt, anchor: "east")
  }
  draw.rect(P(470, 18), P(850, 270), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  // 右面板：轨迹与文字
  // Africa
  dot(Rx(1.7), Ry(0.16)); dot(Rx(2.0), Ry(0.16)); dot(Rx(2.0), Ry(0.142))
  arr((Rx(2.0), Ry(0.158)), (Rx(2.0), Ry(0.145)))
  txt(Rx(1.6), Ry(0.118), "非洲", size: 8.5pt)
  // Rest Asia
  dot(Rx(3.4), Ry(0.145)); dot(Rx(4.5), Ry(0.195)); dot(Rx(4.5), Ry(0.148))
  arr((Rx(4.5), Ry(0.192)), (Rx(4.5), Ry(0.152)))
  txt(Rx(6.0), Ry(0.182), "亚洲其余地区", size: 8.5pt)
  // Middle East
  dot(Rx(10.2), Ry(0.162)); dot(Rx(10.2), Ry(0.135))
  arr((Rx(10.2), Ry(0.137)), (Rx(10.2), Ry(0.160)))
  txt(Rx(12.6), Ry(0.135), "中东", size: 8.5pt)
  // Pacific
  dot(Rx(22.5), Ry(0.173)); dot(Rx(37.5), Ry(0.105)); dot(Rx(38.5), Ry(0.103))
  arr((Rx(22.6), Ry(0.172)), (Rx(37.2), Ry(0.106)))
  txt(Rx(33.0), Ry(0.126), "太平洋", size: 8.5pt)
})
