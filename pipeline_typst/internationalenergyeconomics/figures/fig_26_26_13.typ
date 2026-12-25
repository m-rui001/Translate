// =====================================================================
// 图 26.13 —— 人均能耗（toe/cap）与人均资本（k$2015/cap）的国际比较
// 原图：fig_26_26_13.png（882×308 px）
// 左：低收入/亚洲经济体（Africa、Rest Asia、China）；
// 右：CIS、Middle East、Europe、North America。点与箭头按原图位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 882
#let H0 = 308
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let c-pt = rgb("#4472C4")

// 左面板：x 38..440 对应 0..12 k$；y 265(0)..18(0.25) toe/cap
#let Lx(v) = 38 + v * (440 - 38) / 12
#let Ly(v) = 265 - v * (265 - 18) / 0.25
// 右面板：x 488..868 对应 0..60 k$；y 265..18 对应 0..2.5
#let Rx(v) = 488 + v * (868 - 488) / 60
#let Ry(v) = 265 - v * (265 - 18) / 2.5

// 点与箭头辅助
#let dot(x, y) = draw.circle(P(x, y), radius: 4.5 * u * 1cm, fill: c-pt, stroke: none)
#let seg(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c-pt, thickness: 1pt))
// 蓝色箭头（沿数据坐标线）
#let darrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c-pt, thickness: 1.1pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(
    P(b.at(0), b.at(1)),
    P(b.at(0) - ux * 10 - uy * 5, b.at(1) - uy * 10 + ux * 5),
    P(b.at(0) - ux * 10 + uy * 5, b.at(1) - uy * 10 - ux * 5),
    close: true, fill: c-pt, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左面板网格 ============
  for k in range(7) {
    let v = k * 2
    draw.line(P(Lx(v), 18), P(Lx(v), 265), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(Lx(v), 285, str(v), size: 8.5pt)
  }
  for k in range(6) {
    let v = k * 0.05
    draw.line(P(38, Ly(v)), P(440, Ly(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(30, Ly(v), if k == 0 { "0" } else { str(calc.round(v * 1000) / 1000) }, size: 8.5pt, anchor: "east")
  }
  txt(58, 30, "吨油当量/人", size: 9pt, anchor: "west")
  txt(438, 252, "千美元（2015）/人", size: 8.5pt, anchor: "east")
  draw.rect(P(38, 18), P(440, 265), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  // 左面板数据
  // Africa 三点
  dot(Lx(1.75), Ly(0.065))
  dot(Lx(2.0), Ly(0.065))
  dot(Lx(2.0), Ly(0.098))
  txt(Lx(0.75), Ly(0.085), "非洲", size: 8.5pt)
  // Rest Asia
  dot(Lx(3.4), Ly(0.11))
  dot(Lx(4.8), Ly(0.145))
  darrow((Lx(4.7), Ly(0.145)), (Lx(4.85), Ly(0.148)))
  txt(Lx(4.3), Ly(0.170), "亚洲其余地区", size: 8.5pt)
  // China
  dot(Lx(9.7), Ly(0.24))
  dot(Lx(9.9), Ly(0.235))
  txt(Lx(7.3), Ly(0.185), "中国", size: 8.5pt)

  // ============ 右面板网格 ============
  for k in range(5) {
    let v = k * 10
    draw.line(P(Rx(v), 18), P(Rx(v), 265), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(Rx(v), 285, str(v), size: 8.5pt)
  }
  for k in range(6) {
    let v = k * 0.5
    draw.line(P(488, Ry(v)), P(868, Ry(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(480, Ry(v), if k == 0 { "0" } else { str(v) }, size: 8.5pt, anchor: "east")
  }
  txt(505, 30, "吨油当量/人", size: 9pt, anchor: "west")
  txt(866, 252, "千美元（2015）/人", size: 8.5pt, anchor: "east")
  draw.rect(P(488, 18), P(868, 265), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  // 右面板数据
  // CIS
  dot(Rx(3.5), Ry(0.25))
  dot(Rx(5.2), Ry(0.33))
  dot(Rx(6.7), Ry(0.34))
  darrow((Rx(5.4), Ry(0.34)), (Rx(6.6), Ry(0.35)))
  txt(Rx(4.3), Ry(0.50), "独联体", size: 8.5pt)
  // Middle East
  dot(Rx(9.8), Ry(0.40))
  dot(Rx(10.0), Ry(0.52))
  txt(Rx(10.5), Ry(0.68), "中东", size: 8.5pt)
  // Europe
  dot(Rx(25.0), Ry(0.55))
  dot(Rx(31.5), Ry(0.57))
  darrow((Rx(25.5), Ry(0.56)), (Rx(31.2), Ry(0.58)))
  txt(Rx(29.0), Ry(0.80), "欧洲", size: 8.5pt)
  // North America
  dot(Rx(47.5), Ry(1.98))
  dot(Rx(57.5), Ry(1.85))
  dot(Rx(58.2), Ry(1.87))
  darrow((Rx(48.0), Ry(1.98)), (Rx(57.0), Ry(1.87)))
  darrow((Rx(56.8), Ry(1.85)), (Rx(58.0), Ry(1.87)))
  txt(Rx(49.0), Ry(1.68), "北美", size: 8.5pt)
})
