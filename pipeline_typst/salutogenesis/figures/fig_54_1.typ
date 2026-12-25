// =====================================================================
// 图 54.1 —— 个案记录（强连贯感，SOC = 8）（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_54_1.png（1002×590 px）
//
// 打字机排印的访谈摘录卡片：标题 “43. SOC: 8”，下方 14 行英文正文，
// 其中 “wholeness” 一词下有手划下划线。坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1002
#let ph = 590
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let mono(body) = text(font: ("Courier New",), size: 14pt, weight: "bold", fill: c-ink, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 标题 ----
  draw.content(P(0, 18), mono[43.], anchor: "west")
  draw.content(P(90, 18), mono[SOC：8], anchor: "west")

  // ---- 正文 14 行（左对齐 x=38；行中心 78 → 566）----
  let lines = (
    [尽管心绞痛，SOC很强。],
    [毕竟，失去儿子和女儿],
    [有效果。但尽管如此，图片],
    [一个懂得的女人是如此始终如一],
    [现实，有起有落，有悲剧],
    [es，但我们必须继续下去，不要忘记],
    [ng。一定要现实。她看到了自己的人生],
    [就像充满了喜悦一样，一个人必须和],
    [能够战胜悲剧。人是肉体，并且],
    [是血，不是铁。],
    [她身上有一种伟大的完整性，她],
    [家庭生活，她的工作，她的朋友。],
    [彻底拒绝找人],
    [对所发生的事情负责。],
  )
  let ys = (78, 115.5, 153, 190.5, 228, 265.5, 303, 340.5, 378, 415.5, 453, 490.5, 528, 565.5)
  for (i, body) in lines.enumerate() {
    draw.content(P(10, ys.at(i)), mono(body), anchor: "west")
  }

  // ---- 下划线：位于第 11 行 “wholeness” 下方 ----
  draw.line(P(402, 475), P(458, 475), stroke: stroke(paint: c-ink, thickness: 1.4pt))
})
