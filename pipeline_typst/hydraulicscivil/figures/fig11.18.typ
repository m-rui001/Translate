// =====================================================================
// 图 11.18 —— 带交汇点与泵的管道系统能量图
// 原图：figures/fig11.18.png（1135×748）
// 交汇点（绿色椭圆）将两条支路 Q1、Q2 汇合成 Q3 = Q1 + Q2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1135
#let H = 748
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dash-pat = (7pt, 4pt)
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dot-pat = (1pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 容器与管道 ----------------
  // 左容器
  draw.line(P(20, 170), P(20, 370), stroke: st(ink, 1.5pt))
  draw.line(P(20, 370), P(200, 370), stroke: st(ink, 1.5pt))
  draw.line(P(200, 0), P(200, 370), stroke: st(ink, 1.5pt))
  draw.line(P(20, 170), P(200, 170), stroke: st(ink, 1.5pt))
  draw.line(P(20, 170), P(200, 170), stroke: st(wblue, 1.5pt))
  draw.line(P(100, 152), P(118, 172), stroke: st(wblue, 1.2pt))
  draw.line(P(136, 152), P(118, 172), stroke: st(wblue, 1.2pt))
  draw.line(P(100, 152), P(136, 152), stroke: st(wblue, 1.2pt))
  draw.line(P(103, 178), P(133, 178), stroke: st(wblue, 1.2pt))
  draw.line(P(108, 184), P(128, 184), stroke: st(wblue, 1.2pt))

  // 右容器
  draw.line(P(930, 540), P(930, 635), stroke: st(ink, 1.5pt))
  draw.line(P(930, 635), P(1080, 635), stroke: st(ink, 1.5pt))
  draw.line(P(1080, 540), P(1080, 635), stroke: st(ink, 1.5pt))
  draw.line(P(930, 540), P(1080, 540), stroke: st(wblue, 1.5pt))
  draw.line(P(1010, 522), P(1028, 542), stroke: st(wblue, 1.2pt))
  draw.line(P(1046, 522), P(1028, 542), stroke: st(wblue, 1.2pt))
  draw.line(P(1010, 522), P(1046, 522), stroke: st(wblue, 1.2pt))
  draw.line(P(1013, 548), P(1043, 548), stroke: st(wblue, 1.2pt))
  draw.line(P(1018, 554), P(1038, 554), stroke: st(wblue, 1.2pt))

  // 管道：左容器 → 交汇点 → 右容器；交汇点 → 泵 → 上部
  draw.line(P(200, 320), P(575, 410), stroke: st(ink, 1.5pt))
  draw.line(P(575, 410), P(930, 590), stroke: st(ink, 1.5pt))
  draw.line(P(575, 410), P(950, 280), stroke: st(ink, 1.5pt))
  // 泵符号
  draw.circle(P(950, 270), radius: 22 * u, fill: white, stroke: st(ink, 1.6pt))
  pl(((950, 252), (936, 280), (964, 280)), stroke: st(ink, 1.4pt), close: true)
  draw.line(P(972, 270), P(1100, 270), stroke: st(ink, 1.4pt, dash: dot-pat))

  // 基准面与尺寸
  draw.line(P(0, 715), P(1100, 715), stroke: st(ink, 1.4pt))
  txt(530, 700, [基准面], size: 14pt)
  draw.line(P(55, 170), P(55, 715), stroke: st(ink, 1.3pt))
  draw.line(P(55, 170), P(65, 180), stroke: st(ink, 1.3pt))
  draw.line(P(55, 715), P(65, 705), stroke: st(ink, 1.3pt))
  txt(68, 445, [$H_A$], size: 15pt, anchor: "west")
  draw.line(P(1030, 270), P(1030, 715), stroke: st(ink, 1.3pt))
  draw.line(P(1030, 270), P(1040, 280), stroke: st(ink, 1.3pt))
  draw.line(P(1030, 715), P(1040, 705), stroke: st(ink, 1.3pt))
  txt(1015, 445, [$z_"pump"$], size: 15pt)
  draw.line(P(990, 540), P(990, 715), stroke: st(ink, 1.3pt))
  draw.line(P(990, 540), P(1000, 550), stroke: st(ink, 1.3pt))
  draw.line(P(990, 715), P(1000, 705), stroke: st(ink, 1.3pt))
  txt(978, 645, [$H_C$], size: 15pt)

  // ---------------- 能量线 ----------------
  // 左容器水面 → 入口局部损失
  draw.line(P(20, 170), P(200, 170), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(20, 170), P(200, 170), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(200, 170), P(200, 190), stroke: st(red, 1.5pt))
  draw.line(P(200, 170), P(200, 230), stroke: st(green, 1.5pt))
  // 左支路到交汇点
  draw.line(P(200, 190), P(575, 285), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(200, 230), P(575, 325), stroke: st(green, 1.5pt, dash: dash-pat))
  // 交汇点局部损失与汇合
  draw.line(P(575, 285), P(575, 350), stroke: st(red, 1.5pt))
  draw.line(P(575, 325), P(575, 390), stroke: st(green, 1.5pt))
  // 交汇点 → 泵（EGL 上升）
  draw.line(P(575, 285), P(950, 65), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(575, 350), P(950, 115), stroke: st(green, 1.5pt, dash: dash-pat))
  // 泵处扬程抬升
  draw.line(P(950, 65), P(950, 130), stroke: st(red, 1.5pt))
  draw.line(P(950, 115), P(950, 160), stroke: st(green, 1.5pt))
  // 泵后至右容器（下降）
  draw.line(P(950, 130), P(1070, 180), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(950, 160), P(1070, 200), stroke: st(green, 1.5pt, dash: dash-pat))
  // 交汇点 → 右容器下游支路（红绿斜线）
  draw.line(P(575, 350), P(930, 525), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(575, 390), P(930, 555), stroke: st(green, 1.5pt, dash: dash-pat))
  // 右容器水面
  draw.line(P(930, 540), P(1080, 540), stroke: st(red, 1.5pt, dash: ddot))

  // ---------------- 标注 ----------------
  txt(225, 300, [$K_1 v_1^2\/(2g)$], size: 13pt)
  arr((575, 270), (575, 200), t: 1.2pt, scale: 0.55)
  txt(710, 280, [$K_"junct" v_3^2\/(2g)$], size: 13pt, anchor: "west")
  // 交汇点绿色椭圆
  let el = ()
  for a in range(0, 360, step: 15) {
    el.push(P(575 + 46 * calc.cos(a * 1deg), 290 + 42 * calc.sin(a * 1deg)))
  }
  el.push(P(621, 290))
  draw.line(..el, stroke: st(green, 1.5pt), close: true)
  draw.circle(P(575, 285), radius: 5 * u, fill: white, stroke: st(ink, 1.3pt))
  draw.line(P(575, 275), P(575, 295), stroke: st(ink, 1.3pt))
  draw.line(P(565, 285), P(585, 285), stroke: st(ink, 1.3pt))
  txt(575, 245, [HGL], size: 13pt, fill: green)
  txt(505, 282, [HGL], size: 13pt, fill: green)
  txt(575, 340, [交汇点], size: 12pt, fill: green)

  // 流量箭头 Q1、Q2、Q3
  arr((310, 290), (390, 310), t: 1.4pt, scale: 0.65)
  txt(335, 265, [$Q_1$], size: 14pt)
  arr((760, 330), (690, 300), t: 1.4pt, scale: 0.65)
  txt(740, 265, [$Q_2$], size: 14pt)
  arr((680, 490), (760, 520), t: 1.4pt, scale: 0.65)
  txt(735, 575, [$Q_3 = Q_1 + Q_2$], size: 14pt)

  // 泵扬程 H_P
  draw.line(P(940, 55), P(940, 165), stroke: st(ink, 1.3pt))
  draw.line(P(940, 55), P(950, 65), stroke: st(ink, 1.3pt))
  draw.line(P(940, 165), P(950, 155), stroke: st(ink, 1.3pt))
  txt(970, 75, [$H_P$], size: 14pt)
  arr((990, 150), (950, 150), t: 1.2pt, scale: 0.55)
  txt(830, 150, [$v_2^2\/(2g)$], size: 14pt)
  txt(940, 245, [$p_"ups"\/(ρ g)$], size: 13pt)
  txt(830, 520, [$v_3^2\/(2g)$], size: 13pt)
})
