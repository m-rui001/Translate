// 图 1.22：声学测量数据表与锯齿状谱线示意
#set page(width: 10.4cm, height: 14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 1339
#let u = 10.4 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 顶部数据表 =====
  let xcols = (8, 160, 320, 480, 640, 790)
  let yrows = (8, 48, 88, 128, 168, 208, 248, 288, 328, 368, 408)
  for x in xcols {
    draw.line(P(x, 8), P(x, 408), stroke: 1.4pt + ink)
  }
  for y in yrows {
    draw.line(P(8, y), P(790, y), stroke: 1.4pt + ink)
  }
  // 表头
  let heads = ("频带", "中心频率", "级", "限值", "余量")
  for (i, s) in heads.enumerate() {
    draw.content(P((xcols.at(i) + xcols.at(i + 1)) / 2, 28), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[#s])
  }
  // 数据行
  let rows = (("1", "31.5", "72.4", "80", "7.6"), ("2", "63", "68.1", "75", "6.9"),
    ("3", "125", "64.8", "70", "5.2"), ("4", "250", "61.2", "65", "3.8"),
    ("5", "500", "58.5", "60", "1.5"), ("6", "1k", "56.0", "58", "2.0"),
    ("7", "2k", "53.2", "56", "2.8"), ("8", "4k", "50.8", "54", "3.2"),
    ("9", "8k", "48.5", "52", "3.5"))
  for (r, row) in rows.enumerate() {
    for (i, s) in row.enumerate() {
      draw.content(P((xcols.at(i) + xcols.at(i + 1)) / 2, 68 + r * 40), anchor: "center", text(size: 13pt, fill: ink)[#s])
    }
  }

  // ===== 下方锯齿状谱线图 =====
  // 坐标轴
  draw.line(P(70, 1280), P(770, 1280), stroke: 1.8pt + ink)
  draw.line(P(70, 1280), P(70, 480), stroke: 1.8pt + ink)
  // 锯齿曲线：周期上升后陡降
  let pts = range(0, 351).map(i => {
    let t = i / 50
    let x = 90 + i * 1.9
    let ph = calc.rem(t, 1)
    let yv = 1260 - (480 + (1 - ph) * 640)
    P(x, yv)
  })
  // 分段绘制（含竖直跌落）
  for k in range(0, 7) {
    let x0 = 90 + k * 95
    let x1 = x0 + 95
    draw.line(P(x0, 1260), P(x1, 520), stroke: 2pt + ink)
    draw.line(P(x1, 520), P(x1, 1260), stroke: 2pt + ink)
  }
  draw.line(P(90 + 7 * 95, 1260), P(90 + 7 * 95, 520), stroke: 2pt + ink)
  // 轴刻度
  for k in range(0, 8) {
    let x = 90 + k * 95
    draw.line(P(x, 1280), P(x, 1292), stroke: 1.4pt + ink)
    draw.content(P(x, 1315), anchor: "center", text(size: 12pt, fill: ink)[#(k * 100)])
  }
  for k in range(0, 6) {
    let y = 1260 - k * 128
    draw.line(P(62, y), P(70, y), stroke: 1.4pt + ink)
    draw.content(P(52, y), anchor: "east", text(size: 12pt, fill: ink)[#(k * 10)])
  }
})
