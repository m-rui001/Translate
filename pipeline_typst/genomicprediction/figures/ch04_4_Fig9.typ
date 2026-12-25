// 图 4.9：Kuhn 和 Johnson(2013) 的调优过程流程图
#import "../fig_common.typ": *
#let W = 1381
#let H = 646
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let box(x1, y1, x2, y2, lines) = {
    rrect(P, x1, y1, x2, y2, fill: white, stroke: black, w: 1.6pt, r: 0.12)
    ctext-lines(P, (x1 + x2) / 2, (y1 + y2) / 2 - (lines.len() - 1) * 14, lines, size: 16pt, lh: 28, font: ("Arial",), )
  }
  box(10, 5, 310, 220, ("定义一组", "候选", "用于调节", "超参数"))
  box(550, 30, 910, 215, ("将", "重采样汇总为", "性能曲线"))
  box(1020, 30, 1375, 225, ("确定最终", "超参数"))
  box(1030, 315, 1375, 615, ("使用最终", "hyperparameters,", "重新拟合模型", "使用全部", "训练集"))
  // 灰色大框
  rrect(P, 0, 275, 900, 645, fill: rgb("#d4d4d4"), stroke: none, r: 0.06)
  draw.content(P(410, 315), text(font: sans-font, size: 15pt, "对每个候选集："), anchor: "center", padding: 0pt)
  // 三个椭圆
  for (cx, ly) in ((135, ("重采样", "数据")), (460, ("拟合", "模型")), (770, ("预测", "Hold-outs"))) {
    draw.circle(P(cx, 480), radius: (120 * u, 80 * u), fill: white, stroke: (paint: black, thickness: 1.6pt))
    ctext-lines(P, cx, 480 - 16, ly, size: 15pt, lh: 30, font: ("Arial",))
  }
  // 箭头
  arrow(P, 160, 220, 160, 395, w: 1.6pt, size: 7pt)
  arrow(P, 255, 480, 335, 480, w: 1.6pt, size: 7pt)
  arrow(P, 585, 480, 645, 480, w: 1.6pt, size: 7pt)
  arrow(P, 720, 400, 720, 215, w: 1.6pt, size: 7pt)
  arrow(P, 910, 122, 1015, 122, w: 1.6pt, size: 7pt)
  arrow(P, 1195, 225, 1195, 310, w: 1.6pt, size: 7pt)
})
