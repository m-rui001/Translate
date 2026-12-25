// =====================================================================
// 图 ch09_fig15 —— 月平均 CO2 通量（全年为负，深蓝柱）
// 原图 923×513：横轴 Jan~Dec，纵轴 Mean CO2 flux (Pg C.) -0.12~0
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 513
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let navy = rgb("#2c3e50")
#let x0 = 106
#let x1 = 872
#let y0 = 18
#let y1 = 450
#let Y(v) = y1 - (v + 0.12) / 0.12 * (y1 - y0)

#let months = ("1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月")
#let vals = (-0.075, -0.073, -0.078, -0.085, -0.099, -0.106, -0.107, -0.100, -0.099, -0.091, -0.089, -0.081)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for i in range(7) {
    let v = -i * 0.02
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#e8e8e8"), thickness: 0.6pt))
    txt(x0 - 8, y, if v == 0 { "0" } else { str(calc.round(v * 100) / 100) }, size: 8.5pt, anchor: "east")
  }
  draw.content(P(28, (y0 + y1) / 2), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[Mean $"CO"_2$ flux (Pg C.)]))
  let zero = Y(0)
  let step = (x1 - x0) / 12
  for m in range(12) {
    let cx = x0 + (m + 0.5) * step
    let bw = step * 0.68
    let yv = Y(vals.at(m))
    rect(cx - bw / 2, yv, cx + bw / 2, zero, fill: navy, stroke: none)
    txt(cx, y1 + 18, months.at(m), size: 8.5pt)
  }
  txt((x0 + x1) / 2, y1 + 44, [月份], size: 10pt)
})
