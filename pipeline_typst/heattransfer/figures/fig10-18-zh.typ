// =====================================================================
// 图 10.18 —— 由三块平板组成的三角形封闭腔（铜板 1、不锈钢板 2/3）
// 原图：figures/fig10-18-zh.png（1207×880）
// 说明：底板 1：铜，ε1 = 0.15，T = 100°C，宽 0.5 m；
//       侧板 2：不锈钢，ε2 = 0.4，500°C，斜高 0.3 m；
//       侧板 3：ε3 = 0.5，斜高 0.4 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1207
#let H = 880
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 底板 1（水平厚板，铜） =================
  draw.line(P(215, 600), P(935, 600), stroke: st(ink, 3.2pt))
  draw.line(P(215, 612), P(935, 612), stroke: st(ink, 1.0pt))
  // 两端翘起示意
  pl(((220, 600), (250, 555)), stroke: st(ink, 1.0pt))
  pl(((930, 600), (930, 560)), stroke: st(ink, 1.0pt))
  txt(570, 650, [铜，$epsilon_1 = 0.15, T = 100°"C"$], size: 9pt)

  // ================= 右侧斜板 3 =================
  draw.line(P(770, 455), P(935, 602), stroke: st(ink, 3.2pt))
  txt(855, 445, [$epsilon_3 = 0.5$], size: 8.6pt, angle: -32deg)

  // ================= 左侧斜板 2 =================
  pl(((265, 565), (365, 395)), stroke: st(ink, 2.4pt))
  txt(335, 390, [$epsilon_2 = 0.5$], size: 8.6pt, angle: 68deg)

  // 左侧外部斜向深度线（板 2 的延长与尺寸界线）
  draw.line(P(230, 570), P(120, 330), stroke: st(ink, 1.0pt))
  draw.line(P(365, 395), P(250, 200), stroke: st(ink, 1.0pt))

  // ================= 中部文字 =================
  txt(555, 360, [不锈钢，$epsilon_2 = 0.4$], size: 10pt)
  txt(555, 430, [500°C], size: 10pt)
  txt(320, 490, [不锈钢，], size: 9pt)

  // ================= 上部与右侧尺寸线 =================
  // 0.3 m（左上斜向）
  arr((315, 190), (220, 75), t: 1.0pt, both: true, scale: 0.55)
  txt(230, 210, [0.3 m], size: 8.6pt, angle: 50deg)
  // 板 2 深度线
  draw.line(P(295, 160), P(520, 280), stroke: st(ink, 1.0pt))
  // 0.4 m（右上斜向）
  arr((760, 70), (905, 350), t: 1.0pt, both: true, scale: 0.55)
  txt(870, 220, [0.4 m], size: 8.6pt, angle: 60deg)
  // 板 3 深度线
  draw.line(P(620, 25), P(360, 240), stroke: st(ink, 1.0pt))
  draw.line(P(905, 350), P(1070, 395), stroke: st(ink, 1.0pt))

  // ================= 底部 0.5 m 尺寸线 =================
  pl(((215, 615), (215, 870)), stroke: st(ink, 1.0pt))
  pl(((930, 615), (930, 870)), stroke: st(ink, 1.0pt))
  arr((215, 850), (560, 850), t: 1.2pt, scale: 0.6)
  arr((930, 850), (650, 850), t: 1.2pt, scale: 0.6)
  txt(565, 855, [0.5 m], size: 9pt)
})
