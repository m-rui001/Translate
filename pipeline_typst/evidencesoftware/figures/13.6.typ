// =====================================================================
// 图 13.6 —— 内存表实验的三因子及基准测试结果的立方图
// 原图：figures/13.6.png（760×1931，图位于页面下方 1390–1910 处）
// 橙/灰连线为立方体 12 条棱；白圈内蓝色数字为基准测试结果，
// 外侧黑字为三个因子（操作、大小、结合性）及其水平。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 520
#let oy = 1390
#let wcm = 10.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, circle, txt, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let orange = rgb("#c07850")
  let gray = rgb("#707070")
  let blue = rgb("#2020c0")
  // 八个顶点（已减去 oy=1390）
  let A = (170, 160)
  let B = (302, 92)
  let C = (425, 200)
  let D = (576, 76)
  let E = (314, 346)
  let F = (176, 440)
  let G = (431, 444)
  let Hh = (581, 346)
  let segs = (
    (A, B, orange), (B, D, orange), (D, C, orange), (C, A, orange),
    (A, F, orange), (B, E, gray), (C, G, orange), (D, Hh, orange),
    (E, F, gray), (F, G, orange), (G, Hh, orange), (Hh, E, gray),
  )
  for (p, q, col) in segs {
    line((p, q), c: col, w: 5.0)
  }
  let nodes = (
    (A, "5.1"), (B, "8.9"), (C, "36.8"), (D, "49"),
    (E, "15.4"), (F, "13.9"), (G, "55.2"), (Hh, "66.4"),
  )
  for (p, val) in nodes {
    circle(p.at(0), p.at(1), 27, fill: white, c: ink, w: 3.2)
    txt(p.at(0), p.at(1), val, px: 22, c: blue)
  }
  // 因子与水平标注
  txt(140, 160, [pc], px: 32, anchor: "east")
  txt(78, 290, [映射], px: 32)
  txt(128, 440, [操作], px: 32, anchor: "east")
  txt(150, 482, [32], px: 32)
  txt(340, 475, [大小], px: 32)
  txt(432, 482, [1000], px: 32)
  txt(628, 344, [8], px: 32)
  txt(630, 400, [结合性], px: 32)
  txt(472, 398, [1], px: 32)
})
