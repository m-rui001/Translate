// ============================================================
//  图：群体编码（FoN_OER_38-3_Population-Coding，1281x~600）
//  5 个神经元对 5 种运动方向（左、左上、上、右上、右）的放电率
//  条形图：单个神经元的调谐曲线较宽，群体编码可精确表示方向。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 方向箭头：dir 0..4 对应 左、左上、上、右上、右
#let dir-arrow(x, y, dir) = {
  let ang = (180 - dir * 45) * 1deg
  let dx = calc.cos(ang) * 55
  let dy = -calc.sin(ang) * 55
  draw.line(P(x - dx / 2, y - dy / 2), P(x + dx / 2, y + dy / 2), stroke: 2.4pt + black)
  let hx = x + dx / 2
  let hy = y + dy / 2
  draw.line(P(hx, hy), P(hx - calc.cos(ang - 0.6rad) * 18, hy - calc.sin(ang - 0.6rad) * 18), stroke: 2.4pt + black)
  draw.line(P(hx, hy), P(hx - calc.cos(ang + 0.6rad) * 18, hy - calc.sin(ang + 0.6rad) * 18), stroke: 2.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // 顶部方向箭头
  T(P(760, 40), [运动], size: 14pt, anchor: "end")
  T(P(760, 68), [方向], size: 14pt, anchor: "end")
  let dx0 = 850
  let gap = 110
  for d in range(5) { dir-arrow(dx0 + d * gap, 60, d) }
  draw.line(P(800, 100), P(1260, 100), stroke: 1.6pt + black)

  // 放电率矩阵：rate[row][dir] 高度（0..5）
  let rates = (
    (5.0, 4.0, 3.0, 1.6, 0.4),
    (3.2, 5.0, 3.6, 2.4, 1.0),
    (1.0, 2.4, 5.0, 3.0, 1.6),
    (0.8, 1.6, 3.2, 5.0, 4.0),
    (0.1, 0.8, 2.0, 3.6, 5.0),
  )
  let y0 = 120
  let rh = 95
  for r in range(5) {
    let ry = y0 + r * rh
    T(P(740, ry + 20), [神经元], size: 13pt, anchor: "end")
    T(P(830, ry + 20), [ (r + 1)], size: 13pt, anchor: "end")
    // 放一行分解：Neuron N firing rate
    T(P(740, ry + 48), [放电率], size: 13pt, anchor: "end")
    // 基线
    draw.line(P(800, ry + 70), P(1250, ry + 70), stroke: 1.8pt + black)
    for d in range(5) {
      let bx = dx0 + d * gap - 24
      let h = rates.at(r).at(d) * 13
      draw.rect(P(bx, ry + 70 - h), P(bx + 48, ry + 70), fill: black, stroke: 1pt + black)
    }
  }
})
