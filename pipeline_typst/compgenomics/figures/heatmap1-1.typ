// 白血病样本基因表达聚类热图：顶部 LeukemiaType 注释条与图例、右侧表达色标。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, (v - 4) / 10))
  let pal = (rgb("#1a2f8a"), rgb("#1f5fd0"), rgb("#3fa8e8"), rgb("#9fe0f0"), rgb("#fff8b0"), rgb("#ffd040"), rgb("#ff8020"), rgb("#e02020"))
  let idx = int(calc.floor(t * 7 + 0.5))
  pal.at(calc.max(0, calc.min(7, idx)))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 热图区域：约 40 列 × 60 行
  let hx0 = 70
  let hy0 = 70
  let cw = 13.5
  let ch = 13.0
  let ncol = 40
  let nrow = 60
  for x in range(ncol) {
    for y in range(nrow) {
      // 左侧较冷色、右侧偏暖；加入簇块结构
      let v = 6.5 + 3.5 * calc.sin(x * 0.28 + 0.6) * calc.cos(y * 0.21) + (rnd(x * 31 + y * 7, 1) - 0.5) * 5
      if x in (0, 1) or (x >= 8 and x <= 12) or (x >= 20 and x <= 24) { v = v + 1.5 }
      draw.rect(P(hx0 + x * cw, hy0 + y * ch), P(hx0 + (x + 1) * cw, hy0 + (y + 1) * ch), fill: cmap(v), stroke: none)
    }
  }
  // 顶部 LeukemiaType 注释条（分段颜色：ALL 灰、AML 红、CLL 绿、CML 蓝、NoL 青）
  let cols = (rgb("#b0b0b0"), rgb("#e03050"), rgb("#5ad04a"), rgb("#2f6fd0"), rgb("#40d8e8"), rgb("#5ad04a"), rgb("#2f6fd0"), rgb("#e03050"))
  let segs = (4, 6, 5, 6, 4, 5, 5, 5)
  let xpos = hx0
  for (i, w) in segs.enumerate() {
    draw.rect(P(xpos, 48), P(xpos + w * cw, 68), fill: cols.at(i), stroke: none)
    xpos = xpos + w * cw
  }
  draw.content(P(hx0, 24), text(size: 16pt)[LeukemiaType], anchor: "west")
  // 右侧图例
  let lx = 630
  draw.content(P(lx, 140), text(size: 13pt)[LeukemiaType], anchor: "west")
  let leg = (("ALL", rgb("#b0b0b0")), ("AML", rgb("#e03050")), ("CLL", rgb("#5ad04a")), ("CML", rgb("#2f6fd0")), ("NoL", rgb("#40d8e8")))
  for (i, (s, col)) in leg.enumerate() {
    let yy = 176 + i * 36
    draw.rect(P(lx, yy), P(lx + 30, yy + 26), fill: col, stroke: none)
    draw.content(P(lx + 42, yy + 4), text(size: 15pt)[#s], anchor: "west")
  }
  // 表达色标（4..14）
  let cy0 = 430
  let cy1 = 800
  let nseg = 30
  for k in range(nseg) {
    let v = 14 - 10 * k / nseg
    draw.rect(P(790, cy0 + k * (cy1 - cy0) / nseg), P(820, cy0 + (k + 1) * (cy1 - cy0) / nseg), fill: cmap(v), stroke: none)
  }
  for v in (4, 6, 8, 10, 12, 14) {
    let yy = cy1 - (v - 4) / 10 * (cy1 - cy0)
    draw.content(P(832, yy), text(size: 15pt)[#v], anchor: "west")
  }
})
