// =====================================================================
// 图 8.5 —— 容器壁开孔出流：静压 h、p_atm 与出流速度水头 v₂²/(2g)
// 原图：figures/fig8.5.png（915×359）
// 左：开口水箱，孔口中心处压强为 p_atm，孔口以上水深 h。
// 右：①→② 流线（点线箭头）；EGL（红点划线）位于自由液面，
//      HGL（绿虚线）在孔口处由液面降至射流轴线，孔口处压强水头
//      p₁/(ρg)=h，射流速度水头 v₂²/(2g)（EGL 与 HGL 之差）。
// 几何坐标沿用原图像素坐标（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 915
#let H = 359
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#d62728")
#let green = rgb("#1a9c3a")

// 自由液面符号：倒三角形在液面上方，两条短横线在液面下方
#let wtri(x, y) = {
  draw.line(P(x - 15, y - 20), P(x + 15, y - 20), P(x, y - 1), close: true,
    stroke: st(blue, 1.8pt))
  draw.line(P(x - 18, y + 8), P(x + 18, y + 8), stroke: st(blue, 1.8pt))
  draw.line(P(x - 10, y + 14), P(x + 10, y + 14), stroke: st(blue, 1.8pt))
}

// 竖向尺寸线（两端斜短线，工程制图风格）
#let tick(x, y0, y1) = {
  draw.line(P(x - 9, y0 + 5), P(x + 9, y0 - 5), stroke: st(ink, 1.5pt))
  draw.line(P(x - 9, y1 + 5), P(x + 9, y1 - 5), stroke: st(ink, 1.5pt))
  draw.line(P(x, y0), P(x, y1), stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 左图（静压） =======================
  // 水箱：顶部 y=62，自由液面 y=83，孔口中心 y=196，底部 y=340
  // 左壁、底、右壁（右壁在孔口 y=180..212 处断开）
  draw.line(P(6, 62), P(6, 340), stroke: st(ink, 2.0pt))
  draw.line(P(6, 340), P(158, 340), stroke: st(ink, 2.0pt))
  draw.line(P(158, 62), P(158, 180), stroke: st(ink, 2.0pt))
  draw.line(P(158, 212), P(158, 340), stroke: st(ink, 2.0pt))

  // 自由液面：HGL 绿虚线 + EGL 红点划线（液面处两者重合）
  draw.line(P(6, 83), P(158, 83), stroke: st(green, 2.0pt, dash: (7pt, 5pt)))
  draw.line(P(0, 83), P(248, 83), stroke: st(red, 2.0pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  wtri(64, 83)

  // 图例（位于液面上方，不与线条相交）
  draw.line(P(6, 36), P(48, 36), stroke: st(red, 2.0pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  txt(54, 36, [EGL], size: 14pt, fill: red, anchor: "west")
  draw.line(P(112, 36), P(154, 36), stroke: st(green, 2.0pt, dash: (7pt, 5pt)))
  txt(160, 36, [HGL], size: 14pt, fill: green, anchor: "west")

  // 水深 h：液面 y=83 至孔口中心 y=196
  tick(118, 83, 196)
  txt(110, 140, [$h$], size: 16pt, anchor: "east")

  // 孔口处大气压标注（孔口右侧，不与箱壁相碰）
  txt(176, 196, [$p_("atm")$], size: 15pt, anchor: "west")

  // ======================= 右图（能量线） =======================
  // 水箱：左壁 x=530，右壁 x=712，孔口 y=180..212，底部 y=340
  draw.line(P(530, 62), P(530, 340), stroke: st(ink, 2.0pt))
  draw.line(P(530, 340), P(712, 340), stroke: st(ink, 2.0pt))
  draw.line(P(712, 62), P(712, 180), stroke: st(ink, 2.0pt))
  draw.line(P(712, 212), P(712, 340), stroke: st(ink, 2.0pt))

  // 自由液面：EGL 红点划线贯穿全图；HGL 绿虚线在箱内与液面重合
  draw.line(P(530, 83), P(712, 83), stroke: st(green, 2.0pt, dash: (7pt, 5pt)))
  draw.line(P(526, 83), P(820, 83), stroke: st(red, 2.0pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  wtri(620, 83)

  // HGL 在孔口处由液面竖直降至射流轴线，再沿射流轴线延伸至断面 ②
  draw.line(P(712, 83), P(712, 196), stroke: st(green, 2.0pt, dash: (6pt, 4pt)))
  draw.line(P(712, 196), P(804, 196), stroke: st(green, 2.0pt, dash: (7pt, 5pt)))

  // 图例
  draw.line(P(532, 36), P(572, 36), stroke: st(red, 2.0pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  txt(578, 36, [EGL], size: 14pt, fill: red, anchor: "west")
  draw.line(P(670, 36), P(710, 36), stroke: st(green, 2.0pt, dash: (7pt, 5pt)))
  txt(716, 36, [HGL], size: 14pt, fill: green, anchor: "west")

  // 压强水头尺寸线（液面至孔口轴线），标 p₁/(ρg)=h
  tick(693, 83, 196)
  txt(684, 140, [$p_1 \/ (rho g) = h$], size: 12pt, anchor: "east")

  // 速度水头尺寸线（EGL 液面至 HGL 射流轴线），标 v₂²/(2g)
  tick(784, 83, 196)
  txt(796, 140, [$v_2^2 \/ (2 g)$], size: 14pt, anchor: "west")

  // 断面编号 ①、②（位于射流轴线上）
  draw.circle(P(572, 196), radius: 18 * u, stroke: st(ink, 1.8pt))
  txt(572, 196, [1], size: 13pt)
  draw.circle(P(824, 196), radius: 18 * u, stroke: st(ink, 1.8pt))
  txt(824, 196, [2], size: 13pt)

  // 流线 ①→②：点线 + 末端箭头（止于孔口内侧，避免与绿色 HGL 重叠）
  draw.line(P(592, 196), P(706, 196),
    stroke: st(ink, 1.6pt, dash: (2pt, 3pt)),
    mark: (end: "triangle", scale: 0.9, fill: ink))
})
