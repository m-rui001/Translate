// =====================================================================
// 图 7.1  子通信器中的行广播和列广播
// 原图：pipeline_typst/parallelprogramming/figures/procgrid-bcast.png（1495×805 px）
// 4 列进程网格：水平双箭头为行广播（row broadcast），
// 竖直双箭头为列广播（column broadcast）。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1495
#let H = 805 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1495, 805), fill: white, stroke: none)

  // 4 列灰色进程条 + 水平分界线
  for i in range(4) {
    let x = 30 + i * 230
    rc(P(x, 35), P(x + 180, 770), fill: rgb("#cccccc"), stroke: 1.4pt + ink)
  }
  for y in (200, 400, 590) {
    ln(P(0, y), P(1495, y), thick: 1.8pt)
  }

  // 行广播：两条水平向右箭头
  for y in (100, 300) {
    ln(P(90, y), P(1100, y), thick: 2.4pt, arrow: true, scale: 0.85)
  }
  // 列广播：两条竖直向下箭头
  for x in (345, 575) {
    ln(P(x, 150), P(x, 680), thick: 2.4pt, arrow: true, scale: 0.85)
  }

  // 标注
  tx(P(1040, 60), "行广播", size: 11pt)
  tx(P(430, 735), "列广播", size: 11pt)
})
