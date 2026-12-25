// =====================================================================
// 图 5.7 —— 收缩控制体上的受力（压力 p、速度 u、法向 n、F_R、F_G）
// 原图：figures/fig5.7.png（837×439）
// 实线为控制体边界，紧贴的虚线为变形后边界；四角剪刀表示截取断面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 837
#let H = 439
#let k = kit(W, H, wcm: 13.5)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dashl = (6pt, 4pt)

#let top = ((196, 77), (230, 79), (270, 84), (310, 90), (350, 102), (390, 115),
  (430, 126), (470, 139), (510, 152), (550, 160), (590, 164), (630, 166), (650, 167))
#let bot = ((196, 347), (230, 345), (270, 340), (310, 334), (350, 322), (390, 309),
  (430, 298), (470, 285), (510, 272), (550, 264), (590, 260), (630, 258), (650, 257))

// 剪刀符号（简化：两片交叉刀刃 + 两个指环）
#let scissors(x, y, ang: 0deg) = {
  let c = calc.cos(ang)
  let s = calc.sin(ang)
  let T(dx, dy) = (x + dx * c - dy * s, y + dx * s + dy * c)
  for sg in (-1, 1) {
    draw.line(P(T(sg * -14, 0).at(0), T(sg * -14, 0).at(1)),
      P(T(sg * 8, sg * 4).at(0), T(8, sg * 4).at(1)), stroke: st(ink, 1.2pt))
    let r = T(-17, sg * 5)
    draw.circle(P(r.at(0), r.at(1)), radius: 5 * u, stroke: st(ink, 1.2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 控制体边界
  draw.line(P(196, 77), P(196, 347), stroke: st(ink, 1.8pt, dash: dashl))
  draw.line(P(650, 167), P(650, 257), stroke: st(ink, 1.8pt, dash: dashl))
  curve(top, stroke: st(ink, 2.4pt))
  curve(bot, stroke: st(ink, 2.4pt))
  // 变形后边界（虚线，紧贴实线内侧）
  curve(top.map(p => (p.at(0), p.at(1) + 6)), stroke: st(ink, 1.4pt, dash: dashl))
  curve(bot.map(p => (p.at(0), p.at(1) - 6)), stroke: st(ink, 1.4pt, dash: dashl))

  // 四角剪刀
  scissors(230, 42, ang: 90deg)
  scissors(162, 86, ang: 0deg)
  scissors(778, 100, ang: 90deg)
  scissors(162, 348, ang: 0deg)

  // 左端：u_l、p_l、n
  let y = 207
  draw.line(P(0, y), P(62, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(30, 178, [$u#sub[l]$], size: 15pt)
  draw.line(P(72, y), P(136, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(100, 178, [$p#sub[l]$], size: 15pt)
  draw.line(P(194, y), P(128, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(160, 178, [$arrow(n)$], size: 15pt)

  // 中部 x
  draw.line(P(390, y), P(470, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(424, 178, [$x$], size: 15pt)

  // 右端：n、p_r、u_r
  draw.line(P(652, y), P(704, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(676, 178, [$arrow(n)$], size: 15pt)
  draw.line(P(756, y), P(700, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(730, 178, [$p#sub[r]$], size: 15pt)
  draw.line(P(790, y), P(836, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 0.95, fill: ink))
  txt(816, 178, [$u#sub[r]$], size: 15pt)

  // 顶部水平力 F_R（向左）
  draw.line(P(560, 35), P(460, 35), stroke: st(ink, 1.9pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(515, 16, [$F#sub[R]$], size: 15pt)

  // 底部重力 F_G（向下）
  draw.line(P(500, 345), P(500, 412), stroke: st(ink, 1.9pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(535, 360, [$F#sub[G]$], size: 15pt)
})
