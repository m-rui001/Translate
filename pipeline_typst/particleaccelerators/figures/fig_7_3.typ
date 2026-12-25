// 图 7.3  高频相位稳定性（同步加速器）：qV(t) 正弦波、同步相位 φs 与束团早晚到达的相位振荡
// 原图 326×111 px，彩色示意；重建坐标轴、三个周期波形、虚线能级、束团与说明文字
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 326
#let H = 111
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2a35c8")
#let red = rgb("#d02020")
#let mag = rgb("#c020b0")
#let green = rgb("#1c8a1c")
#let orange = rgb("#d07010")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：原点 O=(38, 62)，横轴到 x=316，纵轴到 y=8
  let ox = 38
  let oy = 62
  draw.line(P(ox, oy), P(318, oy), stroke: (paint: blk, thickness: 0.7pt), mark: (end: "stealth", fill: blk, scale: 0.4))
  draw.line(P(ox, oy), P(ox, 6), stroke: (paint: blk, thickness: 0.7pt), mark: (end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(32, 70), anchor: "center", text(size: 10pt)[$O$])
  draw.content(P(48, 6), anchor: "center", text(size: 8pt)[$q V(t)$])
  draw.content(P(318, 70), anchor: "center", text(size: 10pt)[$ω_(upright("rf")) t$])
  draw.content(P(24, 26), anchor: "center", text(size: 8pt)[$q V sin phi_s$])
  // 三个周期的正弦曲线（x 从 40 到 316，周期 92px，振幅 36px）
  let wave = range(0, 220).map(i => {
    let x = 40 + i / 219 * 274
    let y = oy - 36 * calc.sin((x - 40) / 92 * 2 * calc.pi)
    P(x, y)
  })
  draw.line(..wave, stroke: (paint: blue, thickness: 0.9pt))
  // 平均能量增益虚线（y = oy - 24）
  draw.line(P(40, oy - 24), P(316, oy - 24), stroke: (paint: mag, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(300, 28), anchor: "center", text(size: 7pt, fill: mag)[平均])
  draw.content(P(300, 37), anchor: "center", text(size: 7pt, fill: mag)[能量增益])
  // 三个束团位置（同步相位 φs = 109°）：等间距
  for (bx, lab) in ((91, "B"), (183, "B'"), (275, "B''")) {
    // 束团红色椭圆
    draw.line(..range(0, 21).map(i => {
      let t = 2 * calc.pi * i / 20
      P(bx + 12 * calc.cos(t), oy + 3.2 * calc.sin(t))
    }), stroke: (paint: red, thickness: 0.7pt), close: true, fill: red)
    // 竖直引线到波形交点
    let wy = oy - 24
    draw.line(P(bx, oy - 3), P(bx, wy), stroke: (paint: blk, thickness: 0.45pt, dash: "dashed"))
    draw.content(P(bx + 4, wy - 9), anchor: "center", text(size: 10pt)[$#lab$])
  }
  draw.content(P(91, 58), anchor: "center", text(size: 7pt, fill: red)[束团])
  // φs 标注
  draw.line(P(91, oy + 4), P(91, oy + 10), stroke: 0.5pt)
  draw.content(P(91, oy + 16), anchor: "center", text(size: 8pt)[$phi_s$])
  // B'' 附近：早到（绿）与晚到（橙）离子
  let bx = 275
  draw.line(P(bx - 8, 12), P(bx - 8, oy - 3), stroke: (paint: green, thickness: 0.7pt))
  draw.line(P(bx + 8, 12), P(bx + 8, oy - 3), stroke: (paint: orange, thickness: 0.7pt, dash: "dashed"))
  // 斜坡箭头标注
  draw.line(P(bx - 12, 14), P(bx - 4, 10), stroke: (paint: orange, thickness: 0.6pt), mark: (end: "stealth", fill: orange, scale: 0.3))
  draw.line(P(bx + 12, 22), P(bx + 4, 18), stroke: (paint: orange, thickness: 0.6pt), mark: (end: "stealth", fill: orange, scale: 0.3))
  draw.content(P(bx - 10, 18), anchor: "east", text(size: 6pt, fill: orange)[$D$])
  draw.content(P(bx + 14, 26), anchor: "west", text(size: 6pt, fill: orange)[$D'$])
  // 底部说明
  draw.content(P(238, 82), anchor: "center", text(size: 6pt, fill: orange)[早 离子 ($beta > alpha$)])
  draw.content(P(238, 90), anchor: "center", text(size: 6pt, fill: green)[为 delayed ($Delta phi > 0$)])
  draw.content(P(238, 98), anchor: "center", text(size: 6pt, fill: green)[晚 离子 ($beta < alpha$)])
  draw.content(P(238, 106), anchor: "center", text(size: 6pt, fill: orange)[为 bounced ($Delta phi < 0$)])
})
