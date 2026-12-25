// 图 3.26 —— 三种组规模条件下，平均响应时间随轮次/进度的变化（高图）
// 原图：figures/3.26.png（761×1673）
#import "hug13_kit.typ": *

#fig(761, 1673, wcm: 10.5, (u, P) => {
  // 图位于画面下半部分（上半部分为原页留白）
  let X(v) = 95 + v / 100 * 625
  let Y(v) = 1560 - v / 15 * 560
  // 三组散点与分段拟合线
  let grp(xs, ys, col, seed) = {
    for i in range(xs.len()) {
      mark(u, "plus", X(xs.at(i)), Y(ys.at(i)), s: 7, color: col, w: 1.9pt)
    }
  }
  // 30 秒组（蓝，最高）
  let xs30 = ()
  let ys30 = ()
  for i in range(24) {
    let xv = 5 + i * 4.0
    let yv = 12.8 + 0.9 * calc.sin(i * 2.1 + 0.3) + 0.5 * calc.cos(i * 1.4)
    xs30.push(xv); ys30.push(yv)
  }
  grp(xs30, ys30, blue, 1)
  line(u, ((X(5), Y(13.0)), (X(45), Y(14.2)), (X(95), Y(11.2))), color: rgb("#a0522d"), w: 1.9pt)
  // 15 秒组（绿，居中）
  let xs15 = ()
  let ys15 = ()
  for i in range(24) {
    let xv = 5 + i * 4.0
    let yv = 6.8 + 0.7 * calc.sin(i * 2.3 + 1.1) + 0.4 * calc.cos(i * 1.7)
    xs15.push(xv); ys15.push(yv)
  }
  grp(xs15, ys15, rgb("#00c000"), 2)
  line(u, ((X(5), Y(6.6)), (X(45), Y(8.0)), (X(95), Y(9.2))), color: rgb("#a0522d"), w: 1.9pt)
  // 7 秒组（红，最低）
  let xs7 = ()
  let ys7 = ()
  for i in range(24) {
    let xv = 5 + i * 4.0
    let yv = 1.15 + 0.25 * calc.sin(i * 2.6 + 2.2) + 0.15 * calc.cos(i * 1.9)
    xs7.push(xv); ys7.push(yv)
  }
  grp(xs7, ys7, red, 3)
  line(u, ((X(5), Y(1.1)), (X(45), Y(1.5)), (X(95), Y(1.8))), color: rgb("#a0522d"), w: 1.9pt)

  line(u, ((95, 900), (95, 1560)), color: ink, w: 1.8pt)
  line(u, ((95, 1560), (720, 1560)), color: ink, w: 1.8pt)
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((X(v), 1560), (X(v), 1570)), color: ink, w: 1.3pt)
    txt(u, X(v), 1600, str(v), size: 8.5pt)
  }
  for v in (0, 5, 10, 15) {
    line(u, ((95, Y(v)), (107, Y(v))), color: ink, w: 1.3pt)
    txt(u, 82, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 1645, [进度（%）], size: 11pt)
  txt(u, 45, 1230, [平均响应时间（秒）], size: 9.75pt, rot: -90deg)
})
