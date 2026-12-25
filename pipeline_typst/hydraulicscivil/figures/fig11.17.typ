// =====================================================================
// 图 11.17 —— 内置水轮机（水轮）的管道系统能量图
// 原图：figures/fig11.17.png（953×546）
// 水轮机回收水头 H_T，能量线在水轮机处产生竖直跌落。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 546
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

  // 左侧容器
  draw.line(P(25, 40), P(25, 200), stroke: st(ink, 1.5pt))
  draw.line(P(25, 200), P(168, 200), stroke: st(ink, 1.5pt))
  draw.line(P(168, 0), P(168, 200), stroke: st(ink, 1.5pt))
  draw.line(P(25, 40), P(168, 40), stroke: st(wblue, 1.5pt))
  // 水位符号
  draw.line(P(92, 28), P(110, 48), stroke: st(wblue, 1.2pt))
  draw.line(P(128, 28), P(110, 48), stroke: st(wblue, 1.2pt))
  draw.line(P(92, 28), P(128, 28), stroke: st(wblue, 1.2pt))
  draw.line(P(95, 54), P(125, 54), stroke: st(wblue, 1.2pt))
  draw.line(P(100, 60), P(120, 60), stroke: st(wblue, 1.2pt))
  draw.line(P(105, 66), P(115, 66), stroke: st(wblue, 1.2pt))

  // 右侧容器
  draw.line(P(770, 330), P(770, 505), stroke: st(ink, 1.5pt))
  draw.line(P(770, 505), P(930, 505), stroke: st(ink, 1.5pt))
  draw.line(P(930, 330), P(930, 505), stroke: st(ink, 1.5pt))
  draw.line(P(770, 350), P(930, 350), stroke: st(wblue, 1.5pt))
  draw.line(P(860, 338), P(878, 358), stroke: st(wblue, 1.2pt))
  draw.line(P(896, 338), P(878, 358), stroke: st(wblue, 1.2pt))
  draw.line(P(860, 338), P(896, 338), stroke: st(wblue, 1.2pt))
  draw.line(P(863, 364), P(893, 364), stroke: st(wblue, 1.2pt))
  draw.line(P(868, 370), P(888, 370), stroke: st(wblue, 1.2pt))

  // 斜管（两条平行线）与末端
  draw.line(P(168, 200), P(735, 490), stroke: st(ink, 1.5pt))
  draw.line(P(168, 214), P(735, 504), stroke: st(ink, 1.5pt))
  // 水轮机（圆圈 + 折线）
  draw.circle(P(755, 480), radius: 15 * u, fill: white, stroke: st(ink, 1.6pt))
  draw.line(P(740, 488), P(755, 470), P(770, 488), stroke: st(ink, 1.3pt))
  draw.line(P(735, 490), P(770, 490), stroke: st(ink, 1.2pt))
  // 出水连接
  draw.line(P(770, 490), P(770, 505), stroke: st(ink, 1.5pt))

  // 流量箭头 Q
  arr((250, 250), (330, 300), t: 1.5pt, scale: 0.7)
  txt(280, 242, [$Q$], size: 14pt)

  // ---------------- 能量线 ----------------
  // 左容器水面
  draw.line(P(25, 40), P(168, 40), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(25, 40), P(168, 40), stroke: st(green, 1.5pt, dash: dash-pat))
  // 入口局部损失
  draw.line(P(168, 40), P(168, 55), stroke: st(red, 1.5pt))
  draw.line(P(168, 40), P(168, 62), stroke: st(green, 1.5pt))
  // 斜降段
  draw.line(P(168, 55), P(735, 135), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(168, 62), P(735, 165), stroke: st(green, 1.5pt, dash: dash-pat))
  // 水轮机处跌落
  draw.line(P(735, 135), P(735, 195), stroke: st(red, 1.5pt))
  draw.line(P(735, 195), P(735, 330), stroke: st(red, 1.5pt))
  draw.line(P(735, 165), P(735, 215), stroke: st(green, 1.5pt))
  draw.line(P(735, 215), P(735, 350), stroke: st(green, 1.5pt))
  // 右侧水平段
  draw.line(P(735, 330), P(930, 330), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(735, 350), P(930, 350), stroke: st(green, 1.5pt, dash: dash-pat))

  // 水轮机水头 H_T 尺寸线
  draw.line(P(700, 125), P(700, 310), stroke: st(ink, 1.3pt))
  draw.line(P(700, 125), P(710, 135), stroke: st(ink, 1.3pt))
  draw.line(P(700, 310), P(710, 300), stroke: st(ink, 1.3pt))
  txt(680, 235, [$H_T$], size: 15pt)

  // 位置水头 Z1、Z2 与基准面
  draw.line(P(142, 40), P(142, 520), stroke: st(ink, 1.3pt))
  draw.line(P(142, 40), P(152, 50), stroke: st(ink, 1.3pt))
  draw.line(P(142, 520), P(152, 510), stroke: st(ink, 1.3pt))
  txt(142, 285, [$z_1$], size: 14pt)
  draw.line(P(868, 350), P(868, 505), stroke: st(ink, 1.3pt))
  draw.line(P(868, 350), P(878, 360), stroke: st(ink, 1.3pt))
  draw.line(P(868, 505), P(878, 495), stroke: st(ink, 1.3pt))
  txt(868, 430, [$z_2$], size: 14pt)
  draw.line(P(120, 520), P(880, 520), stroke: st(ink, 1.2pt))
  draw.line(P(120, 520), P(132, 510), stroke: st(ink, 1.3pt))
  draw.line(P(880, 520), P(868, 510), stroke: st(ink, 1.3pt))

  // 入口局部损失标注
  arr((185, 48), (158, 48), t: 1.3pt, scale: 0.6)
  txt(185, 42, [$Σ K v^2\/(2g)$], size: 14pt, anchor: "west")

  // 右端 v²/(2g) 标注
  draw.line(P(760, 330), P(760, 350), stroke: st(ink, 1.3pt))
  draw.line(P(760, 330), P(770, 340), stroke: st(ink, 1.3pt))
  draw.line(P(760, 350), P(770, 340), stroke: st(ink, 1.3pt))
  txt(785, 320, [$v^2\/(2g)$], size: 13pt)

  // EGL / HGL 图例
  draw.line(P(800, 135), P(860, 135), stroke: st(red, 1.5pt, dash: ddot))
  txt(885, 135, [EGL], size: 15pt, fill: red)
  draw.line(P(800, 175), P(860, 175), stroke: st(green, 1.5pt, dash: dash-pat))
  txt(885, 175, [HGL], size: 15pt, fill: green)
})
