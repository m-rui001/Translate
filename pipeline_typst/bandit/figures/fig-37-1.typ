// =====================================================================
// 图 37.1 —— 垃圾邮件过滤是部分监控潜在应用的一个例子
// 原图：figures/fig-37-1.png（416×287）
// 一罐打开的 SPAM 午餐肉，罐口探出一只海龟（名叫 Spam），罐盖掀在左侧。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 416
#let H = 287
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 罐盖（左侧掀起）----
  draw.catmull(P(22, 96), P(30, 40), P(70, 18), P(130, 20), P(156, 52), P(154, 88), stroke: st(ink, 3pt), fill: luma(200), close: true)
  draw.catmull(P(40, 70), P(72, 56), P(118, 62), P(128, 94), P(112, 120), P(84, 112), stroke: st(ink, 2.6pt))
  draw.line(P(60, 96), P(76, 110), P(66, 124), stroke: st(ink, 2.6pt))

  // ---- 罐体 ----
  draw.line(P(140, 88), P(348, 88), P(342, 262), P(146, 262), fill: luma(235), stroke: st(ink, 3pt), close: true)
  // 罐口（椭圆）与深色内壁
  draw.catmull(P(142, 88), P(160, 62), P(244, 56), P(348, 66), P(352, 88), P(330, 106), P(244, 112), P(160, 106), stroke: st(ink, 3pt), fill: luma(80), close: true)
  draw.catmull(P(162, 86), P(200, 74), P(260, 72), P(320, 80), stroke: st(luma(160), 2pt))

  // ---- 海龟（Spam）----
  // 颈与头（自罐口伸出，朝右上）
  draw.line(P(256, 120), P(292, 92), P(326, 62), P(352, 44), P(364, 58), P(340, 84), P(306, 112), P(280, 136), fill: luma(210), stroke: st(ink, 3pt), close: true)
  draw.circle(P(356, 50), radius: 9 * u, fill: white, stroke: st(ink, 2.4pt))
  draw.circle(P(358, 48), radius: 3 * u, fill: ink, stroke: none)
  // 前肢（搭在罐沿）
  draw.line(P(272, 128), P(254, 172), P(268, 176), P(288, 138), fill: luma(200), stroke: st(ink, 2.6pt), close: true)
  // 龟壳纹理
  for (x, y) in ((276, 108), (296, 92), (318, 74)) {
    draw.line(P(x - 8, y + 4), P(x + 6, y - 6), stroke: st(ink, 1.8pt))
  }

  // ---- 罐身标签：SPAM ----
  txt(244, 152, [SPAM], size: 34pt, weight: "bold", fill: luma(60))
  // 三明治图案
  draw.catmull(P(168, 196), P(244, 186), P(326, 194), P(320, 208), P(240, 214), P(170, 210), fill: luma(215), stroke: st(ink, 2.4pt), close: true)
  for i in range(10) {
    draw.circle(P(188 + i * 13, 198 + (if calc.rem(i, 2) == 0 { 2 } else { 8 })), radius: 2 * u, fill: white, stroke: st(ink, 1pt))
  }
  draw.catmull(P(166, 216), P(244, 224), P(324, 216), P(320, 234), P(244, 240), P(168, 234), fill: luma(90), stroke: st(ink, 2.4pt), close: true)
  draw.catmull(P(170, 240), P(244, 246), P(318, 240), P(314, 252), P(244, 258), P(174, 252), fill: luma(150), stroke: st(ink, 2.4pt), close: true)
})
