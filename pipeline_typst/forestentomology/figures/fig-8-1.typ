// 图 8.1 不同生产力水平下物种多样性对干扰的响应（三种响应曲线）
// 原图 609×1181 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 609
#let PH = 1181
#let W = 9cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 一个响应面板：左上角 (x0,y0)，尺寸 (w,h)
#let panel(x0, y0, w, h, f, label) = {
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: 3.2pt + rgb("#111111"))
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 3.2pt + rgb("#111111"))
  let pts = ()
  for k in range(101) {
    let t = k / 100
    let x = x0 + 12 + (w - 20) * t
    let y = y0 + h - h * f(t) * 0.92
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 3.2pt + rgb("#111111"))
  draw.content(P(x0 + w / 2 - 30, y0 + h - 55), anchor: "center", text(size: 26pt)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 三个面板
  // 1 低生产力：单调下降（凸）
  panel(120, 14, 470, 310, t => 1 - calc.pow(t, 2.4) * 0.94 - t * 0.02, "低生产力")
  // 2 中等生产力：单峰（倒 U）
  panel(120, 385, 470, 320, t => 0.06 + 0.92 * calc.sin(calc.pi * calc.pow(t, 0.9)), "中等生产力")
  // 3 高生产力：快速上升后趋于饱和
  panel(120, 760, 470, 370, t => 0.08 + 0.86 * (1 - calc.exp(-4.2 * t)), "高生产力")

  // 左侧竖排轴标题
  draw.content(P(38, 575), anchor: "center",
    text(size: 30pt)[#rotate(-90deg, reflow: true)[物种多样性]])
  // 底部轴标题
  draw.content(P(370, 1155), anchor: "center", text(size: 30pt)[干扰])
})
