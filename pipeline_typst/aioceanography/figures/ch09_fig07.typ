// =====================================================================
// 图 ch09_fig07 —— 风速 U 与 pCO2 的月平均归一化值柱状图
// 原图 925×396：横轴月份 Jan~Dec，纵轴 归一化值 0~1.2，
// 蓝=U，橙=pCO2
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 396
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#4a7ea8")
#let orange = rgb("#e08a3c")
#let x0 = 106
#let x1 = 906
#let y0 = 16
#let y1 = 322
#let Y(v) = y1 - v / 1.2 * (y1 - y0)

#let months = ("1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月")
#let uvals = (0.10, 0.18, 0.41, 0.65, 0.59, 0.59, 0.75, 0.80, 0.90, 0.82, 0.37, 0.005)
#let pvals = (0.105, 0.035, 0.395, 0.375, 0.605, 0.755, 0.875, 0.905, 0.625, 0.485, 0.265, 0.025)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格线、y 刻度
  for i in range(7) {
    let v = i * 0.2
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#dddddd"), thickness: 0.6pt))
    txt(x0 - 8, y, if i == 0 { "0.0" } else { str(calc.round(v, digits: 1)) }, size: 9pt, anchor: "east")
  }
  draw.content(P(28, (y0 + y1) / 2), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[归一化值]))
  // 月份与柱
  let step = (x1 - x0) / 12
  for m in range(12) {
    let cx = x0 + (m + 0.5) * step
    let bw = step * 0.33
    let yv-u = Y(uvals.at(m))
    let yv-p = Y(pvals.at(m))
    rect(cx - bw - 1, yv-u, cx - 1, y1, fill: blue, stroke: none)
    rect(cx + 1, yv-p, cx + bw + 1, y1, fill: orange, stroke: none)
    ln(((cx, y1), (cx, y1 + 5)), stroke: 0.6pt)
    txt(cx, y1 + 16, months.at(m), size: 9pt)
  }
  txt((x0 + x1) / 2, y1 + 44, [月份], size: 11pt)

  // 图例
  rect(x0 + 22, y0 + 12, x0 + 172, y0 + 86, fill: white, stroke: (paint: rgb("#cccccc"), thickness: 0.6pt))
  rect(x0 + 32, y0 + 22, x0 + 70, y0 + 38, fill: blue, stroke: none)
  txt(x0 + 80, y0 + 30, [U], size: 11pt, anchor: "west")
  rect(x0 + 32, y0 + 52, x0 + 70, y0 + 68, fill: orange, stroke: none)
  txt(x0 + 80, y0 + 60, [$"pCO"_2$], size: 11pt, anchor: "west")
})
