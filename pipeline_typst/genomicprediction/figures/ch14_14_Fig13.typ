// 图 14.13：Fourier（上）与 B 样条（下）函数回归的观测-预测散点图及残差正态 Q-Q 图
#import "../fig_common.typ": *
#let W = 1381
#let H = 1140
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rnd = lcg(1413, 5000)
  let R(i, k) = rnd.at(i * 8 + k)
  // 空心菱形数据点（半对角 h 像素）
  let diamond(x, y, h) = {
    draw.line(P(x, y - h), P(x + h, y), P(x, y + h), P(x - h, y), close: true, fill: white, stroke: (paint: black, thickness: 1.1pt))
  }
  // 左列：观测 vs 预测
  let scatter(bx0, bx1, by0, by1, shift, noise) = {
    let vmin = 1.3
    let vmax = 7.7
    let xm(v) = bx0 + (v - vmin) / (vmax - vmin) * (bx1 - bx0)
    let ym(v) = by1 - (v - vmin) / (vmax - vmin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1.1pt))
    for t in (2, 3, 4, 5, 6, 7) {
      draw.line(P(xm(t), by1), P(xm(t), by1 + 12), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(xm(t), by1 + 34), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
      draw.line(P(bx0, ym(t)), P(bx0 - 12, ym(t)), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(bx0 - 34, ym(t)), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    }
    draw.line(P(xm(1.6), ym(1.6)), P(xm(7.5), ym(7.5)), stroke: (paint: black, thickness: 1pt))
    for i in range(100) {
      let obs = 1.8 + R(i, 0) * 5.6
      let pred = obs + shift + (R(i, 1) - 0.5) * noise
      diamond(xm(obs), ym(pred), 5.5)
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 82), text(font: sans-font, size: 12pt, "y（观测值）"), anchor: "center", padding: 0pt)
    draw.content(P(bx0 - 62, (by0 + by1) / 2), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "yp（预测值）")), anchor: "center", padding: 0pt)
  }
  // 右列：正态 Q-Q 图
  let qq(bx0, bx1, by0, by1, seedoff, ty) = {
    let xmin = -2.8
    let xmax = 2.8
    let ymin = -3.0
    let ymax = 3.4
    let xm(v) = bx0 + (v - xmin) / (xmax - xmin) * (bx1 - bx0)
    let ym(v) = by1 - (v - ymin) / (ymax - ymin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1.1pt))
    draw.content(P((bx0 + bx1) / 2, ty), text(font: sans-font, size: 13pt, weight: "bold", "正态 Q-Q 图"), anchor: "center", padding: 0pt)
    for t in (-2, -1, 0, 1, 2) {
      draw.line(P(xm(t), by1), P(xm(t), by1 + 12), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(xm(t), by1 + 34), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    }
    for t in (-2, -1, 0, 1, 2, 3) {
      draw.line(P(bx0, ym(t)), P(bx0 - 12, ym(t)), stroke: (paint: black, thickness: 0.8pt))
      draw.content(P(bx0 - 32, ym(t)), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    }
    // 参考直线
    draw.line(P(xm(-2.6), ym(-2.6 * 0.82)), P(xm(2.6), ym(2.6 * 0.82)), stroke: (paint: black, thickness: 1pt))
    for i in range(100) {
      let z = -2.4 + 4.8 * (i + 0.5) / 100
      let q = 0.82 * z + 0.02 * z * z * z * R(i, 2 + seedoff) + (R(i, 3 + seedoff) - 0.5) * 0.14
      diamond(xm(z), ym(q), 5.0)
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 82), text(font: sans-font, size: 12pt, "理论分位数"), anchor: "center", padding: 0pt)
    draw.content(P(bx0 - 62, (by0 + by1) / 2), text(font: sans-font, size: 12pt, rotate(-90deg, reflow: true, "样本分位数")), anchor: "center", padding: 0pt)
  }
  scatter(114, 656, 40, 400, 0.0, 1.2)
  qq(837, 1378, 40, 400, 0, 18)
  scatter(114, 656, 635, 995, 0.0, 1.1)
  qq(837, 1378, 635, 995, 1, 612)
})
