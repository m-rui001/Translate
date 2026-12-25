// =====================================================================
// 图 11.12 —— 两介质交界面附近质量分数 m_i 的分布（s/u 面与边界层）
// 原图：figures/fig11-12.png（1058×833）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1058
#let H = 833
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 11.53cm, height: 8.68cm, margin: (left: 0.20cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((340, 820), (340, 50), t: 2.6pt, scale: 0.8)
  txt(315, 60, [$m_i$], size: 12pt)
  arr((340, 600), (1010, 600), t: 2.6pt, scale: 0.8)
  txt(1025, 590, [$x$], size: 12pt)

  // ================= 界面与 s/u 面 =================
  // 界面：粗斜线阴影墙
  draw.line(P(340, 140), P(340, 740), stroke: st(ink, 4.0pt))
  for i in range(0, 25) {
    pl(((340, 150 + i * 24), (358, 165 + i * 24)), stroke: st(ink, 1.2pt))
  }
  // 左侧 s 面（虚线）
  draw.line(P(320, 120), P(320, 790), stroke: st(ink, 2.0pt, dash: (14pt, 9pt)))
  // 右侧 u 面（虚线）
  draw.line(P(380, 120), P(380, 790), stroke: st(ink, 2.0pt, dash: (14pt, 9pt)))
  txt(315, 105, [$s$], size: 10pt)
  txt(380, 105, [$u$], size: 10pt)
  txt(315, 815, [$s$], size: 10pt)
  txt(380, 815, [$u$], size: 10pt)

  // 水平参考线 m_i,∞
  draw.line(P(230, 600), P(345, 600), stroke: st(ink, 1.4pt))
  txt(175, 590, [$m_(i,infinity)$], size: 11pt)

  // 左侧 m_i,s 点与引线
  draw.line(P(125, 255), P(310, 255), stroke: st(ink, 2.0pt))
  draw.circle(P(310, 255), radius: 9 * u, fill: ink, stroke: none)
  txt(100, 245, [$m_(i,s)$], size: 11pt)

  // 右侧 m_i,u 点与引线
  draw.circle(P(380, 395), radius: 10 * u, fill: ink, stroke: none)
  curve(((395, 385), (410, 375), (430, 375), (460, 380)), stroke: st(ink, 1.8pt))
  txt(470, 375, [$m_(i,u)$], size: 11pt)

  // ================= 介质边界层曲线族 =================
  // 最快衰减（最下面）
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for i in range(0, 36) {
    let xx = 380 + i * 16
    let t = i / 35
    c1.push((xx, 395 + 185 * (1 - calc.exp(-t * 6))))
    c2.push((xx, 395 + 195 * (1 - calc.exp(-t * 3.2))))
    c3.push((xx, 395 + 205 * (1 - calc.exp(-t * 1.8))))
  }
  curve(c1, stroke: st(ink, 2.4pt))
  curve(c2, stroke: st(ink, 2.4pt))
  curve(c3, stroke: st(ink, 2.4pt))
  // t 箭头
  arr((410, 580), (510, 450), t: 2.4pt, scale: 0.75)
  txt(520, 460, [$t$], size: 12pt)

  // 右侧渐近虚线
  draw.line(P(680, 595), P(980, 595), stroke: st(ink, 2.0pt, dash: (16pt, 9pt)))

  // ================= 区域名称 =================
  txt(590, 195, [（介质 1）], size: 11pt)
  txt(40, 440, [（介质 2）], size: 11pt)
})
