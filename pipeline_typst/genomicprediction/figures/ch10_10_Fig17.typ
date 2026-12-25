// 图 10.17：基于交叉验证的早停规则示意图
#import "../fig_common.typ": *
#let W = 1350
#let H = 964
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(75, 920), P(1330, 920), stroke: (paint: black, thickness: 2pt))
  draw.line(P(75, 920), P(75, 10), stroke: (paint: black, thickness: 2pt))
  draw.content(P(45, 945), text(size: 20pt, "0"), anchor: "center", padding: 0pt)
  draw.content(P(680, 948), text(size: 20pt, "Number of epochs"), anchor: "center", padding: 0pt)
  draw.content(P(20, 420), text(size: 20pt, rotate(-90deg, reflow: true, "MSE")), anchor: "center", padding: 0pt)
  // 验证误差：先降后升
  let vpts = range(41).map(i => {
    let t = i / 40
    (75 + t * 1100, 230 + 420 * calc.exp(-t * 10) - 430 * t + 240 * t * t)
  })
  poly(P, vpts, color: black, w: 2.2pt, stroke: black)
  // 训练误差：单调下降
  let tpts = range(41).map(i => {
    let t = i / 40
    (75 + t * 1100, 200 + 480 * calc.exp(-t * 14) + 180 * calc.exp(-t * 2) - 160 * t + 170)
  })
  poly(P, tpts, color: black, w: 2.2pt, stroke: black)
  // 最小值位置约 x=330，早停虚线
  draw.line(P(330, 505), P(330, 915), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 6pt)))
  poly(P, ((316, 895), (330, 920), (344, 895)), fill: black, stroke: none, close: true)
  // 标签
  draw.content(P(760, 155), text(size: 20pt, "Validation sample error"), anchor: "center", padding: 0pt)
  draw.content(P(1040, 710), text(size: 20pt, "Training sample error"), anchor: "center", padding: 0pt)
  draw.content(P(560, 680), text(size: 20pt, "Early stopping point"), anchor: "center", padding: 0pt)
  draw.line(P(530, 700), P(350, 870), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 6pt)))
  poly(P, ((346, 878), (330, 910), (362, 892)), fill: black, stroke: none, close: true)
  draw.line(P(1040, 680), P(1040, 860), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 6pt)))
  poly(P, ((1024, 848), (1040, 878), (1056, 848)), fill: black, stroke: none, close: true)
})
