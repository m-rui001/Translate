// =====================================================================
// 图 11.21 —— 热气流掠过多孔壁面（发汗冷却）时的边界层与通量平衡
// 原图：figures/fig11-21.png（1297×918）
// 说明：e 为边界层外缘、s 为壁面、u 为多孔壁内侧、r 为冷却剂储槽；
//       标注 q_s、q_u、q_r ≈ 0 以及 (nh)_i,s、(nh)_i,u、(nh)_i,r。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1297
#let H = 918
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部热气流 =================
  txt(480, 60, [热气流], size: 12pt)
  arr((230, 105), (655, 105), t: 4.6pt, scale: 1.0)

  // ================= 四条水平参考面 =================
  // e 面
  draw.line(P(78, 152), P(1280, 152), stroke: st(ink, 2.4pt, dash: (22pt, 12pt)))
  txt(75, 145, [$e$], size: 11pt)
  txt(1255, 145, [$e$], size: 11pt)
  txt(1010, 108, [$T_e$], size: 12pt)
  // s 面
  draw.line(P(78, 485), P(1280, 485), stroke: st(ink, 2.4pt, dash: (22pt, 12pt)))
  txt(80, 478, [$s$], size: 11pt)
  txt(1255, 478, [$s$], size: 11pt)
  txt(1010, 448, [$T_s$], size: 12pt)
  // 多孔壁（粗线 + 斜线）
  draw.line(P(78, 535), P(1180, 535), stroke: st(ink, 5.0pt))
  for i in range(0, 46) {
    let xx = 150 + i * 22
    pl(((xx, 540), (xx + 16, 560)), stroke: st(ink, 1.2pt))
  }
  // u 面
  draw.line(P(78, 565), P(1280, 565), stroke: st(ink, 2.4pt, dash: (22pt, 12pt)))
  txt(80, 560, [$u$], size: 11pt)
  txt(1255, 560, [$u$], size: 11pt)
  // r 面
  draw.line(P(78, 840), P(1280, 840), stroke: st(ink, 2.4pt, dash: (22pt, 12pt)))
  txt(80, 835, [$r$], size: 11pt)
  txt(1255, 835, [$r$], size: 11pt)
  txt(800, 880, [$T_r$], size: 12pt)

  // 多孔壁文字
  txt(880, 640, [（多孔], size: 10pt)
  txt(890, 680, [壁）], size: 10pt)

  // ================= 通量箭头 =================
  // (nh)_i,s 向上
  arr((190, 490), (190, 290), t: 2.6pt, scale: 0.75)
  txt(230, 405, [$(n h)_(i,s)$], size: 10pt)
  // q_s 向下
  arr((535, 345), (535, 480), t: 2.6pt, scale: 0.75)
  txt(560, 370, [$q_s$], size: 10pt)
  // (nh)_i,u 向上
  arr((195, 735), (195, 590), t: 2.6pt, scale: 0.75)
  txt(235, 650, [$(n h)_(i,u)$], size: 10pt)
  // q_u 向下
  arr((535, 580), (535, 760), t: 2.6pt, scale: 0.75)
  txt(560, 650, [$q_u$], size: 10pt)
  // (nh)_i,r 向上
  arr((195, 995), (195, 810), t: 2.6pt, scale: 0.75)
  txt(235, 885, [$(n h)_(i,r)$], size: 10pt)
  // q_r ≅ 0 向下
  arr((530, 850), (530, 915), t: 2.6pt, scale: 0.75)
  txt(550, 890, [$q_r tilde.eq 0$], size: 10pt)

  // 冷却剂储槽
  txt(480, 1000, [冷却剂储槽], size: 12pt)
})
