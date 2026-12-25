// 图 26.3　喷嘴射流衰减长度 L 随射流速度 V_jet（底轴）与喷嘴压力 p（顶轴）的变化
// 三组喷嘴直径 d_N = 50, 20, 10 μm；Ⅰ 层流域，Ⅱ 区示最大射流长度。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 946
#let H = 749
#let w-cm = 11.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  // 绘图区：左 98 右 932；上 80 下 655
  let X(v) = 98 + v / 180 * 834
  let Y(l) = 655 - l / 16 * 575
  draw.rect(P(98, 80), P(932, 655), stroke: 1.5pt + ink, fill: none)
  // 底轴：jet velocity 0..180，标 0,50,100,150
  for k in range(0, 19) {
    let v = k * 10
    let len = if calc.rem(k, 5) == 0 { 18 } else { 9 }
    draw.line(P(X(v), 655), P(X(v), 655 - len), stroke: 1.0pt + ink)
  }
  for v in (0, 50, 100, 150) {
    draw.content(P(X(v), 688), text(size: 7.2pt)[#v])
  }
  draw.content(P(515, 730), text(size: 7.2pt)[射流速度 $V_"jet"$ / m s⁻¹])
  // 左轴：decay length L/mm 0..14
  for k in range(0, 8) {
    let l = k * 2
    draw.line(P(98, Y(l)), P(116, Y(l)), stroke: 1.0pt + ink)
    draw.content(P(70, Y(l)), text(size: 7.2pt)[#l])
  }
  draw.content(P(34, 370), text(size: 7.2pt, rotate(-90deg, reflow: true)[衰减长度 L/mm]))
  // 顶轴：nozzle pressure p/bar (对数刻度)
  let pt = ((2, 225), (4, 320), (10, 430), (20, 528), (40, 620), (60, 680), (80, 730), (100, 770), (140, 830))
  for (p, x) in pt {
    draw.line(P(x, 80), P(x, 98), stroke: 1.0pt + ink)
    draw.content(P(x, 52), text(size: 6.6pt)[#p])
  }
  draw.content(P(512, 28), text(size: 7.2pt)[喷嘴压力 p/bar])
  // 右轴刻度（无数字）
  for k in range(0, 8) {
    draw.line(P(932, Y(k * 2)), P(914, Y(k * 2)), stroke: 1.0pt + ink)
  }

  // 三条拟合直线
  let line(pts) = draw.line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 1.5pt + ink)
  // d_N = 50 μm（陡峭直线，方点）
  line(((10, 0), (74, 15.2)))
  for d in ((30, 7.5), (38, 10.1), (44, 11.6), (55, 13.7), (68, 14.7)) {
    draw.rect(P(X(d.at(0)) - 5, Y(d.at(1)) - 5), P(X(d.at(0)) + 5, Y(d.at(1)) + 5), fill: white, stroke: 1.8pt + ink)
  }
  // d_N = 20 μm（斜直线，空心圆）
  line(((18, 0.4), (150, 14.4)))
  for d in ((26, 1.9), (38, 3.4), (65, 5.4), (92, 8.1), (113, 10.1), (132, 11.9), (143, 12.8), (156, 13.7), (174, 15.8)) {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: 6 * u, fill: white, stroke: 1.8pt + ink)
  }
  // d_N = 10 μm（平缓直线，三角点）
  line(((33, 0.4), (160, 4.4)))
  for d in ((45, 0.6), (68, 1.5), (97, 2.4), (117, 2.7), (135, 3.5), (148, 3.9), (157, 4.3)) {
    let cx = X(d.at(0))
    let cy = Y(d.at(1))
    draw.line(P(cx - 7, cy + 5), P(cx, cy - 6), P(cx + 7, cy + 5), stroke: 1.8pt + ink, close: true, fill: white)
  }
  // 区域 I：层流域
  draw.circle(P(X(120), Y(6.6)), radius: 15 * u, stroke: 1.6pt + ink)
  draw.content(P(X(120), Y(6.6)), text(size: 6.6pt)[I])
  draw.content(P(X(120), Y(5.7)), text(size: 6.6pt)[层流])
  draw.content(P(X(120), Y(5.15)), text(size: 6.6pt)[流动区域])
  // 区域 II：最大长度
  draw.circle(P(X(176), Y(7.2)), radius: 15 * u, stroke: 1.6pt + ink)
  draw.content(P(X(176), Y(7.2)), text(size: 6.6pt)[II])
  draw.content(P(X(155), Y(5.9)), text(size: 6.1pt)[最大])
  draw.content(P(X(155), Y(5.35)), text(size: 6.1pt)[长度])
  // 竖直虚线（最大长度位置）
  draw.line(P(X(159), 80), P(X(159), Y(4.4)), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  // 虚线下延至右下的弯曲尾段
  draw.line(P(X(159), Y(4.4)), P(X(165), Y(4.25)), P(X(172), Y(4.0)), P(X(178), Y(3.7)), stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))
  // 标签
  draw.content(P(X(42), Y(13.0)), text(size: 6.6pt)[d_N = 50 μm])
  draw.content(P(X(112), Y(8.0)), text(size: 6.6pt)[d_N = 20 μm])
  draw.content(P(X(112), Y(2.0)), text(size: 6.6pt)[d_N = 10 μm])
})
