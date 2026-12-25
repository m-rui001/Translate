// 转录组基因表达聚类热图：10 个样本（CTRL_2..CASE_5），顶部 group/source_name 注释条，右侧色标与图例。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v / 2.4))
  let pal = (rgb("#1a3a8a"), rgb("#2a6ab0"), rgb("#6a9ad0"), rgb("#b8c8d8"), rgb("#fff0a0"), rgb("#ffe070"), rgb("#ffa030"), rgb("#e84010"), rgb("#a00000"))
  pal.at(calc.max(0, calc.min(8, int(calc.floor(t * 8 + 0.5)))))
}
#let samples = ("CTRL_2", "CTRL_4", "CTRL_5", "CTRL_1", "CTRL_3", "CASE_2", "CASE_1", "CASE_4", "CASE_3", "CASE_5")
// 行表达：CTRL 与 CASE 在上下两组基因上相反，附加行模式
#let cell(x, y) = {
  let r = y / 60
  let v
  if r < 0.5 {
    v = if x < 5 { -0.4 } else { 0.35 } - 0.9 * calc.sin(r * 12 + x * 0.4)
  } else {
    v = if x < 5 { 0.45 } else { -0.35 } + 0.9 * calc.sin(r * 11 + 1.2 + x * 0.35)
  }
  v + (rnd(x * 11 + y * 5, 3) - 0.5) * 1.3
}
#let nrow = 60

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 热图区域：x 225..660（每列 43.5），y 220..780（每行 9.33）
  let hx0 = 225
  let hx1 = 660
  let hy0 = 220
  let hy1 = 780
  let cw = (hx1 - hx0) / 10
  let ch = (hy1 - hy0) / nrow
  for x in range(10) {
    for y in range(nrow) {
      draw.rect(P(hx0 + x * cw, hy0 + y * ch), P(hx0 + (x + 1) * cw, hy0 + (y + 1) * ch), fill: cmap(cell(x, y)), stroke: none)
    }
  }
  for x in range(11) { draw.line(P(hx0 + x * cw, hy0), P(hx0 + x * cw, hy1), stroke: 0.8pt + rgb("#ffffff").transparentize(50%)) }
  for y in range(31).map(k => k * 2) { draw.line(P(hx0, hy0 + y * ch), P(hx1, hy0 + y * ch), stroke: 0.6pt + rgb("#ffffff").transparentize(65%)) }
  draw.rect(P(hx0, hy0), P(hx1, hy1), fill: none, stroke: 2pt + black)
  // 注释条 1：group（CTRL 紫、CASE 青）
  for x in range(10) {
    let col = if x < 5 { rgb("#c070f0") } else { rgb("#00c8c8") }
    draw.rect(P(hx0 + x * cw, 176), P(hx0 + (x + 1) * cw, 198), fill: col, stroke: none)
  }
  draw.content(P(hx1 + 8, 180), text(size: 7.1pt, weight: "bold")[分组], anchor: "west")
  // 注释条 2：source_name（normal colon 橙红、metastasized cancer 绿）
  for x in range(10) {
    let col = if x < 5 { rgb("#f08070") } else { rgb("#8ad020") }
    draw.rect(P(hx0 + x * cw, 200), P(hx0 + (x + 1) * cw, 220), fill: col, stroke: none)
  }
  draw.content(P(hx1 + 8, 204), text(size: 7.1pt, weight: "bold")[来源名称], anchor: "west")

  // 顶部列聚类树
  let lx(i) = hx0 + (i + 0.5) * cw
  let y0 = 172
  // 手工构造示意树：两条主枝各含 5 列
  let merge(a, b, y) = (lx(a) + lx(b)) / 2
  // 左 5 列
  draw.line(P(lx(0), y0), P(lx(0), 130), P(lx(1), 130), P(lx(1), y0), stroke: 1.8pt + black)
  draw.line(P(lx(2), y0), P(lx(2), 140), P(lx(3), 140), P(lx(3), y0), stroke: 1.8pt + black)
  draw.line(P(lx(3), 140), P(lx(3), 120), P(lx(4), 120), P(lx(4), y0), stroke: 1.8pt + black)
  draw.line(P((lx(0) + lx(1)) / 2, 130), P((lx(0) + lx(1)) / 2, 88), P((lx(2) + lx(4)) / 2 - 10, 88), P((lx(2) + lx(4)) / 2 - 10, 120), stroke: 1.8pt + black)
  // 右 5 列
  draw.line(P(lx(5), y0), P(lx(5), 142), P(lx(6), 142), P(lx(6), y0), stroke: 1.8pt + black)
  draw.line(P(lx(7), y0), P(lx(7), 136), P(lx(8), 136), P(lx(8), y0), stroke: 1.8pt + black)
  draw.line(P(lx(8), 136), P(lx(8), 112), P(lx(9), 112), P(lx(9), y0), stroke: 1.8pt + black)
  draw.line(P((lx(5) + lx(6)) / 2, 142), P((lx(5) + lx(6)) / 2, 78), P((lx(8) + lx(9)) / 2, 78), P((lx(8) + lx(9)) / 2, 112), stroke: 1.8pt + black)
  // 两主枝合并
  draw.line(P((lx(0) + lx(4)) / 2 - 10, 88), P((lx(0) + lx(4)) / 2 - 10, 28), P((lx(5) + lx(9)) / 2, 28), P((lx(5) + lx(9)) / 2, 78), stroke: 1.8pt + black)

  // 左侧行聚类树
  let rmerge(y1, y2, x) = draw.line(P(hx0, hy0 + y1 * ch), P(x, hy0 + y1 * ch), P(x, hy0 + y2 * ch), P(hx0, hy0 + y2 * ch), stroke: 1.5pt + black)
  for k in range(15).map(k => k * 2) {
    rmerge(k, k + 2, 200 - 10 * (calc.rem(k, 6)))
  }
  for k in range(6).map(k => k * 10) {
    draw.line(P(200, hy0 + k * ch), P(140, hy0 + k * ch), P(140, hy0 + (k + 10) * ch), P(200, hy0 + (k + 10) * ch), stroke: 1.6pt + black)
  }
  for k in range(3).map(k => k * 20) {
    draw.line(P(140, hy0 + k * ch), P(90, hy0 + k * ch), P(90, hy0 + (k + 20) * ch), P(140, hy0 + (k + 20) * ch), stroke: 1.8pt + black)
  }
  draw.line(P(90, hy0), P(40, hy0), P(40, hy1), P(90, hy1), stroke: 1.8pt + black)
  // 列标签
  for (i, s) in samples.enumerate() {
    draw.content(P(hx0 + (i + 0.55) * cw, hy1 + 12), text(size: 8.5pt, rot(-90deg, reflow: true)[#s]), anchor: "west")
  }
  // 右侧色标与图例
  let cx = 790
  let cy0 = 150
  let cy1 = 490
  for k in range(30) {
    let v = 2.4 - 4.8 * k / 30
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 30), P(cx + 32, cy0 + (k + 1) * (cy1 - cy0) / 30), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((2, "2"), (1, "1"), (0, "0"), (-1, "-1"), (-2, "-2")) {
    let yy = cy0 + (2.4 - v) / 4.8 * (cy1 - cy0)
    draw.content(P(cx + 42, yy), text(size: 7.8pt)[#s], anchor: "west")
  }
  draw.content(P(cx, 540), text(size: 7.8pt, weight: "bold")[分组], anchor: "west")
  draw.rect(P(cx, 562), P(cx + 30, 590), fill: rgb("#00c8c8"))
  draw.content(P(cx + 42, 568), text(size: 7.1pt)[CASE], anchor: "west")
  draw.rect(P(cx, 596), P(cx + 30, 624), fill: rgb("#c070f0"))
  draw.content(P(cx + 42, 602), text(size: 7.1pt)[CTRL], anchor: "west")
  draw.content(P(cx, 660), text(size: 7.8pt, weight: "bold")[来源名称], anchor: "west")
  draw.rect(P(cx, 682), P(cx + 30, 710), fill: rgb("#8ad020"))
  draw.content(P(cx + 42, 688), text(size: 7.1pt)[转移性癌症], anchor: "west")
  draw.rect(P(cx, 716), P(cx + 30, 744), fill: rgb("#f08070"))
  draw.content(P(cx + 42, 722), text(size: 7.1pt)[正常结肠], anchor: "west")
})
