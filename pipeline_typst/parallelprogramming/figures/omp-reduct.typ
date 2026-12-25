// =====================================================================
// 图 20.1  两个线程对四个项目归约（OpenMP reduction 子句的语法结构）
// 原图：pipeline_typst/parallelprogramming/figures/omp-reduct.png（6234×3282 px）
// 演示 reduction(op:var) 子句的嵌套结构：u, i, 1, 2, i, 3, 4 与各层 p/f。
// 方框为占位变量/表达式，折线表示归约子句的分组层次。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 1000
#let H = 527 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let boxat(x, y, s) = {
  rc(P(x, y), P(x + 62, y + 58), fill: rgb("#e6e6e6"), stroke: 1.2pt + ink)
  tx(P(x + 31, y + 29), s, size: 18pt)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 527), fill: white, stroke: none)

  // 顶层方框：u, i, 1, 2, i, 3, 4
  boxat(50, 5, "u")
  boxat(175, 5, "i")
  boxat(300, 5, "1")
  boxat(425, 5, "2")
  boxat(590, 5, "i")
  boxat(715, 5, "3")
  boxat(840, 5, "4")

  // 各层 p 与根 f
  boxat(245, 145, "p")
  boxat(660, 145, "p")
  boxat(270, 300, "p")
  boxat(705, 315, "p")
  boxat(120, 390, "p")
  boxat(455, 468, "f")

  // 折线括号（表示归约子句的分组）
  poly((P(25, 68), P(25, 462), P(520, 462), P(520, 250), P(990, 250), P(990, 462)), thick: 1.2pt)
  poly((P(148, 68), P(148, 98), P(500, 98), P(500, 68)), thick: 1.2pt)
  poly((P(580, 68), P(580, 98), P(870, 98), P(870, 68)), thick: 1.2pt)
  poly((P(232, 170), P(232, 290), P(500, 290), P(500, 170)), thick: 1.2pt)
  poly((P(648, 215), P(648, 290), P(960, 290), P(960, 215)), thick: 1.2pt)
  poly((P(272, 325), P(272, 420), P(545, 420), P(545, 325)), thick: 1.2pt)
  poly((P(35, 380), P(35, 440), P(520, 440)), thick: 1.2pt)
  // f 上方连接
  ln(P(486, 466), P(486, 420), thick: 1.2pt)
})
