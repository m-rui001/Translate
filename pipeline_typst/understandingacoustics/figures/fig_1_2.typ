// 图 1.2：弹簧-质量系统（左：固定壁；右：腔体内无接触质量块）的零位与位移标注
#set page(width: 14cm, height: 4.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1100
#let H = 330
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左系统：固定壁 + 弹簧 + 质点 =====
  // 固定壁（带斜线）
  draw.line(P(28, 8), P(28, 198), stroke: 2.4pt + ink)
  for k in range(0, 11) {
    draw.line(P(4, 20 + k * 17), P(28, 4 + k * 17), stroke: 1.6pt + ink)
  }
  // 弹簧：基线 + 6 个线圈
  draw.line(P(28, 98), P(60, 98), stroke: 2.2pt + ink)
  for k in range(0, 6) {
    let cx = 80 + k * 55
    // 每个线圈：上拱 + 下拱
    let top = range(0, 21).map(i => {
      let t = i / 20
      P(cx - 22 + t * 44, 98 - 34 * calc.sin(calc.pi * t))
    })
    draw.line(..top, stroke: 2.2pt + ink)
    let bot = range(0, 21).map(i => {
      let t = i / 20
      P(cx - 22 + t * 44, 98 + 48 * calc.sin(calc.pi * t))
    })
    draw.line(..bot, stroke: 2.2pt + ink)
  }
  draw.line(P(355, 98), P(400, 98), stroke: 2.2pt + ink)
  // 质点
  draw.circle(P(400, 97), radius: 6 * u, fill: ink, stroke: none)
  // 刻度与标注
  draw.line(P(72, 200), P(72, 216), stroke: 2pt + ink)
  draw.line(P(400, 200), P(400, 216), stroke: 2pt + ink)
  draw.content(P(72, 242), anchor: "center", text(size: 17pt, fill: ink)[x=0])
  draw.content(P(397, 242), anchor: "center", text(size: 17pt, fill: ink)[x=x₀])

  // ===== 右系统：腔体（双层壁）+ 内部质量块 + 连杆与质点 =====
  draw.rect(P(604, 10), P(1002, 188), stroke: 2.4pt + ink)
  draw.rect(P(612, 18), P(994, 180), stroke: 1.6pt + ink)
  // 内部质量块
  draw.rect(P(890, 28), P(1000, 172), stroke: 2.4pt + ink)
  draw.rect(P(898, 36), P(992, 164), stroke: 1.4pt + ink)
  // 连杆与质点
  draw.line(P(1000, 98), P(1072, 98), stroke: 2.2pt + ink)
  draw.circle(P(1072, 97), radius: 6 * u, fill: ink, stroke: none)
  // 刻度与标注
  draw.line(P(625, 200), P(625, 216), stroke: 2pt + ink)
  draw.line(P(1072, 200), P(1072, 216), stroke: 2pt + ink)
  draw.content(P(622, 242), anchor: "center", text(size: 17pt, fill: ink)[x=0])
  draw.content(P(1064, 242), anchor: "center", text(size: 17pt, fill: ink)[x=x₀])
})
