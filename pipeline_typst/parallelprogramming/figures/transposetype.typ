// =====================================================================
// 图 6.13  转置一维分布数组
// 原图：pipeline_typst/parallelprogramming/figures/transposetype.png（1789×711 px）
// 左：按列（竖直条带）发送的数据布局；右：按行（水平条带）发送的数据布局。
// 中间小方块表示每个进程中要打包的数据块，箭头表示发送/打包方向。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 397 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 397), fill: white, stroke: none)

  // ---------- 左面板：竖直条带 ----------
  rc(P(8, 8), P(432, 395), fill: white, stroke: 1.8pt + ink)
  // 内部竖线
  ln(P(115, 8), P(115, 395), thick: 1.4pt)
  // 四条向下的竖线（数据列），箭头指向小方块
  for x in (60, 74, 88, 102) {
    ln(P(x, 20), P(x, 275), thick: 1.2pt, arrow: true, scale: 0.5)
  }
  // 进程数据块（白底盖住竖线）
  rc(P(48, 285), P(112, 320), fill: white, stroke: 1.2pt + ink)
  ln(P(80, 285), P(80, 352), thick: 1.2pt, arrow: true, scale: 0.6)
  for x in (60, 74, 88) {
    ln(P(x, 328), P(x, 388), thick: 1.2pt, arrow: true, scale: 0.6)
  }

  // ---------- 右面板：水平条带 ----------
  rc(P(560, 8), P(992, 396), fill: white, stroke: 1.8pt + ink)
  // 横向数据线（箭头向右）
  for y in (298, 310, 322, 334) {
    ln(P(570, y), P(970, y), thick: 1.2pt, arrow: true, scale: 0.5)
  }
  // 小方块（打包块，白底盖住数据线）
  rc(P(620, 282), P(688, 322), fill: white, stroke: 1.2pt + ink)
  ln(P(654, 290), P(654, 370), thick: 1.2pt, arrow: true, scale: 0.6)
})
