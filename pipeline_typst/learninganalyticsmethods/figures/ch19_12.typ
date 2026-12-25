// 图 19.12：平均相关稳定性系数（bootnet 子样本稳定性图：strength 随抽样比例变化）
// 原图 797×481 px；红点折线贴近 1.0，浅粉带为自助法置信区间；y=0 为粗黑参考线。
#import "/figures/ch1922_util.typ": *
#let W = 797
#let H = 481
#let u = 13.0cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, fill: INK)
#let RED = rgb("#f6766c")
#let GRIDC = rgb("#ebebeb")

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let x0 = 80
  let x1 = 789
  let yt = 64
  let yb = 420
  let ymap(v) = 242 - 165 * v
  // 网格（纵向 5% 间隔，横向 0.25 间隔）
  for k in range(19) {
    let xx = 112 + k * 35.5
    draw.line(P(xx, yt), P(xx, yb), stroke: 0.7pt + GRIDC)
  }
  for k in range(9) {
    let yy = ymap(1.0 - k * 0.25)
    if calc.abs(yy - 242) > 2 {
      draw.line(P(x0, yy), P(x1, yy), stroke: 0.7pt + GRIDC)
    }
  }
  // 面板边框与 y=0 粗参考线
  draw.rect(P(x0, yt), P(x1, yb), fill: none, stroke: 1.2pt + INK)
  draw.line(P(x0, 242), P(x1, 242), stroke: 1.6pt + INK)
  // 坐标轴刻度与标题
  let xticks = (90, 80, 70, 60, 50, 40, 30, 20, 10)
  for (i, t) in xticks.enumerate() {
    let xx = 148 + i * 71.5
    draw.line(P(xx, yb), P(xx, yb + 6), stroke: 1.2pt + INK)
    T(P, xx, yb + 24, str(t) + "%", size: 10pt)
  }
  T(P, (x0 + x1) / 2, yb + 52, "Sampled cases", size: 10.5pt)
  for (v, lab) in ((1.0, "1.0"), (0.5, "0.5"), (0.0, "0.0"), (-0.5, "-0.5"), (-1.0, "-1.0")) {
    let yy = ymap(v)
    draw.line(P(x0, yy), P(x0 - 6, yy), stroke: 1.2pt + INK)
    T(P, x0 - 12, yy, lab, size: 10pt, anchor: "east")
  }
  T(P, 26, (yt + yb) / 2, "Average correlation with original sample", size: 10.5pt, rot: -90deg)
  // 数据：11 个抽样比例点，相关系数约为 0.98（末点 0.96）
  let vals = (0.980, 0.980, 0.980, 0.980, 0.978, 0.977, 0.975, 0.973, 0.971, 0.968, 0.955)
  let pts = ()
  for i in range(11) {
    let xx = 113 + i * 64.7
    pts.push((xx, ymap(vals.at(i))))
  }
  // 浅粉色 95% 置信带
  let band-top = ()
  let band-bot = ()
  for i in range(11) {
    let xx = 113 + i * 64.7
    band-top.push(P(xx, ymap(vals.at(i)) - 7))
    band-bot.push(P(xx, ymap(vals.at(i)) + 7))
  }
  draw.line(..band-top, ..band-bot.rev(), close: true, fill: rgb("#fde9e7"), stroke: none)
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: 1.6pt + RED)
  for q in pts {
    draw.circle(P(q.at(0), q.at(1)), radius: 3.6 * u, fill: RED, stroke: none)
  }
  // 顶部图例（淡粉底 + 红线圆点 + strength）
  draw.rect(P(367, 4), P(468, 34), fill: rgb("#fff2f0"), stroke: none)
  draw.line(P(372, 18), P(405, 18), stroke: 1.6pt + RED)
  draw.circle(P(388.5, 18), radius: 3.6 * u, fill: RED, stroke: none)
  T(P, 414, 18, "strength", size: 10pt, anchor: "west")
})
