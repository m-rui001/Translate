// 图 2.49 —— 1 号染色体基于家系的重组图：女性（实线）与男性（虚线）重组率
// 原图 1616×2259 中的上半部分（此处保留原图比例）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1616
#let H = 2259
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 200
  let oy = 2050
  let pw = 1300
  let ph = 1700
  txt(900, 60, "chromosome 1", size: 8.6pt)
  rect(ox, 120, ox + pw, 120 + ph, stroke: st(ink, 3pt))
  // 轴
  for i in range(5) {
    let y = oy - i * 3 / 4 * ph
    ln((ox - 10, y), (ox, y), stroke: st(ink, 2pt))
    txt(ox - 30, y, str(i * 1) + (if i == 0 { "" } else { "" }), size: 6pt, anchor: "east", angle: 90deg)
  }
  for (i, lab) in (0, 50, 100, 150, 200, 250).enumerate() {
    let x = ox + i * 50 / 300 * pw
    ln((x, oy), (x, oy + 12), stroke: st(ink, 2pt))
    txt(x, oy + 40, str(lab), size: 6.3pt)
  }
  txt(ox + pw / 2, oy + 110, "Position (Mb)", size: 7.5pt)
  txt(60, 900, "recombination rate (cM/Mb)", size: 7.5pt, angle: 90deg)
  // 折线：锚点（Mb, cM/Mb）
  let anchors = ((0, 2.0), (10, 2.65), (18, 2.3), (44, 1.7), (50, 2.25), (55, 1.8), (59, 1.85), (85, 1.0), (93, 0.55), (105, 1.0), (113, 1.3), (119, 0.72), (126, 1.0), (133, 1.55), (141, 1.3), (150, 2.05), (155, 1.85), (163, 0.25), (175, 0.03), (192, 0.05), (200, 1.25), (207, 1.62), (215, 1.78), (222, 1.8), (228, 1.55), (235, 0.92), (241, 1.33), (247, 1.12), (255, 0.98), (263, 0.82), (270, 1.45), (276, 2.65), (284, 3.22), (295, 1.8), (300, 1.3))
  let pts = ()
  for (x, v) in anchors {
    pts.push((ox + x / 300 * pw, oy - v / 4 * ph))
  }
  curve(pts, stroke: st(ink, 2.6pt))
  // 男性虚线（约为女性 0.6 倍）
  let pts2 = ()
  for (x, v) in anchors {
    pts2.push((ox + x / 300 * pw, oy - (v * 0.62) / 4 * ph))
  }
  curve(pts2, stroke: st(rgb("#777777"), 2pt, dash: "dotted"))
  // 着丝粒黑条
  rect(ox + 148 / 300 * pw, oy - 40, ox + 178 / 300 * pw, oy - 8, fill: ink, stroke: none)
})
