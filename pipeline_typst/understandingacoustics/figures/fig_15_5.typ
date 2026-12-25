// 图 15.5：氦 II 中的第一声、第二声与第四声波速随温度趋近 T_λ 的变化示意
#set page(width: 14cm, height: 27.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 1099
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 纵轴与顶部横轴（带箭头）
  draw.line(P(13, 1078), P(13, 12), stroke: 2pt + ink)
  draw.line(P(13, 1078), P(548, 1078), stroke: 2pt + ink)
  draw.line(P(13, 12), P(512, 12), stroke: 2pt + ink)
  draw.line(P(512, 12), P(494, 5), stroke: 2pt + ink)
  draw.line(P(512, 12), P(494, 19), stroke: 2pt + ink)
  // 刻度短线
  for k in range(1, 7) {
    let y = 18 + k * 175
    draw.line(P(5, y), P(13, y), stroke: 1.4pt + ink)
  }
  for k in range(0, 9) {
    let x = 30 + k * 58
    draw.line(P(x, 1078), P(x, 1068), stroke: 1.4pt + ink)
  }
  // 第一声（顶部曲线，缓慢下降）
  let first = ((13, 20), (100, 23), (200, 30), (300, 42), (400, 58), (470, 78), (512, 98))
  draw.line(..first.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
  draw.content(P(498, 118), anchor: "center", text(size: 17pt, fill: ink)[第一声])
  // 第四声（陡降曲线，终止于 T_λ）
  let fourth = ((13, 36), (60, 50), (110, 82), (160, 130), (210, 192), (260, 268), (310, 352),
    (350, 432), (385, 512), (415, 595), (445, 690), (465, 790), (480, 890), (488, 985), (492, 1068))
  draw.line(..fourth.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
  draw.content(P(252, 398), anchor: "center", text(size: 17pt, fill: ink)[第四声])
  // 第二声（底部曲线，末端下降）
  let second = ((13, 982), (120, 980), (250, 983), (340, 990), (400, 1000), (440, 1018),
    (466, 1042), (486, 1068), (492, 1076))
  draw.line(..second.map(((x, y)) => P(x, y)), stroke: 2.4pt + ink)
  draw.content(P(185, 960), anchor: "center", text(size: 17pt, fill: ink)[第二声])
  // T_λ 标注与竖线
  draw.line(P(492, 1078), P(492, 1020), stroke: 1.6pt + ink)
  draw.content(P(512, 1045), anchor: "west", text(size: 17pt, fill: ink)[T$lambda$])
})
