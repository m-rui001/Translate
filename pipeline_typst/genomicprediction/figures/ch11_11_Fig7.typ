// 图 11.7：训练与验证指标随 epoch 的变化（过拟合）
#import "../fig_common.typ": *
#let W = 1381
#let H = 714
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两面板灰底
  rect(P, 0, 0, 1190, 350, fill: rgb("#e5e5e5"), stroke: none)
  rect(P, 0, 368, 1190, 700, fill: rgb("#e5e5e5"), stroke: none)
  let panel(y0, y1, lab) = {
    let xm(v) = 88 + v / 1000 * (1090 - 88)
    let ym(v) = y1 - v / 40 * (y1 - y0)
    for t in (0, 200, 400, 600, 800, 1000) {
      let xx = xm(t)
      draw.content(P(xx, y1 + 22), text(font: sans-font, size: 10pt, str(t)), anchor: "center", padding: 0pt)
    }
    for t in (0, 10, 20, 30, 40) {
      let yy = ym(t)
      draw.line(P(88, yy), P(1090, yy), stroke: (paint: rgb("#f5f5f5"), thickness: 0.8pt))
      draw.content(P(72, yy), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
    }
    draw.content(P(30, (y0 + y1) / 2), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, lab)), anchor: "center", padding: 0pt)
    let res = (xm: xm, ym: ym)
    return res
  }
  let pan1 = panel(8, 344, "损失")
  let pan2 = panel(376, 692, "均方误差")
  // 四条曲线
  for pan in (pan1, pan2) {
    let (xm, ym) = (pan.xm, pan.ym)
    // 训练红色：从 30 衰减到 0
    let train(t) = 0.25 + 29 * calc.exp(-t / 75)
    let valid(t) = 5.0 + 25 * calc.exp(-t / 130) + 4 * calc.exp(-t / 20)
    let p1 = range(101).map(i => (xm(i * 10), ym(train(i * 10) + 0.08 * calc.sin(i * 1.7))))
    let p2 = range(101).map(i => (xm(i * 10), ym(valid(i * 10) + 0.35 * calc.sin(i * 2.3))))
    poly(P, p1, color: rgb("#e05a4a"), w: 1.6pt)
    poly(P, p2, color: rgb("#1fa8b8"), w: 1.6pt)
  }
  draw.content(P(640, 745), text(font: sans-font, size: 12pt, "轮次"), anchor: "center", padding: 0pt)
  // 右侧图例
  draw.content(P(1215, 290), text(font: sans-font, size: 12pt, "数据"), anchor: "west", padding: 0pt)
  draw.line(P(1215, 330), P(1265, 330), stroke: (paint: rgb("#e05a4a"), thickness: 1.6pt))
  draw.circle(P(1240, 330), radius: 3 * u, fill: rgb("#e05a4a"), stroke: none)
  draw.content(P(1275, 330), text(font: sans-font, size: 11pt, "训练"), anchor: "west", padding: 0pt)
  draw.line(P(1215, 360), P(1265, 360), stroke: (paint: rgb("#1fa8b8"), thickness: 1.6pt))
  draw.circle(P(1240, 360), radius: 3 * u, fill: rgb("#1fa8b8"), stroke: none)
  draw.content(P(1275, 360), text(font: sans-font, size: 11pt, "验证"), anchor: "west", padding: 0pt)
})
