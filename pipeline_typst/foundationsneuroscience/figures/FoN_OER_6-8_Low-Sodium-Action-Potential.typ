// ============================================================
//  图：低钠对动作电位的影响（FoN_OER_6-8_Low-Sodium-Action-Potential，1281x~520）
//  A：对照——胞外正常 Na+ 时动作电位超射至 0 mV 以上；
//  B：胞外低 Na+ 时动作电位幅度明显降低，不能超射。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 941 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let uy = u * 851 / 520
#let P(x, y) = (x * u, -y * uy)
// 膜电位图：x0,y0 左上 w,h；spikes 数；peak 高度比例（相对 0 mV）
#let vgraph(x0, y0, w, h, spikes, peak) = {
  draw.line(P(x0, y0), P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 2pt + black)
  // 0 mV 刻度
  draw.line(P(x0 - 8, y0 + h * 0.28), P(x0 + 8, y0 + h * 0.28), stroke: 1.8pt + black)
  T(P(x0 - 14, y0 + h * 0.28), [0], size: 10pt, anchor: "end")
  draw.content(P(x0 - 55, y0 + h / 2), rotate(-90deg, reflow: true, text(size: 9pt)[膜电位（mV）]), anchor: "center")
  // 静息虚线
  let yr = y0 + h * 0.78
  for i in range(15) {
    draw.line(P(x0 + 140 + i * 16, yr), P(x0 + 148 + i * 16, yr), stroke: 1.4pt + rgb("#666666"))
  }
  T(P(x0 + w + 20, yr - 10), [静息膜], size: 8pt, anchor: "start")
  T(P(x0 + w + 20, yr + 16), [电位], size: 8pt, anchor: "start")
  // 曲线
  let oc = 2.2pt + black
  let sx = x0 + 20
  let step = (w - 40) / spikes
  draw.line(P(sx, yr), P(sx + step * 0.4, yr), stroke: oc)
  for k in range(spikes) {
    let bx = sx + k * step
    // 小去极化包
    draw.bezier(P(bx + step * 0.4, yr), P(bx + step * 0.52, yr - 25), P(bx + step * 0.44, yr - 12), P(bx + step * 0.48, yr - 18), stroke: oc)
    draw.bezier(P(bx + step * 0.52, yr - 25), P(bx + step * 0.56, yr - 40), P(bx + step * 0.53, yr - 32), P(bx + step * 0.55, yr - 36), stroke: oc)
    // 主峰
    let ytop = y0 + h * 0.78 - h * 0.62 * peak
    draw.bezier(P(bx + step * 0.56, yr - 40), P(bx + step * 0.62, ytop), P(bx + step * 0.57, yr - h * 0.2), P(bx + step * 0.6, ytop + 20), stroke: oc)
    draw.bezier(P(bx + step * 0.62, ytop), P(bx + step * 0.7, yr + h * 0.06), P(bx + step * 0.66, ytop + h * 0.15), P(bx + step * 0.69, yr), stroke: oc)
    draw.bezier(P(bx + step * 0.7, yr + h * 0.06), P(bx + step * 0.82, yr), P(bx + step * 0.74, yr + h * 0.04), P(bx + step * 0.78, yr + h * 0.01), stroke: oc)
    draw.line(P(bx + step * 0.82, yr), P(bx + step, yr), stroke: oc)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 575), fill: white, stroke: none)

  // A 对照
  T(P(400, 30), [A], size: 12pt)
  T(P(440, 30), [对照], size: 10.5pt, anchor: "start")
  vgraph(480, 50, 420, 230, 3, 1.0)
  // B 低钠
  T(P(400, 300), [B], size: 12pt)
  T(P(440, 300), [低细胞外钠], size: 10.5pt, anchor: "start")
  vgraph(480, 320, 420, 230, 2, 0.55)
})
