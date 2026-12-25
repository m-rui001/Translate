#import "../_vec_common.typ": *
// 偏差–方差权衡示意图：绿色背景，训练/测试误差随模型复杂度变化
#fig(734, 678, 11 / 734, P => {
  draw.rect(P(0, 0), P(734, 678), fill: rgb("#4a6741"), stroke: none)
  let serif = ("Georgia", "Times New Roman")
  draw.content(P(20, 40), anchor: "west", text(font: serif, size: 30pt, fill: black)[Bias - variance dilemma])
  // 绘图框
  draw.rect(P(65, 100), P(710, 530), fill: none, stroke: (paint: black, thickness: 2pt))
  // 顶部注释与箭头
  draw.content(P(80, 135), anchor: "west", text(font: serif, size: 18pt)[High bias])
  draw.content(P(80, 170), anchor: "west", text(font: serif, size: 18pt)[Low variance])
  draw.content(P(440, 135), anchor: "west", text(font: serif, size: 18pt)[Low bias])
  draw.content(P(440, 170), anchor: "west", text(font: serif, size: 18pt)[High variance])
  draw.line(P(80, 230), P(250, 230), stroke: (paint: black, thickness: 2pt))
  draw.line(P(485, 230), P(670, 230), stroke: (paint: black, thickness: 2pt))
  // 箭头头部
  draw.line(P(78, 230), P(96, 220), P(96, 240), closed: true, fill: black, stroke: none)
  draw.line(P(672, 230), P(654, 220), P(654, 240), closed: true, fill: black, stroke: none)
  // 测试曲线（红，U 形）
  let test = ()
  for k in range(41) {
    let q = k / 40
    let x = 80 + 580 * q
    let y = 250 + 300 * q * q - 120 * q + 70
    test.push(P(x, calc.max(250, calc.min(520, y))))
  }
  draw.line(..test, stroke: (paint: rgb("#e01b1b"), thickness: 2.6pt))
  // 训练曲线（橙，单调下降）
  let train = ()
  for k in range(41) {
    let q = k / 40
    let x = 80 + 580 * q
    let y = 270 + 265 * q * q * 0.9 + 40 * q
    train.push(P(x, calc.max(260, calc.min(520, y))))
  }
  draw.line(..train, stroke: (paint: rgb("#f5a623"), thickness: 2.6pt))
  // 曲线标签
  draw.content(P(190, 345), anchor: "west", text(font: serif, size: 17pt, fill: rgb("#e01b1b"))[test sample])
  draw.content(P(115, 428), anchor: "west", text(font: serif, size: 17pt, fill: rgb("#f5a623"))[training sample])
  // 坐标轴标签
  draw.content(P(20, 320), anchor: "center", text(font: serif, size: 19pt, rotate(-90deg, reflow: true)[Prediction error]))
  draw.content(P(385, 610), anchor: "center", text(font: serif, size: 21pt, fill: black)[Model complexity])
  draw.content(P(75, 580), anchor: "west", text(font: serif, size: 19pt)[low])
  draw.content(P(640, 580), anchor: "west", text(font: serif, size: 19pt)[high])
})
