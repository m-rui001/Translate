// =====================================================================
// 图 7.54 —— 函数数量随变量引用数的变化（两面板，对数纵轴）
// 原图：figures/7.54.png（773×1649 px）
// 上面板横轴：对同一变量的引用（0–50）；下面板：对所有变量的引用（0–50）。
// 红色 功能、绿色 外部、蓝色 文件；实线/虚线两套曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.0
#let u = W / 773
#set page(width: W*1cm, height: 1649 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")

#let panel(yt, title) = {
  let (x0, x1, y1) = (90, 700, yt + 270)
  draw.line(P(x0, yt), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("0", "10", "20", "30", "40", "50").enumerate() {
    let x = x0 + i * (x1 - x0) / 5
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 22), text(size: 7.5pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "100", "10000").enumerate() {
    let y = y1 - i * (y1 - yt) / 2
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 7.5pt)[#t], anchor: "east")
  }
  draw.content(P(395, y1 + 55), [对所有变量的引用], anchor: "center")
  draw.content(P(36, yt + 135), text(rotate(-90deg, reflow: true)[函数]), anchor: "center")
  // 曲线：红降最缓，绿中，蓝最快
  for (k, col) in (RD, GR, BL).enumerate() {
    let decay = 0.04 + 0.035 * k
    for solid in (true, false) {
      let pts = ()
      for i in range(41) {
        let n = i * 50 / 40
        let lv = 4.2 - decay * n - (if solid { 0 } else { 0.5 })
        lv += 0.15 * calc.sin(i * 1.7 + k)
        pts.push(P(x0 + n / 50 * (x1 - x0), y1 - calc.max(0.05, calc.min(1, lv / 4.2)) * (y1 - yt)))
      }
      for i in range(40) { draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: col, thickness: 1.2pt, dash: if solid { none } else { "dashed" })) }
    }
  }
  for (k, lab) in ("功能", "外部", "文件").enumerate() {
    let lx = 330; let ly = yt + 20 + k * 25
    draw.rect(P(lx, ly - 10), P(lx + 12, ly + 2), fill: (RD, GR, BL).at(k), stroke: none)
    draw.content(P(lx + 18, ly - 4), text(size: 7.5pt)[#lab], anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(773, 1649), fill: white, stroke: none)
  panel(40, "对同一变量的引用")
  panel(430, "对所有变量的引用")
})
