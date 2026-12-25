// =====================================================================
// 图 17.1  OSI 七层模型与 TCP/IP 协议栈的映射
// 原图：fig_17_1.png（1057×761 px）。左侧 7 个 OSI 层，右侧 5 个 TCP/IP
// 层；彩色虚线标出跨层关系，文字保留英文层名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1057
#let H = 761
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(1057, 761), fill: white, stroke: none)
  let bar(x1, y1, x2, y2, t, fill) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.9pt + black)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 9pt, t), anchor: "center")
  }
  let left = (
    ([应用层], rgb("#f8d7da")), ([表示层], rgb("#fbe5d6")),
    ([会话层], rgb("#fff2cc")), ([传输层], rgb("#d9ead3")),
    ([网络层], rgb("#d0e0e3")), ([数据链路层], rgb("#cfe2f3")),
    ([物理层], rgb("#d9d2e9")),
  )
  for (i, l) in left.enumerate() {
    bar(20, 20 + i * 92, 330, 96 + i * 92, l.at(0), l.at(1))
  }
  let right = (
    ([应用层], rgb("#f4cccc"), 24, 236),
    ([传输层], rgb("#b6d7a8"), 262, 356),
    ([互联网层], rgb("#a2c4c9"), 382, 476),
    ([网络接口], rgb("#9fc5e8"), 502, 650),
  )
  for r in right {
    let (t, c, y1, y2) = r
    bar(640, y1, 1010, y2, t, c)
  }
  // 映射虚线/箭头
  let link(x1, y1, x2, y2, col) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: 1pt, dash: (4pt, 4pt)))
  link(330, 68, 640, 130, rgb("#b03a3a"))
  link(330, 160, 640, 150, rgb("#c06a1a"))
  link(330, 252, 640, 150, rgb("#b08a1a"))
  link(330, 344, 640, 310, rgb("#2f8a2f"))
  link(330, 436, 640, 430, rgb("#2f7a8a"))
  link(330, 528, 640, 560, rgb("#2f5fa8"))
  link(330, 620, 640, 600, rgb("#5a4a9a"))
  // OSI 与 TCP/IP 标签
  draw.content(P(158, 6), text(size: 12pt)[OSI 模型], anchor: "center")
  draw.content(P(824, 6), text(size: 12pt)[TCP/IP 模型], anchor: "center")
  // 右侧说明文字
  draw.content(P(470, 690), text(size: 9pt)[协议栈], anchor: "center")
})
