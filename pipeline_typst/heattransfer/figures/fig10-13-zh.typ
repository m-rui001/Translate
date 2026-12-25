// =====================================================================
// 图 10.13 —— 两平行板间的黑体辐射与对应的辐射网络电路
// 原图：figures/fig10-13-zh.png（1595×471）
// 说明：(a) 板 1（T1）向板 2（T2）发射黑体辐射，两板间有黑体辐射交换；
//       右侧为含表面热阻与空间热阻的等效辐射网络。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1595
#let H = 471
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

// 带斜线阴影的竖直板
#let plate(x, y0, y1, dir) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(ink, 2.2pt))
  for y in range(y0, y1, step: 12) {
    pl(((x, y), (x + 14 * dir, y + 14)), stroke: st(ink, 0.9pt))
  }
}

// 电阻符号（水平折线）
#let res(x0, x1, y) = {
  draw.line(P(x0, y), P(x0 + 14, y), stroke: st(ink, 1.8pt))
  let pts = ()
  for i in range(0, 7) {
    pts.push((x0 + 14 + i * 7, y + (if calc.rem(i, 2) == 0 { -14 } else { 14 })))
  }
  pl(pts, stroke: st(ink, 1.8pt))
  draw.line(P(x0 + 63, y), P(x1, y), stroke: st(ink, 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 板 1 =================
  plate(100, 65, 375, -1)
  // 虚线面（面对板外的表面）
  pl(((112, 65), (112, 375)), stroke: st(ink, 1.0pt, dash: (7pt, 3pt)))
  txt(70, 30, [(a)], size: 7.4pt)
  // T1 引线与标注
  curve(((70, 395), (85, 410), (145, 400)), stroke: st(ink, 0.9pt))
  txt(60, 400, [$T_1$], size: 8pt)
  // 右向辐射箭头（黑体辐射）
  for yy in (140, 175) {
    arr((145, yy), (285, yy - 15), t: 1.4pt, scale: 0.55)
  }
  curve(((310, 160), (330, 155), (338, 170)), stroke: st(ink, 0.9pt))
  txt(205, 265, [黑体辐射], size: 8.4pt)

  // ================= (b) 板 2 =================
  plate(355, 65, 375, 1)
  pl(((343, 65), (343, 375)), stroke: st(ink, 1.0pt, dash: (7pt, 3pt)))
  txt(330, 30, [(b)], size: 7.4pt)
  curve(((365, 395), (385, 410), (430, 400)), stroke: st(ink, 0.9pt))
  txt(440, 400, [$T_2$], size: 8pt)

  // ================= 辐射网络电路 =================
  // 回路矩形（上边含三个串联电阻，下边含电动势）
  draw.line(P(810, 160), P(870, 160), stroke: st(ink, 2.0pt))
  res(870, 950, 160)
  draw.line(P(950, 160), P(1070, 160), stroke: st(ink, 2.0pt))
  res(1070, 1150, 160)
  draw.line(P(1150, 160), P(1290, 160), stroke: st(ink, 2.0pt))
  res(1290, 1370, 160)
  draw.line(P(1370, 160), P(1510, 160), stroke: st(ink, 2.0pt))
  // 两侧竖线与底边
  draw.line(P(810, 160), P(810, 380), stroke: st(ink, 2.0pt))
  draw.line(P(1510, 160), P(1510, 380), stroke: st(ink, 2.0pt))
  draw.line(P(810, 380), P(1110, 380), stroke: st(ink, 2.0pt))
  draw.line(P(1230, 380), P(1510, 380), stroke: st(ink, 2.0pt))
  // 电源符号（长短竖线）
  for (dx, hh) in ((0, 34), (14, 18), (28, 34), (42, 18), (56, 34), (70, 18), (84, 34)) {
    let x = 1110 + dx
    draw.line(P(x, 380 - hh), P(x, 380 + hh), stroke: st(ink, 2.0pt))
  }
  txt(1150, 425, [$e_(b 1) - e_(b 2)$], size: 8.4pt)
  // 节点 B1、B2
  draw.circle(P(990, 160), radius: 5 * u, fill: ink, stroke: none)
  txt(990, 200, [$B_1$], size: 8.4pt)
  draw.circle(P(1300, 160), radius: 5 * u, fill: ink, stroke: none)
  txt(1300, 200, [$B_2$], size: 8.4pt)

  // 电阻上方公式
  // (1-ε1)/(ε1 A1)
  draw.line(P(870, 140), P(950, 140), stroke: st(ink, 1.0pt))
  txt(910, 100, [$1 - epsilon_1$], size: 7.6pt)
  txt(910, 60, [$epsilon_1 A_1$], size: 7.6pt)
  // 1/(A1 F1-2)
  draw.line(P(1070, 140), P(1150, 140), stroke: st(ink, 1.0pt))
  txt(1110, 100, [$1$], size: 7.6pt)
  txt(1110, 60, [$A_1 F_(1-2)$], size: 7.6pt)
  // (1-ε2)/(ε2 A2)
  draw.line(P(1290, 140), P(1370, 140), stroke: st(ink, 1.0pt))
  txt(1330, 100, [$1 - epsilon_2$], size: 7.6pt)
  txt(1330, 60, [$epsilon_2 A_2$], size: 7.6pt)
})
