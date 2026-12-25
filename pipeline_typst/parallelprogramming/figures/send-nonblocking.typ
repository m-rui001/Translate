// =====================================================================
// 图 4.3(右)  实际（非阻塞发送）的发送-接收交互
// 原图：pipeline_typst/parallelprogramming/figures/img/send-nonblocking.png（4722×2372 px）
// 发送方把数据拷入缓冲区后即可继续计算；网络稍后把缓冲区内容传给接收方。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 503 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let comm = rgb("#1c3fc4")
#let work = rgb("#8bea3b")
#let work2 = rgb("#a6f06a")
#let buf = rgb("#b0b0b0")

#let timearrow(xc, w, ytop) = {
  let bot = 465
  let tri = 38
  let hw = w / 2
  rc(P(xc - hw, ytop), P(xc + hw, bot), fill: work, stroke: 0.55pt + rgb("#6fbf3a"))
  rc(P(xc - hw, bot - 90), P(xc + hw, bot), fill: work2, stroke: 0pt + work2)
  poly((P(xc - hw - 18, bot), P(xc + hw + 18, bot), P(xc, bot + tri)), fill: work2, thick: 0.55pt, close: true)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 503), fill: white, stroke: none)

  // 两条进程时间带
  timearrow(64, 76, 0)
  rc(P(26, 67), P(102, 140), fill: comm, stroke: 0.55pt + rgb("#102a80"))
  timearrow(663, 76, 0)
  rc(P(625, 252), P(701, 325), fill: comm, stroke: 0.55pt + rgb("#102a80"))

  // 发送缓冲区：实心灰色框 + 下方虚线等待轮廓
  rc(P(157, 77), P(220, 145), fill: buf, stroke: 0.55pt + rgb("#6c6c6c"))
  rc(P(157, 145), P(220, 325), fill: none, stroke: 0.55pt + rgb("#999999"), radius: 0pt)
  // 虚线感：用短划线描边重画四条边
  for (a, b) in (((157, 145), (157, 325)), ((220, 145), (220, 325)), ((157, 325), (220, 325))) {
    ln(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), thick: 0.5pt, dash: "dashed", fill: rgb("#999999"))
  }

  // 接收缓冲区
  rc(P(507, 261), P(565, 333), fill: buf, stroke: 0.55pt + rgb("#6c6c6c"))

  // 三段虚线消息箭头
  ln(P(102, 93), P(155, 93), thick: 0.83pt, dash: "dashed", arrow: true, scale: 0.7)
  ln(P(220, 290), P(504, 290), thick: 0.83pt, dash: "dashed", arrow: true, scale: 0.7)
  ln(P(565, 290), P(621, 290), thick: 0.83pt, dash: "dashed", arrow: true, scale: 0.7)

  // 图例
  rc(P(775, 115), P(851, 188), fill: comm, stroke: none)
  tx(P(906, 150), "通信", size: 9.94pt, anchor: "west")
  rc(P(775, 238), P(851, 306), fill: work, stroke: none)
  tx(P(906, 272), "工作", size: 9.94pt, anchor: "west")
  rc(P(775, 358), P(851, 421), fill: buf, stroke: 0.55pt + rgb("#6c6c6c"))
  tx(P(906, 390), "缓冲区", size: 9.94pt, anchor: "west")
})
