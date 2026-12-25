// 图 3.2 不同度量下的变量重要性（三个并排面板）
// 左：Shapley 份额；中：排列重要性（误差）；右：排列重要性（偏差）。
// 原图 1200×569；四组模型：随机森林（蓝方块折线）、神经网络（黑 ×）、
// 线性回归（灰圆，与随机森林之间有灰色竖线）、SVR（红菱形）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 569
#let wcm = 15.6
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(25)
#let blue = rgb("#6f75c4")
#let red = rgb("#eb513a")
#let gray = rgb("#a9a9a9")
#let gline = rgb("#969898")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 变量名（11 个）
#let vars = ("工业生产", "S&P 500", "消费", "失业率", "商业贷款", "3 个月期国库券", "个人收入", "油价", "M2 货币", "收益率曲线斜率", "CPI")

// 三个面板的类别横坐标（px）
#let ticks = (
  (64, 93.5, 123.5, 152.5, 182.5, 212, 242.5, 271.5, 301.5, 331, 360.5),
  (458.5, 488.5, 518, 547.5, 577.5, 607, 636.5, 666.5, 695.5, 725.5, 755.5),
  (853.5, 882.5, 912.5, 942.5, 972.5, 1001.5, 1031.5, 1061, 1090.5, 1120.5, 1150),
)

// 各面板模型数值（按原图标记位置量取）
#let data = (
  // 面板一：Shapley 值
  (
    rf: (0.232, 0.186, 0.178, 0.106, 0.076, 0.064, 0.041, 0.041, 0.038, 0.029, 0.027),
    nn: (0.199, 0.150, 0.087, 0.092, 0.097, 0.070, 0.048, 0.067, 0.048, 0.105, 0.043),
    lr: (0.155, 0.247, 0.114, 0.033, 0.032, 0.030, 0.093, 0.053, 0.014, 0.132, 0.035),
    svr: (0.169, 0.122, 0.077, 0.084, 0.105, 0.100, 0.068, 0.077, 0.065, 0.083, 0.053),
  ),
  // 面板二：排列重要性（误差）
  (
    rf: (0.267, 0.217, 0.129, 0.200, 0.081, 0.084, -0.018, 0.035, 0.005, 0.038, 0.003),
    nn: (0.348, 0.200, 0.080, 0.100, 0.106, 0.104, -0.012, 0.020, 0.005, 0.148, -0.010),
    lr: (0.307, 0.291, 0.080, -0.014, 0.014, 0.105, 0.026, 0.002, 0.020, 0.176, 0.010),
    svr: (0.282, 0.164, 0.092, 0.131, 0.133, 0.136, -0.059, 0.023, -0.018, 0.134, -0.014),
  ),
  // 面板三：排列重要性（偏差）
  (
    rf: (0.229, 0.168, 0.137, 0.120, 0.065, 0.062, 0.048, 0.044, 0.046, 0.041, 0.037),
    nn: (0.157, 0.110, 0.090, 0.102, 0.090, 0.072, 0.076, 0.050, 0.074, 0.080, 0.067),
    lr: (0.170, 0.208, 0.107, 0.033, 0.032, 0.145, 0.072, 0.056, 0.033, 0.116, 0.030),
    svr: (0.140, 0.106, 0.084, 0.089, 0.097, 0.082, 0.086, 0.083, 0.083, 0.080, 0.076),
  ),
)

#let xleft = (47.5, 442.5, 837.5)
#let xright = (407, 801, 1196)
#let yzero = 283.5
#let yscale = 555
#let yv(v) = yzero - yscale * v

