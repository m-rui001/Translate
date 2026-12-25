// 高通量检测（微阵列与高通量测序）实验流程示意。原图 720×498。
#set page(width: 13cm, height: 8.992cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.0 / 720
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let red = rgb("#c85a52")
#let cy = rgb("#1a86c8")
#let dbl = rgb("#1a3f9a")

// 一个细胞：浅蓝细胞质 + 橙色细胞核 + 蓝色染色质
#let cell(cx, cy0, r) = {
  draw.circle(P(cx, cy0), radius: r * u, fill: rgb("#a9c8e8"), stroke: 1.0pt + rgb("#5a88b8"))
  draw.circle(P(cx, cy0), radius: r * 0.55 * u, fill: rgb("#e8a040"), stroke: 0.8pt + rgb("#b07020"))
  for k in range(3) {
    let yy = cy0 - r * 0.3 + k * r * 0.24
    draw.line(P(cx - r * 0.35, yy), P(cx - r * 0.1, yy + 5), P(cx + r * 0.12, yy - 4), P(cx + r * 0.35, yy + 2),
      stroke: 1.4pt + rgb("#2a5aa8"))
  }
}

// 双链核酸（两条反向互补波浪线）
#let helix(x0, x1, yc, amp, col, ncross: 5) = {
  let n = 40
  let p1 = range(n + 1).map(i => {
    let x = x0 + (x1 - x0) * i / n
    P(x, yc - amp * calc.sin((i / n) * ncross * 2 * calc.pi))
  })
  let p2 = range(n + 1).map(i => {
    let x = x0 + (x1 - x0) * i / n
    P(x, yc + amp * calc.sin((i / n) * ncross * 2 * calc.pi))
  })
  draw.line(..p1, stroke: 4.5pt + col)
  draw.line(..p2, stroke: 4.5pt + col)
  // 碱基对短横线
  for k in range(ncross * 2) {
    let x = x0 + (x1 - x0) * (k + 0.5) / (ncross * 2)
    let s = calc.sin((k + 0.5) / (ncross * 2) * ncross * 2 * calc.pi)
    draw.line(P(x, yc - amp * s), P(x, yc + amp * s), stroke: 1.8pt + col)
  }
}

// 粗红箭头
#let bigarrow(x, y, w, h, dir: "right") = {
  if dir == "right" {
    draw.line(P(x, y - h * 0.18), P(x + w * 0.62, y - h * 0.18), P(x + w * 0.62, y - h * 0.5),
      P(x + w, y), P(x + w * 0.62, y + h * 0.5), P(x + w * 0.62, y + h * 0.18), P(x, y + h * 0.18),
      close: true, fill: red, stroke: none)
  } else {
    draw.line(P(x - w * 0.18, y), P(x - w * 0.18, y + h * 0.62), P(x - w * 0.5, y + h * 0.62),
      P(x, y + h), P(x + w * 0.5, y + h * 0.62), P(x + w * 0.18, y + h * 0.62), P(x + w * 0.18, y),
      close: true, fill: red, stroke: none)
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(720, 498), fill: white, stroke: none)
  // 左侧细胞群
  cell(30, 142, 24)
  cell(78, 168, 24)
  cell(42, 210, 26)
  cell(92, 232, 26)
  cell(32, 280, 24)
  // 箭头：提取遗传物质
  bigarrow(120, 235, 108, 108)
  draw.content(P(150, 316), text(size: 9pt)[提取], anchor: "center")
  draw.content(P(150, 332), text(size: 9pt)[遗传物质], anchor: "center")
  // 中部：DNA 或 RNA
  draw.content(P(295, 96), text(size: 9pt)[DNA], anchor: "center")
  helix(240, 360, 86, 13, cy, ncross: 4)
  helix(240, 360, 112, 11, rgb("#00a0c0"), ncross: 4)
  helix(250, 370, 152, 12, dbl, ncross: 4)
  helix(260, 350, 184, 11, dbl, ncross: 4)
  draw.content(P(340, 210), text(size: 9pt)[OR], anchor: "center")
  draw.content(P(288, 242), text(size: 9pt)[RNA], anchor: "center")
  // RNA 单链锯齿
  let zz(y, col) = draw.line(P(236, y), P(262, y + 18), P(288, y), P(314, y + 18), P(340, y), P(366, y + 18), P(392, y),
    stroke: 4.2pt + col)
  zz(286, dbl)
  zz(330, dbl)
  // 箭头：富集流程
  bigarrow(400, 210, 108, 108)
  draw.content(P(432, 258), text(size: 9pt)[Enrichment], anchor: "center")
  draw.content(P(432, 274), text(size: 9pt)[流程], anchor: "center")
  // 右上：富集片段
  draw.content(P(580, 86), text(size: 9pt)[Enriched], anchor: "center")
  draw.content(P(580, 102), text(size: 9pt)[物质片段], anchor: "center")
  let frags = ((505, 130, 92, 12), (540, 150, 105, 12), (520, 170, 80, 12), (560, 190, 80, 12),
    (500, 210, 70, 12), (540, 230, 100, 12), (580, 250, 66, 12), (520, 250, 58, 12))
  for (x, y, w, h) in frags {
    draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#2a8ac8"), stroke: 1.0pt + rgb("#1a4a7a"))
  }
  // 大箭头向下
  bigarrow(612, 290, 70, 90, dir: "down")
  draw.content(P(530, 362), text(size: 9pt)[定量步骤], anchor: "center")
  draw.line(P(452, 378), P(612, 378), stroke: 1.0pt + black)
  // 左下：微阵列
  draw.content(P(435, 396), text(size: 9pt)[微阵列], anchor: "center")
  draw.rect(P(366, 408), P(506, 492), fill: rgb("#111111"), stroke: 0.8pt + black)
  for i in range(90) {
    let x = 372 + 128 * rnd(i, 1)
    let y = 414 + 72 * rnd(i, 2)
    let col = if rnd(i, 3) > 0.8 { rgb("#e02020") } else if rnd(i, 4) > 0.75 { rgb("#20e020") } else if rnd(i, 5) > 0.7 { rgb("#f0e020") } else { rgb("#d0d0d0") }
    draw.circle(P(x, y), radius: 1.4 * u, fill: col, stroke: none)
  }
  // 右下：高通量测序序列
  draw.content(P(550, 398), text(size: 9pt)[高通量测序], anchor: "center")
  let seqs = ("ACGGTGTTTTTTTT", "AGTGTTGGCCCCCAAA", "GCGCTTTAAACAAA", "ACCTGTGTTTTTAAAA", "AAAAGTGTGTGACAAGCCC")
  for (k, s) in seqs.enumerate() {
    draw.content(P(560, 418 + k * 14), text(size: 8.5pt)[#s], anchor: "center")
  }
})
