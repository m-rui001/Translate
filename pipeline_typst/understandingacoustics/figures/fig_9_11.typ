// =====================================================================
// 图 9.11 —— 两平行平板间库埃特流：上板以速度 v 运动，线性速度剖面
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_11.png（796×301 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 301
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 上板（粗线）
  draw.line(P(92, 34), P(604, 34), stroke: 3.6pt + ink)
  // 下板（粗线 + 剖面斜线）
  draw.line(P(44, 258), P(640, 258), stroke: 3.6pt + ink)
  for i in range(0, 28) {
    let x = 50 + i * 21
    draw.line(P(x, 258), P(x + 12, 244), stroke: 0.7pt + ink)
  }

  // 上板驱动力 F_x 与速度 v
  // F 箭头（在板上方）
  draw.line(P(180, 12), P(400, 12), stroke: 1.6pt + ink)
  draw.line(P(400, 12), P(380, 4), stroke: 1.6pt + ink)
  draw.line(P(400, 12), P(380, 20), stroke: 1.6pt + ink)
  draw.content(P(432, 12), text(size: 15pt)[$F_x$], anchor: "west")
  // 速度箭头（右端板上）
  draw.line(P(540, 34), P(680, 34), stroke: 1.6pt + ink)
  draw.line(P(680, 34), P(660, 26), stroke: 1.6pt + ink)
  draw.line(P(680, 34), P(660, 42), stroke: 1.6pt + ink)
  draw.content(P(700, 32), text(size: 15pt, style: "italic")[v], anchor: "west")

  // 间距 d 标注（左侧）
  draw.line(P(40, 34), P(40, 258), stroke: 0.9pt + ink)
  draw.line(P(28, 34), P(64, 34), stroke: 0.9pt + ink)
  draw.line(P(28, 258), P(64, 258), stroke: 0.9pt + ink)
  draw.line(P(40, 34), P(30, 56), stroke: 1.0pt + ink)
  draw.line(P(40, 34), P(50, 56), stroke: 1.0pt + ink)
  draw.line(P(40, 258), P(30, 236), stroke: 1.0pt + ink)
  draw.line(P(40, 258), P(50, 236), stroke: 1.0pt + ink)
  draw.content(P(22, 146), text(size: 15pt, style: "italic")[d], anchor: "center")

  // 线性速度剖面（自 x=200 起，向右箭头长度随高度线性增大）
  let xbase = 200
  let n = 11
  for i in range(0, n) {
    let t = i / (n - 1)       // 0 底部, 1 顶部
    let y = 244 - t * 194
    let len = 28 + t * 156
    draw.line(P(xbase, y), P(xbase + len, y), stroke: 1.9pt + ink)
    draw.line(P(xbase + len, y), P(xbase + len - 14, y - 6), stroke: 1.9pt + ink)
    draw.line(P(xbase + len, y), P(xbase + len - 14, y + 6), stroke: 1.9pt + ink)
  }
})
