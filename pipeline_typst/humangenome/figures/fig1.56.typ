// 图 1.56 —— 从短读长数据检测杂合缺失：缺失区内红色染色体无读段覆盖
// 原图 1962×2056，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1962
#let H = 2056
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#c0392b")
  let blue = rgb("#2b34c9")
  let green = rgb("#2a9d2a")
  // 顶部说明
  txt(240, 140, "READ PAIR FROM", size: 8pt, fill: red, anchor: "west")
  txt(290, 200, "RED CHROM.", size: 8pt, fill: red, anchor: "west")
  txt(400, 280, "READ PAIR FROM", size: 8pt, fill: blue, anchor: "west")
  txt(470, 340, "BLUE CHROM.", size: 8pt, fill: blue, anchor: "west")
  txt(1080, 130, "ABNORMALLY", size: 8pt, fill: green, anchor: "west")
  txt(1035, 190, "LONG READ", size: 8pt, fill: green, anchor: "west")
  txt(1090, 255, "PAIR SPANS THE", size: 8pt, fill: green, anchor: "west")
  txt(1250, 320, "GAP (*)", size: 8pt, fill: green, anchor: "west")
  txt(1790, 90, "NO READS FROM", size: 8pt, fill: red, anchor: "west")
  txt(1710, 150, "RED CHROM. INSIDE", size: 8pt, fill: red, anchor: "west")
  txt(1840, 215, "DELETION.", size: 8pt, fill: red, anchor: "west")
  txt(1700, 285, "50% OF EXPECTED", size: 8pt, fill: red, anchor: "west")
  txt(1740, 345, "READ DEPTH", size: 8pt, fill: red, anchor: "west")
  // 缺失区间两条竖线
  ln((866, 400), (866, 1200), stroke: st(ink, 1pt))
  ln((1720, 400), (1720, 1200), stroke: st(ink, 1pt))
  // 随机读段（蓝/红短横线）
  let ys = (0, 1)
  for row in range(26) {
    let y = 410 + row * 32
    // 蓝染色体读段（全区间）
    for j in range(3) {
      let x = 60 + (calc.rem(row * 197 + j * 337, 1500))
      let len = 130 + (calc.rem(row * 53 + j * 41, 140))
      if x + len > 1900 { continue }
      ln((x, y), (x + len, y), stroke: st(blue, 2.6pt))
    }
    // 红染色体读段：缺失区内不出现
    for j in range(2) {
      let x = 60 + (calc.rem(row * 271 + j * 449 + 100, 1550))
      let len = 100 + (calc.rem(row * 67 + j * 29, 120))
      if x + len > 1900 { continue }
      if x > 880 and x + len < 1700 { continue }
      ln((x, y + 14), (x + len, y + 14), stroke: st(red, 2.6pt))
    }
  }
  // 跨越缺失的异常长读段对
  ln((640, 900), (1390, 900), stroke: st(red, 2.6pt))
  txt(650, 870, "*", size: 10pt, fill: green)
  txt(1340, 870, "*", size: 10pt, fill: green)
  txt(650, 690, "*", size: 10pt, fill: green)
  // 底部缺失标注
  arr((1860, 1250), (20, 1250), col: red, t: 2.4pt, scale: 0.7)
  arr((20, 1250), (1860, 1250), col: red, t: 2.4pt, scale: 0.7)
  txt(900, 1275, "缺失", size: 10pt, fill: red)
  arr((1860, 1420), (20, 1420), col: blue, t: 2.4pt, scale: 0.7)
  arr((20, 1420), (1860, 1420), col: blue, t: 2.4pt, scale: 0.7)
  // 指示箭头
  curve(((1450, 230), (1120, 300), (910, 590)), stroke: st(green, 1.4pt), mark: (end: "stealth", scale: 0.55, fill: green))
  curve(((1760, 300), (1790, 340), (1750, 400)), stroke: st(red, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: red))
})
