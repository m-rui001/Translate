// 全基因组 CpG 甲基化 Circos 图（染色体环 + 内圈甲基化水平散点）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let cx = 480
  let cy = 480
  // 24 条染色体的弧段长度（按比例）
  let chrom = ("chr1", "chr2", "chr3", "chr4", "chr5", "chr6", "chr7", "chr8", "chr9", "chr10", "chr11", "chr12",
    "chr13", "chr14", "chr15", "chr16", "chr17", "chr18", "chr19", "chr20", "chr21", "chr22", "chrX", "chrY")
  let lens = (249, 243, 198, 191, 181, 171, 159, 146, 141, 136, 135, 134, 115, 107, 102, 90, 83, 80, 59, 64, 47, 51, 156, 57)
  let total = lens.sum()
  // 配色（与原图类似的彩虹色板）
  let pal = (rgb("#4e79a7"), rgb("#f28e2b"), rgb("#e15759"), rgb("#76b7b2"), rgb("#59a14f"), rgb("#edc948"),
    rgb("#b07aa1"), rgb("#ff9da7"), rgb("#9c755f"), rgb("#bab0ac"))
  let gap = 2.5deg
  let start = 90deg
  // 外环染色体段
  for (i, ln) in lens.enumerate() {
    let sweep = 360deg * ln / total - gap
    let n = 12
    let outer = range(n + 1).map(k => {
      let a = start - sweep * k / n
      P(cx + 400 * calc.cos(a), cy - 400 * calc.sin(a))
    })
    let inner = range(n + 1).map(k => {
      let a = start - sweep * (n - k) / n
      P(cx + 340 * calc.cos(a), cy - 340 * calc.sin(a))
    })
    draw.line(..outer, ..inner, close: true, fill: pal.at(calc.rem(i, pal.len())), stroke: 0.4pt + white)
    // 染色体标签（沿外环）
    let am = start - sweep / 2
    draw.content(P(cx + 424 * calc.cos(am), cy - 424 * calc.sin(am)),
      text(size: 6.5pt, rot((-(am / 1deg) - 90) * 1deg, reflow: true)[#(chrom.at(i))]), anchor: "center")
    start -= (sweep + gap)
  }
  // 内圈 CpG 甲基化散点：两条同心轨道（红/蓝表示高/低甲基化）
  let total_deg = 360deg - 24 * gap
  let a0 = 90deg
  for i in range(900) {
    let t = rnd(i, 1)
    let v = rnd(i, 2)
    let a = a0 - t * (360deg - 24 * gap) - calc.rem(i, 24) * gap
    let rad = if v > 0.55 { 285 } else { 245 }
    let col = if v > 0.6 { rgb("#d02020") } else if v > 0.35 { rgb("#e8a020") } else { rgb("#2050c0") }
    draw.circle(P(cx + rad * calc.cos(a) + (rnd(i, 3) - 0.5) * 20, cy - rad * calc.sin(a) + (rnd(i, 4) - 0.5) * 20),
      radius: 2.4 * u, fill: col, stroke: none)
  }
  // 内圈轨道圆
  draw.circle(P(cx, cy), radius: 320 * u, stroke: 0.5pt + rgb("#bbbbbb"))
  draw.circle(P(cx, cy), radius: 265 * u, stroke: 0.5pt + rgb("#bbbbbb"))
  draw.circle(P(cx, cy), radius: 220 * u, stroke: 0.5pt + rgb("#bbbbbb"))
  // 中心说明
  draw.content(P(cx, cy - 28), text(size: 14pt)[CpG 甲基化], anchor: "center")
  draw.content(P(cx, cy + 20), text(size: 9pt)[Circos 图], anchor: "center")
})
