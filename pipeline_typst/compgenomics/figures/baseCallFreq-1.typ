// 两个测序样本每个循环的碱基呼叫频率（A/C/G/T/N 百分比曲线）。原图 960×576。
#set page(width: 12cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

// 生成每个循环的碱基比例（%）；early 表示前 8 个循环是否剧烈波动
#let freq(early) = {
  let A = (); let C = (); let G = (); let T = (); let N = ()
  for i in range(71) {
    let e = if early { calc.exp(-i / 2.6) } else { calc.exp(-i / 1.6) }
    let a = 27 + 6 * e * (rnd(i, 1) - 0.5) + 1.5 * calc.sin(i / 5.0)
    let t = 24 + 4 * e * (rnd(i, 2) - 0.5) + 1.3 * calc.sin(i / 5.2 + 1)
    let g = 25 + 7 * e * (rnd(i, 3) - 0.5) + 1.2 * calc.sin(i / 4.8 + 2)
    let c = 100 - a - t - g
    // 前几个循环出现 C 占 50% 的特征
    if i == 0 { c = 50; a = 17; t = 17; g = 16 }
    if i == 1 { c = 34; a = 22; t = 22; g = 22 }
    let nn = if i == 30 { 1.2 } else if i == 64 { 0.8 } else { 0.15 + 0.25 * rnd(i, 4) }
    A.push(a); C.push(c); G.push(g); T.push(t); N.push(nn)
  }
  (A: A, C: C, G: G, T: T, N: N)
}

#let colors = (A: rgb("#7fc6e8"), C: rgb("#ff8c1a"), G: rgb("#d62728"), T: rgb("#1f4fa8"), N: rgb("#e8e000"))
#let names = ("A", "C", "G", "T", "N")

#let panel(x0, x1, y0, y1, title, early) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let px(i) = x0 + (x1 - x0) * i / 70
  let py(v) = y1 - (y1 - y0) * v / 62
  for v in (0, 20, 40, 60) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.8pt + white)
  }
  for c in (1, 8, 15, 22, 29, 36, 43, 50, 57, 64, 71) {
    draw.line(P(px(c - 1), y0), P(px(c - 1), y1), stroke: 0.8pt + white)
  }
  let f = freq(early)
  for nm in names {
    let vals = f.at(nm)
    let pts = range(71).map(i => P(px(i), py(calc.max(0, calc.min(60, vals.at(i))))))
    draw.line(..pts, stroke: 1.0pt + colors.at(nm))
  }
  draw.rect(P(x0, y0 - 26), P(x1, y0), fill: rgb("#d9d9d9"), stroke: none)
  draw.content(P((x0 + x1) / 2, y0 - 13), text(size: 8pt)[#title], anchor: "center")
  for c in (1, 8, 15, 22, 29, 36, 43, 50, 57, 64, 71) {
    draw.line(P(px(c - 1), y1), P(px(c - 1), y1 + 5), stroke: 0.6pt + black)
    draw.content(P(px(c - 1), y1 + 18), text(size: 7pt)[#c], anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  let y0 = 62
  let y1 = 486
  panel(70, 425, y0, y1, "ERR127302_1_subset.fastq.gz", true)
  panel(455, 810, y0, y1, "ERR127302_2_subset.fastq.gz", false)
  // 左纵轴
  draw.line(P(66, y0), P(66, y1), stroke: 0.7pt + black)
  for v in (0, 20, 40, 60) {
    let yy = y1 - (y1 - y0) * v / 62
    draw.line(P(58, yy), P(66, yy), stroke: 0.6pt + black)
    draw.content(P(52, yy), text(size: 7.5pt)[#v], anchor: "east")
  }
  draw.content(P(16, 274), text(size: 9pt, rot(-90deg, reflow: true)[碱基识别频率（%）]), anchor: "center")
  draw.content(P(270, 548), text(size: 9pt)[Cycle], anchor: "center")
  // 图例
  draw.content(P(840, 140), text(size: 9pt)[碱基识别], anchor: "west")
  for (k, nm) in names.enumerate() {
    draw.line(P(838, 180 + k * 24), P(862, 180 + k * 24), stroke: 2.0pt + colors.at(nm))
    draw.content(P(870, 180 + k * 24), text(size: 9pt)[#nm], anchor: "west")
  }
})
