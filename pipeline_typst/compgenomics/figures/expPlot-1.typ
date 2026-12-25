// 四个患者 IRX4 / OCT4 / PAX6 表达量的分面柱状图。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rot = rotate

#let facet(px0, px1, py0, py1, name, col, vals) = {
  draw.rect(P(px0, py0), P(px1, py1), fill: white, stroke: 0.6pt + rgb("#333333"))
  // 灰色分面标题条
  draw.rect(P(px0, py0 - 28), P(px1, py0), fill: rgb("#d9d9d9"), stroke: 0.6pt + rgb("#333333"))
  draw.content(P((px0 + px1) / 2, py0 - 14), text(size: 12pt)[#name], anchor: "center")
  // 网格
  for v in (0, 5, 10, 15) {
    let yy = py1 - (py1 - py0) * v / 15
    draw.line(P(px0, yy), P(px1, yy), stroke: 0.8pt + rgb("#e6e6e6"))
  }
  let genes = ("IRX4", "OCT4", "PAX6")
  for (i, g) in genes.enumerate() {
    let cx = px0 + (px1 - px0) * (i + 0.5) / 3
    draw.line(P(cx, py0), P(cx, py1), stroke: 0.8pt + rgb("#e6e6e6"))
    let h = vals.at(i) / 15 * (py1 - py0)
    draw.rect(P(cx - 32, py1 - h), P(cx + 32, py1), fill: rgb(col), stroke: none)
  }
  // y 轴刻度
  for v in (0, 5, 10) {
    let yy = py1 - (py1 - py0) * v / 15
    draw.line(P(px0 - 6, yy), P(px0, yy), stroke: 0.8pt + black)
    draw.content(P(px0 - 12, yy), text(size: 12pt)[#v], anchor: "east")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 108
  let x1 = 736
  let fh = 178
  let gap = 44
  let names = ("patient1", "patient2", "patient3", "patient4")
  let cols = ("#f8766d", "#7caE00", "#18b6b6", "#c77cff")
  let data = ((11.0, 10.1, 1.0), (14.0, 14.0, 3.1), (1.9, 4.0, 10.2), (1.0, 3.1, 9.0))
  for k in range(4) {
    let py0 = 42 + k * (fh + gap)
    facet(x0, x1, py0, py0 + fh, names.at(k), cols.at(k), data.at(k))
  }
  // 底部基因名与轴标题
  let genes = ("IRX4", "OCT4", "PAX6")
  let by = 42 + 4 * fh + 3 * gap + 6
  for (i, g) in genes.enumerate() {
    let cx = x0 + (x1 - x0) * (i + 0.5) / 3
    draw.content(P(cx, by + 18), text(size: 13pt)[#g], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, by + 64), text(size: 15pt)[基因], anchor: "center")
  draw.content(P(28, 430), text(size: 15pt, rot(-90deg, reflow: true)[表达量]), anchor: "center")
  // 右侧图例
  draw.content(P(780, 360), text(size: 15pt)[患者], anchor: "west")
  for (k, nm) in names.enumerate() {
    draw.rect(P(780, 390 + k * 56), P(818, 428 + k * 56), fill: rgb(cols.at(k)), stroke: none)
    draw.content(P(828, 409 + k * 56), text(size: 13pt)[#nm], anchor: "west")
  }
})
