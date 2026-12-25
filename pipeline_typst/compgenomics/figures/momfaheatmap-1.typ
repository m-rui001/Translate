// MFA 多组学整合热图：两维因子 × 样本列，顶部聚类树、cms 注释条与 -3..3 色标。原图 960×576。
#set page(width: 14cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))
#let hcol(v) = {
  let t = calc.max(-3.0, calc.min(3.0, v)) / 3
  if t >= 0 { rgb(cr(250 - 15 * t), cr(240 - 170 * t), cr(180 - 140 * t)) }
  else { let s = -t; rgb(cr(210 - 180 * s), cr(230 - 130 * s), cr(245 - 110 * s)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  draw.content(P(420, 26), text(size: 8.3pt, weight: "bold")[多组学整合 MFA], anchor: "center")
  let x0 = 148
  let y0 = 224
  let ns = 92
  let cw = 5.8
  let rh = 104
  // 顶部聚类树（简化）
  for k in range(ns) {
    let xx = x0 + (k + 0.5) * cw
    draw.line(P(xx, 132), P(xx, 148 + 8 * rnd(k, 1)), stroke: 0.6pt + black)
  }
  draw.line(P(x0 + 2 * cw, 132), P(x0 + 26 * cw, 132), stroke: 0.8pt + black)
  draw.line(P(x0 + 12 * cw, 112), P(x0 + 26 * cw, 112), P(x0 + 26 * cw, 129), stroke: 0.9pt + black)
  draw.line(P(x0 + 50 * cw, 130), P(x0 + 83 * cw, 130), stroke: 0.8pt + black)
  draw.line(P(x0 + 26 * cw, 112), P(x0 + 52 * cw, 112), P(x0 + 52 * cw, 130), stroke: 0.9pt + black)
  // cms 注释条：CMS1 青、CMS3 鲑（交错）
  for k in range(ns) {
    let cms3 = (k >= 52) or (k in (22, 23, 25, 28, 35, 40, 42))
    draw.rect(P(x0 + k * cw, 190), P(x0 + (k + 1) * cw, 210), fill: if cms3 { rgb("#fb8072") } else { rgb("#1fc4c4") }, stroke: none)
  }
  draw.content(P(696, 200), text(size: 4.5pt, weight: "bold")[cms], anchor: "west")
  // Dim.1 行
  for k in range(ns) {
    let v = 0.0
    if k < 4 { v = 2.0 + 0.5 * rnd(k, 1) }
    else if k < 25 { v = 0.5 + 0.35 * calc.sin(k / 2.5) + 0.2 * rnd(k, 2) }
    else if k < 36 { v = 1.6 + 0.4 * rnd(k, 3) }
    else if k < 47 { v = 0.4 + 0.3 * calc.sin(k / 2.0) }
    else if k < 80 { v = -0.6 - 0.5 * calc.sin((k - 47) / 4.0) }
    else { v = -1.0 + 0.3 * rnd(k, 4) }
    if k in (47, 48) { v = 1.8 }
    draw.rect(P(x0 + k * cw, y0), P(x0 + (k + 1) * cw, y0 + rh), fill: hcol(v), stroke: none)
  }
  // Dim.2 行
  for k in range(ns) {
    let v = 0.2 + 0.35 * calc.sin(k / 3.0) + 0.2 * rnd(k, 5)
    if k < 20 { v = -0.2 + 0.25 * calc.sin(k / 2.2) }
    if k in (0,) { v = -2.6 }
    if k >= 20 and k < 28 { v = -1.0 + 0.2 * calc.sin(k) }
    if k >= 28 and k < 50 { v = 1.3 + 0.4 * calc.sin(k / 2.4) }
    if k >= 50 and k < 80 { v = 0.5 + 0.3 * calc.sin(k / 3.5) }
    if k >= 80 { v = -0.9 }
    draw.rect(P(x0 + k * cw, y0 + rh), P(x0 + (k + 1) * cw, y0 + 2 * rh), fill: hcol(v), stroke: none)
  }
  // 左侧树：两行合并
  draw.line(P(106, y0 + rh / 2), P(132, y0 + rh / 2), P(132, y0 + 1.5 * rh), P(106, y0 + 1.5 * rh), stroke: 1.2pt + black)
  // 行标签
  draw.content(P(x0 + ns * cw + 18, y0 + rh / 2), text(size: 4.1pt)[Dim.1], anchor: "west")
  draw.content(P(x0 + ns * cw + 18, y0 + 1.5 * rh), text(size: 4.1pt)[Dim.2], anchor: "west")
  // 色标
  let cbx = 772
  let cby = 110
  let cbh = 300
  for k in range(40) {
    draw.rect(P(cbx, cby + k * cbh / 40), P(cbx + 18, cby + (k + 1) * cbh / 40), fill: hcol(3 - k * 6 / 39), stroke: none)
  }
  for v in (3, 2, 1, 0, -1, -2, -3) {
    draw.content(P(cbx + 26, cby + (3 - v) / 6 * cbh), text(size: 4.5pt)[#v], anchor: "west")
  }
  // cms 图例
  draw.content(P(858, 116), text(size: 5.0pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(858, 140), P(884, 166), fill: rgb("#1fc4c4"), stroke: none)
  draw.content(P(892, 153), text(size: 4.1pt)[CMS1], anchor: "west")
  draw.rect(P(858, 180), P(884, 206), fill: rgb("#fb8072"), stroke: none)
  draw.content(P(892, 193), text(size: 4.1pt)[CMS3], anchor: "west")
})
