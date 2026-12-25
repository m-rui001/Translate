// =====================================================================
// 图 10.15 —— 三表面系统的辐射网络：表面 3 参与换热 vs 表面 3 绝热
// 原图：figures/fig10-15-zh.png（1760×1064）
// 说明：左：表面(3)向表面(1)、(2)传递净热量时的电路；
//       右：表面(3)绝热时的电路（B3 节点分支断开）；
//       右下为典型三体构型示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1760
#let H = 1064
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

// 水平电阻
#let hres(x0, x1, y) = {
  draw.line(P(x0, y), P(x0 + 18, y), stroke: st(ink, 2.0pt))
  let pts = ()
  for i in range(0, 6) {
    pts.push((x0 + 18 + i * 9, y + (if calc.rem(i, 2) == 0 { -14 } else { 14 })))
  }
  pl(pts, stroke: st(ink, 2.0pt))
  draw.line(P(x0 + 63, y), P(x1, y), stroke: st(ink, 2.0pt))
}
// 倾斜电阻（沿两点连线）
#let dres(a, b) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let ll = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / ll
  let uy = dy / ll
  let nx = -uy
  let ny = ux
  let s0 = (a.at(0) + ux * 30, a.at(1) + uy * 30)
  let s1 = (b.at(0) - ux * 30, b.at(1) - uy * 30)
  let pts = ()
  pts.push(s0)
  for i in range(0, 6) {
    let t = (i + 0.5) / 6
    let amp = if calc.rem(i, 2) == 0 { -13 } else { 13 }
    pts.push((s0.at(0) + (s1.at(0) - s0.at(0)) * t + nx * amp,
      s0.at(1) + (s1.at(1) - s0.at(1)) * t + ny * amp))
  }
  pts.push(s1)
  pl(pts, stroke: st(ink, 2.0pt))
}
// 节点
#let node(x, y, lab, labpos: "below") = {
  draw.circle(P(x, y), radius: 6 * u, fill: ink, stroke: none)
  if labpos == "below" { txt(x, y + 28, lab, size: 9pt) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：表面 3 参与换热的电路 =================
  let yt = 155.0
  let yb = 460.0
  // 顶部节点与电阻
  hres(90, 230, yt)
  hres(290, 600, yt)
  hres(660, 800, yt)
  draw.circle(P(60, yt), radius: 6 * u, fill: ink, stroke: none)
  txt(60, yt + 35, [$e_(b 1)$], size: 9pt)
  node(260, yt, [$B_1$])
  node(630, yt, [$B_2$])
  draw.circle(P(830, yt), radius: 6 * u, fill: ink, stroke: none)
  txt(830, yt + 35, [$e_(b 2)$], size: 9pt)
  // 三角支路到 B3
  dres((280, yt), (425, 420))
  dres((610, yt), (475, 420))
  node(450, 445, [$B_3$], labpos: "right")
  txt(475, 475, [$B_3$], size: 9pt)
  // B3 向下到 eb3
  draw.line(P(450, 455), P(450, 520), stroke: st(ink, 2.0pt))
  hres(450, 450, 520)
  // 竖直电阻
  draw.line(P(450, 450), P(450, 490), stroke: st(ink, 2.0pt))
  let vpts = ()
  for i in range(0, 6) {
    vpts.push((450 + (if calc.rem(i, 2) == 0 { -14 } else { 14 }), 490 + i * 9))
  }
  pl(vpts, stroke: st(ink, 2.0pt))
  draw.line(P(450, 544), P(450, 575), stroke: st(ink, 2.0pt))
  draw.circle(P(450, 595), radius: 6 * u, fill: ink, stroke: none)
  txt(450, 630, [$e_(b 3)$], size: 9pt)

  // 电阻公式
  txt(160, 55, [$1 - epsilon_1$], size: 8pt)
  txt(160, 95, [$epsilon_1 A_1$], size: 8pt)
  draw.line(P(130, 108), P(200, 108), stroke: st(ink, 0.8pt))
  txt(440, 55, [$1$], size: 8pt)
  txt(440, 95, [$A_1 F_(1-2)$], size: 8pt)
  draw.line(P(410, 108), P(480, 108), stroke: st(ink, 0.8pt))
  txt(730, 55, [$1 - epsilon_2$], size: 8pt)
  txt(730, 95, [$epsilon_2 A_2$], size: 8pt)
  draw.line(P(700, 108), P(765, 108), stroke: st(ink, 0.8pt))
  // 斜支路标注
  txt(260, 310, [$1$], size: 8pt)
  txt(260, 345, [$A_1 F_(1-3)$], size: 8pt)
  draw.line(P(230, 360), P(300, 360), stroke: st(ink, 0.8pt))
  txt(590, 310, [$1$], size: 8pt)
  txt(590, 345, [$A_2 F_(2-3)$], size: 8pt)
  draw.line(P(560, 360), P(630, 360), stroke: st(ink, 0.8pt))
  // B3 支路标注
  txt(385, 525, [$1 - epsilon_3$], size: 8pt)
  txt(390, 562, [$epsilon_3 A_3$], size: 8pt)
  draw.line(P(355, 575), P(425, 575), stroke: st(ink, 0.8pt))

  // 左图说明
  txt(330, 725, [表面(3)向表面(1)、(2)], size: 9pt)
  txt(330, 780, [传递净热量时的电路], size: 9pt)
  txt(210, 890, [注意：……等], size: 9pt)
  txt(255, 940, [$A_1 F_(1-2), A_2 F_(2-1)$], size: 8pt)

  // ================= 右：表面 3 绝热时的电路 =================
  let dx = 650.0
  hres(90 + dx, 230 + dx, yt)
  hres(290 + dx, 600 + dx, yt)
  hres(660 + dx, 800 + dx, yt)
  draw.circle(P(60 + dx, yt), radius: 6 * u, fill: ink, stroke: none)
  txt(60 + dx, yt + 35, [$e_(b 1)$], size: 9pt)
  node(260 + dx, yt, [$B_1$])
  node(630 + dx, yt, [$B_2$])
  draw.circle(P(830 + dx, yt), radius: 6 * u, fill: ink, stroke: none)
  txt(830 + dx, yt + 35, [$e_(b 2)$], size: 9pt)
  dres((280 + dx, yt), (425 + dx, 455))
  dres((610 + dx, yt), (475 + dx, 455))
  draw.circle(P(450 + dx, 478), radius: 6 * u, fill: ink, stroke: none)
  txt(450 + dx, 508, [$B_3$], size: 9pt)

  txt(160 + dx, 55, [$1 - epsilon_1$], size: 8pt)
  txt(160 + dx, 95, [$epsilon_1 A_1$], size: 8pt)
  draw.line(P(130 + dx, 108), P(200 + dx, 108), stroke: st(ink, 0.8pt))
  txt(440 + dx, 55, [$1$], size: 8pt)
  txt(440 + dx, 95, [$A_1 F_(1-2)$], size: 8pt)
  draw.line(P(410 + dx, 108), P(480 + dx, 108), stroke: st(ink, 0.8pt))
  txt(730 + dx, 55, [$1 - epsilon_2$], size: 8pt)
  txt(730 + dx, 95, [$epsilon_2 A_2$], size: 8pt)
  draw.line(P(700 + dx, 108), P(765 + dx, 108), stroke: st(ink, 0.8pt))
  txt(260 + dx, 320, [$1$], size: 8pt)
  txt(260 + dx, 355, [$A_1 F_(1-3)$], size: 8pt)
  draw.line(P(230 + dx, 370), P(300 + dx, 370), stroke: st(ink, 0.8pt))
  txt(590 + dx, 320, [$1$], size: 8pt)
  txt(590 + dx, 355, [$A_2 F_(2-3)$], size: 8pt)
  draw.line(P(560 + dx, 370), P(630 + dx, 370), stroke: st(ink, 0.8pt))
  txt(1190, 505, [表面(3)绝热时的电路], size: 9pt)

  // ================= 右下：典型三体构型 =================
  draw.circle(P(1250, 790), radius: 195 * u, stroke: st(ink, 2.0pt))
  // 上方表面 1
  rect(1120, 680, 1370, 705, fill: white, stroke: st(ink, 1.2pt))
  for i in range(0, 12) {
    pl(((1130 + i * 20, 680), (1144 + i * 20, 670)), stroke: st(ink, 0.9pt))
  }
  // 下方表面 2
  rect(1120, 870, 1370, 895, fill: white, stroke: st(ink, 1.2pt))
  for i in range(0, 12) {
    pl(((1130 + i * 20, 895), (1144 + i * 20, 905)), stroke: st(ink, 0.9pt))
  }
  txt(1240, 665, [1], size: 8.5pt)
  txt(1240, 925, [2], size: 8.5pt)
  txt(1255, 935, [3], size: 8.5pt)
  // 3 的引线（指向圆周）
  pl(((1055, 890), (1085, 885), (1105, 870)), stroke: st(ink, 1.0pt))
  txt(1030, 900, [3], size: 9pt)
  txt(1470, 790, [典型三体构型], size: 9pt)
})
