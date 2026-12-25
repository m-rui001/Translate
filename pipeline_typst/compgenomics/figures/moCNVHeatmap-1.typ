// 拷贝数数据热图：样本聚类、cms 注释色条（CMS1/CMS3）与 0–0.35 色标。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))
// 色阶：0 蓝 → 0.15 浅蓝 → 0.22 浅黄 → 0.35 红
#let cncol(v) = {
  let t = calc.max(0.0, calc.min(0.35, v)) / 0.35
  if t < 0.4 { let q = t / 0.4; rgb(cr(40 + 190 * q), cr(80 + 150 * q), cr(170 + 60 * q)) }
  else if t < 0.65 { let q = (t - 0.4) / 0.25; rgb(cr(230 + 25 * q), cr(230 - 10 * q), cr(230 - 120 * q)) }
  else { let q = (t - 0.65) / 0.35; rgb(cr(255 - 10 * q), cr(220 - 170 * q), cr(110 - 90 * q)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(440, 30), text(size: 6.4pt, weight: "bold")[拷贝数数据], anchor: "center")
  let x0 = 148
  let y0 = 232
  let ns = 58
  let nf = 46
  let cw = 8.4
  let ch = 14.0
  // 顶部聚类树（简化：多级竖线）
  for k in range(ns) {
    let xx = x0 + (k + 0.5) * cw
    let h = 24 + 34 * rnd(k, 1)
    draw.line(P(xx, 190), P(xx, 190 + h), stroke: 0.6pt + black)
  }
  draw.line(P(x0, 241), P(x0 + ns * cw, 241), stroke: 0.8pt + black)
  for k in range(15) {
    let xx = x0 + (k * 4 + 2) * cw
    draw.line(P(xx, 195), P(xx, 192 + 30 * rnd(k, 2)), stroke: 0.6pt + black)
  }
  draw.line(P(x0, 192), P(x0 + ns * cw, 192), stroke: 0.7pt + black)
  // 左侧聚类树（简化）
  for r in range(nf) {
    let yy = y0 + (r + 0.5) * ch
    let w = 18 + 22 * rnd(r, 1)
    draw.line(P(110 - w, yy), P(110, yy), stroke: 0.6pt + black)
  }
  draw.line(P(92, y0), P(92, y0 + nf * ch), stroke: 0.8pt + black)
  // 注释条 cms
  for k in range(ns) {
    let c1 = rnd(k, 3) > 0.55
    draw.rect(P(x0 + k * cw, y0 - 24), P(x0 + (k + 1) * cw, y0 - 6), fill: if c1 { rgb("#1fc4c4") } else { rgb("#fb8072") }, stroke: none)
  }
  // 热图主体：构造拷贝数模式
  for r in range(nf) {
    for k in range(ns) {
      let v = 0.02 + 0.03 * rnd(r * 61 + k, 1)
      // 竖直条带：第 10–13 列、第 36–42 列存在高值；若干整列浅蓝
      let rr = r / nf
      if k >= 10 and k <= 13 {
        if rr < 0.42 { v = 0.16 + 0.06 * rnd(r, 2) }
        if rr > 0.42 and rr < 0.52 { v = 0.30 + 0.05 * rnd(r, 3) }
        if rr > 0.78 { v = 0.24 + 0.08 * rnd(r, 4) }
      }
      if k >= 35 and k <= 42 {
        if rr > 0.42 and rr < 0.70 { v = 0.15 + 0.05 * rnd(r, 5) }
        if rr > 0.82 { v = 0.13 + 0.06 * rnd(r, 6) }
      }
      if k >= 26 and k <= 29 and rr > 0.55 { v = if rnd(r * 5 + k, 7) > 0.45 { 0.16 } else { 0.02 } }
      if k >= 44 and k <= 48 and rr > 0.36 { v = if rnd(r * 5 + k, 8) > 0.55 { 0.18 } else { 0.03 } }
      if k in (7, 8) and rr > 0.5 { v = 0.15 }
      // 零星高值
      if rnd(r * 31 + k, 9) > 0.975 { v = 0.30 + 0.05 * rnd(k, 10) }
      draw.rect(P(x0 + k * cw, y0 + r * ch), P(x0 + (k + 1) * cw, y0 + (r + 1) * ch), fill: cncol(v), stroke: none)
    }
  }
  // 色标（右侧）
  let cbx = 676
  let cby = 232
  let cbh = 380
  for k in range(40) {
    draw.rect(P(cbx, cby + k * cbh / 40), P(cbx + 20, cby + (k + 1) * cbh / 40), fill: cncol(0.35 * (1 - k / 40)), stroke: none)
  }
  for v in (0.35, 0.3, 0.25, 0.2, 0.15, 0.1, 0.05, 0) {
    let yy = cby + (1 - v / 0.35) * cbh
    draw.content(P(cbx + 28, yy), text(size: 4.6pt)[#v], anchor: "west")
  }
  // 右侧 cms 图例
  draw.content(P(760, 240), text(size: 5.0pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(760, 268), P(792, 300), fill: rgb("#1fc4c4"), stroke: none)
  draw.content(P(800, 284), text(size: 4.6pt)[CMS1], anchor: "west")
  draw.rect(P(760, 310), P(792, 342), fill: rgb("#fb8072"), stroke: none)
  draw.content(P(800, 326), text(size: 4.6pt)[CMS3], anchor: "west")
})
