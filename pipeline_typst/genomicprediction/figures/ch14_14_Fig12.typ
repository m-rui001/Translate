// 图 14.12：两个函数回归模型观测值与拟合值的比较（左：Fourier，右：B 样条）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1279
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rnd = lcg(1412, 5000)
  let R(i, k) = rnd.at(i * 8 + k)
  let panel(bx0, bx1, title1, title2) = {
    let by0 = 130.0
    let by1 = 1100.0
    let vmin = 1.3
    let vmax = 7.7
    let xm(v) = bx0 + (v - vmin) / (vmax - vmin) * (bx1 - bx0)
    let ym(v) = by1 - (v - vmin) / (vmax - vmin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1.2pt))
    draw.content(P((bx0 + bx1) / 2, 45), text(font: sans-font, size: 13pt, weight: "bold", title1), anchor: "center", padding: 0pt)
    draw.content(P((bx0 + bx1) / 2, 82), text(font: sans-font, size: 13pt, weight: "bold", title2), anchor: "center", padding: 0pt)
    for t in (2, 3, 4, 5, 6, 7) {
      draw.line(P(xm(t), by1), P(xm(t), by1 + 14), stroke: (paint: black, thickness: 0.9pt))
      draw.content(P(xm(t), by1 + 42), text(font: sans-font, size: 12pt, str(t)), anchor: "center", padding: 0pt)
      draw.line(P(bx0, ym(t)), P(bx0 - 14, ym(t)), stroke: (paint: black, thickness: 0.9pt))
      draw.content(P(bx0 - 40, ym(t)), text(font: sans-font, size: 12pt, str(t)), anchor: "center", padding: 0pt)
    }
    // 1:1 对角线
    draw.line(P(xm(1.6), ym(1.6)), P(xm(7.5), ym(7.5)), stroke: (paint: black, thickness: 1.1pt))
    // 100 个观测-拟合散点（空心圆）
    for i in range(100) {
      let obs = 1.8 + R(i, 0) * 5.5
      let pred = obs + (R(i, 1) - 0.48) * 1.5
      draw.circle(P(xm(obs), ym(pred)), radius: 5.0 * u, fill: white, stroke: (paint: black, thickness: 1.1pt))
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 90), text(font: sans-font, size: 13pt, "y（观测值）"), anchor: "center", padding: 0pt)
    draw.content(P(bx0 - 78, (by0 + by1) / 2), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "yp（预测值）")), anchor: "center", padding: 0pt)
  }
  panel(168, 625, "傅里叶基函数", "x(t) 29 个，B(t) 21 个")
  panel(896, 1351, "B 样条基函数", "x(t) 16 个，B(t) 21 个")
})
