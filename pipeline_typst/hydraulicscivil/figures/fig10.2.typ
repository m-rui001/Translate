// =====================================================================
// 图 10.2 —— 运动控制体（闸门/孔口出流）的受力与动量示意
// 原图：figures/fig10.2.png（809×500）
// 左侧为上游静水压力分布，右侧为下游静水压力分布；
// 红色闸板受外力 F_H，底部受支撑力 F_V，流体受重力 F_G。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 809
#let H = 500
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 底部地面（带斜线阴影）
  draw.line(P(20, 385), P(790, 385), stroke: st(ink, 1.2pt))
  for x in range(30, 780, step: 14) {
    draw.line(P(x, 385), P(x + 6, 400), stroke: st(ink, 0.7pt))
  }
  draw.line(P(20, 400), P(790, 400), stroke: st(ink, 1.0pt))

  // 红色闸板与两枚滚轮
  rect(115, 65, 388, 85, fill: red, stroke: none)
  draw.circle(P(168, 75), radius: 17 * u, fill: ink, stroke: none)
  draw.circle(P(345, 75), radius: 17 * u, fill: ink, stroke: none)

  // 竖直闸门/挡板
  rect(402, 48, 410, 295, fill: white, stroke: st(ink, 1.0pt))
  draw.line(P(404, 0), P(404, 48), stroke: st(ink, 1.0pt))

  // 外力 F_H（向左）
  arr((400, 45), (312, 45), t: 1.2pt, scale: 0.7)
  txt(302, 30, [$F_H$], size: 13pt)

  // 上游水面与静水压强三角形
  draw.line(P(25, 155), P(402, 155), stroke: st(wblue, 1.1pt))
  // 水面符号
  pl(((30, 145), (40, 155), (50, 145)), stroke: st(wblue, 1.0pt), close: true)
  draw.line(P(30, 160), P(50, 160), stroke: st(wblue, 0.8pt))
  draw.line(P(34, 164), P(46, 164), stroke: st(wblue, 0.8pt))
  // 压强分布三角形
  pl(((185, 155), (185, 380), (80, 380)), stroke: st(wblue, 1.1pt), close: true)
  // 三角形内水平压力箭头
  for yy in (205, 245, 285, 325) {
    let xl = 185 - (yy - 155) * (105 / 225)
    arr((xl + 4, yy), (182, yy), col: wblue, t: 0.9pt, scale: 0.5)
  }
  txt(82, 222, [$1\/2 rho g y_1^2 b$], size: 13pt, fill: wblue)

  // 下游水面、静水压强小三角形与流速
  draw.line(P(455, 330), P(770, 330), stroke: st(wblue, 1.1pt))
  pl(((700, 320), (710, 330), (720, 320)), stroke: st(wblue, 1.0pt), close: true)
  draw.line(P(700, 335), P(720, 335), stroke: st(wblue, 0.8pt))
  draw.line(P(704, 339), P(716, 339), stroke: st(wblue, 0.8pt))
  // 射流下缘曲线
  draw.catmull(
    P(410, 295), P(430, 315), P(455, 327), P(490, 330), P(560, 330),
    stroke: st(wblue, 1.1pt),
  )
  // 下游压强三角形
  pl(((635, 330), (635, 385), (660, 385)), stroke: st(wblue, 1.1pt), close: true)
  txt(670, 352, [$1\/2 rho g y_r^2 b$], size: 13pt, fill: wblue, anchor: "west")
  // 下游动量箭头（向左）
  arr((635, 352), (568, 352), t: 1.1pt, scale: 0.65)
  txt(560, 344, [$rho Q v_r$], size: 13pt, anchor: "east")

  // 入口动量箭头（向右）与重力 F_G（向下）、支撑力 F_V（向上）
  arr((262, 280), (332, 280), t: 1.1pt, scale: 0.65)
  txt(268, 270, [$rho Q v_1$], size: 13pt, anchor: "east")
  arr((366, 300), (366, 358), t: 1.1pt, scale: 0.65)
  txt(382, 334, [$F_G$], size: 13pt, anchor: "west")
  arr((366, 470), (366, 406), t: 1.1pt, scale: 0.65)
  txt(382, 452, [$F_V$], size: 13pt, anchor: "west")
})
