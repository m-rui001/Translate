// 图 4.17  双纵轴图：Bz 与磁场沿 ln E 的变化（黑点、蓝/红曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 172
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(30, 18), P(214, 142), stroke: 0.5pt, fill: none)
  // 横轴 0..6 MeV
  for k in range(7) {
    let x = 30 + k * 30.7
    draw.line(P(x, 142), P(x, 137), stroke: 0.4pt)
    draw.content(P(x, 150), anchor: "center", text(4.5pt)[#(k)])
  }
  // 左轴 0.95..1.15
  for k in range(5) {
    let y = 142 - k * 28
    draw.line(P(30, y), P(35, y), stroke: 0.4pt)
    draw.content(P(26, y), anchor: "east", text(4.5pt)[#(0.95 + k * 0.05)])
  }
  // 右轴 0.4432..0.4436（用字符串刻度，避免浮点尾数 0.44339999999999996）
  let rticks = ("0.4432", "0.4433", "0.4434", "0.4435", "0.4436")
  for k in range(5) {
    let y = 142 - k * 28
    draw.line(P(214, y), P(209, y), stroke: 0.4pt)
    draw.content(P(218, y), anchor: "west", text(4.5pt, rticks.at(k)))
  }
  draw.content(P(122, 166), anchor: "center", text(5pt)[ln $E$ [MeV]])
  draw.content(P(12, 80), anchor: "center", text(5pt, rotate(-90deg)[$B_z$ [T]]))
  draw.content(P(244, 80), anchor: "center", text(5pt, rotate(-90deg)[$T_("RF")$ [ns]]))
  // 黑色水平散点（Bz 基本不变）
  for k in range(14) {
    let x = 36 + k * 12.8
    draw.circle(P(x, 32), radius: 0.8 * u, fill: rgb("#222"), stroke: none)
  }
  // 蓝色下降曲线
  let b = ()
  for k in range(41) {
    let t = k / 40
    b.push(P(32 + t * 180, 56 + 30 * calc.pow(t, 0.6) + 2 * calc.sin(t * 12)))
  }
  draw.line(..b, stroke: (paint: blue, thickness: 0.6pt))
  // 红色阶梯曲线
  let rp = ()
  for k in range(41) {
    let t = k / 40
    rp.push(P(32 + t * 180, 100 - 10 * calc.sin(t * 22) + 4 * calc.sin(t * 5)))
  }
  draw.line(..rp, stroke: (paint: red, thickness: 0.6pt))
  // 图例
  draw.line(P(130, 110), P(150, 110), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(154, 110), anchor: "west", text(4pt)[$B_z$])
  draw.line(P(130, 122), P(150, 122), stroke: (paint: red, thickness: 0.6pt))
  draw.content(P(154, 122), anchor: "west", text(4pt)[$T_("RF")$])
})
