// =====================================================================
// 图 11.13 —— 薄液膜内的双向扩散：m1、m2 分布与 n2、V、j2、j1 通量
// 原图：figures/fig11-13.png（1521×456）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1521
#let H = 456
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((170, 370), (170, 30), t: 2.0pt, scale: 0.65)
  txt(150, 35, [$x$], size: 8pt)
  txt(100, 140, [$x = L$], size: 8pt)
  txt(100, 355, [$x = 0$], size: 8pt)

  // ================= 上下壁面（带斜线阴影） =================
  draw.line(P(170, 160), P(1440, 160), stroke: st(ink, 3.4pt))
  draw.line(P(170, 335), P(1440, 335), stroke: st(ink, 3.4pt))
  for i in range(0, 50) {
    let xx = 200 + i * 25
    pl(((xx, 160), (xx + 12, 148)), stroke: st(ink, 1.0pt))
    pl(((xx, 335), (xx + 12, 347)), stroke: st(ink, 1.0pt))
  }
  // 界面 s/e 线（虚线）
  draw.line(P(310, 178), P(800, 178), stroke: st(ink, 1.6pt, dash: (12pt, 8pt)))
  draw.line(P(310, 315), P(840, 315), stroke: st(ink, 1.6pt, dash: (12pt, 8pt)))
  txt(290, 178, [$e$], size: 7pt)
  txt(805, 178, [$e$], size: 7pt)
  txt(285, 315, [$s$], size: 7pt)
  txt(845, 315, [$s$], size: 7pt)

  // ================= 两条交叉曲线 m1、m2 =================
  // m1：从 (360,330) 上升到 (605,178) 的弧线（向右凹）
  let m1 = ()
  let m2 = ()
  for i in range(0, 26) {
    let t = i / 25
    let xx = 360 + t * 245
    m1.push((xx, 330 - 152 * calc.pow(t, 1.6)))
    m2.push((xx, 330 - 152 * calc.pow(1 - (1 - t), 0.55)))
  }
  curve(m1, stroke: st(red, 2.6pt))
  curve(m2, stroke: st(red, 2.6pt))
  draw.circle(P(360, 330), radius: 5 * u, fill: red, stroke: none)
  draw.circle(P(605, 178), radius: 5 * u, fill: red, stroke: none)
  draw.circle(P(360, 335), radius: 4 * u, fill: red, stroke: none)
  draw.circle(P(605, 335), radius: 4 * u, fill: red, stroke: none)
  txt(330, 255, [$m_1$], size: 9pt)
  txt(605, 260, [$m_2$], size: 9pt)

  // ================= 右侧通量箭头 =================
  arr((930, 195), (930, 310), t: 1.8pt, scale: 0.6)
  txt(895, 245, [$n_2$], size: 8.5pt)
  arr((1010, 215), (1010, 310), t: 1.8pt, scale: 0.6)
  txt(985, 245, [$V$], size: 8.5pt)
  arr((1190, 215), (1190, 310), t: 1.8pt, scale: 0.6)
  txt(1135, 245, [$j_2$], size: 8.5pt)
  arr((1280, 195), (1280, 310), t: 1.8pt, scale: 0.6)
  txt(1300, 245, [$j_1$], size: 8.5pt)
  arr((1100, 210), (1100, 285), t: 1.4pt, scale: 0.55)
  txt(1110, 200, [$j_2$], size: 6pt)
  txt(1390, 240, [$n_1 = 0$], size: 8.5pt)
})
