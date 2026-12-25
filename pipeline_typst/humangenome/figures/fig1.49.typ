// 图 1.49 —— 二代大规模并行短读长测序（Illumina）流程：文库制备、成簇、边合成边测序
// 原图 667×560
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 667
#let H = 560
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let grey = rgb("#8a8a8a")
  let dgrey = rgb("#4a4a4a")
  let pur = rgb("#7b3fa0")
  let teal = rgb("#1f9e9e")
  let oran = rgb("#e08a1e")
  let bluec = rgb("#2b6cb0")
  let gcol = rgb("#2fa548")
  txt(8, 10, "Second generation sequencing (massively parallel)", size: 6.5pt, anchor: "west", weight: "bold")
  // 步骤编号与标签
  let lab(y, n, t) = {
    txt(18, y, str(n), size: 6.2pt, weight: "bold", anchor: "west")
    txt(32, y, t, size: 6.2pt, anchor: "west")
  }
  lab(35, 1, "Genomic DNA")
  lab(65, 2, "Fragmented DNA")
  lab(97, 3, "Adaptor ligation")
  lab(131, 4, "Amplification")
  // 1. 基因组 DNA 长条
  let bar(x, y, w, h, segs) = {
    // segs: list of (fraction, color)
    let cx = x
    for (f, c) in segs {
      rect(cx, y, cx + w * f, y + h, fill: c, stroke: none)
      cx += w * f
    }
  }
  bar(245, 31, 285, 7, ((0.12, dgrey), (0.2, grey), (0.15, dgrey), (0.25, grey), (0.18, dgrey), (0.1, grey)))
  // 2. 片段化
  for x in (225, 315, 425, 510) {
    bar(x, 62, 42, 6, ((0.2, dgrey), (0.4, grey), (0.4, dgrey)))
  }
  for x in (247, 355, 445, 520) {
    arr((x, 41), (x, 58), col: ink, t: 0.7pt, scale: 0.35)
  }
  // 3. 接头连接
  for x in (195, 325, 460, 540) {
    bar(x, 92, 66, 6, ((0.14, pur), (0.25, grey), (0.2, dgrey), (0.27, grey), (0.14, pur)))
  }
  // 4. 扩增（流动槽表面）
  pl(((300, 122), (450, 122), (480, 140), (270, 140)), stroke: st(ink, 0.7pt), close: true)
  for i in range(14) {
    ln((285 + i * 13, 125), (275 + i * 13, 137), stroke: st(rgb("#c8c8c8"), 0.4pt))
    ln((292 + i * 13, 125), (300 + i * 13, 137), stroke: st(rgb("#c8c8c8"), 0.4pt))
  }
  // 虚线放大
  let dashline(a, b) = ln(a, b, stroke: st(ink, 0.5pt, dash: "dashed"))
  dashline((270, 140), (18, 190))
  dashline((480, 140), (650, 190))
  // 流程示意（底部两行）
  let lane(y) = {
    rect(14, y, 655, y + 10, fill: rgb("#e6e6e6"), stroke: none)
  }
  lane(330)
  lane(455)
  // 表面上的引物短竖线
  for x in range(25, 650, step: 34) {
    ln((x, 330), (x, 318), stroke: st(pur, 1.2pt))
    ln((x, 455), (x, 443), stroke: st(pur, 1.2pt))
  }
  txt(10, 190, "Native DNA", size: 6.4pt, anchor: "west")
  // 第一行：单个 DNA 链逐步成簇
  let strand(x, y0, y1, segs) = {
    // 竖直线段分段着色
    let n = segs.len()
    for i in range(n) {
      let ya = y0 + (y1 - y0) * i / n
      let yb = y0 + (y1 - y0) * (i + 1) / n
      ln((x, ya), (x, yb), stroke: st(segs.at(i), 1.9pt))
    }
  }
  let base = (teal, oran, pur, bluec, gcol, grey, oran, teal)
  strand(40, 282, 332, base)
  arr((66, 300), (100, 300), col: ink, t: 0.8pt, scale: 0.4)
  strand(112, 282, 332, base)
  ln((118, 290), (118, 330), stroke: st(rgb("#c8c8c8"), 1.4pt))
  arr((140, 300), (172, 300), col: ink, t: 0.8pt, scale: 0.4)
  // 单分子放大竖线
  strand(185, 282, 332, base)
  arr((206, 300), (240, 300), col: ink, t: 0.8pt, scale: 0.4)
  // 桥式扩增（拱形）
  let arch(x0, x1, y) = {
    curve(((x0, y), (x0, y - 28), ((x0 + x1) / 2, y - 36), (x1, y - 28), (x1, y)), stroke: st(dgrey, 1.6pt))
    ln((x0, y - 28), ((x0 + x1) / 2, y - 36), stroke: st(teal, 1.8pt))
    ln(((x0 + x1) / 2, y - 36), (x1, y - 28), stroke: st(oran, 1.8pt))
  }
  strand(262, 282, 332, base)
  arch(275, 325, 330)
  arr((330, 300), (364, 300), col: ink, t: 0.8pt, scale: 0.4)
  strand(380, 282, 332, base)
  arch(392, 442, 330)
  // 顶部小弯曲箭头
  curve(((398, 272), (402, 258), (415, 255)), stroke: st(dgrey, 1.2pt))
  curve(((428, 258), (438, 266), (440, 276)), stroke: st(dgrey, 1.2pt))
  arr((455, 300), (485, 300), col: ink, t: 0.8pt, scale: 0.4)
  // 成簇：多根并排
  for i in range(4) {
    strand(500 + i * 14, 282, 332, base)
  }
  arr((560, 300), (590, 300), col: ink, t: 0.8pt, scale: 0.4)
  for i in range(6) {
    strand(605 + i * 9, 282, 332, base)
  }
  // 第二行：测序检测循环
  txt(14, 395, "Detection", size: 6.4pt, anchor: "west", weight: "bold")
  let cycle(x, n, cols, nt, ntcol) = {
    rect(x, 360, x + 68, 428, fill: rgb("#454545"), stroke: none)
    txt(x + 34, 349, "Cycle " + str(n), size: 6pt)
    // 6 个圆点（3×2），部分亮色
    for k in range(6) {
      let cx = x + 15 + calc.rem(k, 3) * 20
      let cy = 376 + int(k / 3) * 24
      let c = if k == 1 and n == 1 { teal } else if k == 1 and n == 2 { oran } else if k == 1 and n == 3 { gcol } else if k == 1 and n == 4 { bluec } else { rgb("#9a9a9a") }
      circle(cx, cy, 7, fill: c, stroke: none)
    }
    circle(x + 18, 378, 6, fill: teal, stroke: st(rgb("#ffffff"), 0.5pt))
    txt(x + 18, 378, nt, size: 4.5pt, fill: rgb("#ffffff"))
  }
  cycle(30, 1, (), "C", teal)
  arr((102, 395), (125, 395), col: ink, t: 0.8pt, scale: 0.4)
  cycle(130, 2, (), "T", oran)
  arr((202, 395), (225, 395), col: ink, t: 0.8pt, scale: 0.4)
  cycle(230, 3, (), "G", gcol)
  arr((302, 395), (325, 395), col: ink, t: 0.8pt, scale: 0.4)
  cycle(330, 4, (), "A", bluec)
  // 底部序列
  txt(20, 475, "3′...", size: 6.4pt, anchor: "east")
  txt(30, 475, "G A C T A G A T C C G A G C G T G A", size: 6.4pt, anchor: "west")
  txt(330, 475, "...5′", size: 6.4pt, anchor: "west")
  txt(95, 500, "C T G A ...", size: 6.4pt, anchor: "west")
  rect(150, 490, 300, 503, fill: oran, stroke: none)
  rect(300, 490, 390, 503, fill: teal, stroke: none)
  rect(390, 490, 460, 503, fill: gcol, stroke: none)
  rect(460, 490, 520, 503, fill: bluec, stroke: none)
  txt(20, 497, "5′...", size: 6.4pt, anchor: "east")
})