// 绘制单个模型的一组标记
#let draw-panel(pi) = {
  let d = data.at(pi)
  let xt = ticks.at(pi)
  // 灰色竖线（连接线性回归与随机森林两点）
  for i in range(11) {
    let x = xt.at(i)
    draw.line(P(x, yv(d.lr.at(i))), P(x, yv(d.rf.at(i))), stroke: 0.8pt + gline)
  }
  // 随机森林：蓝色折线与实心方块
  for i in range(10) {
    draw.line(P(xt.at(i), yv(d.rf.at(i))), P(xt.at(i + 1), yv(d.rf.at(i + 1))), stroke: 1.7pt + blue)
  }
  for i in range(11) {
    let (px, py) = P(xt.at(i), yv(d.rf.at(i)))
    draw.rect((px - 5 * u * 1cm, py + 5 * u * 1cm), (px + 5 * u * 1cm, py - 5 * u * 1cm), fill: blue, stroke: none)
  }
  // SVR：红色实心菱形
  for i in range(11) {
    let (px, py) = P(xt.at(i), yv(d.svr.at(i)))
    let r = 6.2 * u * 1cm
    draw.line((px, py + r), (px + r, py), (px, py - r), (px - r, py), (px, py + r), fill: red, stroke: none)
  }
  // 神经网络：黑色 ×
  for i in range(11) {
    let (px, py) = P(xt.at(i), yv(d.nn.at(i)))
    let r = 5.2 * u * 1cm
    draw.line((px - r, py - r), (px + r, py + r), stroke: 1.2pt + ink)
    draw.line((px - r, py + r), (px + r, py - r), stroke: 1.2pt + ink)
  }
  // 线性回归：灰色实心圆（最上层）
  for i in range(11) {
    draw.circle(P(xt.at(i), yv(d.lr.at(i))), radius: 5.2 * u * 1cm, fill: gray, stroke: none)
  }
}

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // 三个面板标题
  let titles = (
    ("平均绝对", "Shapley 值"),
    ("置换均值", "值（误差）"),
    ("置换均值", "值（偏差）"),
  )
  for pi in range(3) {
    let cx = (xleft.at(pi) + xright.at(pi)) / 2
    draw.content(P(cx, 14), text(size: 10.6pt)[#titles.at(pi).at(0)], anchor: "center")
    draw.content(P(cx, 41), text(size: 10.6pt)[#titles.at(pi).at(1)], anchor: "center")
  }

  // 坐标轴与刻度
  for pi in range(3) {
    let xl = xleft.at(pi)
    let xr = xright.at(pi)
    draw.line(P(xl, 61), P(xl, 328), stroke: 0.8pt + ink)
    draw.line(P(xl, 327.5), P(xr, 327.5), stroke: 0.8pt + ink)
    // y 刻度（0.4 → 0.0）
    for k in range(5) {
      let yy = 61.5 + k * 55.5
      draw.line(P(xl, yy), P(xl - 8, yy), stroke: 0.8pt + ink)
      if pi == 0 {
        draw.content(P(xl - 13, yy), text(size: 8pt)[#("0.4", "0.3", "0.2", "0.1", "0.0").at(k)], anchor: "east")
      }
    }
    // 零虚线
    draw.line(P(xl, yzero), P(xr, yzero), stroke: (paint: ink, thickness: 0.9pt, dash: "dotted"))
    // x 刻度与旋转标签
    for i in range(11) {
      let x = ticks.at(pi).at(i)
      draw.line(P(x, 328), P(x, 337), stroke: 0.8pt + ink)
      draw.content(P(x, 346), text(size: 8pt, rotate(-90deg, reflow: true)[#vars.at(i)]), anchor: "north")
    }
    draw-panel(pi)
  }

  // 图例（面板一上方空白处）
  let lx = 154
  let ltext = 186
  // 随机森林
  draw.line(P(lx, 89), P(lx + 52, 89), stroke: 1.7pt + blue)
  draw.rect(P(lx + 19, 95), P(lx + 33, 83), fill: blue, stroke: none)
  draw.content(P(ltext, 89), text(size: 9.2pt)[随机森林], anchor: "west")
  // 神经网络
  draw.line(P(lx + 20, 105), P(lx + 32, 117), stroke: 1.2pt + ink)
  draw.line(P(lx + 20, 117), P(lx + 32, 105), stroke: 1.2pt + ink)
  draw.content(P(ltext, 111), text(size: 9.2pt)[神经网络], anchor: "west")
  // 线性回归
  draw.circle(P(lx + 26, 133), radius: 5.2 * u * 1cm, fill: gray, stroke: none)
  draw.content(P(ltext, 133), text(size: 9.2pt)[线性回归], anchor: "west")
  // SVR
  let r = 6.2 * u * 1cm
  let (px, py) = P(lx + 26, 153.5)
  draw.line((px, py + r), (px + r, py), (px, py - r), (px - r, py), (px, py + r), fill: red, stroke: none)
  draw.content(P(ltext, 153.5), text(size: 9.2pt)[SVR], anchor: "west")
})
