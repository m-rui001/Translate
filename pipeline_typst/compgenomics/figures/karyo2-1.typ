// 人类染色体 Giemsa 带型示意（chr1–chrY，横条 + 深浅带纹）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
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
  let y0 = 18
  let row_h = 38.5
  let px(mb) = x0 + (x1 - x0) * mb / 260
  for (i, c) in chrom.enumerate() {
    let yy = y0 + i * row_h
    draw.rect(P(x0, yy), P(920, yy + row_h - 4), fill: if calc.rem(i, 2) == 0 { rgb("#ececec") } else { rgb("#f7f7f7") }, stroke: none)
    draw.rect(P(x0, yy + 5), P(px(lens.at(i)), yy + row_h - 9), fill: white, stroke: 1.8pt + black)
    // 带纹：按染色体长度生成深浅不一的竖条（黑/灰），模拟 Giemsa 带
    let nb = int(lens.at(i) / 3.2)
    for k in range(nb) {
      let mb = lens.at(i) * (k + 0.5) / nb
      let w = (lens.at(i) / nb) * (0.35 + 0.5 * rnd(i * 500 + k, 1))
      if rnd(i * 500 + k, 2) > 0.35 {
        let shade = if rnd(i * 500 + k, 3) > 0.55 { rgb("#222222") } else { rgb("#888888") }
        draw.rect(P(px(mb - w / 2), yy + 7), P(px(mb + w / 2), yy + row_h - 11), fill: shade, stroke: none)
      }
    }
    draw.content(P(884, yy + row_h / 2 - 2), text(size: 15pt)[#c], anchor: "center")
  }
  for mb in (0, 50, 100, 150, 200, 250) {
    draw.content(P(px(mb), 922), text(size: 15pt)[#mb Mb], anchor: "center")
  }
})
