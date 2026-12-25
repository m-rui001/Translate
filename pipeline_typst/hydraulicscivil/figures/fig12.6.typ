// =====================================================================
// 图 12.6 —— 特征线法：x–t 平面上的网格与左右行波特征
// 原图：figures/fig12.6.png（937×447）
// 由点 (x'_j, t) 沿 C+ / C− 特征线向下游外推。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 937
#let H = 447
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let dash-pat = (4pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左右两座水池 ----------------
  draw.line(P(130, 105), P(130, 315), stroke: st(ink, 1.5pt))
  draw.line(P(0, 315), P(130, 315), stroke: st(ink, 1.5pt))
  draw.line(P(0, 135), P(130, 135), stroke: st(wblue, 1.5pt))
  draw.line(P(27, 118), P(43, 138), stroke: st(wblue, 1.2pt))
  draw.line(P(59, 118), P(43, 138), stroke: st(wblue, 1.2pt))
  draw.line(P(27, 118), P(59, 118), stroke: st(wblue, 1.2pt))
  draw.line(P(30, 144), P(56, 144), stroke: st(wblue, 1.2pt))
  draw.line(P(36, 150), P(50, 150), stroke: st(wblue, 1.2pt))

  draw.line(P(735, 225), P(735, 345), stroke: st(ink, 1.5pt))
  draw.line(P(735, 345), P(870, 345), stroke: st(ink, 1.5pt))
  draw.line(P(870, 225), P(870, 345), stroke: st(ink, 1.5pt))
  draw.line(P(735, 248), P(870, 248), stroke: st(wblue, 1.5pt))
  draw.line(P(787, 232), P(803, 252), stroke: st(wblue, 1.2pt))
  draw.line(P(819, 232), P(803, 252), stroke: st(wblue, 1.2pt))
  draw.line(P(787, 232), P(819, 232), stroke: st(wblue, 1.2pt))
  draw.line(P(790, 258), P(816, 258), stroke: st(wblue, 1.2pt))
  draw.line(P(796, 264), P(810, 264), stroke: st(wblue, 1.2pt))

  // ---------------- 管路与坐标 ----------------
  draw.line(P(130, 320), P(220, 320), stroke: st(ink, 1.4pt, dash: dash-pat))
  arr((190, 320), (210, 320), t: 1.3pt, scale: 0.55)
  txt(250, 312, [$x$], size: 15pt)
  // 右段箭头 x'、阀门
  arr((650, 320), (600, 320), t: 1.3pt, scale: 0.55)
  txt(580, 312, [$x'$], size: 15pt)
  // 阀门（对顶三角）
  pl(((700, 308), (720, 320), (700, 332)), stroke: st(ink, 1.4pt), close: true)
  pl(((720, 308), (700, 320), (720, 332)), stroke: st(ink, 1.4pt), close: true)
  draw.line(P(720, 320), P(735, 320), stroke: st(ink, 1.4pt))

  // ---------------- 特征线 ----------------
  draw.line(P(455, 60), P(265, 230), stroke: st(ink, 1.4pt))
  draw.line(P(455, 60), P(645, 230), stroke: st(ink, 1.4pt))
  draw.circle(P(455, 60), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(265, 230), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(645, 230), radius: 5 * u, fill: ink, stroke: none)
  txt(450, 40, [$t$], size: 16pt)
  txt(320, 125, [$γ(k)$], size: 16pt)
  txt(550, 125, [$φ(j)$], size: 16pt)

  // 特征网格宽度 a
  draw.line(P(330, 255), P(560, 255), stroke: st(ink, 1.3pt),
    mark: (start: "stealth", end: "stealth", scale: 0.55, fill: ink))
  txt(445, 242, [$a$], size: 16pt)
  txt(285, 270, [$t + x'\/a$], size: 16pt)
  txt(610, 270, [$t - x'\/a$], size: 16pt)

  // 下游特征 φ(j−1)
  draw.line(P(315, 285), P(450, 415), stroke: st(ink, 1.3pt, dash: dash-pat))
  draw.circle(P(450, 415), radius: 5 * u, fill: ink, stroke: none)
  txt(320, 355, [$φ(j-1)$], size: 16pt)
})
