// =====================================================================
// 图 2.6  分布式数组的本地部分
// 原图：pipeline_typst/parallelprogramming/figures/mpi-array.png（7361×2757 px）
// 每个进程持有 local array int n; double data[n]; 的一段：
// 进程 0 存 [0,n-1]，进程 1 存 [n,2n-1]，……，进程 p-1 存 [...,pn-1]。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 374 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 374), fill: white, stroke: none)

  // 顶部代码
  tx(P(8, 30), "int n;", size: 21pt, anchor: "west")
  tx(P(8, 74), "double data[n];", size: 21pt, anchor: "west")

  // 四个进程的本地数组
  let xs = (18, 265, 512, 808)
  let labels = ("0,...,n-1,", "n,...,2n-1", "2n, ...", "..., pn-1")
  // 连续数组的米色横带
  rc(P(18, 160), P(996, 258), fill: rgb("#fdf2df"), stroke: 1.2pt + ink)
  for (i, x) in xs.enumerate() {
    // 灰色本地数组外框
    rc(P(x, 112), P(x + 180, 366), fill: rgb("#e6e6e6"), stroke: 1.6pt + ink)
    // "data" 框
    rc(P(x + 24, 172), P(x + 150, 236), fill: rgb("#fdf2df"), stroke: 1.6pt + ink)
    tx(P(x + 87, 204), "data", size: 23pt)
    // 下标说明
    tx(P(x + 87, 260), "0,...,n-1", size: 15pt)
    tx(P(x + 90, 302), labels.at(i), size: 16pt)
  }
  // 省略号
  tx(P(232, 284), "...", size: 20pt)
  tx(P(480, 284), "...", size: 20pt)
  tx(P(765, 284), "...", size: 20pt)
  tx(P(765, 222), "...", size: 20pt)
})
