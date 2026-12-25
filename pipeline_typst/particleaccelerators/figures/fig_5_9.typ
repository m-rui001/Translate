// 图 5.9  横向偏移（散点）与 (Y0-1.22)·p0/p（实线）随圈数变化（zpop 绘图）
// 原图 213×146 px；以像素坐标手工重建坐标框、数据点与曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8.4cm, height: 5.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.4pt)
#let W = 213
#let H = 146
#let u = 8.4 / W
#let P(x, y) = (x * u, -y * u)
#let black = rgb("#222222")
#let blue = rgb("#1a3fd0")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(108, 10), anchor: "center", text(size: 4.8pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(120, 22), anchor: "center", text(size: 4.4pt)[B_Zgoubi.fai  Y 随圈数变化])
  // 坐标框：左 36，右 208，上 30，下 132
  draw.rect(P(36, 30), P(208, 132), stroke: (paint: black, thickness: 0.45pt), fill: none)
  // x 轴 1..10，y 轴 -0.4..0.5
  let xmap(x) = 36 + (x - 1) / 9 * 172
  let ymap(y) = 132 - (y + 0.4) / 0.9 * 102
  for k in range(1, 11) {
    draw.line(P(xmap(k), 132), P(xmap(k), 135), stroke: (paint: black, thickness: 0.35pt))
    draw.content(P(xmap(k), 139), anchor: "center", text(size: 3.6pt)[#k])
  }
  for (k, lab) in ((-0.4, "-0.4"), (-0.3, "-0.3"), (-0.2, "-0.2"), (-0.1, "-0.1"), (0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) {
    let yy = ymap(k)
    if yy > 29 {
      draw.line(P(36, yy), P(39, yy), stroke: (paint: black, thickness: 0.35pt))
      draw.content(P(33, yy), anchor: "east", text(size: 3.4pt)[#lab])
    }
  }
  // 实线：(Y0-1.22)*p0/p 随圈数衰减
  let pts = range(0, 60).map(i => {
    let x = 1 + i / 59 * 8.2
    let y = 0.47 * calc.pow(x, -0.9) - 0.02
    P(xmap(x), ymap(y))
  })
  draw.line(..pts, stroke: (paint: red, thickness: 0.7pt))
  // 散点（标记）：按原图分布绘出几组环状点列
  for i in range(0, 48) {
    let t = i * 0.37
    let x = 1.2 + (calc.rem(i, 9)) * 0.86 + 0.18 * calc.sin(t)
    let base = 0.26 * (1 - (calc.rem(i, 9)) / 10)
    let y = base + 0.16 * calc.sin(t * 1.7 + calc.rem(i, 4))
    draw.circle(P(xmap(x), ymap(y)), radius: 0.55 * u, fill: blue, stroke: none)
  }
  draw.content(P(150, 142), anchor: "center", text(size: 4pt)[圈数])
})
