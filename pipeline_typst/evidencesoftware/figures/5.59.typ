// 图 5.59　GitHub 议题标签的命名用词量（@word）随日期的分布（散点图）
// 原图：figures/5.59.png（760×752）
// 说明：十条标签系列按颜色区分，纵轴为每条的用词数，横轴为日期 2009–2019。
// 散点用确定性伪随机序列生成，分布带与原图一致（非逐点精确）。
#import "kit_es.typ": *

#let W = 760
#let H = 752
#escanvas(W, H, 10cm, (P, u) => {
  let X(t) = lin(t, 0, 1, 138, 733)
  let Y(t) = lin(t, 0, 280, 660, 55)
  // 伪随机：把整数 i 映射到 [0,1)，保证每次编译一致
  let fr(i) = calc.rem(i * 0.6180339887, 1.0)
  // 画一组散点：x∈[xa,xb]，y 在 yc 附近 ±spread
  let band(col, xa, xb, yc, spread, n, tick: 0.35) = {
    for i in range(n) {
      let tx = fr(i * 1.37 + 3.1)
      let ty = fr(i * 2.71 + 7.7)
      let yr = xa + (xb - xa) * tx
      // 纵坐标量化到小格，模拟原图离散用词数
      // 大部分点聚集在核心水平带内，少量为离群点
      let core = fr(i * 3.3 + yc) < 0.72
      let dyy = if core { (ty - 0.5) * 0.18 } else { ty - 0.5 }
      let yv = calc.round(yc + spread * dyy)
      mark(P, X((yr - 2009.2) / 10), Y(yv), kind: "plus", color: col, size: 3.4, width: 1.0)
    }
  }
  // 坐标轴
  axis-y(P, 138, 660, 35, Y, ((50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250")), len: 6, labdx: 5, size: 9.5)
  axis-x(P, 138, 660, 733, t => lin(t, 2009.2, 2019.2, 138, 733), ((2010, "2010"), (2012, "2012"), (2014, "2014"), (2016, "2016"), (2018, "2018")), len: 6, labdy: 8, size: 9.5)
  TY(P, 42, 350, "@word", size: 11)
  T(P, 435, 730, "日期", size: 11, anchor: "north")

  // 各标签系列（底部旧标签用暖色，新标签用冷色）
  band(rgb("#e00000"), 2009.3, 2019.0, 15, 22, 55)   // 规划（底部红）
  band(rgb("#e07000"), 2009.4, 2019.0, 38, 28, 140)   // ask 橙
  band(rgb("#e6c800"), 2009.5, 2014.2, 62, 50, 80)   // 书上黄
  band(rgb("#9adf00"), 2009.4, 2014.0, 80, 22, 55)    // 工艺黄绿
  band(rgb("#40d800"), 2012.4, 2018.7, 74, 12, 55)    // riskapp
  band(rgb("#10d84a"), 2011.2, 2018.8, 90, 14, 60)   // teamly
  band(rgb("#00d49a"), 2011.5, 2018.6, 108, 16, 60)  // bbc
  band(rgb("#00cccc"), 2012.5, 2018.8, 132, 16, 55)   // wgsn
  band(rgb("#1f4fd8"), 2012.8, 2017.0, 162, 25, 55)  // clj-fe
  band(rgb("#d000d0"), 2014.2, 2019.0, 232, 42, 55)  // uswitch（品红高位）

  // 白色拟合曲线（随年代加速上升后饱和）
  let ctrl = ((2009.2, 12), (2010.0, 48), (2011.0, 82), (2012.0, 112), (2013.0, 140), (2014.0, 168), (2015.0, 196), (2016.0, 222), (2017.0, 240), (2018.0, 252), (2019.0, 258))
  let pts = ()
  for i in range(80) {
    let t = 2009.2 + i * 9.8 / 79
    let k = 0
    for j in range(ctrl.len() - 1) {
      if t >= ctrl.at(j).at(0) and t <= ctrl.at(j + 1).at(0) {
        let a = ctrl.at(j)
        let b = ctrl.at(j + 1)
        k = a.at(1) + (t - a.at(0)) / (b.at(0) - a.at(0)) * (b.at(1) - a.at(1))
      }
    }
    pts.push((X((t - 2009.2) / 10), Y(k)))
  }
  line(P, pts, color: rgb("#888888"), width: 4.2)
  line(P, pts, color: white, width: 2.6)

  // 左上角图例
  let items = (
    (rgb("#d000d0"), "uswitch"),
    (rgb("#1f4fd8"), "clj-fe"),
    (rgb("#00cccc"), "wgsn"),
    (rgb("#00d49a"), "bbc"),
    (rgb("#10d84a"), "teamly"),
    (rgb("#40d800"), "riskapp"),
    (rgb("#9adf00"), "工艺"),
    (rgb("#e6c800"), "书"),
    (rgb("#e07000"), "ask"),
    (rgb("#e00000"), "规划"),
  )
  for i in range(items.len()) {
    let yy = 44 + i * 30
    draw.rect(P(160, yy - 10), P(186, yy + 10), fill: items.at(i).at(0), stroke: (paint: black, thickness: 1.0pt))
    T(P, 194, yy, items.at(i).at(1), size: 10, anchor: "west")
  }
})
