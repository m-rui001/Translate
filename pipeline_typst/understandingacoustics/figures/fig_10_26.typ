// 图 10.26 驱动换能器 #1 与 #2 的实验数据表
#set page(width: 14cm, height: 2.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1127
#let H = 210
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 画一条横线
#let hline(y, x0: 6, x1: 1121, s: 0.7pt) = draw.line(P(x0, y), P(x1, y), stroke: s + ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部与表格分隔横线
  hline(6, s: 1.1pt)
  hline(48)
  hline(92)
  hline(120)
  hline(160)
  // 竖线（6 列）——仅表头/数据区
  let xs = (6, 198, 410, 615, 832, 1044, 1121)
  draw.line(P(xs.at(0), 48), P(xs.at(0), 92), stroke: 0.7pt + ink)
  for x in xs.slice(1, 6) {
    draw.line(P(x, 48), P(x, 160), stroke: 0.7pt + ink)
  }
  draw.line(P(xs.at(6), 48), P(xs.at(6), 160), stroke: 0.7pt + ink)
  // 表标题
  draw.content(P(14, 27), anchor: "west", text(size: 9.2pt)[驱动换能器 #1])
  draw.content(P(14, 104), anchor: "west", text(size: 9.2pt)[驱动换能器 #2])
  // 列中心
  let cx = (102, 304, 512, 723, 938, 1082)
  // 第一组表头
  draw.content(P(cx.at(0), 70), anchor: "center", text(size: 8.2pt)[$f_2$ [Hz]])
  draw.content(P(cx.at(1), 70), anchor: "center", text(size: 8.2pt)[$Q_(2,1)$])
  draw.content(P(cx.at(2), 70), anchor: "center", text(size: 8.2pt)[$i_1$ [mA#sub[ac]]])
  draw.content(P(cx.at(3), 70), anchor: "center", text(size: 8.2pt)[$V_2$ [µV#sub[ac]]])
  draw.content(P(cx.at(4), 70), anchor: "center", text(size: 8.2pt)[Level [dB#sub[C]]])
  draw.content(P(cx.at(5), 70), anchor: "center", text(size: 8.2pt)[$V_("m,1")$ [mV#sub[ac]]])
  // 第一组数据
  draw.content(P(cx.at(0), 84), anchor: "center", text(size: 8.6pt)[485.83])
  draw.content(P(cx.at(1), 84), anchor: "center", text(size: 8.6pt)[71.2])
  draw.content(P(cx.at(2), 84), anchor: "center", text(size: 8.6pt)[3.62])
  draw.content(P(cx.at(3), 84), anchor: "center", text(size: 8.6pt)[292.4])
  draw.content(P(cx.at(4), 84), anchor: "center", text(size: 8.6pt)[111.8])
  draw.content(P(cx.at(5), 84), anchor: "center", text(size: 8.6pt)[81.48])
  // 第二组表头
  draw.content(P(cx.at(0), 144), anchor: "center", text(size: 8.2pt)[$f_2$ [Hz]])
  draw.content(P(cx.at(1), 144), anchor: "center", text(size: 8.2pt)[$Q_(2,2)$])
  draw.content(P(cx.at(2), 144), anchor: "center", text(size: 8.2pt)[$i_2$ [mA#sub[ac]]])
  draw.content(P(cx.at(3), 144), anchor: "center", text(size: 8.2pt)[$V_1$ [µV#sub[ac]]])
  draw.content(P(cx.at(4), 144), anchor: "center", text(size: 8.2pt)[Level [dB#sub[C]]])
  draw.content(P(cx.at(5), 144), anchor: "center", text(size: 8.2pt)[$V_("m,2")$ [mV#sub[ac]]])
  // 第二组数据
  draw.content(P(cx.at(0), 178), anchor: "center", text(size: 8.6pt)[485.83])
  draw.content(P(cx.at(1), 178), anchor: "center", text(size: 8.6pt)[70.9])
  draw.content(P(cx.at(2), 178), anchor: "center", text(size: 8.6pt)[9.647])
  draw.content(P(cx.at(3), 178), anchor: "center", text(size: 8.6pt)[781.3])
  draw.content(P(cx.at(4), 178), anchor: "center", text(size: 8.6pt)[102.3])
  draw.content(P(cx.at(5), 178), anchor: "center", text(size: 8.6pt)[27.02])
  // 底部横线
  hline(196, s: 1.1pt)
})
