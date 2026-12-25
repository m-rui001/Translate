// =====================================================================
// 图 11.10 —— 试验台的能量图（带沿程与局部损失的管道系统）
// 原图：figures/fig11.10.png（1135×667）
// 红点划线为 EGL，绿虚线为 HGL；管道沿程标注 l1–l4。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1135
#let H = 667
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dash-pat = (7pt, 4pt)
#let ddot = (8pt, 3pt, 1pt, 3pt)

// 简笔小人（举旗的徒步者，示意沿能量线“徒步”）
#let hiker(cx, cy, s: 1.0) = {
  draw.circle(P(cx, cy - 10 * s), radius: 10 * s * u, stroke: st(ink, 1.2pt), fill: white)
  draw.line(P(cx, cy), P(cx, cy + 28 * s), stroke: st(ink, 1.2pt))
  draw.line(P(cx, cy + 10 * s), P(cx - 14 * s, cy + 22 * s), stroke: st(ink, 1.2pt))
  draw.line(P(cx, cy + 10 * s), P(cx + 12 * s, cy + 6 * s), stroke: st(ink, 1.2pt))
  draw.line(P(cx, cy + 28 * s), P(cx - 10 * s, cy + 48 * s), stroke: st(ink, 1.2pt))
  draw.line(P(cx, cy + 28 * s), P(cx + 10 * s, cy + 48 * s), stroke: st(ink, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧 container ----------------
  draw.line(P(20, 75), P(20, 250), stroke: st(ink, 1.5pt))
  draw.line(P(20, 250), P(205, 250), stroke: st(ink, 1.5pt))
  draw.line(P(205, 0), P(205, 250), stroke: st(ink, 1.5pt))
  draw.line(P(0, 75), P(205, 75), stroke: st(wblue, 1.5pt))
  // 水位符号
  draw.line(P(55, 55), P(72, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(55, 95), P(72, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(89, 55), P(72, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(89, 95), P(72, 75), stroke: st(wblue, 1.3pt))
  draw.line(P(52, 95), P(92, 95), stroke: st(wblue, 1.3pt))
  draw.line(P(58, 102), P(86, 102), stroke: st(wblue, 1.3pt))
  txt(65, 52, [$H_1$], size: 13pt, fill: wblue)

  // ---------------- 斜管、水平管与右侧容器 ----------------
  // 斜管（两条平行线）
  draw.line(P(145, 268), P(600, 548), stroke: st(ink, 1.5pt))
  draw.line(P(145, 290), P(600, 570), stroke: st(ink, 1.5pt))
  // 水平管
  draw.line(P(600, 545), P(905, 545), stroke: st(ink, 1.5pt))
  draw.line(P(600, 570), P(905, 570), stroke: st(ink, 1.5pt))
  // 右侧容器
  draw.line(P(905, 405), P(905, 565), stroke: st(ink, 1.5pt))
  draw.line(P(905, 565), P(1090, 565), stroke: st(ink, 1.5pt))
  draw.line(P(1090, 405), P(1090, 565), stroke: st(ink, 1.5pt))
  draw.line(P(905, 405), P(1090, 405), stroke: st(wblue, 1.5pt))
  draw.line(P(1015, 385), P(1032, 405), stroke: st(wblue, 1.3pt))
  draw.line(P(1015, 425), P(1032, 405), stroke: st(wblue, 1.3pt))
  draw.line(P(1049, 385), P(1032, 405), stroke: st(wblue, 1.3pt))
  draw.line(P(1049, 425), P(1032, 405), stroke: st(wblue, 1.3pt))
  draw.line(P(1012, 425), P(1052, 425), stroke: st(wblue, 1.3pt))
  draw.line(P(1018, 432), P(1046, 432), stroke: st(wblue, 1.3pt))
  txt(1058, 378, [$H_r$], size: 13pt, fill: wblue)

  // 阀门符号（斜管中部）
  draw.circle(P(455, 478), radius: 18 * u, fill: white, stroke: st(ink, 1.5pt))
  draw.line(P(443, 466), P(467, 490), stroke: st(ink, 1.3pt))

  // MID 方框
  draw.rect(P(820, 535), P(870, 580), stroke: st(ink, 1.4pt), fill: white)
  txt(845, 558, [MID], size: 8.5pt)

  // 长度标注 l1–l4
  draw.line(P(95, 270), P(145, 280), stroke: st(ink, 1.2pt))
  draw.line(P(140, 300), P(150, 315), stroke: st(ink, 1.2pt))
  txt(95, 290, [$l_1$], size: 13pt)
  txt(350, 465, [$l_2$], size: 13pt)
  draw.line(P(610, 605), P(850, 605), stroke: st(ink, 1.2pt))
  draw.line(P(610, 605), P(620, 595), stroke: st(ink, 1.2pt))
  draw.line(P(850, 605), P(840, 595), stroke: st(ink, 1.2pt))
  txt(800, 625, [$l_3$], size: 13pt)
  txt(965, 565, [$l_4$], size: 13pt)

  // ---------------- 能量线 ----------------
  // 左容器水面 → 管入口
  draw.line(P(50, 75), P(205, 75), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(50, 75), P(205, 75), stroke: st(green, 1.5pt, dash: dash-pat))
  // 入口后竖直下降段
  draw.line(P(205, 75), P(205, 95), stroke: st(red, 1.5pt))
  draw.line(P(205, 75), P(205, 130), stroke: st(green, 1.5pt))
  // 第一段斜降（含弯头）
  draw.line(P(205, 95), P(455, 175), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(205, 130), P(455, 205), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(455, 175), P(455, 205), stroke: st(red, 1.5pt))
  draw.line(P(455, 205), P(455, 225), stroke: st(green, 1.5pt))
  // 第二段
  draw.line(P(455, 205), P(620, 270), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(455, 225), P(620, 300), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(620, 270), P(620, 300), stroke: st(red, 1.5pt))
  draw.line(P(620, 300), P(620, 320), stroke: st(green, 1.5pt))
  // 第三段至右容器
  draw.line(P(620, 300), P(900, 385), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(620, 320), P(900, 405), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(900, 385), P(900, 405), stroke: st(red, 1.5pt))
  // 右容器水面
  draw.line(P(900, 405), P(1090, 405), stroke: st(red, 1.5pt, dash: ddot))

  // ---------------- 标签 ----------------
  txt(275, 95, [$K_I k$], size: 13pt)
  txt(320, 122, [$K_B k$], size: 13pt)
  txt(432, 222, [$K_I k$], size: 13pt)
  txt(622, 258, [$K_B k$], size: 13pt)
  txt(858, 305, [$K_B k$], size: 13pt)
  txt(895, 330, [$k$], size: 13pt)
  txt(735, 300, [$k = v^2\/(2g)$], size: 13pt, fill: red)
  txt(1015, 150, [EGL], size: 14pt, fill: red)
  txt(1015, 180, [HGL], size: 14pt, fill: green)

  // 右侧 p/(ρg) 竖向尺寸线
  draw.line(P(740, 315), P(740, 555), stroke: st(green, 1.2pt))
  draw.line(P(740, 315), P(730, 325), stroke: st(ink, 1.2pt))
  draw.line(P(740, 555), P(730, 545), stroke: st(ink, 1.2pt))
  txt(770, 430, [$p\/"ρg"$], size: 14pt, fill: green)

  // ---------------- 徒步小人 ----------------
  hiker(155, 30, s: 0.75)
  hiker(390, 85, s: 0.75)
  hiker(470, 110, s: 0.75)
  hiker(525, 145, s: 0.75)
  hiker(555, 200, s: 0.75)
  hiker(710, 245, s: 0.75)
  hiker(1000, 330, s: 0.75)
})
