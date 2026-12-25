// =====================================================================
// 图 10.6 —— 收缩管段（喷嘴）控制体的受力图
// 原图：figures/fig10.6.png（547×270）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 547
#let H = 270
#let k = kit(W, H, wcm: 11.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let dash-pat = (5pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 控制体与管壁（左半虚线、右半实线）
  draw.line(P(200, 100), P(300, 100), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(200, 100), P(200, 190), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(200, 190), P(300, 190), stroke: st(ink, 1.5pt, dash: dash-pat))
  draw.line(P(300, 100), P(420, 122), stroke: st(ink, 1.5pt))
  draw.line(P(300, 190), P(420, 168), stroke: st(ink, 1.5pt))
  draw.line(P(420, 122), P(420, 168), stroke: st(ink, 1.5pt))
  // 内部控制体虚线
  draw.line(P(208, 106), P(300, 106), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(208, 106), P(208, 184), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(208, 184), P(300, 184), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(300, 106), P(410, 126), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(300, 184), P(410, 164), stroke: st(ink, 1.0pt, dash: dash-pat))
  draw.line(P(410, 126), P(410, 164), stroke: st(ink, 1.0pt, dash: dash-pat))

  // 支架符号
  for (xx, yy, dir) in ((205, 98, -1), (205, 192, 1), (425, 122, -1)) {
    draw.line(P(xx, yy), P(xx, yy + 10 * dir), stroke: st(ink, 1.0pt))
    draw.line(P(xx, yy + 10 * dir), P(xx - 6, yy + 20 * dir), stroke: st(ink, 1.0pt))
    draw.line(P(xx, yy + 10 * dir), P(xx + 6, yy + 20 * dir), stroke: st(ink, 1.0pt))
    draw.circle(P(xx, yy + 24 * dir), radius: 3 * u, fill: white, stroke: st(ink, 1.0pt))
  }

  // 入口（左）与出口（右）动量箭头
  arr((20, 130), (95, 130), t: 1.4pt, scale: 0.7)
  txt(60, 158, [$rho Q v_"hose"$], size: 14pt)
  arr((115, 128), (180, 128), col: wblue, t: 1.6pt, scale: 0.7)
  txt(150, 155, [$p A_"hose"$], size: 15pt, fill: wblue)

  arr((465, 128), (535, 128), t: 1.4pt, scale: 0.7)
  txt(495, 155, [$rho Q v_N$], size: 14pt)

  // 上下 F/2 箭头（指向左，红色，带竖直连杆）
  draw.line(P(310, 100), P(310, 72), stroke: st(ink, 1.4pt))
  draw.line(P(272, 190), P(272, 215), stroke: st(ink, 1.4pt))
  arr((315, 72), (268, 72), col: red, t: 1.5pt, scale: 0.65)
  txt(305, 50, [$F\/2$], size: 14pt, fill: red)
  arr((285, 215), (238, 215), col: red, t: 1.5pt, scale: 0.65)
  txt(302, 240, [$F\/2$], size: 14pt, fill: red)

  // 喷嘴直径 d_N
  txt(378, 145, [$d_N$], size: 14pt)
  draw.line(P(410, 122), P(410, 168), stroke: st(ink, 0.9pt))
})
