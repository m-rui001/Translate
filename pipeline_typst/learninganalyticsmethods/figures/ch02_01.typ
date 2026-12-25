// ch02_01：每名学生的各类动作数量（水平箱线图）
// 原图 726×360 px；坐标沿用原图像素（左上原点、y 向下），由 CeTZ 显式绘制。
#set page(width: 14cm, height: 14cm * 390 / 726, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, fill: rgb("#2b2b2b"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 726
#let P(x, y) = (x * u, -y * u)
// 颜色取自原图
#let col-box = rgb("#6cd3c6")
#let col-line = rgb("#343534")
#let col-dot = rgb("#9b9b9b")
#let col-grid = rgb("#ebebeb")

// 各类动作的箱线图统计量（像素坐标：Q1、中位数、Q3、下须、上须、离群点）
#let data = (
  ("理论",       155.0, 155.5, 156.0, 152.0, 168.0, ()),
  ("社交",       155.0, 158.5, 164.0, 152.0, 179.0, (173.0, 196.0, 203.0)),
  ("实践",   185.0, 195.0, 209.0, 162.0, 249.0, (254.0,)),
  ("学习分析类型",     152.0, 154.0, 157.0, 147.0, 171.0, (166.0, 172.0)),
  ("说明", 165.0, 177.0, 190.0, 156.0, 260.0, (259.0,)),
  ("小组作业",   241.0, 290.0, 351.0, 162.0, 436.0, (532.0, 623.0)),
  ("常规",      166.0, 168.0, 171.0, 152.0, 193.0, (195.0, 221.0)),
  ("反馈",     160.0, 166.0, 171.0, 152.0, 193.0, (196.0, 220.0)),
  ("伦理",       157.0, 159.0, 161.0, 152.0, 170.0, (173.0, 184.0)),
  ("课程浏览",  221.0, 251.0, 296.0, 182.0, 414.0, (456.0, 675.0, 691.0)),
  ("作业",   176.0, 182.0, 192.0, 158.0, 205.0, (226.0, 238.0, 268.0)),
  ("应用", 152.0, 154.0, 156.0, 148.0, 165.0, (170.0,)),
)
#context canvas({
  draw.rect(P(0, 0), P(726, 390), fill: white, stroke: none)
  // 面板与水平网格线
  let y0 = 14.0
  let y1 = 333.0
  let pitches = 24.9
  for k in range(12) {
    let yc = 21.0 + k * pitches
    draw.line(P(145, yc), P(710, yc), stroke: 0.45pt + col-grid)
  }
  // 竖直网格线与 x 轴刻度（0、250、500、750）
  let x0 = 151.0
  let sx = (697.0 - 151.0) / 750.0
  for t in (0, 250, 500, 750) {
    let x = x0 + t * sx
    draw.line(P(x, 8), P(x, 333), stroke: 0.45pt + col-grid)
    draw.content(P(x, 342), anchor: if t == 750 { "north-east" } else { "north" }, text(size: 8pt, str(t)))
  }
  draw.line(P(151, 333), P(710, 333), stroke: 0.7pt + luma(80))
  // 轴标题
  draw.content(P(6, 173), anchor: "center", rotate(-90deg, text(size: 9pt, "动作")))
  draw.content(P(420, 382), anchor: "south", text(size: 9pt, "每名学生的事件数分布"))
  // 逐行绘制箱线图
  for (i, d) in data.enumerate() {
    let (lab, q1, med, q3, lo, hi, outs) = d
    let yc = 21.0 + i * pitches
    draw.content(P(137, yc), anchor: "east", text(size: 8.4pt, lab))
    // 须线
    draw.line(P(lo, yc), P(q1, yc), stroke: 0.9pt + col-line)
    draw.line(P(q3, yc), P(hi, yc), stroke: 0.9pt + col-line)
    // 箱体
    draw.rect(P(q1, yc - 7.5), P(q3, yc + 7.5), fill: col-box, stroke: 0.9pt + col-line)
    // 中位数线
    draw.line(P(med, yc - 7.5), P(med, yc + 7.5), stroke: 1.3pt + col-line)
    // 离群点
    for ox in outs {
      draw.circle(P(ox, yc), radius: 3.3 * u, fill: col-dot, stroke: none)
    }
  }
})
