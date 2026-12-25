// 图 5.29　铯原子的重力偏转——计算值（实线）与测量值（点）
// 左侧虚线梯形 b 示未偏转束的“形状”；横轴 S（mm/100），纵轴强度。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 889
#let H = 1238
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.9pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let st = 1.1pt + rgb("#111111")
  // 坐标轴：原点 (110, 1110)；x 每单位（S）约 14px；y 每 0.1 约 103px
  let X(s) = 110 + s * 14.2
  let Y(v) = 1110 - v * 1030
  draw.line(P(110, 1110), P(880, 1110), stroke: 1.3pt + rgb("#111111"))
  draw.line(P(110, 1110), P(110, 15), stroke: 1.3pt + rgb("#111111"))
  // y 轴刻度与数字
  for k in range(0, 11) {
    let y = Y(k * 0.1)
    draw.line(P(110, y), P(122, y), stroke: 0.9pt + rgb("#111111"))
    draw.content(P(88, y), text(size: 6.5pt, style: "italic")[#(calc.round(k / 10, digits: 1))])
  }
  // x 轴刻度：每 5 单位一个刻度，主数字 10, 20, 30, 40, 50
  for k in range(0, 13) {
    let x = X(k * 5)
    if x < 870 {
      draw.line(P(x, 1110), P(x, 1092), stroke: 0.8pt + rgb("#111111"))
    }
  }
  for (s, t) in ((0, "0"), (10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50")) {
    draw.content(P(X(s), 1145), text(size: 6.5pt, style: "italic")[#t])
  }
  draw.content(P(X(15), 1150), text(size: 6.5pt, style: "italic")[S/4])
  draw.content(P(X(25), 1150), text(size: 6.5pt, style: "italic")[3S/4])
  draw.content(P(X(45), 1150), text(size: 6.5pt, style: "italic")[5S/4])
  draw.content(P(X(51), 1150), text(size: 6.5pt, style: "italic")[3S/2])
  // 轴标题
  draw.content(P(400, 1195), text(size: 7.2pt, style: "italic")[S(mm/100)])
  draw.content(P(44, 640), text(size: 7.2pt, style: "italic", rotate(-90deg, reflow: true)[强度]))

  // 虚线梯形 b：未偏转束形状，顶部标 b
  let trap = ((2.5, 0), (3.0, 1.0), (4.7, 1.0), (6.5, 0))
  draw.line(..trap.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: rgb("#111111"), thickness: 1.9pt, dash: "dashed"))
  draw.content(P(X(3.8), Y(1.03)), text(size: 6.5pt, style: "italic")[b])

  // 实线：计算曲线
  let calc = ((3.1, 0), (3.8, 0.005), (4.5, 0.035), (5.2, 0.105), (6.0, 0.185), (7.0, 0.265), (8.0, 0.325), (9.0, 0.365), (10.0, 0.385), (11.0, 0.382), (12.0, 0.360), (13.5, 0.322), (15.0, 0.288), (17.0, 0.245), (19.0, 0.205), (21.0, 0.172), (23.5, 0.135), (26.0, 0.100), (29.0, 0.068), (32.0, 0.044), (35.0, 0.030), (38.0, 0.021), (42.0, 0.014), (46.0, 0.010), (52.0, 0.007), (57.0, 0.005))
  draw.line(..calc.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: 2.1pt + rgb("#111111"))
  // 测量点
  for d in ((9.3, 0.375), (10.6, 0.383), (12.0, 0.358), (15.0, 0.288), (17.5, 0.240), (19.8, 0.192), (22.0, 0.160), (26.0, 0.102), (29.5, 0.062), (34.0, 0.034), (38.0, 0.022), (45.0, 0.012), (53.0, 0.006)) {
    draw.circle(P(X(d.at(0)), Y(d.at(1))), radius: 3.4 * u, fill: rgb("#111111"), stroke: none)
  }

  // 探测器宽度标注及短横线
  draw.content(P(590, 925), text(size: 5.9pt, style: "italic")[探测器宽度])
  draw.line(P(505, 972), P(535, 972), stroke: 1.4pt + rgb("#111111"))
  draw.line(P(505, 965), P(505, 980), stroke: 1.4pt + rgb("#111111"))
  draw.line(P(535, 965), P(535, 980), stroke: 1.4pt + rgb("#111111"))
})
