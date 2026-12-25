// 图 10.5  径向（直 EFB）或螺旋（虚线，螺旋角 ζ）FFAG 扇形偶极子的几何参数
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 9.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.2pt)
#let W = 886
#let H = 704
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f3fb5")
#let red = rgb("#d43c2a")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 环中心 O 与两条径向边线（含延长）
  let O = (445, 690)
  let L = (245, 280)
  let R = (650, 280)
  // 垂直中心线（自 O 向上）
  draw.line(P(446, 688), P(446, 135), stroke: (paint: black, thickness: 0.9pt))
  // 径向边线 O→L（延长至左上）、O→R（延长至右上）
  draw.line(P(432, 688), P(140, 118), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(458, 688), P(725, 75), stroke: (paint: black, thickness: 0.9pt))
  // 半径 R 弧（黑色，圆心 O，穿过 L、R）
  let arc(Rad, a0, a1, col, th: 0.9pt, dash: "solid") = {
    let pts = ()
    for k in range(0, 101) {
      let a = a0 + (a1 - a0) * k / 100
      pts.push(P(O.at(0) + Rad * calc.cos(a), O.at(1) + Rad * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: th, dash: dash))
  }
  // 角度：L 方向 atan2(280-690, 245-445) = atan2(-410,-200) = -116°；R 方向 atan2(-410,205) = -63.4°
  arc(466, -116.1deg, -63.4deg, black)
  // 闭合轨道半径 ρ 弧（蓝色，位于 R 弧上方）
  let pts2 = ()
  for k in range(0, 101) {
    let t = k / 100
    let x = 248 + (648 - 248) * t
    let y = 172 + 108 * calc.pow(2 * t - 1, 2)
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: (paint: blue, thickness: 1.1pt))
  // 水平弦线 L—R（黑色）
  draw.line(P(L.at(0), L.at(1)), P(R.at(0), R.at(1)), stroke: (paint: black, thickness: 1pt))
  // 两条径向虚线延长（L 向左下、R 向右下）
  draw.line(P(L.at(0), L.at(1)), P(4, 385), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(R.at(0), R.at(1)), P(886, 395), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // EFB 线（垂直于径向边，L 与 R 处）
  draw.line(P(203, 82), P(260, 328), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(643, 326), P(712, 98), stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(248, 100), anchor: "center", text(9.2pt, rotate(-70deg)[EFB]))
  draw.content(P(690, 92), anchor: "center", text(9.2pt, rotate(68deg)[EFB]))
  // 直角标记（L、R）
  draw.line(P(245, 296), P(260, 302), P(252, 320), stroke: 0.7pt)
  draw.line(P(648, 296), P(632, 300), P(640, 316), stroke: 0.7pt)
  // 螺旋角 ζ 与红色虚线（左侧与右侧）
  draw.line(P(0, 165), P(333, 248), P(420, 388), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(650, 0), P(648, 270), P(660, 470), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  // ζ 角弧（EFB 与红色虚线之间）
  draw.line(P(140, 158), P(196, 92), stroke: (paint: red, thickness: 0.8pt))
  draw.content(P(122, 150), anchor: "center", text(12pt, fill: red)[$ζ$])
  // π/N 角弧（垂直中心线与 O→L 之间）
  let arc2 = ()
  for k in range(0, 41) {
    let a = -90deg - 26.1deg * k / 40
    arc2.push(P(O.at(0) + 150 * calc.cos(a), O.at(1) + 150 * calc.sin(a)))
  }
  draw.line(..arc2, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(393, 452), anchor: "center", text(12pt, fill: blue)[$π \/ N$])
  // 扇形角 A 的圆弧（O 处）
  let arc3 = ()
  for k in range(0, 61) {
    let a = -116.1deg + 52.7deg * k / 60
    arc3.push(P(O.at(0) + 95 * calc.cos(a), O.at(1) + 95 * calc.sin(a)))
  }
  draw.line(..arc3, stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(436, 600), anchor: "center", text(12pt)[A])
  draw.content(P(486, 672), anchor: "center", text(12pt)[O])
  draw.content(P(318, 512), anchor: "center", text(11pt)[R])
  draw.content(P(550, 392), anchor: "center", text(12pt, fill: blue)[ρ])
})
