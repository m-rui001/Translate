// =====================================================================
// 图 5.1 —— 酶催化反应：底物与酶结合形成酶-底物复合物并生成产物
// 原图：figures/fig_5.1.png（944×452）
// 蓝色=酶，浅蓝=底物，绿色=产物；三步：结合 → 复合物 → 释放产物。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 944
#let H = 452
#let k = kit(W, H, wcm: 14.0)
#let (P, curve, poly, circle, ln, txt, u) = (k.P, k.curve, k.poly, k.circle, k.ln, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")

#let enzc = rgb("#9fc4ea")
#let enzd = rgb("#4a78b0")
#let subc = rgb("#b9d4ee")
#let subd = rgb("#6a98c8")
#let prodc = rgb("#8fbf8f")
#let prodd = rgb("#3f7f4f")
#let mag = rgb("#c81a8a")
#let blue = rgb("#2a5ad0")
#let greenc = rgb("#2a8a2a")

// 酶块（带凹槽的不规则椭圆）
#let enzyme(cx, cy, s, notch) = {
  let pts = if notch == 0 {
    ((cx - 70 * s, cy - 40 * s), (cx - 30 * s, cy - 68 * s), (cx + 30 * s, cy - 62 * s),
     (cx + 55 * s, cy - 38 * s), (cx + 35 * s, cy - 10 * s), (cx + 62 * s, cy + 20 * s),
     (cx + 40 * s, cy + 58 * s), (cx - 10 * s, cy + 66 * s), (cx - 52 * s, cy + 45 * s),
     (cx - 60 * s, cy + 10 * s), (cx - 40 * s, cy - 12 * s))
  } else {
    // 带活性位点凹槽（左上）
    ((cx - 62 * s, cy - 55 * s), (cx - 25 * s, cy - 60 * s), (cx - 10 * s, cy - 30 * s),
     (cx + 22 * s, cy - 45 * s), (cx + 55 * s, cy - 35 * s), (cx + 58 * s, cy + 15 * s),
     (cx + 40 * s, cy + 58 * s), (cx - 10 * s, cy + 62 * s), (cx - 55 * s, cy + 42 * s),
     (cx - 65 * s, cy + 5 * s))
  }
  curve(pts, fill: enzc, stroke: st(enzd, 1pt), close: true)
  // 高光
  curve(((cx - 30 * s, cy - 35 * s), (cx, cy - 48 * s), (cx + 28 * s, cy - 30 * s)),
        stroke: st(rgb("#eaf2fb"), 1.4pt))
}

// 小分子（底物/产物）形状
#let molecule(cx, cy, s, col, col2) = {
  curve(((cx - 24 * s, cy - 12 * s), (cx - 10 * s, cy - 26 * s), (cx + 16 * s, cy - 18 * s),
         (cx + 24 * s, cy + 4 * s), (cx + 8 * s, cy + 22 * s), (cx - 14 * s, cy + 18 * s),
         (cx - 12 * s, cy + 2 * s)),
        fill: col, stroke: st(col2, 0.8pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左：底物 + 酶 ----------------
  txt(140, 88, [底物], size: 7.5pt, fill: blue, weight: "bold")
  molecule(58, 130, 1.4, subc, subd)
  txt(45, 228, [酶], size: 7.5pt, fill: mag, weight: "bold")
  enzyme(135, 310, 1.05, 1)

  // 箭头
  ln((275, 310), (350, 310), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.8, fill: ink))

  // ---------------- 中：酶-底物复合物 ----------------
  enzyme(475, 305, 1.05, 1)
  molecule(430, 268, 1.1, subc, subd)
  // 标注
  txt(495, 112, [酶-底物], size: 7.5pt, fill: mag, weight: "bold")
  ln((495, 125), (490, 165), stroke: st(mag, 1.2pt))
  txt(487, 152, [复合物], size: 7.5pt, fill: ink, weight: "bold")
  ln((480, 165), (470, 232), stroke: st(ink, 1.2pt))

  // 箭头
  ln((600, 305), (690, 305), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.8, fill: ink))

  // ---------------- 右：酶 + 产物 ----------------
  txt(850, 25, [酶], size: 7.5pt, fill: mag, weight: "bold")
  txt(895, 25, [+], size: 8.13pt, fill: ink, weight: "bold")
  txt(855, 82, [产物], size: 7.5pt, fill: greenc, weight: "bold")
  molecule(780, 135, 1.0, prodc, prodd)
  molecule(880, 120, 1.1, prodc, prodd)
  enzyme(855, 300, 1.05, 1)
  // 产物到酶的弯箭头（示意重新释放）
  poly(((780, 170), (760, 220), (790, 260)), stroke: st(ink, 1.6pt),
        mark: (end: "stealth", scale: 0.5, fill: ink))
  poly(((900, 160), (930, 210), (905, 255)), stroke: st(ink, 1.6pt),
        mark: (end: "stealth", scale: 0.5, fill: ink))

  // ---------------- 底部反应式 ----------------
  let bottom(y, ex, x2, px) = {
    txt(ex, y, [E], size: 10pt, weight: "bold", fill: mag)
    txt(x2, y, [+], size: 10pt, weight: "bold")
    txt(px, y, [S], size: 10pt, weight: "bold", fill: blue)
  }
  // E + S（左）
  txt(88, 418, [E], size: 10pt, weight: "bold")
  txt(118, 418, [+], size: 10pt, weight: "bold")
  txt(148, 418, [S], size: 10pt, weight: "bold", fill: blue)
  // E-S（中）
  txt(452, 418, [E], size: 10pt, weight: "bold", fill: mag)
  txt(477, 418, [–], size: 10pt, weight: "bold")
  txt(497, 418, [S], size: 10pt, weight: "bold", fill: blue)
  // E + P（右）
  txt(805, 418, [E], size: 10pt, weight: "bold")
  txt(838, 418, [+], size: 10pt, weight: "bold")
  txt(872, 418, [P], size: 10pt, weight: "bold", fill: greenc)
})
