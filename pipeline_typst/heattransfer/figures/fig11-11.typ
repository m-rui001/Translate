// =====================================================================
// 图 11.11 —— 隔板（物种 1）两侧物种 2 的浓度分布与扩散通量 n2
// 原图：figures/fig11-11.png（1058×948）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1058
#let H = 948
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((150, 840), (150, 50), t: 2.6pt, scale: 0.8)
  txt(140, 80, [$m_2$], size: 12pt)
  arr((150, 840), (1000, 840), t: 2.6pt, scale: 0.8)
  txt(1015, 830, [$x$], size: 12pt)
  txt(230, 890, [0], size: 10pt)
  txt(880, 880, [$L$], size: 10pt)

  // ================= 两侧壁面（物种 1 薄板边界） =================
  // 左侧壁
  draw.line(P(240, 150), P(240, 820), stroke: st(ink, 3.4pt))
  for i in range(0, 26) {
    pl(((240, 160 + i * 25), (258, 172 + i * 25)), stroke: st(ink, 1.2pt))
  }
  // 右侧壁
  draw.line(P(890, 150), P(890, 820), stroke: st(ink, 3.4pt))
  for i in range(0, 26) {
    pl(((890, 160 + i * 25), (872, 172 + i * 25)), stroke: st(ink, 1.2pt))
  }
  // 内侧虚线（u 与 s 面）
  draw.line(P(265, 150), P(265, 820), stroke: st(ink, 2.0pt, dash: (12pt, 8pt)))
  draw.line(P(865, 150), P(865, 820), stroke: st(ink, 2.0pt, dash: (12pt, 8pt)))

  // ================= 浓度分布斜线 =================
  draw.line(P(270, 250), P(865, 615), stroke: st(ink, 2.8pt))
  draw.circle(P(270, 250), radius: 9 * u, fill: ink, stroke: none)
  draw.circle(P(865, 615), radius: 9 * u, fill: ink, stroke: none)
  txt(380, 330, [组分 2 的浓度], size: 11pt, angle: 29deg)

  // 左侧水平引线
  draw.line(P(150, 250), P(270, 250), stroke: st(ink, 1.8pt))
  txt(100, 250, [$m_(2,O)$], size: 11pt)
  draw.line(P(150, 615), P(865, 615), stroke: st(ink, 2.0pt, dash: (18pt, 10pt)))
  txt(105, 615, [$m_(2,L)$], size: 11pt)

  // ================= 物种 1 片层标注 =================
  rect(420, 165, 700, 300, fill: white, stroke: st(ink, 1.4pt))
  // 斜线阴影
  for i in range(0, 26) {
    pl(((430 + i * 10, 175), (450 + i * 10, 290)), stroke: st(ink, 0.7pt))
  }
  rect(470, 195, 700, 280, fill: white, stroke: st(ink, 1.2pt))
  txt(585, 225, [平板], size: 11pt)
  txt(585, 270, [组分 1], size: 11pt)

  // ================= 扩散通量 n2 =================
  arr((555, 735), (690, 735), t: 2.6pt, scale: 0.8)
  txt(625, 705, [$n_2$], size: 12pt)
})
