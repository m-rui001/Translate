// =====================================================================
// 图 17.2  STA 与 AP 之间的帧交换（探测、认证、关联与数据传输）
// 原图：fig_17_2.png（694×482 px）。三条竖线（STA、AP、DS），
// 水平箭头标注帧名，彩色/虚线区分管理帧与控制帧。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 694
#let H = 482
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#2f6fb5")
#let green = rgb("#3a9a5a")
#let grey = luma(120)

#canvas({
  draw.rect(P(0, 0), P(694, 482), fill: white, stroke: none)
  // 三条生命线
  for (x, t) in ((110, [STA]), (350, [AP]), (590, [DS])) {
    draw.rect(P(x - 32, 8), P(x + 32, 40), fill: white, stroke: 1.1pt + black)
    draw.content(P(x, 24), text(size: 10pt, t), anchor: "center")
    draw.line(P(x, 40), P(x, 470), stroke: (paint: luma(100), thickness: 0.9pt, dash: (5pt, 4pt)))
  }
  // 帧箭头
  let msg(y, x1, x2, t, col, dash: none, sw: 1.3pt) = {
    draw.line(P(x1, y), P(x2, y), stroke: (paint: col, thickness: sw, dash: dash), mark: (end: ">", fill: col, scale: 0.55))
    draw.content(P((x1 + x2) / 2, y - 10), text(size: 7.6pt, fill: col, t), anchor: "center")
  }
  // 主动扫描序列
  msg(70, 110, 350, [探测请求], blue)
  msg(100, 350, 110, [探测响应], blue)
  msg(145, 110, 350, [认证请求], blue)
  msg(175, 350, 110, [认证响应], blue)
  msg(220, 110, 350, [关联请求], blue)
  msg(250, 350, 110, [关联响应], blue)
  // 四次握手
  msg(300, 350, 110, [EAPOL 密钥（ANonce）], green)
  msg(330, 110, 350, [EAPOL 密钥（SNonce, MIC）], green)
  msg(360, 350, 110, [EAPOL 密钥（GTK, MIC）], green)
  msg(390, 110, 350, [EAPOL 密钥（ACK）], green)
  // 数据帧
  msg(430, 110, 350, [数据], grey)
  msg(455, 350, 590, [802.3 数据], grey)
  // 右侧图例
  draw.rect(P(430, 54), P(680, 124), fill: white, stroke: 0.8pt + black)
  draw.line(P(444, 74), P(486, 74), stroke: 1.3pt + blue)
  draw.content(P(494, 74), text(size: 8pt)[管理], anchor: "west")
  draw.line(P(444, 100), P(486, 100), stroke: 1.3pt + green)
  draw.content(P(494, 100), text(size: 8pt)[EAPOL / 握手], anchor: "west")
})
