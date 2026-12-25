// =====================================================================
// 图 13.36 —— 跌坎下游反向涌浪（surge）与水深 y_l、y_r、Δz
// 原图：figures/fig13.36.png（1213×1072，仅底部图 13.36，裁去 y<735）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1213
#let Y0 = 735
#let H = 337
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let Q(x, y) = P(x, y - Y0)

#let wlevel(cx, cy) = {
  draw.line(Q(cx - 13, cy - 15), Q(cx, cy + 3), stroke: st(wblue, 1.4pt))
  draw.line(Q(cx + 13, cy - 15), Q(cx, cy + 3), stroke: st(wblue, 1.4pt))
  draw.line(Q(cx - 17, cy - 17), Q(cx + 17, cy - 17), stroke: st(wblue, 1.4pt))
  draw.line(Q(cx - 10, cy + 9), Q(cx + 10, cy + 9), stroke: st(wblue, 1.4pt))
  draw.line(Q(cx - 5, cy + 15), Q(cx + 5, cy + 15), stroke: st(wblue, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 床面：左低平台 — 竖直跌坎 — 右高平台
  draw.line(Q(365, 985), Q(660, 985), stroke: st(ink, 1.8pt))
  draw.line(Q(660, 985), Q(660, 907), stroke: st(ink, 1.8pt))
  draw.line(Q(660, 907), Q(912, 907), stroke: st(ink, 1.8pt))
  // 填充
  for x in range(370, 655, step: 24) {
    draw.line(Q(x, 985), Q(x + 12, 1010), stroke: st(ink, 1.2pt))
    draw.line(Q(x + 8, 1010), Q(x + 20, 985), stroke: st(ink, 1.1pt))
  }
  for x in range(665, 905, step: 24) {
    draw.line(Q(x, 907), Q(x + 12, 935), stroke: st(ink, 1.2pt))
    draw.line(Q(x + 8, 935), Q(x + 20, 907), stroke: st(ink, 1.1pt))
  }

  // 自由水面（蓝）：左低水位、涌浪卷波、右高水位
  draw.line(Q(365, 930), Q(480, 930), stroke: st(wblue, 2.0pt))
  draw.catmull(Q(480, 930), Q(465, 880), Q(470, 840), Q(495, 805),
    Q(535, 795), Q(575, 800), Q(600, 815), Q(625, 800),
    stroke: st(wblue, 2.0pt))
  // 涌浪内部卷曲线
  draw.catmull(Q(500, 920), Q(490, 880), Q(505, 840), Q(540, 820),
    stroke: st(wblue, 1.6pt))
  draw.catmull(Q(520, 925), Q(525, 885), Q(550, 850), Q(585, 840),
    stroke: st(wblue, 1.6pt))
  draw.line(Q(625, 800), Q(900, 798), stroke: st(wblue, 2.0pt))
  wlevel(725, 798)

  // y_l 尺寸线
  draw.line(Q(460, 930), Q(460, 985), stroke: st(ink, 1.4pt))
  draw.line(Q(450, 940), Q(470, 926), stroke: st(ink, 1.4pt))
  draw.line(Q(450, 988), Q(470, 974), stroke: st(ink, 1.4pt))
  txt(435, 952 - Y0, [$y_l$], size: 15pt)
  // y_r 尺寸线
  draw.line(Q(652, 800), Q(652, 907), stroke: st(ink, 1.4pt))
  draw.line(Q(642, 810), Q(662, 796), stroke: st(ink, 1.4pt))
  draw.line(Q(642, 912), Q(662, 898), stroke: st(ink, 1.4pt))
  txt(670, 850 - Y0, [$y_r$], size: 15pt)
  // Δz 标注
  txt(600, 942 - Y0, [$Δ z$], size: 15pt)
})
