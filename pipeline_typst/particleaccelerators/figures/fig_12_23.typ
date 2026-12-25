// =====================================================================
// 图 12.24  扩束器/束流均匀化线的光学函数 β_Y、β_Z（10–700 m）
//            目标处扫描 β_Z = 100、300、500、700 m
// 原图：fig_12_23.png（284×204 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(284, 204, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 284, 204, fill: white, stroke: none)
  let x0 = 28
  let x1 = 278
  let y0 = 12
  let y1 = 164
  let SX(s) = x0 + (s - 0) / 700 * (x1 - x0)
  let BY(b) = y1 - b / 800 * (y1 - y0)

  // 前段 G4 四极（4 个小框）
  for i in range(0, 4) {
    rect(SX(15 + i * 12), y1 + 4, SX(22 + i * 12), y1 + 20, fill: rgb("#c8c8c8"), stroke: st(ink, 0.7pt))
  }
  // 后段扩束器 8 个四极（上下交替框）
  for i in range(0, 8) {
    let xa = SX(120 + i * 38)
    let xb = SX(140 + i * 38)
    if calc.even(i) {
      rect(xa, y1 + 4, xb, y1 + 20, fill: rgb("#d8c8a8"), stroke: st(ink, 0.7pt))
    } else {
      rect(xa, y1 - 16, xb, y1, fill: rgb("#d8c8a8"), stroke: st(ink, 0.7pt))
    }
  }
  ln((x0, y1 + 26), (x1, y1 + 26), stroke: 0.6pt)

  // β_Y 曲线（蓝，较低）与 β_Z 曲线族（红/黑，在目标处扫描不同 β_Z）
  let by = ((0, 15), (100, 20), (200, 28), (300, 40), (400, 45), (500, 42), (600, 38), (700, 35))
  curve(by.map(p => (SX(p.at(0)), BY(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  for (j, bz) in ((0, 100), (1, 300), (2, 500), (3, 700)) {
    let pts = ((0, 15), (100, 22), (200, 35), (300, 55), (400, 70 + bz * 0.08), (500, 80 + bz * 0.18),
               (600, 70 + bz * 0.28), (700, bz * 0.55 + 20))
    curve(pts.map(p => (SX(p.at(0)), BY(p.at(1)))), stroke: st(rgb("#c02020"), 0.6pt))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (700, [700])) {
    ln((SX(s), y1), (SX(s), y1 - 5), stroke: 0.5pt)
    txt(SX(s), y1 + 34, l, size: 4.8pt)
  }
  for (b, l) in ((0, [0]), (200, [200]), (400, [400]), (600, [600])) {
    ln((x0, BY(b)), (x0 + 5, BY(b)), stroke: 0.5pt)
    txt(x0 - 4, BY(b), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 198, [距离 (m)], size: 5.5pt)
  txt(8, 86, [β_Y, β_Z (m)], size: 5pt, angle: -90deg)
  txt(x0 + 4, y0 + 8, [β_Z = 100, 300, 500, 700 m], size: 4.4pt, anchor: "left")
})
