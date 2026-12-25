// =====================================================================
// 图 4.2  三点平均的并行计算：边界点情形
// 原图：pipeline_typst/parallelprogramming/figures/threepoint-msg.png（10113×2145 px）
// 各进程只需边界处的少量消息：进程 1 从进程 0 接收左边界，进程 2 从进程 1 接收左边界。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 212 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let bar(x0, y, cells) = {
  let n = cells.len()
  let w = 240 / n
  for (i, s) in cells.enumerate() {
    rc(P(x0 + i * w, y), P(x0 + (i + 1) * w, y + 58), fill: white, stroke: 0.65pt + ink)
    if s != "" { tx(P(x0 + i * w + w / 2, y + 29), s, size: 5.89pt) }
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 212), fill: white, stroke: none)

  bar(40, 10, ([$0$], [$1$], [$\cdots$], [$i_1 - 1$]))
  bar(312, 10, ([$i_1$], "", "", [$\cdots$], [$i_2 - 1$]))
  bar(595, 10, ([$i_2$], "", [$\cdots$], [$i_3 - 1$]))
  tx(P(905, 40), [$\cdots\ \cdots$], size: 7.07pt)

  bar(40, 150, ([$0$], [$1$], [$\cdots$], [$i_1 - 1$]))
  bar(312, 150, ([$i_1$], "", "", [$\cdots$], [$i_2 - 1$]))
  bar(595, 150, ([$i_2$], "", [$\cdots$], [$i_3 - 1$]))

  // 两条边界消息箭头：从下排进程右端指向下排下一个进程 / 上排
  ln(P(520, 156), P(348, 92), thick: 0.53pt, arrow: true, scale: 0.55)
  ln(P(806, 156), P(636, 92), thick: 0.53pt, arrow: true, scale: 0.55)
})
