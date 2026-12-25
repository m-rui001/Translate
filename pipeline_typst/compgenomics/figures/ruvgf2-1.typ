// 有无 RUVg 校正的样本表达分布箱线图对比（左：without RUVg；右：with RUVg）。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let boxplot(cx, width, q1, med, q3, lo, hi, fill) = {
  draw.line(P(cx, lo), P(cx, hi), stroke: 1.5pt + black)
  draw.line(P(cx - width * 0.3, lo), P(cx + width * 0.3, lo), stroke: 1.5pt + black)
  draw.line(P(cx - width * 0.3, hi), P(cx + width * 0.3, hi), stroke: 1.5pt + black)
  draw.rect(P(cx - width / 2, q1), P(cx + width / 2, q3), fill: fill, stroke: 2.6pt + black)
  draw.line(P(cx - width / 2, med), P(cx + width / 2, med), stroke: 3.4pt + black)
}

#let panel(cx, title, seed) = {
  let hw = 330
  let ya = 120
  let yb = 710
  let xa = cx - hw
  let xb = cx + hw
  let py(v) = yb - (v + 4.2) / 8.4 * (yb - ya)
  draw.content(P(cx, 52), text(size: 10.0pt, weight: "bold")[#title], anchor: "center")
  draw.line(P(xa, ya), P(xb, ya), P(xb, yb), P(xa, yb), P(xa, ya), stroke: 1.6pt + black)
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(xa, py(v)), P(xa - 12, py(v)), stroke: 1.5pt + black)
    draw.content(P(xa - 34, py(v)), text(size: 7.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let slot = (xb - xa) / 10
  for i in range(10) {
    let is-red = i == 4 or i == 5
    let col = if is-red { rgb("#c03a3a") } else { black }
    // 左图有波动；右图（校正后）非常平坦
    let amp = if title == "无 RUVg" {
      if i == 5 { 0.55 } else if i == 4 { 0.45 } else { 0.22 }
    } else { 0.10 }
    let mv = if i == 5 and title == "无 RUVg" { 0.35 } else if i == 4 and title == "无 RUVg" { 0.25 } else { (rnd(i + seed, 3) - 0.5) * 0.25 }
    let q1 = mv - amp * 0.8
    let q3 = mv + amp * 0.8
    boxplot(xa + slot * (i + 0.5), slot * 0.55, py(mv - amp * 0.8), py(mv), py(mv + amp * 0.8), py(mv - amp * 1.7), py(mv + amp * 1.7), col)
    if i in (0, 4, 8) {
      let lab = if i == 0 { "CASE_1" } else if i == 4 { "CASE_5" } else { "CTRL_4" }
      draw.content(P(xa + slot * (i + 0.5), yb + 40), text(size: 8.0pt)[#lab], anchor: "center")
    }
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  panel(390, "无 RUVg", 1)
  panel(1146, "使用 RUVg", 2)
})
