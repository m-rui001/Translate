// =====================================================================
// 图 2.3 —— CAD 模型（球铰支座，灰色渲染）
// 原图：figures/fig2.3.jpg（376×441）
// 结构：灰色球头（顶部大开口、侧壁圆环槽）；下方锥台立柱连接方形
//       底板；底板上有矩形框与两侧圆柱销；整体为灰色金属渲染，矢量
//       以灰阶渐变面近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 376
#let H = 441
#let kit = kit(W, H, wcm: 9.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let g1 = rgb("#8a8a8a")
#let g2 = rgb("#5a5a5a")
#let g3 = rgb("#b0b0b0")
#let g4 = rgb("#d0d0d0")
#let g5 = rgb("#6e6e6e")
#let g6 = rgb("#4a4a4a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 底板（方形框架）=================
  // 底板顶面（轴测平行四边形）
  pl(((24, 300), (176, 268), (344, 316), (196, 360)), close: true, fill: g1, stroke: 0.7pt + g2)
  // 增强斜边（前端）
  pl(((24, 300), (196, 360), (196, 392), (24, 330)), close: true, fill: g1, stroke: 0.7pt + g2)
  pl(((196, 360), (344, 316), (344, 350), (196, 392)), close: true, fill: g5, stroke: 0.7pt + g2)
  // 底板下方支撑框（空心矩形）
  pl(((34, 330), (140, 360), (140, 392), (34, 362)), close: true, fill: g3, stroke: 0.6pt + g2)
  pl(((56, 340), (110, 354), (110, 372), (56, 358)), close: true, fill: white, stroke: 0.5pt + g2)
  // 右侧支撑框
  pl(((232, 360), (330, 336), (330, 362), (232, 388)), close: true, fill: g3, stroke: 0.6pt + g2)
  pl(((250, 362), (312, 346), (312, 360), (250, 376)), close: true, fill: white, stroke: 0.5pt + g2)
  // 中空（方框内空腔）
  pl(((150, 312), (220, 300), (280, 316), (210, 336)), close: true, fill: g3, stroke: 0.6pt + g2)
  pl(((168, 314), (220, 306), (262, 318), (212, 330)), close: true, fill: g4, stroke: 0.5pt + g2)

  // ================= 两侧圆柱销 =================
  // 左销
  draw.rect(P(36, 258), P(52, 286), fill: g3, stroke: 0.6pt + g2)
  ell(52, 272, 12, 16, fill: g4, stroke: 0.6pt + g2)
  ell(52, 272, 7, 10, fill: g1, stroke: 0.5pt + g2)
  // 右销
  draw.rect(P(290, 274), P(330, 292), fill: g3, stroke: 0.6pt + g2)
  ell(330, 283, 9, 12, fill: g4, stroke: 0.6pt + g2)
  ell(330, 283, 5, 7, fill: g1, stroke: 0.5pt + g2)

  // ================= 锥台立柱 =================
  // 锥台前面（灰渐变近似）
  pl(((124, 212), (236, 186), (262, 292), (172, 334)), close: true, fill: g5, stroke: 0.7pt + g2)
  // 锥台亮面（左）
  pl(((124, 212), (150, 204), (196, 290), (172, 334)), close: true, fill: g3, stroke: 0.5pt + g2)
  // 底部圆角过渡
  ell(206, 300, 62, 30, fill: g1, stroke: 0.7pt + g2)

  // ================= 球头 =================
  // 球体主体
  ell(178, 128, 112, 108, fill: g1, stroke: 0.8pt + g2)
  // 球体中央大圆孔（朝右上）：外圈灰边
  ell(206, 108, 96, 88, fill: g2, stroke: 0.8pt + g6)
  // 内壁（深灰到浅灰渐变用两圈）
  ell(212, 112, 84, 78, fill: g5, stroke: 0.6pt + g6)
  ell(222, 120, 70, 66, fill: g1, stroke: 0.6pt + g6)
  // 孔底（最深处，浅灰）
  ell(242, 140, 46, 42, fill: g3, stroke: 0.6pt + g6)
  // 球底（下缘）圆环
  ell(178, 206, 72, 20, fill: g5, stroke: 0.6pt + g2)
  // 球体高光
  ell(108, 96, 28, 34, fill: g4, stroke: none)
  // 球体左缘投影
  pl(((66, 128), (74, 170), (94, 198), (120, 216), (112, 190), (98, 160), (92, 126)), close: true, fill: g5, stroke: none)
  // 孔的边缘高光线
  draw.arc(P(206, 108), start: 200deg, stop: 340deg, radius: 88 * u, stroke: st(g4, 1.4pt))
})
