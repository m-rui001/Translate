// 中文重绘关键示意图（CeTZ 0.5.3）
#import "@preview/cetz:0.5.3": canvas, draw

#let _fg-teal = rgb("#1d5c57")
#let _fg-deep = rgb("#123f3d")
#let _fg-soft = rgb("#eaf2ef")
#let _fg-amber = rgb("#c07a2c")
#let _fg-sand = rgb("#fbf2e5")
#let _fg-line = rgb("#7a9c93")

#let _fg-box(x0, y0, x1, y1, body, bg: _fg-soft, scol: _fg-teal, size: 8.4pt) = {
  import draw: *
  rect((x0, y0), (x1, y1), fill: bg, stroke: 0.8pt + scol, radius: 0.12)
  content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: rgb("#17231f"), align(center, body)), anchor: "center")
}

#let _fg-arrow(a, b, dashed: false, col: _fg-teal, bend: 0) = {
  import draw: *
  line(a, b, mark: (end: ">"), stroke: (paint: col, thickness: 0.85pt, dash: if dashed { (2pt, 2pt) } else { none }))
}

// 图 39.1：抵抗资源与连贯感的互动
#let fig39-resources-soc() = canvas(length: 1cm, {
  import draw: *
  _fg-box(0.3, 2.8, 5.6, 5.2, [广义抵抗资源（GRRs）\ 与特定抵抗资源（SRRs）])
  _fg-box(8.1, 2.8, 13.4, 5.2, [连贯感（SOC）\ 可理解性 · 可管理性 · 有意义感], bg: _fg-sand, scol: _fg-amber)
  _fg-arrow((5.7, 4.55), (8.0, 4.55))
  content((6.85, 4.85), text(size: 7.8pt, fill: _fg-deep)[选择、激活与使用], anchor: "center")
  _fg-arrow((8.0, 3.45), (5.7, 3.45))
  content((6.85, 3.12), text(size: 7.8pt, fill: _fg-deep)[应对经验反馈、强化], anchor: "center")
  _fg-box(4.1, 0.35, 9.6, 1.65, [健康、应对与福祉], bg: rgb("#f4f8f6"))
  _fg-arrow((10.75, 2.75), (8.3, 1.7))
  content((10.55, 2.05), text(size: 7.8pt, fill: _fg-deep)[促进健康], anchor: "center")
  _fg-arrow((2.75, 2.7), (5.1, 1.7))
  content((2.85, 2.05), text(size: 7.8pt, fill: _fg-deep)[提供资源], anchor: "center")
})

// 图 41.1：横断面研究检验健康生成模型的三种基本设计
#let fig41-designs() = canvas(length: 1cm, {
  import draw: *
  // (a) SOC 作为独立的健康决定因素
  content((2.4, 8.6), text(size: 8.2pt, weight: "bold", fill: _fg-deep)[(a) 独立决定因素], anchor: "center")
  _fg-box(0.2, 5.6, 2.2, 6.5, [GRRs], size: 7.6pt)
  _fg-box(2.7, 5.6, 4.7, 6.5, [SOC], size: 7.6pt)
  _fg-box(1.4, 4.0, 3.5, 4.9, [健康结果], size: 7.6pt)
  _fg-arrow((1.2, 5.55), (1.8, 4.95))
  _fg-arrow((3.65, 5.55), (2.65, 4.95))
  line((2.22, 6.05), (2.68, 6.05), mark: (start: ">", end: ">"), stroke: (paint: _fg-teal, thickness: 0.8pt, dash: (2pt, 2pt)))
  content((2.5, 6.95), text(size: 7pt, fill: luma(70))[相关（虚线）], anchor: "center")
  // (b) 中介：GRR→SOC→健康
  content((7.5, 8.6), text(size: 8.2pt, weight: "bold", fill: _fg-deep)[(b) 中介模型], anchor: "center")
  _fg-box(5.2, 5.6, 7.3, 6.5, [GRRs], size: 7.6pt)
  _fg-box(7.7, 5.6, 9.8, 6.5, [SOC], size: 7.6pt)
  _fg-box(6.6, 4.0, 8.7, 4.9, [健康结果], size: 7.6pt)
  _fg-arrow((7.35, 6.05), (7.65, 6.05))
  _fg-arrow((9.1, 5.55), (8.35, 4.95))
  _fg-arrow((7.25, 5.55), (7.25, 4.95), dashed: true)
  content((6.45, 5.22), text(size: 7pt, fill: luma(70))[直接效应], anchor: "center")
  // (c) 调节：SOC 调节 GRR 与健康的关系
  content((12.55, 8.6), text(size: 8.2pt, weight: "bold", fill: _fg-deep)[(c) 调节模型], anchor: "center")
  _fg-box(10.3, 5.6, 12.4, 6.5, [GRRs], size: 7.6pt)
  _fg-box(12.8, 5.6, 14.9, 6.5, [健康结果], size: 7.6pt)
  _fg-arrow((12.45, 6.05), (12.75, 6.05))
  _fg-box(11.25, 7.15, 13.35, 8.0, [SOC（调节变量）], bg: _fg-sand, scol: _fg-amber, size: 7.3pt)
  _fg-arrow((12.6, 7.1), (12.6, 6.12), col: _fg-amber)
  content((11.0, 6.85), text(size: 7pt, fill: luma(70))[调节方向/强度], anchor: "center")
})

