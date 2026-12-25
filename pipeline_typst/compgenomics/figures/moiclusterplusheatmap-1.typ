// iCluster+ 因子热图：dim1/dim2 两行 × 样本列，含顶部聚类树与 cms 注释条。原图 960×576。
#set page(width: 14cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))
// -6 蓝 → 0 浅黄 → +6 红
#let hcol(v) = {
  let t = calc.max(-6.0, calc.min(6.0, v)) / 6
  if t >= 0 { rgb(cr(250 - 15 * t), cr(240 - 180 * t), cr(170 - 140 * t)) }
  else { let s = -t; rgb(cr(210 - 180 * s), cr(230 - 130 * s), cr(245 - 90 * s)) }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  draw.content(P(450, 28), text(size: 7.9pt, weight: "bold")[iCluster+ 因子热图], anchor: "center")
  let x0 = 148
  let y0 = 186
  let ns = 88
  let cw = 6.0
  let rh = 132
  // 顶部聚类树（左右两大分支）
  for k in range(ns) {
    let xx = x0 + (k + 0.5) * cw
    draw.line(P(xx, 108), P(xx, 124 + 8 * rnd(k, 1)), stroke: 0.6pt + black)
  }
  // 左分支与右分支
  draw.line(P(x0 + 3 * cw, 108), P(x0 + 25 * cw, 108), stroke: 0.8pt + black)
  draw.line(P(x0 + 20 * cw, 90), P(x0 + 26 * cw, 90), P(x0 + 26 * cw, 104), stroke: 0.9pt + black)
  draw.line(P(x0 + 48 * cw, 106), P(x0 + 78 * cw, 106), stroke: 0.8pt + black)
  draw.line(P(x0 + 26 * cw, 90), P(x0 + 49 * cw, 90), P(x0 + 49 * cw, 106), stroke: 0.9pt + black)
  // cms 注释条：左青(CMS1)，右鲑(CMS3)
  for k in range(ns) {
    let cms1 = k < 52
    draw.rect(P(x0 + k * cw, 156), P(x0 + (k + 1) * cw, 174), fill: if cms1 { rgb("#1fc4c4") } else { rgb("#fb8072") }, stroke: none)
    // 少量竖条交错
    if k in (26, 33, 35, 66, 69, 71, 94) {
      draw.rect(P(x0 + k * cw, 156), P(x0 + (k + 1) * cw, 174), fill: if cms1 { rgb("#fb8072") } else { rgb("#1fc4c4") }, stroke: none)
    }
  }
  draw.content(P(694, 166), text(size: 3.7pt, weight: "bold")[cms], anchor: "west")
  // 两行热图
  for (row, nm) in ((0, "dim1"), (1, "dim2")) {
    for k in range(ns) {
      let v = 0.0
      if row == 0 {
        // dim1：左半偏暖（2..4），右半偏冷（-3..-1）
        v = if k < 52 { 2.2 + 1.5 * calc.sin(k / 4.0) + 0.8 * rnd(k, 2) }
          else { -1.8 - 1.2 * calc.sin(k / 5.0) + 0.7 * rnd(k, 3) }
        if k in (5, 6, 21, 24, 37, 39) { v = 1.0 + 0.8 * rnd(k, 4) }
        if k in (58, 63, 68, 72, 77, 82) { v = -0.3 }
      } else {
        // dim2：左半高低波动（暖/冷交错），右半多为冷，夹杂黄色条纹
        v = if k < 52 { 1.2 + 2.8 * calc.sin(k / 2.2) + 1.2 * rnd(k, 5) }
          else { -1.2 + 0.8 * calc.sin(k / 3.0) + 0.6 * rnd(k, 6) }
        if k in (5, 6) { v = 3.0 }
        if k in (34, 35, 37) { v = 4.2 }
        if k in (64, 70, 75) { v = 1.4 }
      }
      draw.rect(P(x0 + k * cw, y0 + row * rh), P(x0 + (k + 1) * cw, y0 + (row + 1) * rh), fill: hcol(v), stroke: none)
    }
  }
  // 左侧树：两行合并
  draw.line(P(110, y0 + rh / 2), P(130, y0 + rh / 2), P(130, y0 + 1.5 * rh), P(110, y0 + 1.5 * rh), stroke: 1.2pt + black)
  draw.line(P(110, y0 + rh / 2), P(112, y0 + rh / 2), stroke: 1.2pt + black)
  // 行标签
  draw.content(P(x0 + ns * cw + 12, y0 + rh / 2), text(size: 3.7pt)[维度 1], anchor: "west")
  draw.content(P(x0 + ns * cw + 12, y0 + 1.5 * rh), text(size: 3.7pt)[维度 2], anchor: "west")
  // 色标
  let cbx = 760
  let cby = 186
  let cbh = 300
  for k in range(40) {
    draw.rect(P(cbx, cby + k * cbh / 40), P(cbx + 16, cby + (k + 1) * cbh / 40), fill: hcol(6 - k * 12 / 39), stroke: none)
  }
  for v in (6, 4, 2, 0, -2, -4) {
    draw.content(P(cbx + 24, cby + (6 - v) / 12 * cbh), text(size: 3.7pt)[#v], anchor: "west")
  }
  // cms 图例
  draw.content(P(812, 192), text(size: 4.1pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(812, 214), P(834, 236), fill: rgb("#1fc4c4"), stroke: none)
  draw.content(P(842, 225), text(size: 3.7pt)[CMS1], anchor: "west")
  draw.rect(P(812, 248), P(834, 270), fill: rgb("#fb8072"), stroke: none)
  draw.content(P(842, 259), text(size: 3.7pt)[CMS3], anchor: "west")
})
