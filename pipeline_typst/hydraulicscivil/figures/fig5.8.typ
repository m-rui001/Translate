// =====================================================================
// 图 5.8 —— 弯管控制体上的动量方程各项（F_R、F_G 与进出口压力/动量通量）
// 原图：figures/fig5.8.png（906×812）
// 弯管外壁/内壁实线，紧贴虚线为变形后边界；左侧 1-1 断面与右侧出口断面以虚线截断。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 906
#let H = 812
#let k = kit(W, H, wcm: 13.0)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dashl = (6pt, 4pt)

#let outer = ((118, 348), (121, 300), (130, 255), (152, 205), (186, 160),
  (230, 125), (285, 98), (345, 80), (410, 72), (465, 72), (495, 80), (525, 99))
#let inner = ((140, 348), (144, 305), (154, 265), (172, 225), (202, 190),
  (242, 160), (292, 138), (352, 125), (420, 123), (470, 128), (510, 145))

// 旋转文字（沿斜面方向）
#let rlab(x, y, body) = {
  txt(x, y, body, size: 13pt, angle: -55deg)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 弯管壁（实线粗）
  curve(outer, stroke: st(ink, 2.6pt))
  curve(inner, stroke: st(ink, 2.6pt))
  // 变形后边界（虚线，紧贴实线外侧）
  curve(outer.map(p => (p.at(0) - 8, p.at(1) + 2)), stroke: st(ink, 1.6pt, dash: dashl))
  curve(inner.map(p => (p.at(0) - 6, p.at(1) + 9)), stroke: st(ink, 1.6pt, dash: dashl))

  // 断面 1-1（底部水平虚线）
  draw.line(P(65, 548), P(225, 548), stroke: st(ink, 1.8pt, dash: dashl))
  // 弯管出口断面虚线
  draw.line(P(462, 66), P(440, 150), stroke: st(ink, 1.6pt, dash: dashl))
  // 右侧两处斜断面虚线
  draw.line(P(650, 212), P(746, 100), stroke: st(ink, 1.8pt, dash: dashl))
  draw.line(P(865, 216), P(880, 272), stroke: st(ink, 1.8pt, dash: dashl))

  // ============ 左侧：1-1 断面上的四个力/动量箭头 ============
  // ρQv1（向上，出口）
  arr((130, 420), (130, 376), t: 2.4pt, scale: 1.15)
  txt(168, 402, [$rho Q v#sub[1]$], size: 15pt)
  // p1A1（向上）
  arr((130, 524), (130, 456), t: 2.4pt, scale: 1.15)
  txt(172, 482, [$p#sub[1] A#sub[1]$], size: 15pt)
  // p1A1（向下）
  arr((130, 576), (130, 656), t: 2.4pt, scale: 1.15)
  txt(172, 612, [$p#sub[1] A#sub[1]$], size: 15pt)
  // ρQv1（向下）
  arr((130, 664), (130, 742), t: 2.4pt, scale: 1.15)
  txt(174, 698, [$rho Q v#sub[1]$], size: 15pt)
  // 下方小容器示意
  draw.line(P(112, 752), P(112, 800), P(140, 800), P(140, 752), stroke: st(ink, 2.0pt))
  draw.line(P(112, 758), P(124, 758), stroke: st(ink, 1.4pt))

  // ============ 外力 F_R、F_G ============
  txt(218, 96, [$F#sub[R]$], size: 16pt)
  arr((186, 74), (236, 128), t: 2.2pt, scale: 1.05)
  txt(318, 255, [$F#sub[G]$], size: 16pt)
  arr((304, 205), (304, 302), t: 2.4pt, scale: 1.15)

  // ============ 右侧出口断面上的箭头与标注 ============
  // 断面 2：ρQv2（向左上）
  arr((558, 148), (518, 112), t: 2.0pt, scale: 1.0)
  rlab(572, 122, [$rho Q v#sub[2]$])
  // 断面 2：p2A2
  arr((690, 162), (630, 128), t: 2.0pt, scale: 1.0)
  rlab(664, 126, [$p#sub[2] A#sub[2]$])
  // 断面 3：p3A3
  arr((704, 172), (758, 184), t: 2.0pt, scale: 1.0)
  rlab(778, 176, [$p#sub[3] A#sub[3]$])
  // 断面 3：ρQv2
  arr((795, 221), (842, 225), t: 2.0pt, scale: 1.0)
  rlab(848, 192, [$rho Q v#sub[2]$])

  // ============ 右端喷口片段 ============
  draw.line(P(868, 228), P(890, 218), P(920, 211), P(944, 200), P(972, 216),
    P(968, 250), P(950, 272), P(918, 284), P(890, 285), P(872, 268), P(866, 245),
    close: true, stroke: st(ink, 2.2pt))
  draw.circle(P(957, 234), radius: 21 * u, stroke: st(ink, 2.0pt))
})
