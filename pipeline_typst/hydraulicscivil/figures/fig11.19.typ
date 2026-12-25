// =====================================================================
// 图 11.19 —— 带泵、阀门与渐扩管的高位管路系统能量图
// 原图：figures/fig11.19.png（799×1134），原图为横排图逆时针旋转 90° 后的竖版，
// 此处按原图竖版像素坐标绘制，文字统一旋转 −90° 以保持原图阅读方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 799
#let H = 1134
#let k = kit(W, H, wcm: 8.5)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 8.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dash-pat = (7pt, 4pt)
#let dot-pat = (1.5pt, 3pt)

// 旋转 −90° 的竖排标注（与原图一致）
#let T(x, y, body, size: 12pt, fill: ink) = {
  let c = text(size: size, fill: fill, body)
  draw.content(P(x, y), anchor: "center", rotate(-90deg, reflow: true, c))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 基准面
  draw.line(P(700, 0), P(700, 1134), stroke: st(ink, 1.8pt))
  T(732, 120, [基准面], size: 13pt)

  // ---------------- 容器 ----------------
  draw.line(P(150, 920), P(150, 1100), stroke: st(ink, 1.6pt))
  draw.line(P(150, 1100), P(370, 1100), stroke: st(ink, 1.6pt))
  draw.line(P(370, 920), P(370, 1100), stroke: st(ink, 1.6pt))
  draw.line(P(150, 920), P(370, 920), stroke: st(ink, 1.6pt))
  // 自由液面（蓝色竖线）与水位符号
  draw.line(P(176, 922), P(176, 1098), stroke: st(wblue, 1.6pt))
  draw.line(P(180, 1002), P(162, 1015), stroke: st(wblue, 1.3pt))
  draw.line(P(180, 1028), P(162, 1015), stroke: st(wblue, 1.3pt))
  draw.line(P(180, 1002), P(180, 1028), stroke: st(wblue, 1.3pt))
  draw.line(P(166, 1008), P(166, 1022), stroke: st(wblue, 1.3pt))
  draw.line(P(158, 1009), P(158, 1021), stroke: st(wblue, 1.2pt))

  // ---------------- 管路 ----------------
  draw.line(P(365, 920), P(385, 762), stroke: st(ink, 1.6pt))
  // 泵符号
  draw.circle(P(385, 750), radius: 23 * u, fill: white, stroke: st(ink, 1.6pt))
  pl(((385, 732), (368, 762), (402, 762)), stroke: st(ink, 1.4pt), close: true)
  // 泵后斜管、弯头与竖管
  draw.line(P(385, 727), P(437, 535), stroke: st(ink, 1.6pt))
  draw.line(P(437, 535), P(455, 430), stroke: st(ink, 1.6pt))
  draw.line(P(455, 430), P(455, 360), stroke: st(ink, 1.6pt))
  draw.line(P(455, 360), P(455, 200), stroke: st(ink, 1.6pt))
  // 阀门（对顶三角）
  pl(((426, 360), (437, 340), (448, 360)), stroke: st(ink, 1.5pt), close: true)
  pl(((426, 360), (437, 380), (448, 360)), stroke: st(ink, 1.5pt), close: true)
  // 渐扩段（粗黑竖条）
  draw.line(P(442, 200), P(442, 0), stroke: st(ink, 8.0pt))
  // 弯头角度 α
  draw.line(P(437, 535), P(455, 515), stroke: st(ink, 1.4pt, dash: dot-pat))
  T(448, 455, [$α$], size: 14pt)

  // ---------------- 能量线 ----------------
  // EGL（红点划线）
  draw.line(P(187, 1100), P(187, 920), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(187, 920), P(300, 900), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(300, 900), P(340, 790), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(340, 790), P(250, 760), stroke: st(red, 1.5pt))
  draw.line(P(250, 760), P(70, 760), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(70, 760), P(70, 710), stroke: st(red, 1.5pt))
  draw.line(P(70, 710), P(30, 710), stroke: st(red, 1.5pt))
  draw.line(P(30, 710), P(30, 290), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(30, 290), P(70, 290), stroke: st(red, 1.5pt))
  draw.line(P(70, 290), P(70, 270), stroke: st(red, 1.5pt))
  draw.line(P(70, 270), P(215, 270), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(215, 270), P(250, 200), stroke: st(red, 1.5pt))
  draw.line(P(250, 200), P(300, 200), stroke: st(red, 1.5pt))
  draw.line(P(300, 200), P(300, 90), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(300, 90), P(470, 90), stroke: st(red, 1.5pt))
  draw.line(P(470, 90), P(470, 0), stroke: st(red, 1.5pt, dash: ddot))
  // HGL（绿虚线）
  draw.line(P(203, 1100), P(203, 920), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(203, 920), P(320, 900), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(320, 900), P(360, 790), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(360, 790), P(280, 760), stroke: st(green, 1.5pt))
  draw.line(P(280, 760), P(100, 760), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(100, 760), P(100, 710), stroke: st(green, 1.5pt))
  draw.line(P(100, 710), P(70, 710), stroke: st(green, 1.5pt))
  draw.line(P(70, 710), P(70, 290), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(70, 290), P(110, 290), stroke: st(green, 1.5pt))
  draw.line(P(110, 290), P(110, 270), stroke: st(green, 1.5pt))
  draw.line(P(110, 270), P(250, 270), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(250, 270), P(290, 200), stroke: st(green, 1.5pt))
  draw.line(P(290, 200), P(340, 200), stroke: st(green, 1.5pt))
  draw.line(P(340, 200), P(340, 90), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(340, 90), P(510, 90), stroke: st(green, 1.5pt))
  draw.line(P(510, 90), P(510, 0), stroke: st(green, 1.5pt, dash: dash-pat))

  // ---------------- 标注 ----------------
  T(130, 28, [EGL], size: 14pt, fill: red)
  T(175, 28, [HGL], size: 14pt, fill: green)
  T(232, 852, [$K v_1^2\/(2g)$], size: 12pt)
  T(145, 482, [$K_"Ba" v_1^2\/(2g)$], size: 12pt)
  T(232, 285, [$K v_1^2\/(2g)$], size: 12pt)
  T(300, 95, [$K_"exp" v_2^2\/(2g)$], size: 12pt)

  // H_p 与 H_A 尺寸
  draw.line(P(30, 760), P(260, 760), stroke: st(ink, 1.4pt))
  draw.line(P(35, 748), P(55, 772), stroke: st(ink, 1.4pt))
  draw.line(P(240, 748), P(260, 772), stroke: st(ink, 1.4pt))
  T(145, 735, [$H_p$], size: 14pt)
  draw.line(P(150, 1085), P(700, 1085), stroke: st(ink, 1.4pt))
  draw.line(P(690, 1072), P(700, 1085), stroke: st(ink, 1.4pt))
  draw.line(P(690, 1098), P(700, 1085), stroke: st(ink, 1.4pt))
  T(420, 1060, [$H_A$], size: 14pt)

  // 管段长度/直径尺寸 d1,l1 与 d2,l2
  draw.line(P(700, 350), P(700, 910), stroke: st(ink, 1.4pt))
  draw.line(P(695, 350), P(705, 350), stroke: st(ink, 1.4pt))
  draw.line(P(695, 910), P(705, 910), stroke: st(ink, 1.4pt))
  draw.line(P(700, 350), P(716, 340), stroke: st(ink, 1.4pt))
  draw.line(P(700, 350), P(716, 360), stroke: st(ink, 1.4pt))
  draw.line(P(700, 910), P(716, 900), stroke: st(ink, 1.4pt))
  draw.line(P(700, 910), P(716, 920), stroke: st(ink, 1.4pt))
  T(665, 600, [$d_1, l_1$], size: 13pt)
  draw.line(P(700, 0), P(700, 350), stroke: st(ink, 1.4pt))
  draw.line(P(700, 0), P(716, 10), stroke: st(ink, 1.4pt))
  draw.line(P(700, 350), P(716, 340), stroke: st(ink, 1.4pt))
  T(665, 165, [$d_2, l_2$], size: 13pt)

  // 流动方向箭头
  arr((530, 270), (530, 100), t: 1.6pt, scale: 0.7)
  T(510, 190, [流向], size: 13pt)
})
