// 图 10.37  FFAG 环形加速器中工作点与场指数 k、螺旋角 ζ 的稳定性图（矩阵码绿圆、射线追踪蓝三角；红方块为设计点）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 6.02cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1358
#let H = 545
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2e9e5a")
#let blue = rgb("#3a6fb0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：ζ vs k =================
  let lx0 = 52
  let lx1 = 652
  let ly0 = 28
  let ly1 = 512
  let LX(v) = lx0 + v / 7 * (lx1 - lx0)
  let LY(v) = ly1 - v / 70 * (ly1 - ly0)
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  for k in range(0, 8) {
    draw.line(P(LX(k), ly1), P(LX(k), ly1 - 9), stroke: 0.6pt)
    draw.line(P(LX(k), ly0), P(LX(k), ly0 + 9), stroke: 0.6pt)
    draw.content(P(LX(k), ly1 + 14), anchor: "north", text(7pt)[#k])
  }
  for k in range(0, 8) {
    let v = k * 10
    draw.line(P(lx0, LY(v)), P(lx0 + 9, LY(v)), stroke: 0.6pt)
    draw.line(P(lx1, LY(v)), P(lx1 - 9, LY(v)), stroke: 0.6pt)
    draw.content(P(lx0 - 8, LY(v)), anchor: "east", text(7pt)[#v])
  }
  draw.content(P(lx0 + 42, ly0 + 12), anchor: "west", text(9pt)[ζ (deg)])
  draw.content(P(lx1 - 80, ly1 - 34), anchor: "west", text(9pt)[k])
  // 矩阵码：三角网格绿点，覆盖 k 0..6.4，ζ 0..53°
  for i in range(0, 33) {
    for j in range(0, 20) {
      let kk = 0.10 + i * 0.21 + calc.rem(j, 2) * 0.105
      let zeta = 0.6 + j * 2.8
      if kk <= 6.45 and zeta <= 53.5 {
        draw.circle(P(LX(kk), LY(zeta)), radius: 4.3 * u, fill: green, stroke: none)
      }
    }
  }
  // 射线追踪蓝空心三角：位于每个绿点上方约 2.4°
  for i in range(0, 33) {
    for j in range(0, 20) {
      let kk = 0.10 + i * 0.21 + calc.rem(j, 2) * 0.105
      let zeta = 0.6 + j * 2.8 + 2.4
      if kk <= 6.5 and zeta <= 55.5 {
        let c = P(LX(kk), LY(zeta))
        let s = 5.2 * u
        draw.line((c.at(0) - s, c.at(1) - s * 0.75), (c.at(0) + s, c.at(1) - s * 0.75), (c.at(0), c.at(1) + s * 0.9), close: true, stroke: (paint: blue, thickness: 0.7pt), fill: none)
      }
    }
  }
  // 设计点红方块
  draw.rect(P(LX(4.415) - 7, LY(50.36) - 7), P(LX(4.415) + 7, LY(50.36) + 7), fill: rgb("#e02020"), stroke: none)
  // 图例
  draw.content(P(560, 34), anchor: "east", text(7pt)[k=4.415, ζ=50.36deg])
  draw.rect(P(580, 30), P(596, 46), fill: rgb("#e02020"), stroke: none)
  draw.content(P(548, 62), anchor: "east", text(7pt)[矩阵码])
  draw.circle(P(566, 62), radius: 4.3 * u, fill: green, stroke: none)
  draw.content(P(548, 86), anchor: "east", text(7pt)[射线追踪])
  let c = P(588, 86); let s = 6 * u
  draw.line((c.at(0) - s, c.at(1) - s * 0.7), (c.at(0) + s, c.at(1) - s * 0.7), (c.at(0), c.at(1) + s * 0.85), close: true, stroke: (paint: blue, thickness: 0.8pt), fill: none)

  // ================= 右：νZ vs νR =================
  let rx0 = 786
  let rx1 = 1346
  let rX(v) = rx0 + (v - 0.75) / 3.9 * (rx1 - rx0)
  let rY(v) = ly1 - (v - 0.05) / 4.6 * (ly1 - ly0)
  draw.rect(P(rx0, ly0), P(rx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  for k in range(0, 10) {
    let v = 1.0 + k * 0.5
    draw.line(P(rX(v), ly1), P(rX(v), ly1 - 9), stroke: 0.6pt)
    draw.line(P(rX(v), ly0), P(rX(v), ly0 + 9), stroke: 0.6pt)
    draw.content(P(rX(v), ly1 + 14), anchor: "north", text(7pt)[#(if calc.rem(k, 2) == 0 { str(v) } else { str(v) + "5" })])
  }
  for k in range(0, 10) {
    let v = k * 0.5
    draw.line(P(rx0, rY(v)), P(rx0 + 9, rY(v)), stroke: 0.6pt)
    draw.line(P(rx1, rY(v)), P(rx1 - 9, rY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 8, rY(v)), anchor: "east", text(7pt)[#(if k == 0 { "0" } else if calc.rem(k, 2) == 0 { str(calc.round(v, digits: 1)) } else { str(calc.round(v, digits: 1)) })])
  }
  draw.content(P(rx0 + 50, ly0 + 10), anchor: "west", text(9pt)[ν_Z])
  draw.content(P(rx1 - 70, ly1 - 40), anchor: "west", text(9pt)[ν_R])
  // 稳定性区：斜向楔形网格（矩阵码绿点与射线追踪蓝三角交替，密度减半）
  for i in range(0, 38) {
    for j in range(0, 31) {
      let nuR = 0.95 + i * 0.078 + j * 0.105
      let nuZ = 1.12 + j * 0.115 + i * 0.014
      let lower = 0.45 + 0.60 * (nuR - 0.95) + 0.06 * calc.sin(nuR * 4)
      let upper = 1.05 + 0.98 * (nuR - 0.8) + 0.10 * calc.sin(nuR * 3)
      if nuR >= 0.98 and nuR <= 4.35 and nuZ >= lower and nuZ <= upper and nuZ <= 4.25 {
        if calc.rem(i + j, 2) == 0 {
          draw.circle(P(rX(nuR), rY(nuZ)), radius: 4.0 * u, fill: green, stroke: none)
        } else {
          let c = P(rX(nuR), rY(nuZ)); let s = 5.0 * u
          draw.line((c.at(0) - s, c.at(1) - s * 0.7), (c.at(0) + s, c.at(1) - s * 0.7), (c.at(0), c.at(1) + s * 0.85), close: true, stroke: (paint: blue, thickness: 0.7pt), fill: none)
        }
      }
    }
  }
  // 设计点红方块 (νR=2.86, νZ=1.98)
  draw.rect(P(rX(2.86) - 6, rY(1.98) - 6), P(rX(2.86) + 6, rY(1.98) + 6), fill: rgb("#e02020"), stroke: none)
  // 图例
  draw.content(P(1296, 30), anchor: "east", text(7pt)[k=4.415, ζ=50.36 deg])
  draw.rect(P(1312, 26), P(1328, 42), fill: rgb("#e02020"), stroke: none)
  draw.content(P(1284, 58), anchor: "east", text(7pt)[矩阵码])
  draw.circle(P(1302, 58), radius: 4.0 * u, fill: green, stroke: none)
  draw.content(P(1284, 82), anchor: "east", text(7pt)[射线追踪])
  let c = P(1324, 82); let s = 6 * u
  draw.line((c.at(0) - s, c.at(1) - s * 0.7), (c.at(0) + s, c.at(1) - s * 0.7), (c.at(0), c.at(1) + s * 0.85), close: true, stroke: (paint: blue, thickness: 0.8pt), fill: none)
})
