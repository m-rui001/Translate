// 染色体上的 CpG 位点分布（横条 + 红色位点散点）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let chrom = ("chr1", "chr2", "chr3", "chr4", "chr5", "chr6", "chr7", "chr8", "chr9", "chr10", "chr11", "chr12",
    "chr13", "chr14", "chr15", "chr16", "chr17", "chr18", "chr19", "chr20", "chr21", "chr22", "chrX", "chrY")
  let lens = (249, 243, 198, 191, 181, 171, 159, 146, 141, 136, 135, 134, 115, 107, 102, 90, 83, 80, 59, 64, 47, 51, 156, 57)
  let x0 = 58
  let x1 = 855
  let y0 = 8
  let row_h = 36
  let px(mb) = x0 + (x1 - x0) * mb / 260
  for (i, c) in chrom.enumerate() {
    let yy = y0 + i * row_h
    draw.rect(P(x0, yy), P(920, yy + row_h - 4), fill: if calc.rem(i, 2) == 0 { rgb("#ececec") } else { rgb("#f7f7f7") }, stroke: none)
    draw.rect(P(x0, yy + 4), P(px(lens.at(i)), yy + row_h - 8), fill: white, stroke: 1.8pt + black)
    draw.content(P(884, yy + row_h / 2 - 2), text(size: 15pt)[#c], anchor: "center")
    // 覆盖在染色体上的红色 CpG 位点（密度在中部较高）
    let n = int(lens.at(i) / 2.1)
    for k in range(n) {
      let mb = lens.at(i) * rnd(i * 1000 + k, 1)
      let jy = yy + 6 + (row_h - 12) * rnd(i * 1000 + k, 2)
      draw.circle(P(px(mb), jy), radius: 1.7 * u, fill: rgb("#f01010"), stroke: none)
    }
  }
  // x 轴
  for mb in (0, 50, 100, 150, 200, 250) {
    draw.content(P(px(mb), 900), text(size: 13pt)[#mb Mb], anchor: "center")
  }
  draw.content(P(480, 940), text(size: 13pt)[start], anchor: "center")
})
