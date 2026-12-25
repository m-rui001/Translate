// =====================================================================
// 图 9.10 —— 废物管理的分层方法（废物等级金字塔）
// 原图：figures/fig9.10.jpg（1007×489 px，书内中文版）
// 自顶向下优先级递减的五层倒梯形：1.预防、2.还原、3.重复利用、
// 4.回收、5.有责任心地处理；浅灰填充 + 白色层间隔。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 1007
#let px-h = 489
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-gray = rgb("#d6d6d6")
#let c-ink = rgb("#2b2b2b")

// 梯形层（上宽下窄）
#let trap(xa, xb, ya, xc, xd, yb) = draw.line(
  P(xa, ya), P(xb, ya), P(xd, yb), P(xc, yb), close: true, fill: c-gray, stroke: none)

#let tc(x, y, body, sz: 10pt) = draw.content(P(x, y), anchor: "center", text(size: sz, fill: c-ink, body))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)
  tc(505, 20, [废物等级], sz: 12pt)

  // 五层梯形 + 底部尖角
  trap(5, 1002, 42, 42, 42, 104)
  trap(62, 945, 116, 100, 100, 178)
  trap(120, 887, 190, 160, 160, 252)
  trap(180, 827, 264, 220, 220, 326)
  trap(240, 767, 338, 280, 280, 400)
  trap(310, 697, 412, 340, 340, 446)
  draw.line(P(310, 412), P(697, 412), P(504, 478), close: true, fill: c-gray, stroke: none)

  // 层内文字
  tc(504, 73, [1.预防])
  tc(504, 147, [2.还原])
  tc(504, 221, [3.重复利用])
  tc(504, 295, [4.回收])
  tc(504, 365, [5.有责任心])
  tc(504, 392, [处理])
})
