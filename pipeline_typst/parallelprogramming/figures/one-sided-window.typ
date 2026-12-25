// =====================================================================
// 图 9.1  用于单边数据访问的窗口的集合定义
// 原图：pipeline_typst/parallelprogramming/figures/one-sided-window.png（6194×1821 px）
// 三个进程 P0/P1/P2（绿色平行四边形）各自贡献一段内存，共同组成一个 communicator 窗口；
// 红色平行四边形为窗口中的某个暴露区域。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1568
#let H = 461 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.07pt, lang: "en")

#let green = rgb("#a6e82a")
#let green-edge = rgb("#7ab81e")

// 平行四边形（进程内存）
#let para(x0, y0, x1, y1, dx) = {
  poly((P(x0 + dx, y0), P(x1 + dx, y0), P(x1, y1), P(x0, y1)), area: green, thick: 0.47pt, fill: green-edge)
}
// 红色窗口平行四边形
#let win(x0, y0, x1, y1, dx) = {
  poly((P(x0 + dx, y0), P(x1 + dx, y0), P(x1, y1), P(x0, y1)), area: rgb("#ff3b3b"), thick: 0.59pt, fill: rgb("#cc2222"))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 461), fill: white, stroke: none)

  // 三个进程平行四边形
  para(2, 110, 350, 340, 172)
  para(520, 115, 875, 345, 170)
  para(1045, 120, 1400, 350, 168)

  // 进程标签
  tx(P(270, 235), [$P_0$], size: 11.78pt)
  tx(P(780, 240), [$P_1$], size: 11.78pt)
  tx(P(1310, 250), [$P_2$], size: 11.78pt)

  // 各进程上的红色窗口
  win(150, 145, 265, 215, 60)
  win(770, 125, 895, 200, 55)
  win(1360, 220, 1475, 290, 55)

  // 顶部图例：红色窗口
  win(295, 8, 375, 68, 40)
  tx(P(470, 40), "窗口", size: 11.78pt)

  // communicator 粗线与三个向上箭头
  ln(P(232, 432), P(1232, 432), thick: 2.94pt)
  for x in (232, 712, 1232) {
    ln(P(x, 432), P(x, 360), thick: 2.94pt, arrow: true, scale: 0.7)
  }
  tx(P(935, 405), "通信器", size: 11.78pt)
})
