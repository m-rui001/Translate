// 图 14.14：惩罚函数回归（PFR）与函数回归（FR）预测均方误差对比（绿色为 PFR 更优）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1186
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rnd = lcg(1414, 4000)
  let R(i, k) = rnd.at(i * 5 + k)
  let panel(bx0, bx1, title, seedoff, ngreen, nblack) = {
    let by0 = 72.0
    let by1 = 999.0
    let vmin = 0.05
    let vmax = 1.55
    let xm(v) = bx0 + (v - vmin) / (vmax - vmin) * (bx1 - bx0)
    let ym(v) = by1 - (v - vmin) / (vmax - vmin) * (by1 - by0)
    draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: (paint: black, thickness: 1.1pt))
    draw.content(P((bx0 + bx1) / 2, 34), text(font: sans-font, size: 13pt, title), anchor: "center", padding: 0pt)
    // 小刻度
    for k in range(1, 16) {
      let t = k * 0.1
      draw.line(P(xm(t), by1), P(xm(t), by1 + 6), stroke: (paint: black, thickness: 0.7pt))
      draw.line(P(bx0, ym(t)), P(bx0 - 6, ym(t)), stroke: (paint: black, thickness: 0.7pt))
    }
    for t in (0.2, 0.6, 1.0, 1.4) {
      draw.line(P(xm(t), by1), P(xm(t), by1 + 12), stroke: (paint: black, thickness: 0.9pt))
      draw.content(P(xm(t), by1 + 38), text(font: sans-font, size: 12pt, str(t)), anchor: "center", padding: 0pt)
      draw.line(P(bx0, ym(t)), P(bx0 - 12, ym(t)), stroke: (paint: black, thickness: 0.9pt))
      draw.content(P(bx0 - 38, ym(t)), text(font: sans-font, size: 12pt, str(t)), anchor: "center", padding: 0pt)
    }
    // 1:1 对角线
    draw.line(P(xm(0.05), ym(0.05)), P(xm(1.55), ym(1.55)), stroke: (paint: black, thickness: 1.1pt))
    // 绿色：PFR 更优（点位于对角线上方，即 y < x）；黑色：FR 更优或相当
    for i in range(ngreen + nblack) {
      let mse_fr = 0.12 + R(i, 0 + seedoff) * 1.28
      let better = i < ngreen
      let mse_pfr = if better {
        calc.max(0.06, mse_fr * (0.52 + R(i, 1 + seedoff) * 0.35))
      } else {
        calc.min(1.52, mse_fr * (1.02 + R(i, 1 + seedoff) * 0.20))
      }
      let col = if better { rgb("#5fc35f") } else { rgb("#1a1a1a") }
      draw.circle(P(xm(mse_pfr), ym(mse_fr)), radius: 7.5 * u, fill: white, stroke: (paint: col, thickness: 1.4pt))
    }
    draw.content(P((bx0 + bx1) / 2, by1 + 86), text(font: sans-font, size: 13pt, "MSE PFR"), anchor: "center", padding: 0pt)
    draw.content(P(bx0 - 70, (by0 + by1) / 2), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "MSE FR")), anchor: "center", padding: 0pt)
  }
  panel(185, 632, "傅里叶", 0, 75, 28)
  panel(930, 1376, "B 样条", 2000, 50, 25)
})
