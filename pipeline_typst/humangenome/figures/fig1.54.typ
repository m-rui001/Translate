// 图 1.54 —— 读段平铺覆盖参考基因组（覆盖度）
// 原图 2118×2037，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2118
#let H = 2037
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let m = 11pt
  txt(1390, 40, "序列", size: 9pt, anchor: "west")
  txt(1490, 100, "读段", size: 9pt, anchor: "west")
  txt(1520, 165, "POSITIONS", size: 9pt, anchor: "west")
  txt(1430, 235, "(NOT TO", size: 9pt, anchor: "west")
  txt(1460, 300, "SCALE)", size: 9pt, anchor: "west")
  // 指读段位置的弯箭头
  curve(((1480, 90), (1350, 150), (1300, 130)), stroke: st(ink, 1.6pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  // 多行读段长条
  let rows = (
    (10, 1000, 180, "full"), (200, 1500, 235, "full"), (150, 700, 290, "dots"), (350, 1700, 355, "dots"),
    (0, 620, 405, "dots"), (320, 1600, 470, "full"), (80, 760, 530, "dots"),
    (300, 1700, 590, "full"), (100, 800, 645, "dots"), (420, 1700, 705, "dots"),
    (20, 500, 760, "dots"), (450, 1220, 810, "dots"),
    (180, 1000, 870, "dots"), (300, 1400, 920, "dots"),
    (130, 900, 970, "dots"), (1300, 1750, 1020, "full"),
    (120, 1000, 1070, "dots"), (1350, 1750, 1130, "full"),
  )
  for (x0, x1, y, kind) in rows {
    if kind == "full" {
      ln((x0, y), (x1, y), stroke: st(blue, 2.6pt))
    } else {
      ln((x0, y), (x0 + (x1 - x0) * 0.42, y), stroke: st(blue, 2.6pt))
      for j in range(5) { circle(x0 + (x1 - x0) * 0.48 + j * 16, y, 2.5, fill: blue) }
      ln((x0 + (x1 - x0) * 0.62, y), (x1, y), stroke: st(blue, 2.6pt))
    }
  }
  // 参考序列
  txt(45, 1210, "....AACTTAGATCGACGAATCCGATCGAATCTTCACATCA....", size: 11pt, anchor: "west")
  rect(130, 1280, 1060, 1430, stroke: st(ink, 2pt))
  txt(180, 1365, "THE REFERENCE GENOME", size: 12pt, anchor: "west")
})
