// 图 1.20 —— 凸函数（上）与凹函数（下）的割线/切线示意
// 原图：figures/1.20.png（772×1603）
// 说明：红色曲线为二次函数，青色线段为不同点之间的割线/水平弦，
// 用于说明凸性（上）与凹性（下）的判定。顶部保留了原图截入的页眉残字。
#import "hug13_kit.typ": *

#fig(772, 1603, wcm: 9.0, (u, P) => {
  // 顶部页眉残字已去除

  // ============ 上图：凸函数 f(x) = (x-5)^2 ============
  let x0 = 95
  let x1 = 707
  let top-base = 678
  let X(a) = 127 + (a - 1) * 63.5
  let Yt(v) = 678 - v * 38.0
  // 坐标轴
  line(u, ((x0, 35), (x0, top-base)), color: ink, w: 1.3pt)
  line(u, ((x0, top-base), (x1, top-base)), color: ink, w: 1.3pt)
  for xv in (2, 4, 6, 8) {
    line(u, ((X(xv), top-base), (X(xv), top-base + 8)), color: ink, w: 1.1pt)
    txt(u, X(xv), top-base + 27, str(xv), size: 9.75pt)
  }
  for yv in (5, 10, 15) {
    line(u, ((x0 - 8, Yt(yv)), (x0, Yt(yv))), color: ink, w: 1.1pt)
    txt(u, x0 - 14, Yt(yv), str(yv), size: 9.75pt, anchor: "east")
  }
  txt(u, x0 + 35, 345, [y], size: 9.75pt)
  txt(u, 390, top-base + 66, [x], size: 11pt)
  // 红色抛物线 y=(x-5)^2
  curve(u, t => (X(t), Yt((t - 5) * (t - 5))), 1.0, 9.0, n: 120, color: red, w: 1.7pt)
  // 青色弦与割线
  line(u, ((X(2), Yt(9)), (X(4), Yt(1))), color: cyan, w: 1.5pt)
  line(u, ((X(3), Yt(4)), (X(7), Yt(4))), color: cyan, w: 1.5pt)
  line(u, ((X(6), Yt(1)), (X(7), Yt(4))), color: cyan, w: 1.5pt)
  line(u, ((X(4), Yt(1)), (X(6), Yt(1))), color: cyan, w: 1.5pt)

  // ============ 下图：凹函数 g(x) = 25-(x-5)^2 ============
  let bot-base = 1445
  let Yb(v) = 1445 - (v - 6.0) * 32.0
  line(u, ((x0, 835), (x0, bot-base)), color: ink, w: 1.3pt)
  line(u, ((x0, bot-base), (x1, bot-base)), color: ink, w: 1.3pt)
  for xv in (2, 4, 6, 8) {
    line(u, ((X(xv), bot-base), (X(xv), bot-base + 8)), color: ink, w: 1.1pt)
    txt(u, X(xv), bot-base + 27, str(xv), size: 9.75pt)
  }
  for yv in (10, 15, 20, 25) {
    line(u, ((x0 - 8, Yb(yv)), (x0, Yb(yv))), color: ink, w: 1.1pt)
    txt(u, x0 - 14, Yb(yv), str(yv), size: 9.75pt, anchor: "east")
  }
  txt(u, x0 + 35, 1120, [y], size: 9.75pt)
  txt(u, 390, bot-base + 66, [x], size: 11pt)
  curve(u, t => (X(t), Yb(25 - (t - 5) * (t - 5))), 1.0, 9.0, n: 120, color: red, w: 1.7pt)
  // 青色弦与割线
  line(u, ((X(2), Yb(16)), (X(4), Yb(24))), color: cyan, w: 1.5pt)
  line(u, ((X(3), Yb(21)), (X(7), Yb(21))), color: cyan, w: 1.5pt)
  line(u, ((X(5), Yb(25)), (X(6.5), Yb(22.75))), color: cyan, w: 1.5pt)
  line(u, ((X(4), Yb(24)), (X(6), Yb(24))), color: cyan, w: 1.5pt)
})
