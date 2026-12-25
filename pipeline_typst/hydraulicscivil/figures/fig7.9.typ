// =====================================================================
// 图 7.9 —— 合成竖直压力的作用线或作用点（仅示意图）
// 原图 PNG 为原书页面截屏，含 Figure 7.8 残段、英文图注、英文小节标题与正文；
// 此处只重绘下部两幅示意图（y ≥ Y0），正文与标题由译书本文章节承担。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1227
#let Y0 = 660
#let H = 430
#let k = kit(W, H, wcm: 14.0)
#let (txt0, curve0, u) = (k.txt, k.curve, k.u)
// 原图像素坐标（y 向下）换算到裁切后的画布坐标
#let P(x, y) = ((x * u), -((y - Y0) * u))
#let txt(x, y, body, ..args) = txt0(x, y - Y0, body, ..args)
#let curve(pts, ..args) = curve0(pts.map(p => (p.at(0), p.at(1) - Y0)), ..args)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let green = rgb("#0c9a3c")
#let red = rgb("#e01010")

#let wtri(x, y) = {
  draw.line(P(x - 11, y - 9), P(x + 11, y - 9), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 1.0pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.3pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.3pt))
}

#context canvas({
  draw.rect(P(0, Y0), P(W, Y0 + H), fill: white, stroke: none)

  // ================= 下部左图 =================
  // 水面
  draw.line(P(75, 712), P(308, 712), stroke: st(blue, 2.2pt))
  wtri(92, 712)
  // 堰体轮廓（自水面一直连到地面）
  draw.line(P(308, 712), P(308, 756), stroke: st(ink, 2.4pt))
  curve(((308, 756), (365, 770), (405, 790), (410, 830), (422, 890), (452, 950), (505, 1000)),
    stroke: st(ink, 2.4pt))
  // 底部地面
  draw.line(P(65, 1000), P(505, 1000), stroke: st(ink, 2.6pt))
  // h' 箭头（止于下方解析圆上缘）
  draw.line(P(188, 720), P(188, 836), stroke: st(ink, 2.8pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(214, 786, [$h'$], size: 15pt)
  // 绿色竖直压力箭头（向上，长度递减）
  for i in range(9) {
    let xx = 240 + i * 18.5
    let y0 = 900 - i * 16
    draw.line(P(xx, y0), P(xx, 718), stroke: st(green, 3.0pt),
      mark: (end: "triangle", scale: 1.0, fill: green))
  }
  // 小圆与斜线（分布点标记，置于墙面上、避开绿色箭头）
  draw.circle(P(408, 810), radius: 10 * u, fill: white, stroke: st(ink, 2.0pt))
  draw.line(P(394, 823), P(422, 797), stroke: st(ink, 2.0pt))
  // 左下圆形解析图
  draw.circle(P(165, 955), radius: 112 * u, stroke: st(ink, 2.2pt))
  txt(165, 925, [$d x dot d y$], size: 13pt)
  for i in range(5) {
    let xx = 124 + i * 20
    draw.line(P(xx, 1006), P(xx, 972), stroke: st(green, 2.6pt),
      mark: (end: "triangle", scale: 0.85, fill: green))
  }
  txt(165, 1032, [$p = rho g h'$], size: 11pt, fill: green)

  // 等价号
  txt(452, 786, [=], size: 22pt)

  // ================= 下部右图 =================
  draw.line(P(530, 712), P(690, 712), stroke: st(blue, 2.2pt))
  wtri(548, 712)
  // 堰体
  draw.line(P(690, 712), P(690, 756), stroke: st(ink, 2.4pt))
  curve(((690, 756), (750, 775), (790, 800), (790, 840), (752, 862), (735, 890),
    (735, 1000)), stroke: st(ink, 2.4pt))
  draw.line(P(470, 1000), P(860, 1000), stroke: st(ink, 2.6pt))
  // 绿色压力体 A_buoyancy
  draw.line(P(498, 878), P(604, 878), P(604, 930), P(572, 954), P(520, 954),
    P(498, 902), close: true, fill: green, stroke: st(red, 0.8pt))
  txt(550, 916, [$A_("buoyancy")$], size: 8pt, fill: white)
  // F_V 与 CG(A_buoyancy)
  draw.line(P(810, 785), P(810, 722), stroke: st(green, 3.0pt),
    mark: (end: "triangle", scale: 1.1, fill: green))
  txt(822, 696, [$F_V = rho g b A_("buoyancy")$], size: 13pt, anchor: "west")
  draw.line(P(793, 765), P(808, 780), stroke: st(ink, 2.0pt))
  draw.line(P(808, 765), P(793, 780), stroke: st(ink, 2.0pt))
  txt(820, 788, [$"CG"(A_("buoyancy"))$], size: 11.5pt, anchor: "west")
})
