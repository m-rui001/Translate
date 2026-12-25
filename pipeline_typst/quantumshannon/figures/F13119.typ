// F13119：玻色信道（η=3/4）的经典-量子与经典-纠缠权衡曲线（(a) 与 (b) 两面板）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 722 / 1699, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1699
#let H = 722
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let blue = rgb("#1a3e8e")
#let red = rgb("#c04040")

#let T(x, y, body, sz: 22, anchor: "center", rot: 0deg) = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: "Arial", size: L(sz), fill: ink, body))
)
#let Legend(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(2)))
  draw.line(P(x0 + 14, y0 + 22), P(x0 + 80, y0 + 22), stroke: (paint: blue, thickness: L(3)))
  T(x0 + 90, y0 + 22, "权衡编码", sz: 20, anchor: "start")
  draw.line(P(x0 + 14, y0 + 48), P(x0 + 80, y0 + 48), stroke: (paint: red, thickness: L(3), dash: "dashed"))
  T(x0 + 90, y0 + 48, "时分复用", sz: 20, anchor: "start")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  T(425, 26, "玻色信道经典-量子权衡（η = 3/4）", sz: 24)
  T(1255, 26, "玻色信道经典-纠缠权衡（η = 3/4）", sz: 24)

  // ===== (a) 左面板：x 经典通信率 0..9，y 量子通信率 0..1 =====
  // 绘图框 x 120..710, y 65..585
  draw.rect(P(120, 65), P(710, 585), fill: none, stroke: (paint: ink, thickness: L(2)))
  for i in range(10) {
    let x = 120 + i * (590 / 9)
    draw.line(P(x, 575), P(x, 585), stroke: (paint: ink, thickness: L(2)))
    T(x, 606, str(i), sz: 20)
  }
  for i in range(6) {
    let y = 585 - i * (520 / 5)
    draw.line(P(120, y), P(130, y), stroke: (paint: ink, thickness: L(2)))
    T(106, y + 2, if i == 0 { "0" } else if i == 5 { "1" } else { str(i / 5) }, sz: 20, anchor: "end")
  }
  // 红色虚线 time-sharing： (0,1) → (9,0)
  draw.line(P(120, 65), P(710, 585), stroke: (paint: red, thickness: L(3), dash: "dashed"))
  // 蓝色实线 trade-off：从 (0,1) 下凸到 (9,0)
  let pts = ()
  for i in range(101) {
    let t = i / 100
    let x = 120 + t * 590
    let y = 585 - calc.pow(1 - t, 0.55) * 520
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: L(3.5)))
  T(415, 665, "(a)", sz: 24)
  T(415, 698, "经典通信速率（比特/信道使用）", sz: 22)
  T(50, 325, "量子通信速率（量子比特/信道使用）", sz: 22, rot: -90deg)
  Legend(430, 90, 660, 160)

  // ===== (b) 右面板：x 经典通信率 9..11，y 纠缠消耗率 0..9 =====
  // 绘图框 x 990..1560, y 65..585
  draw.rect(P(990, 65), P(1560, 585), fill: none, stroke: (paint: ink, thickness: L(2)))
  let xs = (9, 9.5, 10, 10.5, 11)
  for i in range(5) {
    let x = 990 + i * (570 / 4)
    draw.line(P(x, 575), P(x, 585), stroke: (paint: ink, thickness: L(2)))
    T(x, 606, str(xs.at(i)), sz: 20)
  }
  for i in range(10) {
    let y = 585 - i * (520 / 9)
    draw.line(P(990, y), P(1000, y), stroke: (paint: ink, thickness: L(2)))
    T(976, y + 2, str(i), sz: 20, anchor: "end")
  }
  // 红色虚线：(9,0) → (11,9)
  draw.line(P(990, 585), P(1560, 65), stroke: (paint: red, thickness: L(3), dash: "dashed"))
  // 蓝色实线：从 (9,0) 上凸到 (10.7,8.9)
  let pts2 = ()
  for i in range(101) {
    let t = i / 100
    let x = 990 + t * (570 * 1.7 / 2)
    let y = 585 - calc.pow(t, 1.7) * 520 * (8.9 / 9)
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: (paint: blue, thickness: L(3.5)))
  T(1275, 665, "(b)", sz: 24)
  T(1275, 698, "经典通信速率（比特/信道使用）", sz: 22)
  T(920, 325, "纠缠消耗速率", sz: 22, rot: -90deg)
  Legend(1310, 500, 1540, 570)
})
