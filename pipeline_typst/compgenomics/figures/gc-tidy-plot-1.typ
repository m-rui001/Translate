// CTCF 两个重复样本的分面散点图：GC 含量对 log10(cpm+1)。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#let panel(x0, x1, y0, y1, title, koff) = {
  draw.content(P((x0 + x1) / 2, 44), text(size: 4.6pt)[#title], anchor: "center")
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + rgb("#333333"))
  let px(v) = x0 + (x1 - x0) * (v + 0.006) / 0.195
  let py(v) = y1 - (y1 - y0) * (v + 0.02) / 0.73
  for v in (0.00, 0.05, 0.10, 0.15, 0.20) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.9pt + rgb("#e6e6e6"))
  }
  for v in (0.0, 0.2, 0.4, 0.6) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.9pt + rgb("#e6e6e6"))
  }
  for i in range(420) {
    let g = 0.008 + 0.13 * calc.pow(rnd(i + koff, 1), 0.85)
    let v = if g > 0.015 and g < 0.115 { 0.45 + 0.17 * rnd(i + koff, 2) + 0.15 * rnd(i, 3) } else { 0.05 * rnd(i, 3) }
    draw.circle(P(px(g), py(calc.min(0.69, v))), radius: 5.5 * u, fill: rgb(0, 0, 0, 50), stroke: 0.6pt + rgb(0, 0, 0, 110))
  }
  // 离散水平带
  let bands = if koff == 0 { (0.0, 0.30, 0.36, 0.39, 0.41, 0.43, 0.45, 0.48, 0.50) }
    else { (0.0, 0.27, 0.34, 0.36, 0.38, 0.40, 0.42, 0.46, 0.50) }
  for (bi, v) in bands.enumerate() {
    let gmax = if v == 0.0 { 0.17 } else { 0.115 }
    for i in range(45) {
      let g = 0.004 + gmax * rnd(i, 10 + bi + koff)
      draw.circle(P(px(g), py(v)), radius: 4.8 * u, fill: rgb(0, 0, 0, 70), stroke: none)
    }
  }
  draw.rect(P(x0, y0 - 30), P(x1, y0), fill: rgb("#d9d9d9"), stroke: 1.0pt + rgb("#333333"))
  draw.content(P((x0 + x1) / 2, y0 - 15), text(size: 3.9pt)[#title], anchor: "center")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 26), text(size: 7.8pt)[CTCF 重复 1 和 2], anchor: "center")
  panel(100, 505, 82, 872, "GM12878_hg38_CTCF_r1.bam", 0)
  panel(530, 935, 82, 872, "GM12878_hg38_CTCF_r2.bam", 500)
  // 共享 y 轴标签
  for v in (0.0, 0.2, 0.4, 0.6) {
    let yy = 872 - (872 - 82) * (v + 0.02) / 0.73
    draw.line(P(90, yy), P(100, yy), stroke: 0.9pt + black)
    draw.content(P(78, yy), text(size: 5.0pt)[#v], anchor: "east")
  }
  draw.content(P(32, 480), text(size: 6.0pt, rot(-90deg, reflow: true)[log10( cpm + 1 )]), anchor: "center")
  for (x0, x1) in ((100, 505), (530, 935)) {
    for v in (0.00, 0.05, 0.10, 0.15) {
      let xx = x0 + (x1 - x0) * (v + 0.006) / 0.195
      draw.line(P(xx, 872), P(xx, 882), stroke: 0.9pt + black)
      draw.content(P(xx, 906), text(size: 4.6pt)[#v], anchor: "center")
    }
  }
  draw.content(P(500, 948), text(size: 6.4pt)[1 kb 窗口的 GC 含量], anchor: "center")
})
