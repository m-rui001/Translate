// ============================================================
// ch03 图：Ensembl Plants（水稻）基因组浏览器 RNA-seq 轨道截图
// 原图 EBI-genomebrowser-rnaseq.png（700×228）：顶部刻度尺与染色体带，
// 中部覆盖度直方图与 EST Cluster / Gene (MSU) / Contigs 轨道，
// 底部坐标尺与 Ensembl Plants 版本说明。以矢量矩形/折线重绘。
// ============================================================
#set page(width: 700pt, height: 228pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let bg = rgb(255, 252, 242)
#let lab = rgb(96, 92, 82)
#let crimson = rgb(193, 42, 58)
#let pink = rgb(228, 136, 146)
#let blue = rgb(72, 150, 204)
#let g1 = rgb(140, 200, 62)
#let g2 = rgb(178, 224, 118)
#let g3 = rgb(108, 174, 58)

// 轨道标签（左对齐）
#let tl(x, y, s, size: 8pt, col: lab, anchor: "west", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, fill: col, weight: weight)[#s])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(700, 228), fill: bg, stroke: none)

  // ===== 顶部标题与正向链 =====
  tl(390, 7, "3.81 Kb", size: 8pt, col: lab, anchor: "center")
  tl(604, 7, "Forward strand", size: 7.4pt, col: lab)
  draw.line(P(684, 2), P(684, 11), P(698, 6.5), close: true, fill: rgb(90, 86, 78), stroke: none)

  // ===== 顶部刻度尺 =====
  draw.line(P(85, 16), P(690, 16), stroke: 0.8pt + rgb(120, 116, 108))
  let top-ticks = (164, 243, 322, 400, 479, 558, 637)
  for (i, tx) in top-ticks.enumerate() {
    draw.line(P(tx, 12), P(tx, 19), stroke: 0.9pt + rgb(80, 76, 70))
    for k in range(1, 5) {
      if i < top-ticks.len() - 1 {
        let mx = tx + (top-ticks.at(i + 1) - tx) * k / 5
        draw.line(P(mx, 16), P(mx, 18), stroke: 0.5pt + rgb(150, 146, 138))
      }
    }
    let s = if i == 0 { "17,800,000" } else if i == 1 { "17,800,500" } else if i == 2 { "17,801,000" } else if i == 3 { "17,801,500" } else if i == 4 { "17,802,000" } else if i == 5 { "17,802,500" } else { "17,803,000" }
    tl(tx, 23, s, size: 6.4pt, col: rgb(70, 66, 60), anchor: "center")
  }

  // ===== 染色体带 =====
  tl(4, 27, "染色体 bands", size: 7.6pt)
  // 带纹：浅灰底 + 几条深灰/黑带
  draw.rect(P(88, 25), P(690, 33), fill: rgb(196, 194, 188), stroke: 0.6pt + rgb(140, 138, 132))
  for b in ((102, 124, rgb(150, 148, 142)), (150, 180, rgb(170, 168, 162)), (252, 296, rgb(142, 140, 134)),
    (336, 366, rgb(168, 166, 160)), (436, 476, rgb(146, 144, 138)), (532, 566, rgb(170, 168, 162)),
    (634, 672, rgb(148, 146, 140))) {
    draw.rect(P(b.at(0), 25), P(b.at(1), 33), fill: b.at(2), stroke: none)
  }
  tl(4, 38, "rice", size: 7.6pt)
  tl(68, 38, "24", size: 8.5pt, col: rgb(200, 40, 50), weight: "bold")

  // ===== 覆盖度直方图（灰）与错配/末端刻度（红） =====
  // 两段：x 100..325 与 x 515..690，基线 y=64，峰值高度按确定性函数
  let cov(x0, x1, base, amp, seed) = {
    let n = int((x1 - x0) / 3)
    let pts = ()
    for i in range(n + 1) {
      let t = i / n
      let x = x0 + (x1 - x0) * t
      let h = amp * (0.32 + 0.34 * calc.sin(t * 9.4 + seed) + 0.20 * calc.sin(t * 23.0 + seed * 2.1) + 0.14 * calc.cos(t * 41.0))
      let y = base - h * (0.55 + 0.45 * calc.sin(t * 3.14))
      pts += (P(x, y),)
    }
    let poly = (P(x0, base),) + pts + (P(x1, base),)
    draw.line(..poly, close: true, fill: rgb(186, 190, 190), stroke: 0.5pt + rgb(150, 154, 154))
  }
  cov(100, 325, 64, 30, 0.6)
  cov(515, 690, 64, 27, 2.3)
  // 红色小竖线（错配/覆盖特征）
  for i in range(30) {
    let x = 112 + i * 6.8 + 0.8 * calc.sin(i * 2.1)
    let y0 = 60 + 3 * calc.sin(i * 0.9)
    let y1 = 68 + 7 * calc.abs(calc.sin(i * 1.7 + 0.5))
    draw.line(P(x, y0), P(x, y1), stroke: (paint: rgb(190, 40, 44), thickness: 0.7pt))
  }
  for i in range(24) {
    let x = 524 + i * 6.6 + 0.7 * calc.cos(i * 1.9)
    let y0 = 62 + 3 * calc.cos(i * 1.1)
    let y1 = 70 + 6 * calc.abs(calc.sin(i * 1.5 + 0.3))
    draw.line(P(x, y0), P(x, y1), stroke: (paint: rgb(190, 40, 44), thickness: 0.7pt))
  }

  // ===== EST Cluster (Rice) =====
  tl(4, 88, "EST Cluster (Rice)", size: 7.6pt)
  draw.rect(P(102, 82), P(330, 86), fill: g1, stroke: none)
  draw.rect(P(330, 83), P(450, 86), fill: g2, stroke: none)
  draw.rect(P(450, 82), P(640, 86), fill: g1, stroke: none)
  draw.rect(P(640, 83), P(676, 86), fill: g3, stroke: none)

  // ===== EST Cluster (Mono...) =====
  tl(4, 100, "EST Cluster (Mono...", size: 7.6pt)
  // 多条浅绿/亮绿外显子块，呈阶梯状
  for b in ((102, 160, 101, 104, g1), (160, 230, 99, 104, g1), (230, 285, 98, 105, g2),
    (285, 360, 94, 105, g1), (360, 420, 99, 106, g2), (420, 480, 96, 106, g1),
    (480, 525, 99, 105, g2), (525, 560, 95, 104, g1), (560, 600, 101, 105, g2),
    (600, 640, 102, 106, g1), (640, 676, 104, 107, g2)) {
    draw.rect(P(b.at(0), b.at(2)), P(b.at(1), b.at(3)), fill: b.at(4), stroke: none)
  }
  // 绿色内嵌细线（连接/UTR）
  draw.line(P(285, 100), P(676, 100), stroke: 0.6pt + rgb(96, 160, 52))

  // ===== EST Cluster (Maize) =====
  tl(4, 117, "EST Cluster (Maize)", size: 7.6pt)
  draw.rect(P(402, 111), P(520, 114), fill: g2, stroke: none)
  draw.rect(P(520, 113), P(650, 116), fill: g1, stroke: none)
  draw.rect(P(650, 115), P(678, 117), fill: g3, stroke: none)

  // ===== Gene (MSU) =====
  tl(4, 127, "Gene (MSU)", size: 7.6pt)
  // 外显子（深红块）+ 内含子（细线）
  draw.line(P(104, 125), P(676, 125), stroke: 1.2pt + crimson)
  draw.rect(P(104, 119), P(226, 128), fill: crimson, stroke: none)
  draw.rect(P(252, 119), P(291, 128), fill: crimson, stroke: none)
  draw.rect(P(300, 120), P(320, 127), fill: pink, stroke: none)
  draw.rect(P(530, 119), P(646, 128), fill: crimson, stroke: none)
  draw.rect(P(646, 121), P(676, 127), fill: pink, stroke: none)
  tl(100, 135, "LOC_Os02g29960.1 >", size: 9pt, col: crimson)
  tl(100, 144, "protein coding Gene (MSU)", size: 8pt, col: crimson)

  // ===== Contigs =====
  tl(4, 155, "Contigs", size: 7.6pt)
  draw.rect(P(88, 149), P(690, 160), fill: blue, stroke: none)
  tl(388, 155, "AP005069 >", size: 8pt, col: white, anchor: "center", weight: "bold")

  // ===== 下方 EST Cluster (Maize) / (Mono...) =====
  tl(4, 168, "EST Cluster (Maize)", size: 7.6pt)
  draw.rect(P(530, 165), P(650, 168), fill: g1, stroke: none)
  draw.rect(P(136, 166), P(182, 168), fill: g1, stroke: none)
  draw.rect(P(182, 166), P(196, 168), fill: g2, stroke: none)
  tl(4, 179, "EST Cluster (Mono...", size: 7.6pt)
  draw.rect(P(530, 175), P(650, 178), fill: g1, stroke: none)
  draw.rect(P(136, 176), P(196, 178), fill: g2, stroke: none)
  draw.rect(P(655, 176), P(676, 178), fill: g3, stroke: none)

  // ===== 底部坐标尺（黑白相间染色体带） =====
  let bx = 88
  let bi = 0
  while bx < 690 {
    let w = if calc.rem(bi, 2) == 0 { 38 } else { 21 }
    let ex = calc.min(bx + w, 690)
    draw.rect(P(bx, 183), P(ex, 189), fill: if calc.rem(bi, 2) == 0 { rgb(28, 26, 24) } else { rgb(238, 236, 230) },
      stroke: 0.5pt + rgb(90, 88, 82))
    bx = ex
    bi += 1
  }
  let bot-ticks = (164, 243, 322, 400, 479, 558, 637)
  for (i, tx) in bot-ticks.enumerate() {
    let s = if i == 0 { "17,800,000" } else if i == 1 { "17,800,500" } else if i == 2 { "17,801,000" } else if i == 3 { "17,801,500" } else if i == 4 { "17,802,000" } else if i == 5 { "17,802,500" } else { "17,803,000" }
    tl(tx, 195, s, size: 6.4pt, col: rgb(70, 66, 60), anchor: "center")
  }

  // ===== 反向链标识（位于刻度数字下方） =====
  draw.line(P(92, 206), P(392, 206), stroke: 0.8pt + rgb(120, 116, 108))
  draw.line(P(94, 201), P(64, 206), P(94, 211), close: true, fill: rgb(90, 86, 78), stroke: none)
  tl(98, 205, "Reverse strand", size: 7.4pt, col: lab)
  tl(660, 206, "3.81 Kb", size: 7.2pt, col: lab, anchor: "end")

  // ===== 图例与底部说明 =====
  tl(4, 213, "Gene Legend", size: 7.6pt)
  draw.rect(P(92, 209), P(108, 215), fill: crimson, stroke: none)
  tl(112, 212, "protein coding", size: 7.6pt, col: rgb(60, 56, 50))
  tl(98, 219, "There are currently 47 tracks turned off.", size: 7.4pt, col: rgb(60, 56, 50))
  tl(98, 225.5, "Ensembl Plants Oryza sativa Japonica Group version 60.6 (MSU6) 染色体 2: 17,799,528 - 17,803,337",
    size: 6.8pt, col: rgb(60, 56, 50))
})
