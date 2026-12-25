// =====================================================================
// 图 19.3  循环调度的四种策略（Static、Static,n、Dynamic、Guided）
// 原图：pipeline_typst/parallelprogramming/figures/img/schedules.png（8063×3678 px）
// 每条横条表示从迭代 0 到 N-1 的并行循环；小方块表示各线程获得的迭代块。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 492 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 4.71pt, lang: "en")

// 灰度：线程 0..3 依次加深
#let shades = (rgb("#e9e9e9"), rgb("#d2d2d2"), rgb("#b9b9b9"), rgb("#9a9a9a"))

// 绘制一段线程方块
#let seg(x0, x1, y0, y1, label, shade) = {
  rc(P(x0, y0), P(x1, y1), fill: shades.at(shade), stroke: 0.71pt + rgb("#222222"))
  // 窄块仅显示线程序号并缩小字号，避免中文标签溢出
  let w = x1 - x0
  let short = if w < 60 { label.split(" ").last() } else { label }
  let fs = if w < 25 { 5.4pt } else if w < 60 { 7.2pt } else { 8.83pt }
  tx(P((x0 + x1) / 2, (y0 + y1) / 2), short, size: fs)
}

// 一行调度的外框与标题
#let row(y0, title) = {
  rc(P(10, y0), P(960, y0 + 56), fill: white, stroke: 0.82pt + ink)
  tx(P(4, y0 - 14), "0", size: 9.42pt, anchor: "west")
  tx(P(962, y0 - 14), "N-1", size: 9.42pt, anchor: "east")
  tx(P(130, y0 - 14), title, size: 11.78pt, anchor: "west")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 492), fill: white, stroke: none)

  // 1) Static：4 个等长大块
  row(36, "静态")
  for i in range(4) {
    seg(16 + i * 235, 16 + (i + 1) * 235 - 14, 44, 88, "线程 " + str(i), i)
  }

  // 2) Static,n：固定大小块，循环轮转分配
  row(154, "静态,n")
  let sx = (16, 108, 198, 284, 370, 456, 540, 624, 706, 788, 870, 905)
  let sw = (84, 82, 78, 80, 82, 80, 80, 80, 80, 80, 32, 50)
  for i in range(11) {
    seg(sx.at(i), sx.at(i) + sw.at(i) - 2, 162, 206, "线程 " + str(calc.rem(i, 4)), calc.rem(i, 4))
  }

  // 3) Dynamic：动态分配不等长块
  row(272, "动态")
  let dx = (16, 108, 196, 284, 370, 452, 540, 626, 710, 794, 878, 890)
  let dw = (88, 84, 84, 82, 78, 84, 82, 80, 80, 80, 30, 48)
  let dl = ("线程 0", "线程 1", "线程 2", "线程 3", "线程 1", "线程 0", "线程 2", "线程 1", "线程 3", "线程 1", "线程 0")
  for i in range(11) {
    let sh = (0, 1, 2, 3, 1, 0, 2, 1, 3, 1, 0).at(i)
    seg(dx.at(i), dx.at(i) + dw.at(i), 280, 324, dl.at(i), sh)
  }

  // 4) Guided：块大小递减
  row(390, "引导")
  let gx = (16, 122, 226, 330, 438, 490, 546, 600, 654, 694, 730, 762, 794, 822, 848, 870, 888, 904, 920, 936)
  let gw = (100, 98, 98, 100, 46, 50, 48, 48, 34, 32, 28, 28, 22, 20, 18, 16, 14, 14, 14, 14)
  let gl = ("线程 0", "线程 1", "线程 2", "线程 3", "线程 0", "线程 1", "线程 2", "线程 3", "线程 0", "线程 1", "线程 2", "线程 3", "线程 0", "线程 1", "线程 2", "线程 3", "线程 0", "线程 1", "线程 2", "线程 3")
  let gs = (0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3)
  for i in range(20) {
    seg(gx.at(i), gx.at(i) + gw.at(i), 396, 436, gl.at(i), gs.at(i))
  }

  // 底部迭代编号箭头
  ln(P(190, 452), P(670, 452), thick: 2.36pt, arrow: true, scale: 0.75)
  tx(P(430, 474), "迭代编号", size: 11.78pt)
})
