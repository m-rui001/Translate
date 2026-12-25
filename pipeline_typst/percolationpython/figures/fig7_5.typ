// 图 7.5：一维格点渗流系统 b = 3 时的重整化规则示意图
// 上排 18 个格点按每 3 个一组装进虚线框，箭头指向下排约化后的 6 个格点。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 4.25cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 806
#let H = 236
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上排格点链（18 个格点）
  let ytop = 34
  draw.line(P(0, ytop), P(W, ytop), stroke: (thickness: 0.7pt, paint: black))
  for i in range(18) {
    let x = 33.5 + 43.45 * i
    draw.circle(P(x, ytop), radius: 14.3 * u, fill: white, stroke: (thickness: 0.8pt, paint: black))
  }
  // 6 个虚线分组框（每框 3 个格点）
  for k in range(6) {
    let x0 = 15 + 130 * k
    draw.rect(P(x0, 18), P(x0 + 123, 50), fill: none,
      stroke: (thickness: 0.6pt, paint: luma(90), dash: (5pt, 3pt)))
  }
  // 6 支向下箭头（带双层开口箭头）
  let ybot = 207.5
  for k in range(6) {
    let x = 77.5 + 130 * k
    draw.line(P(x, 68), P(x, 156), stroke: (thickness: 0.8pt, paint: black))
    // 双层 V 形箭头
    for dy in (0, 8) {
      draw.line(P(x - 7, 140 + dy), P(x, 157), P(x + 7, 140 + dy), stroke: (thickness: 0.8pt, paint: black))
    }
  }
  // 下排约化后的格点链（6 个格点）
  draw.line(P(0, ybot), P(W, ybot), stroke: (thickness: 0.7pt, paint: black))
  for k in range(6) {
    let x = 77.5 + 130 * k
    draw.circle(P(x, ybot), radius: 14.3 * u, fill: white, stroke: (thickness: 0.8pt, paint: black))
  }
})
