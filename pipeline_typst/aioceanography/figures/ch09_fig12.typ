// =====================================================================
// 图 ch09_fig12 —— 1999~2019 年综合 CO2 通量及分区通量变化
// 原图 925×338：横轴 Year 1999~2019，纵轴 Integrated CO2 flux (Pg-C yr^-1)
// 蓝实线=total（含 ±1 标准差阴影），红虚=50S-70S，绿虚=35S-50S
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 338
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let x0 = 96
#let x1 = 902
#let y0 = 16
#let y1 = 282
#let Y(v) = y1 - (v + 1.75) / 1.75 * (y1 - y0)
#let X(yr) = x0 + (yr - 1999) / 20 * (x1 - x0)

// 总通量：1999~2019，21 点
#let total = (-0.22, -0.28, -0.36, -0.38, -0.49, -0.55, -0.56, -0.58, -0.70, -0.78, -0.87, -0.96, -1.04, -1.06, -1.08, -1.07, -1.10, -1.22, -1.34, -1.48, -1.66)
#let sd = (0.06, 0.07, 0.07, 0.07, 0.08, 0.08, 0.08, 0.09, 0.09, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.08, 0.09, 0.10, 0.10, 0.10)
#let s5070 = (-0.07, -0.11, -0.16, -0.20, -0.24, -0.21, -0.22, -0.25, -0.30, -0.34, -0.42, -0.44, -0.46, -0.48, -0.52, -0.56, -0.60, -0.64, -0.68, -0.74, -0.80)
#let s3550 = (-0.16, -0.21, -0.28, -0.32, -0.36, -0.32, -0.30, -0.33, -0.38, -0.43, -0.50, -0.50, -0.55, -0.56, -0.57, -0.55, -0.50, -0.49, -0.51, -0.52, -0.56)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格
  for i in range(8) {
    let v = i * -0.25
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#e0e0e0"), thickness: 0.6pt))
    txt(x0 - 8, y, if v == 0 { "0.00" } else { str(calc.round(v * 100) / 100) + "" }, size: 7.5pt, anchor: "east")
  }
  for yr in (2000, 2002, 2004, 2006, 2008, 2010, 2012, 2014, 2016, 2018) {
    let x = X(yr)
    ln(((x, y1), (x, y1 + 5)), stroke: 0.6pt)
    txt(x, y1 + 18, str(yr), size: 8pt)
  }
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[Integrated $"CO"_2$ flux (Pg-C $"yr"^(-1)$)]))
  txt((x0 + x1) / 2, y1 + 48, [年份], size: 10pt)

  // ±1 标准差阴影带
  let upper = ()
  let lower = ()
  for i in range(total.len()) {
    upper.push((X(1999 + i), Y(total.at(i) + sd.at(i))))
    lower.push((X(1999 + i), Y(total.at(i) - sd.at(i))))
  }
  let band = ()
  for p in upper { band.push(p) }
  for i in range(lower.len()) {
    let p = lower.at(lower.len() - 1 - i)
    band.push(p)
  }
  poly(band, fill: rgb("#d8e0ec"), stroke: none)

  // 三条曲线
  let tp = ()
  for i in range(total.len()) { tp.push((X(1999 + i), Y(total.at(i)))) }
  ln(tp, stroke: (paint: rgb("#3a5f8a"), thickness: 1.4pt))
  let p1 = ()
  for i in range(s5070.len()) { p1.push((X(1999 + i), Y(s5070.at(i)))) }
  ln(p1, stroke: (paint: rgb("#c03030"), thickness: 1.2pt), dash: "dashed")
  let p2 = ()
  for i in range(s3550.len()) { p2.push((X(1999 + i), Y(s3550.at(i)))) }
  ln(p2, stroke: (paint: rgb("#3a9a50"), thickness: 1.2pt), dash: "dashed")

  // 图例（右上）
  let lx = 700; let ly = 28
  ln(((lx, ly), (lx + 36, ly)), stroke: (paint: rgb("#3a5f8a"), thickness: 1.4pt))
  txt(lx + 42, ly, [$"CO"_2$ 总通量], size: 7.5pt, anchor: "west")
  ln(((lx, ly + 18), (lx + 36, ly + 18)), stroke: (paint: rgb("#c03030"), thickness: 1.2pt), dash: "dashed")
  txt(lx + 42, ly + 18, [$"CO"_2$ 50°S–70°S 通量], size: 7.5pt, anchor: "west")
  ln(((lx, ly + 36), (lx + 36, ly + 36)), stroke: (paint: rgb("#3a9a50"), thickness: 1.2pt), dash: "dashed")
  txt(lx + 42, ly + 36, [$"CO"_2$ 35°S–50°S 通量], size: 7.5pt, anchor: "west")
  rect(lx, ly + 48, lx + 36, ly + 60, fill: rgb("#d8e0ec"), stroke: none)
  txt(lx + 42, ly + 54, [1 个标准差], size: 7.5pt, anchor: "west")
})
