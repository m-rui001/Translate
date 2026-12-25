// =====================================================================
// 图 9.3 -- 大肠杆菌双向复制的证明(Demonstration of Bidirectional
//          Replication in E. coli)
// 原图:figures/fig_9.3.png(562×540)
// 外圈为亲代 DNA 环(黑色粗点线),内圈为新合成区(黑色细点线);
// 蓝色箭头标注复制起点(OR)与两个复制叉(RFs)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 562
#let H = 540
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#0000dd")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 圆形点线轨迹
  let dots(cx, cy, rx, ry, n, r, col: black, a0: 0deg, a1: 360deg) = {
    for i in range(n) {
      let a = a0 + (a1 - a0) * i / n
      draw.circle(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)), radius: r, fill: col, stroke: none)
    }
  }

  // 顶部两行标题
  draw.content(P(281, 28), text(size: 17.98pt, weight: "bold", fill: black)[
    Demonstration of Bidirectional
  ])
  draw.content(P(281, 70), text(size: 17.98pt, weight: "bold", fill: black)[
    Replication in #emph[大肠杆菌]
  ])

  // 外圈(亲代链,较粗点)
  dots(252, 355, 150, 145, 150, 4.2pt)
  // 内圈(复制后的小环,较细点,偏上)
  dots(278, 318, 100, 82, 100, 2.6pt)

  // 右上蓝字:Origin of Replication (OR)
  draw.content(P(430, 105), text(size: 18.56pt, weight: "bold", fill: bluec)[
    Origin of
  ])
  draw.content(P(415, 145), text(size: 18.56pt, weight: "bold", fill: bluec)[
    Replication (OR)
  ])
  // 指向复制起点(环上开口处)的蓝色箭头
  draw.line(P(408, 172), P(280, 220), stroke: (paint: bluec, thickness: 4pt),
    mark: (end: "straight", scale: 0.9, paint: bluec))

  // 底部蓝字:Replication Forks (RFs)
  draw.content(P(175, 475), text(size: 18.56pt, weight: "bold", fill: bluec)[
    Replication Forks
  ])
  draw.content(P(175, 515), text(size: 18.56pt, weight: "bold", fill: bluec)[
    (RFs)
  ])
  // 两条蓝色箭头分别指向左右两个复制叉
  draw.line(P(185, 458), P(265, 260), stroke: (paint: bluec, thickness: 4pt),
    mark: (end: "straight", scale: 0.9, paint: bluec))
  draw.line(P(190, 458), P(330, 280), stroke: (paint: bluec, thickness: 4pt),
    mark: (end: "straight", scale: 0.9, paint: bluec))
})
