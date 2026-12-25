// =====================================================================
// 图 31.1 —— “这是赌博机绝对不是平稳的！”
// 原图：figures/fig-31-1.png（306×313）
// 一个手持手枪的机器人：非平稳的“手臂”时刻都在变化。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 306
#let H = 313
#let WCM = 8.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 机器人身体
  rect(66, 86, 214, 232, fill: luma(215), stroke: st(ink, 3.4pt), radius: 8pt)
  // 头顶天线
  draw.line(P(140, 54), P(140, 86), stroke: st(ink, 3pt))
  draw.circle(P(140, 46), radius: 8 * u, fill: luma(180), stroke: st(ink, 3pt))
  // 眼睛
  draw.circle(P(108, 118), radius: 16 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(172, 118), radius: 16 * u, fill: white, stroke: st(ink, 3pt))
  draw.circle(P(112, 120), radius: 6 * u, fill: ink, stroke: none)
  draw.circle(P(168, 120), radius: 6 * u, fill: ink, stroke: none)
  // 嘴（斜线）
  draw.line(P(118, 162), P(162, 162), stroke: st(ink, 3.4pt))
  // 胸前面板
  rect(92, 190, 188, 218, fill: luma(245), stroke: st(ink, 2.2pt))
  draw.line(P(112, 198), P(112, 210), stroke: st(ink, 2pt))
  draw.line(P(140, 198), P(140, 210), stroke: st(ink, 2pt))
  draw.line(P(168, 198), P(168, 210), stroke: st(ink, 2pt))

  // 左臂（垂在身侧）
  draw.line(P(66, 110), P(44, 170), P(56, 210), stroke: st(ink, 3.4pt))
  // 右臂举枪
  draw.line(P(214, 110), P(250, 140), stroke: st(ink, 3.4pt))
  // 手枪
  draw.line(P(250, 140), P(270, 100), P(286, 108), P(266, 148), fill: luma(40), stroke: st(ink, 2.6pt), close: true)
  draw.line(P(252, 152), P(262, 164), stroke: st(ink, 3pt))

  // 腿
  draw.line(P(108, 232), P(100, 286), stroke: st(ink, 4pt))
  draw.line(P(172, 232), P(180, 286), stroke: st(ink, 4pt))
  draw.line(P(76, 294), P(124, 294), stroke: st(ink, 4pt))
  draw.line(P(156, 294), P(204, 294), stroke: st(ink, 4pt))
})
