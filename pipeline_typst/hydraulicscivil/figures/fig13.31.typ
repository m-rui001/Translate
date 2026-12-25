// =====================================================================
// 图 13.31 —— 水跃前后能量线对比：H_SUPER < H_SUB 与 H_SUPER > H_SUB
// 原图：figures/fig13.31.png（1217×413）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1217
#let H = 413
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)

// 水跃滚波
#let jump(cx, y, s: 1.0) = {
  draw.catmull(P(cx - 42 * s, y + 18 * s), P(cx - 22 * s, y - 8 * s),
    P(cx, y - 12 * s), P(cx + 18 * s, y - 4 * s),
    stroke: st(wblue, 1.6pt))
  draw.catmull(P(cx - 30 * s, y + 20 * s), P(cx - 8 * s, y - 2 * s),
    P(cx + 16 * s, y - 2 * s), P(cx + 28 * s, y + 12 * s),
    stroke: st(wblue, 1.4pt))
  draw.catmull(P(cx - 4 * s, y + 12 * s), P(cx + 10 * s, y - 12 * s),
    P(cx + 34 * s, y - 6 * s), P(cx + 42 * s, y + 12 * s),
    stroke: st(wblue, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 中分竖线
  draw.line(P(608, 0), P(608, 413), stroke: st(ink, 1.5pt))

  // ---------------- 左图 ----------------
  txt(290, 18, [$H_"SUPER" < H_"SUB"$，或者更确切地说], size: 11.5pt)
  txt(290, 55, [$[H_"SUPER" - Δ e_"HJ" < H_"SUB"]$], size: 11.5pt)
  // EGL
  draw.line(P(15, 72), P(540, 200), stroke: st(red, 1.5pt, dash: ddot))
  // 标签加白色底衬，避免被红色虚线穿过
  draw.rect(P(18, 80), P(178, 116), fill: white, stroke: none)
  txt(98, 98, [$J_E = J_B$], size: 9.5pt, fill: red)
  draw.rect(P(180, 104), P(228, 132), fill: white, stroke: none)
  txt(204, 118, [$Δ e$], size: 12pt, fill: red)
  draw.rect(P(238, 120), P(398, 156), fill: white, stroke: none)
  txt(318, 138, [$J_E < J_B$], size: 9.5pt, fill: red)
  draw.rect(P(394, 154), P(554, 190), fill: white, stroke: none)
  txt(474, 172, [$J_E = J_B$], size: 9.5pt, fill: red)
  // 水面线
  draw.line(P(20, 152), P(90, 162), stroke: st(wblue, 2.0pt))
  jump(115, 158, s: 1.0)
  draw.line(P(160, 168), P(360, 180), stroke: st(wblue, 2.0pt))
  draw.catmull(P(360, 180), P(420, 198), P(480, 222), P(540, 250),
    stroke: st(wblue, 2.0pt))
  // 河床（双线 + 粗黑段）
  draw.line(P(25, 196), P(540, 320), stroke: st(ink, 1.5pt))
  draw.line(P(25, 210), P(540, 334), stroke: st(ink, 1.5pt))
  draw.line(P(330, 275), P(540, 320), stroke: st(ink, 5.0pt))
  // 虚线分界
  draw.line(P(110, 75), P(110, 218), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(175, 85), P(175, 235), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(360, 100), P(360, 300), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))

  // ---------------- 右图 ----------------
  txt(900, 22, [$H_"SUPER" > H_"SUB"$], size: 13pt)
  draw.line(P(670, 72), P(1195, 228), stroke: st(red, 1.5pt, dash: ddot))
  draw.rect(P(660, 74), P(820, 110), fill: white, stroke: none)
  txt(740, 92, [$J_E = J_B$], size: 9.5pt, fill: red)
  draw.rect(P(820, 108), P(980, 144), fill: white, stroke: none)
  txt(900, 126, [$J_E > J_B$], size: 9.5pt, fill: red)
  draw.rect(P(992, 136), P(1040, 164), fill: white, stroke: none)
  txt(1016, 150, [$Δ e$], size: 12pt, fill: red)
  draw.rect(P(1042, 176), P(1202, 212), fill: white, stroke: none)
  txt(1122, 194, [$J_E = J_B$], size: 9.5pt, fill: red)
  // 水面线
  draw.catmull(P(670, 135), P(780, 155), P(880, 180), P(930, 190),
    stroke: st(wblue, 2.0pt))
  jump(975, 192, s: 1.0)
  draw.line(P(1025, 212), P(1195, 240), stroke: st(wblue, 2.0pt))
  // 河床（双线 + 粗黑段）
  draw.line(P(660, 180), P(1195, 330), stroke: st(ink, 1.5pt))
  draw.line(P(660, 195), P(1195, 345), stroke: st(ink, 1.5pt))
  draw.line(P(850, 240), P(1195, 340), stroke: st(ink, 5.0pt))
  // 虚线分界
  draw.line(P(910, 85), P(910, 250), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(985, 105), P(985, 285), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(1065, 130), P(1065, 300), stroke: st(ink, 1.4pt, dash: (7pt, 5pt)))
})
