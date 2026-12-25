// ============================================================
//  图：转录（FoN_OER_15-2_Transcription，1281x399）
//  RNA 聚合酶在转录因子协助下解开 DNA 双螺旋，以一条链为模板
//  合成 mRNA；右侧为转录因子与 RNA 聚合酶图例。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 399 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let C_C = rgb("#a33fb5")
#let C_G = rgb("#e0a020")
#let C_A = rgb("#2f6fc0")
#let C_T = rgb("#e07a2a")
#let C_U = rgb("#9a6a3a")
#let base(x, y, ch, col) = {
  draw.rect(P(x - 8, y - 13), P(x + 8, y + 13), fill: col, stroke: 0.5pt + black, radius: 0.02)
  T(P(x, y), ch, size: 6.5pt, fill: white, weight: "bold")
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 399), fill: white, stroke: none)

  // ---------- DNA 双螺旋（左右两段） ----------
  // 左段
  let cy = 150
  let amp = 55
  for (x0, x1) in ((110, 380), (760, 1010)) {
    let n = 24
    let top = range(n + 1).map(i => P(x0 + (x1 - x0) * i / n, cy - amp * calc.sin(i / n * 3 * calc.pi)))
    let bot = range(n + 1).map(i => P(x0 + (x1 - x0) * i / n, cy + amp * calc.sin(i / n * 3 * calc.pi)))
    draw.line(..top, stroke: 2.6pt + black)
    draw.line(..bot, stroke: 2.6pt + black)
  }
  // 左段碱基
  let lseq = ("A", "T", "G", "C", "A", "T", "G", "C", "A", "T")
  for i in range(10) {
    let x = 130 + i * 24
    let yy = amp * calc.sin((i + 0.5) / 10 * 3 * calc.pi)
    let ch = lseq.at(i)
    let comp = if ch == "A" { "T" } else if ch == "T" { "A" } else if ch == "C" { "G" } else { "C" }
    base(x, cy - yy - 14, ch, if ch == "A" { C_A } else if ch == "T" { C_T } else if ch == "C" { C_C } else { C_G })
    base(x, cy + yy + 14, comp, if comp == "A" { C_A } else if comp == "T" { C_T } else if comp == "C" { C_C } else { C_G })
  }
  // 右段碱基
  let rseq = ("C", "G", "A", "T", "C", "G", "A", "T")
  for i in range(8) {
    let x = 780 + i * 28
    let yy = amp * calc.sin((i + 0.5) / 8 * 3 * calc.pi)
    let ch = rseq.at(i)
    let comp = if ch == "A" { "T" } else if ch == "T" { "A" } else if ch == "C" { "G" } else { "C" }
    base(x, cy - yy - 14, ch, if ch == "A" { C_A } else if ch == "T" { C_T } else if ch == "C" { C_C } else { C_G })
    base(x, cy + yy + 14, comp, if comp == "A" { C_A } else if comp == "T" { C_T } else if comp == "C" { C_C } else { C_G })
  }

  // ---------- 转录泡：解开的 DNA 与 mRNA ----------
  // 上下两条展开的 DNA 模板链
  draw.bezier(P(370, 150), P(500, 120), P(420, 128), P(460, 120), stroke: 2.4pt + black)
  draw.line(P(500, 120), P(760, 120), stroke: 2.4pt + black)
  draw.bezier(P(370, 150), P(500, 190), P(420, 178), P(460, 190), stroke: 2.4pt + black)
  draw.line(P(500, 190), P(760, 190), stroke: 2.4pt + black)
  // 展开区内的 DNA 碱基与 mRNA 碱基（三行）
  let topseq = ("A", "C", "G", "A", "T", "G", "C", "A", "T", "G", "C", "A")
  let midseq = ("U", "G", "C", "U", "A", "C", "G", "U", "A", "C", "G", "U")
  let botseq = ("T", "G", "C", "T", "A", "C", "G", "T", "A", "C", "G", "T")
  for i in range(12) {
    let x = 400 + i * 29
    base(x, 110, topseq.at(i), if topseq.at(i) == "A" { C_A } else if topseq.at(i) == "T" { C_T } else if topseq.at(i) == "C" { C_C } else { C_G })
    base(x, 150, midseq.at(i), if midseq.at(i) == "A" { C_A } else if midseq.at(i) == "U" { C_U } else if midseq.at(i) == "C" { C_C } else { C_G })
    base(x, 200, botseq.at(i), if botseq.at(i) == "A" { C_A } else if botseq.at(i) == "T" { C_T } else if botseq.at(i) == "C" { C_C } else { C_G })
  }
  // RNA 聚合酶（淡蓝圆角块，包围转录泡）
  draw.rect(P(385, 92), P(735, 222), radius: 0.35, fill: rgb("#cfe6ee").transparentize(35%), stroke: 1.6pt + rgb("#5a8a9a"))
  // 转录因子（三色圆）
  draw.circle(P(355, 115), radius: 0.26, fill: PURPLE, stroke: 1pt + black)
  draw.circle(P(335, 150), radius: 0.26, fill: GREEN, stroke: 1pt + black)
  draw.circle(P(360, 180), radius: 0.26, fill: rgb("#2f6fc0"), stroke: 1pt + black)

  // mRNA 自左侧伸出
  draw.bezier(P(345, 215), P(250, 240), P(300, 225), P(275, 235), stroke: 2pt + rgb("#555555"))
  T(P(160, 255), [mRNA], size: 10.5pt)
  T(P(115, 100), [DNA], size: 10.5pt)

  // 大箭头：RNA polymerase transcription
  draw.line(P(430, 290), P(560, 290), stroke: 8pt + black)
  draw.line(..(P(560, 275), P(600, 290), P(560, 305)), close: true, fill: black, stroke: none)
  T(P(510, 335), [RNA 聚合酶], size: 10pt)
  T(P(510, 365), [转录], size: 10pt)

  // 图例（右）
  draw.circle(P(1010, 80), radius: 0.26, fill: PURPLE, stroke: 1pt + black)
  draw.circle(P(1035, 68), radius: 0.26, fill: GREEN, stroke: 1pt + black)
  draw.circle(P(1030, 100), radius: 0.26, fill: rgb("#2f6fc0"), stroke: 1pt + black)
  T(P(1085, 85), [转录\ 因子], size: 9.5pt, anchor: "start")
  draw.rect(P(975, 150), P(1080, 190), radius: 0.2, fill: rgb("#cfe6ee"), stroke: 1.4pt + rgb("#5a8a9a"))
  T(P(1095, 170), [RNA 聚合酶], size: 9.5pt, anchor: "start")
})
