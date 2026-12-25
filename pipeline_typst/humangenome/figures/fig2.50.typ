// 图 2.50 —— LD 矩阵的可视化：基因型 → |D'|/r² 矩阵 → 颜色编码 → 旋转三角
// 原图 3653×818，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3653
#let H = 818
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04040")
  let o = rgb("#222222")
  let h = 9.1pt
  txt(20, 60, "A. GENOTYPE MATRIX", size: h, anchor: "west")
  txt(1000, 60, "B. LD MATRIX", size: h, anchor: "west")
  txt(1800, 20, "C. LD MATRIX", size: h, anchor: "west")
  txt(1850, 100, "(COLOR-CODED)", size: h, anchor: "west")
  txt(2800, 40, "D. LD MATRIX", size: h, anchor: "west")
  txt(2900, 110, "(ROTATED)", size: h, anchor: "west")
  // A
  rect(300, 180, 860, 760, stroke: st(o, 5pt))
  txt(580, 160, "SNP 位点", size: h)
  txt(130, 440, "SAMPLES", size: 11.8pt, anchor: "west")
  txt(570, 450, "基因型", size: 11.8pt)
  txt(570, 560, "0/1", size: 11.8pt)
  arr((170, 220), (170, 760), col: o, t: 4pt, scale: 0.8, both: true)
  arr((920, 220), (920, 760), col: o, t: 4pt, scale: 0.8, both: true)
  arr((980, 440), (1150, 440), col: o, t: 4pt, scale: 0.8)
  txt(1100, 380, "SNP 位点", size: h)
  // B
  rect(1280, 200, 1680, 760, stroke: st(o, 5pt))
  txt(1480, 180, "SNP 位点", size: h)
  txt(1430, 400, "|D'| OR r²", size: 12.7pt)
  txt(1400, 560, "[0−1]", size: 12.7pt)
  arr((1740, 460), (1990, 460), col: o, t: 4pt, scale: 0.8)
  txt(2050, 430, "SNP 位点", size: h)
  // C
  rect(2200, 160, 2700, 760, stroke: st(o, 5pt))
  txt(2450, 140, "SNP 位点", size: h)
  txt(2430, 500, "COLORSCALE", size: 11.8pt)
  // 三角格（红框 + 阴影）
  let tri = (((2220, 180), (2330, 180)), ((2230, 300), (2380, 300)), ((2240, 430), (2440, 430)), ((2260, 560), (2500, 560)))
  for (a, b) in tri {
    rect(a.at(0), a.at(1) - 20, b.at(0), b.at(1) + 60, stroke: st(rd, 3pt))
    // 阴影斜线
    for k2 in range(6) {
      ln((a.at(0) + k2 * 12, b.at(1) + 55), (a.at(0) + k2 * 12 + 20, a.at(1) - 15), stroke: st(rd, 1.5pt))
    }
  }
  curve(((2700, 500), (2850, 430), (2980, 330)), stroke: st(o, 4pt), mark: (end: "stealth", scale: 0.8, fill: o))
  // D 三角
  pl(((3020, 640), (3320, 250), (3560, 640)), stroke: st(o, 5pt), close: true)
  txt(3270, 700, "SNP 位点", size: h)
  // 三角内红色峰
  let tri2 = ((3060, 640), (3120, 620), (3170, 635), (3220, 600), (3290, 625), (3330, 590), (3380, 610), (3430, 560), (3480, 600), (3530, 630))
  pl(tri2, stroke: st(rd, 3pt))
  for i in range(20) {
    let x = 3080 + i * 22
    ln((x, 640), (x + 10, 640 - 20 - 30 * calc.rem(i * 37, 5) / 5), stroke: st(rd, 2pt))
  }
  txt(3620, 310, "LOW", size: 10pt, fill: rd, anchor: "west")
  txt(3660, 370, "LD", size: 10pt, fill: rd, anchor: "west")
  arr((3620, 400), (3520, 380), col: rd, t: 4pt, scale: 0.7)
  txt(3050, 760, "HIGH LD", size: 10.9pt, fill: rd)
  arr((3140, 750), (3200, 660), col: rd, t: 4pt, scale: 0.7)
})
