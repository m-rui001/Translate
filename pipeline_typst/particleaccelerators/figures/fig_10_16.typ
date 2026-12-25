// 图 10.17  RACCAM 螺旋扇形偶极子与 2π/10 单元草图：O、EFB、R、ρ、θ、A、ζ 与参考轨道
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 12.49cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.9pt)
#let W = 614
#let H = 697
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f3fa8")
#let red = rgb("#d43c2a")
#let green = rgb("#4aa050")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let O = (524, 668)
  // 从 O 发出的多条径向线（扇形边界）
  draw.line(P(O.at(0), O.at(1)), P(58, 16), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(O.at(0), O.at(1)), P(482, 4), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(O.at(0), O.at(1)), P(590, 78), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(O.at(0), O.at(1)), P(538, 132), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(O.at(0), O.at(1)), P(306, 470), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(O.at(0), O.at(1)), P(0, 362), stroke: (paint: black, thickness: 0.9pt))
  // 蓝色粗弧：参考轨道（上弧 + 右端折返）
  draw.line(P(76, 120), P(126, 74), P(190, 44), P(260, 38), P(330, 58), P(390, 108), P(432, 180), P(446, 250), P(430, 314),
    P(368, 292), P(302, 276), stroke: (paint: blue, thickness: 2.8pt))
  // 绿色虚线 EFB（入口左、出口右）
     draw.line(P(26, 160), P(100, 250), stroke: (paint: green, thickness: 2.6pt, dash: (6pt, 4pt)))
  draw.line(P(14, 168), P(88, 258), stroke: (paint: green, thickness: 2.6pt, dash: (6pt, 4pt)))
  draw.line(P(358, 10), P(430, 190), P(466, 310), stroke: (paint: green, thickness: 2.6pt, dash: (6pt, 4pt)))
  draw.line(P(372, 4), P(444, 184), P(478, 300), stroke: (paint: green, thickness: 2.6pt, dash: (6pt, 4pt)))
  // 红色虚线：参考轨迹（自左下穿过场区到右）
  draw.line(P(0, 392), P(190, 270), P(320, 176), P(410, 150), P(614, 162), stroke: (paint: red, thickness: 2.6pt, dash: (5pt, 4pt)))
  // 红色实线：局部曲率半径 ρ 与中心
  draw.line(P(326, 286), P(388, 332), P(420, 350), stroke: (paint: red, thickness: 1.4pt))
  // 弧线：2π/N 小角（中心处）
  draw.line(P(302, 300), P(336, 320), stroke: (paint: red, thickness: 1.2pt))
  draw.line(P(310, 286), P(340, 306), stroke: (paint: red, thickness: 1.2pt))
  // R 箭头（自 (336,292) 指向弧/顶点 (346,180)）
  draw.line(P(338, 288), P(346, 186), stroke: (paint: black, thickness: 1.6pt), mark: (end: "stealth", fill: black, scale: 0.8))
  // θ、A、2π/N 角弧（O 附近）
  let arcO(r, a0, a1, th: 1.2pt) = {
    let pts = ()
    for k in range(0, 21) {
      let a = a0 + (a1 - a0) * k / 20
      // 屏幕角度：O 上方（y 轴向上取负）
      pts.push(P(O.at(0) + r * calc.cos(a), O.at(1) - r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: th))
  }
  // 各径向线方向角（屏幕，y 向上）：到 (58,16): atan2(652, -466)=125.6°? 用几何估算
  arcO(150, 78deg, 98deg)
  arcO(118, 55deg, 78deg)
  arcO(84, 38deg, 55deg)
  // 标注
  draw.content(P(26, 104), anchor: "center", text(9.5pt)[$ζ$])
  draw.content(P(300, 300), anchor: "center", text(11pt)[R])
  draw.content(P(330, 278), anchor: "center", text(8.9pt)[$2π \/ N$])
  draw.content(P(342, 318), anchor: "center", text(9.5pt, fill: red)[$ρ$])
  draw.content(P(304, 468), anchor: "center", text(10pt)[$θ$])
  draw.content(P(434, 554), anchor: "center", text(10pt)[A])
  draw.content(P(464, 606), anchor: "center", text(9.5pt)[$2π \/ N$])
  draw.content(P(544, 666), anchor: "center", text(14pt)[O])
  // 蓝色入口/出口 EFB 标注（旋转）
  draw.content(P(86, 180), anchor: "center", text(8pt, fill: blue, rotate(-48deg)[入射有效边界场]))
  draw.content(P(392, 118), anchor: "center", text(8pt, fill: blue, rotate(70deg)[出射有效边界场]))
  // 红色参考轨迹标注
  draw.content(P(72, 320), anchor: "center", text(10pt, fill: red, rotate(-35deg)[参考轨道]))
})
