// =====================================================================
// 图 9.6 —— 饱和液体与过冷液体中气泡的生长、脱离
// 原图：figures/fig09-06.png（1973×673）
// 说明：左侧 A 为饱和液体中气泡生长脱离；右侧 B 为过冷液体中气泡生长。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1973
#let H = 673
#let wcm = 16.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.0pt, lang: "zh", region: "cn")

// 加热壁面（水平线 + 下方斜线阴影）
#let wall(x0, x1, y) = {
  pl(((x0, y), (x1, y)), stroke: st(ink, 1.0pt))
  for x in range(x0 + 6, x1, step: 13) {
    pl(((x, y), (x + 7, y + 12)), stroke: st(ink, 0.55pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A：饱和液体 =================
  wall(30, 570, 415)

  // 壁面上生长的气泡（半球）
  draw.arc(P(205, 415), start: 0deg, stop: 180deg, radius: 58 * u, stroke: st(ink, 1.0pt))
  // 气泡内部点状
  for i in range(0, 8) {
    draw.circle(P(180 + 18 * calc.rem(i, 3), 395 + 14 * calc.quo(i, 3)), radius: 0.7pt, fill: ink, stroke: none)
  }
  // 气泡周围上升的热流箭头（翼形曲线）
  arr((160, 400), (155, 340), t: 0.8pt)
  arr((205, 355), (205, 300), t: 0.8pt)
  arr((250, 400), (262, 340), t: 0.8pt)
  // 壁面附近向上运动的流向线
  curve(((70, 350), (95, 250), (140, 170)), stroke: st(ink, 0.7pt))
  curve(((100, 380), (120, 300), (170, 240)), stroke: st(ink, 0.7pt))
  curve(((535, 380), (515, 300), (470, 220), (420, 170)), stroke: st(ink, 0.7pt))
  curve(((500, 350), (470, 270), (430, 230)), stroke: st(ink, 0.7pt))
  // 上方脱离的气泡（顶部被裁切）
  draw.arc(P(280, 105), start: 180deg, stop: 360deg, radius: 95 * u, stroke: st(ink, 1.0pt))
  // 主气泡上升箭头
  arr((280, 300), (280, 150), t: 0.9pt)
  arr((320, 310), (320, 175), t: 0.9pt)

  // ================= B：过冷液体 =================
  wall(590, 1900, 415)

  // 中间长大的气泡（从壁面凸起）
  draw.arc(P(780, 345), start: 0deg, stop: 180deg, radius: 88 * u, stroke: st(ink, 1.0pt))
  pl(((692, 345), (868, 345)), stroke: st(ink, 0.9pt))
  // 内部散点
  for i in range(0, 10) {
    draw.circle(P(720 + 25 * calc.rem(i, 5), 305 + 14 * calc.quo(i, 5)), radius: 0.8pt, fill: ink, stroke: none)
  }
  // 气泡底部进入壁面的箭头
  arr((780, 420), (780, 350), t: 0.8pt)
  arr((745, 425), (765, 360), t: 0.8pt)
  arr((815, 425), (795, 360), t: 0.8pt)
  // 两侧冷液流线
  curve(((595, 330), (625, 300), (690, 350)), stroke: st(ink, 0.7pt))
  curve(((600, 370), (630, 340), (685, 390)), stroke: st(ink, 0.7pt))
  curve(((960, 340), (900, 330), (860, 360)), stroke: st(ink, 0.7pt))
  // 上升流箭头
  arr((760, 250), (760, 100), t: 0.8pt)
  curve(((620, 220), (660, 100), (720, 100)), stroke: st(ink, 0.7pt))

  // 右侧较扁的气泡
  draw.arc(P(1395, 375), start: 0deg, stop: 180deg, radius: 72 * u, stroke: st(ink, 1.0pt))
  pl(((1323, 375), (1467, 375)), stroke: st(ink, 0.9pt))
  for i in range(0, 8) {
    draw.circle(P(1350 + 24 * calc.rem(i, 4), 350 + 12 * calc.quo(i, 4)), radius: 0.7pt, fill: ink, stroke: none)
  }
  // 顶部冷凝箭头（指向气泡顶部，表示蒸气冷凝）
  arr((1350, 285), (1380, 340), t: 0.7pt)
  arr((1435, 285), (1408, 340), t: 0.7pt)
  curve(((1310, 310), (1300, 340), (1325, 360)), stroke: st(ink, 0.7pt))
  curve(((1480, 310), (1495, 340), (1465, 360)), stroke: st(ink, 0.7pt))
  // 附近上升流
  arr((1260, 395), (1250, 330), t: 0.7pt)
  arr((1530, 395), (1555, 330), t: 0.7pt)

  // ================= 图注 =================
  txt(30, 468, [饱和液体中气泡的长大与脱离。], size: 5.6pt, anchor: "west")
  txt(62, 500, [气泡长大，从周缘过热液体], size: 5.2pt, anchor: "west")
  txt(62, 528, [吸热；脱离时], size: 5.2pt, anchor: "west")
  txt(1140, 468, [过冷液体中气泡的长大。], size: 5.6pt, anchor: "west")
  txt(1170, 500, [当气泡伸入冷液体时，], size: 5.2pt, anchor: "west")
  txt(1170, 528, [顶部蒸汽可凝结，同时], size: 5.2pt, anchor: "west")
})
