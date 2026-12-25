// =====================================================================
// 图 4.1  三点平均的并行计算：内部点情形
// 原图：pipeline_typst/parallelprogramming/figures/threepoint-interior.png（7585×1609 px）
// 上排为更新前的全局数组（按进程划分为 0..i1-1、i1..i2-1、i2..i3-1），
// 下排为更新后的数组；中间三箭头表示每个内部点依赖左、中、右三个旧值。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 212 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

// 分段数组条：宽度 240，4 或 5 格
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

  // 上排数组
  bar(40, 10, ([$0$], [$1$], [$\cdots$], [$i_1 - 1$]))
  bar(312, 10, ([$i_1$], "", "", [$\cdots$], [$i_2 - 1$]))
  bar(595, 10, ([$i_2$], "", [$\cdots$], [$i_3 - 1$]))
  tx(P(905, 40), [$\cdots\ \cdots$], size: 7.07pt)

  // 下排数组
  bar(40, 150, ([$0$], [$1$], [$\cdots$], [$i_1 - 1$]))
  bar(312, 150, ([$i_1$], "", "", [$\cdots$], [$i_2 - 1$]))
  bar(595, 150, ([$i_2$], "", [$\cdots$], [$i_3 - 1$]))

  // 三箭头：从下排同一进程的三个相邻格指向
  ln(P(392, 148), P(425, 92), thick: 0.53pt, arrow: true, scale: 0.55)
  ln(P(440, 148), P(440, 92), thick: 0.53pt, arrow: true, scale: 0.55)
  ln(P(488, 148), P(455, 92), thick: 0.53pt, arrow: true, scale: 0.55)
})