// 图 44.1：行动—归属—承诺（ABC）框架
#let fig44-abc() = canvas(length: 1cm, {
  import draw: *
  circle((7.2, 3.25), radius: 1.15, fill: _fg-deep, stroke: none)
  content((7.2, 3.25), text(size: 8.6pt, fill: white, align(center)[心理健康\ 促进行为]), anchor: "center")
  _fg-box(1.0, 4.7, 4.4, 6.3, [*行动（Act）*\ 做点事情], bg: _fg-soft)
  _fg-box(10.0, 4.7, 13.8, 6.3, [*归属（Belong）*\ 与某人一起做点事情], bg: _fg-soft)
  _fg-box(4.4, 0.1, 10.0, 1.5, [*承诺（Commit）*\ 做点有意义的事情], bg: _fg-sand, scol: _fg-amber)
  _fg-arrow((4.15, 4.65), (6.16, 3.73))
  _fg-arrow((10.25, 4.65), (8.25, 3.73))
  _fg-arrow((7.2, 1.55), (7.2, 2.1))
  content((7.2, 7.0), text(size: 7.7pt, fill: luma(60))[面向所有人 · 无论其处于健康—疾病连续体何处], anchor: "center")
})

// 图 53.1：健康生成模型（简化重绘）
#let fig53-model() = canvas(length: 1cm, {
  import draw: *
  _fg-box(0.3, 5.9, 15.4, 6.9, [社会文化历史背景], bg: rgb("#f4f8f6"), size: 8.2pt)
  _fg-box(0.3, 3.9, 4.7, 5.25, [生活经验\ 一致性 · 负荷平衡\ · 参与], size: 7.8pt)
  _fg-box(5.5, 3.9, 9.4, 5.25, [广义抵抗资源\ GRRs], size: 7.8pt)
  _fg-box(10.2, 3.9, 14.1, 5.25, [连贯感 SOC\ 可理解性\ 可管理性\ 有意义感], bg: _fg-sand, scol: _fg-amber, size: 7.2pt)
  _fg-box(5.5, 1.0, 9.4, 2.35, [紧张管理 / 应对], size: 7.8pt)
  _fg-box(10.2, 1.0, 14.1, 2.35, [健康—疾病连续体\ （安适 ↔ 不适）], size: 7.8pt)
  _fg-arrow((4.75, 4.58), (5.45, 4.58))
  _fg-arrow((9.45, 4.58), (10.15, 4.58))
  _fg-arrow((12.15, 3.85), (12.15, 2.4))
  _fg-arrow((9.45, 4.0), (7.45, 2.4))
  _fg-arrow((9.45, 1.65), (10.15, 1.65))
  _fg-arrow((2.5, 5.82), (2.5, 5.3), dashed: true)
  content((1.9, 2.0), text(size: 7.3pt, fill: luma(65))[背景塑造生活经验；\ 资源经由应对转化为健康], anchor: "center")
})

// 图 56.1：数字生活世界与 SOC
#let fig56-digital() = canvas(length: 1cm, {
  import draw: *
  _fg-box(0.2, 3.6, 4.8, 5.6, [数字生活世界\ GRR / SRR\ （或 GRR-D / SRR-D）], bg: _fg-soft, size: 7.8pt)
  _fg-box(5.7, 5.4, 10.7, 6.45, [信息解释 · 意义建构], size: 7.6pt)
  _fg-box(5.7, 4.05, 10.7, 5.1, [信息转化 · 知识创造], size: 7.6pt)
  _fg-box(5.7, 2.7, 10.7, 3.75, [信息处理 · 决策行动], size: 7.6pt)
  _fg-box(5.7, 0.4, 10.7, 1.95, [SOC 三维度\ 可理解性\ 可管理性\ 有意义感], bg: _fg-sand, scol: _fg-amber, size: 7.2pt)
  _fg-box(11.7, 3.1, 15.8, 4.8, [健康—疾病连续体\ （向安适端移动）], size: 7.8pt)
  _fg-arrow((4.85, 4.9), (5.65, 5.75))
  _fg-arrow((4.85, 4.55), (5.65, 4.55))
  _fg-arrow((4.85, 4.1), (5.65, 3.4))
  _fg-arrow((8.2, 2.62), (8.2, 2.0))
  _fg-arrow((8.2, 5.34), (8.2, 5.17))
  _fg-arrow((8.2, 3.99), (8.2, 3.82))
  _fg-arrow((10.75, 4.25), (11.65, 4.1))
})
