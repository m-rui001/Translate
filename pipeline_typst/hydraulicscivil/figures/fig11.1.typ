// =====================================================================
// 图 11.1 —— 考虑能量损失的倾斜管段：能量线（EGL）、测压管水头线（HGL）
//            与控制体受力
// 原图：figures/fig11.1.png（1002×579）
// 坐标按原图像素量取（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1002
#let H = 579
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dot-pat = (1pt, 3pt)
#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧测压管水头基准竖轴与刻度
  draw.line(P(182, 30), P(182, 392), stroke: st(ink, 1.5pt))
  draw.line(P(178, 30), P(182, 22), stroke: st(ink, 1.5pt))
  draw.line(P(186, 30), P(182, 22), stroke: st(ink, 1.5pt))
  draw.line(P(178, 392), P(182, 400), stroke: st(ink, 1.5pt))
  draw.line(P(186, 392), P(182, 400), stroke: st(ink, 1.5pt))
  draw.line(P(172, 105), P(188, 105), stroke: st(ink, 1.2pt))
  draw.line(P(172, 105), P(182, 97), stroke: st(ink, 1.2pt))
  txt(130, 55, [$u^2\/2g$], size: 11pt)
  txt(128, 218, [$p\/"ρg"$], size: 11pt)

  // 三条竖向点线与四条水平点线
  draw.line(P(262, 30), P(262, 392), stroke: st(ink, 1.0pt, dash: dot-pat))
  draw.line(P(682, 30), P(682, 392), stroke: st(ink, 1.0pt, dash: dot-pat))
  for yy in (30, 105, 178, 392) {
    draw.line(P(182, yy), P(682, yy), stroke: st(ink, 1.0pt, dash: dot-pat))
  }

  // 右侧竖向虚线刻度轴
  draw.line(P(892, 32), P(892, 392), stroke: st(ink, 1.4pt, dash: dash-pat))
  draw.line(P(886, 32), P(896, 26), stroke: st(ink, 1.4pt))
  draw.line(P(886, 105), P(896, 99), stroke: st(ink, 1.4pt))
  draw.line(P(886, 178), P(896, 172), stroke: st(ink, 1.4pt))
  draw.line(P(886, 392), P(896, 386), stroke: st(ink, 1.4pt))
  txt(915, 42, [Δe], size: 11pt)
  txt(922, 110, [$u^2\/2g$], size: 11pt)
  txt(930, 220, [$p_r\/"ρg"$], size: 11pt)
  txt(918, 346, [Δz], size: 11pt)
  // Δz 的竖向标注线
  draw.line(P(892, 295), P(892, 392), stroke: st(ink, 1.2pt))
  draw.line(P(864, 295), P(900, 295), stroke: st(ink, 1.2pt))
  draw.line(P(864, 392), P(900, 392), stroke: st(ink, 1.2pt))

  // 能量线 EGL（红色点划线，向右下降）
  draw.line(P(270, 40), P(640, 95), stroke: st(red, 1.5pt, dash: (7pt, 3pt, 1pt, 3pt)))
  txt(622, 74, [$J_"EGL"$], size: 11pt, fill: red)
  // 测压管水头线 HGL（绿色虚线）
  draw.line(P(270, 105), P(640, 162), stroke: st(green, 1.5pt, dash: (8pt, 4pt)))
  txt(612, 142, [$J_"HGL"$], size: 11pt, fill: green)

  // 倾斜管段（蓝色双线 + 两端椭圆）
  draw.line(P(270, 295), P(650, 245), stroke: st(wblue, 1.4pt))
  draw.line(P(270, 375), P(650, 325), stroke: st(wblue, 1.4pt))
  let ell(cx, cy, rx, ry) = {
    let pts = ()
    for a in range(0, 360, step: 20) {
      pts.push(P(cx + rx * calc.cos(a * 1deg), cy + ry * calc.sin(a * 1deg)))
    }
    pts.push(P(cx + rx, cy))
    draw.line(..pts, stroke: st(wblue, 1.4pt), fill: white, close: true)
  }
  ell(270, 335, 16, 42)
  ell(650, 285, 16, 42)
  // 管内点划中心线
  draw.line(P(260, 340), P(662, 290), stroke: st(ink, 1.0pt, dash: (8pt, 3pt, 1pt, 3pt)))
  txt(318, 330, [$s$], size: 11pt)

  // 管壁剪切应力 τ 箭头
  arr((358, 272), (280, 272), t: 1.0pt, scale: 0.5)
  arr((520, 255), (440, 255), t: 1.0pt, scale: 0.5)
  arr((620, 238), (550, 244), t: 1.0pt, scale: 0.5)
  txt(420, 268, [$tau$], size: 11pt)
  arr((350, 362), (420, 372), t: 1.0pt, scale: 0.5)
  arr((520, 345), (590, 355), t: 1.0pt, scale: 0.5)
  txt(478, 360, [$tau$], size: 11pt)

  // 重力 F_G（竖直向下）
  arr((447, 475), (447, 530), t: 1.6pt, scale: 0.65)
  txt(470, 505, [$F_G$], size: 11pt, anchor: "west")

  // 管长 L 的尺寸标注
  draw.line(P(292, 438), P(642, 395), stroke: st(ink, 1.1pt))
  draw.line(P(292, 438), P(300, 450), stroke: st(ink, 1.1pt))
  draw.line(P(642, 395), P(650, 407), stroke: st(ink, 1.1pt))
  txt(470, 450, [$L$], size: 12pt)

  // 左端压力与动量（蓝色压力、黑色动量）
  arr((15, 385), (90, 375), col: wblue, t: 1.5pt, scale: 0.65)
  txt(66, 400, [$p_r A$], size: 12pt, fill: wblue)
  arr((140, 388), (220, 378), t: 1.3pt, scale: 0.6)
  txt(182, 405, [$rho Q u$], size: 11pt)

  // 右端压力与动量（方向相反）
  arr((850, 268), (775, 282), col: wblue, t: 1.5pt, scale: 0.65)
  txt(800, 250, [$p_r A$], size: 12pt, fill: wblue)
  arr((748, 285), (675, 295), t: 1.3pt, scale: 0.6)
  txt(710, 275, [$rho Q u$], size: 11pt)
})
