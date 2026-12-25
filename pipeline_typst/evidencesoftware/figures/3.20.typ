// 图 3.20 —— 生产单位数量与生产时间（左图）及群体学习与遗忘（右文）
// 原图：figures/3.20.png（1975×770）
#import "hug13_kit.typ": *

#fig(1975, 770, wcm: 15.0, (u, P) => {
  // ============ 左图：生产时间 vs 单位数量 ============
  let X(v) = 145 + v * 0.11
  let Y(v) = 640 - (v - 0.03) * 11500
  // 红色分段拟合线
  let seg1 = ((0, 0.072), (1200, 0.072))
  let seg2 = ((1200, 0.060), (5000, 0.060))
  line(u, seg1.map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 1.9pt)
  line(u, seg2.map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 1.9pt)
  // 青色散点
  for i in range(34) {
    let t = i / 33
    let xv = t * 5000
    let base = if xv < 1200 { 0.060 } else { 0.058 }
    let yy = base + 0.012 * calc.sin(i * 2.3) * (0.4 + 0.6 * t) + 0.008 * calc.cos(i * 1.1)
    if yy > 0.025 and yy < 0.082 {
      mark(u, "plus", X(xv), Y(yy), s: 7, color: cyan, w: 1.8pt)
    }
  }
  line(u, ((140, 600), (140, 655)), color: ink, w: 1.6pt)
  line(u, ((140, 655), (720, 655)), color: ink, w: 1.6pt)
  for v in (0, 1000, 2000, 3000, 4000, 5000) {
    line(u, ((X(v), 655), (X(v), 665)), color: ink, w: 1.3pt)
    txt(u, X(v), 695, str(v), size: 9.75pt)
  }
  for v in (0.03, 0.04, 0.05, 0.06, 0.07, 0.08) {
    line(u, ((140, Y(v)), (152, Y(v))), color: ink, w: 1.2pt)
    txt(u, 128, Y(v), str(v), size: 9.12pt, anchor: "east")
  }
  txt(u, 430, 728, [单位数量], size: 11pt)
  txt(u, 60, 390, [生产时间（小时/单位）], size: 10.38pt, rot: -90deg)

  // ============ 右侧中文摘录 ============
  let tx = 760
  let fs = 6.4pt
  txt(u, tx, 25, [3.4.5  群体学习与遗忘], size: 8pt, anchor: "west", weight: "bold")
  txt(u, tx, 75, [前面的分析针对单一产品的生产效应。], size: fs, anchor: "west")
  txt(u, tx, 108, [然而，许多产品是由群体生产的，学习曲线可以], size: fs, anchor: "west")
  txt(u, tx, 141, [视为各单条学习曲线之和。], size: fs, anchor: "west")
  txt(u, tx, 215, [其中：$l$ 为生产首件的平均时间，$n$ 为件数，$a$ 为], size: fs, anchor: "west")
  txt(u, tx, 248, [学习率。], size: fs, anchor: "west")
  txt(u, tx, 310, [其中 $l_g$ 为群体学习率。], size: fs, anchor: "west")
  txt(u, tx, 372, [其中 $n$ 为迄今生产的件数，$n_a$ 为学习停止时], size: fs, anchor: "west")
  txt(u, tx, 405, [已生产的件数（遗忘自 $n_a$ 开始），$a_g$ 为群体学习率。], size: fs, anchor: "west")
  txt(u, tx, 468, [遗忘可通过假设单件生产时间随], size: fs, anchor: "west")
  txt(u, tx, 501, [相继两件之间的时间间隔增加来建模，即], size: fs, anchor: "west")
  txt(u, tx, 570, [Conrad 与 Relich$\,^(295)$ 综述了遗忘文献。], size: fs, anchor: "west")
})
