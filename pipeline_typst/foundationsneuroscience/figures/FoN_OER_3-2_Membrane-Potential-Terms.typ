// ============================================================
//  图：膜电位变化的术语（FoN_OER_3-2_Membrane-Potential-Terms，1281x~600）
//  左：去极化（膜电位减小，曲线由 -65 mV 升至较高值再回落）；
//  右：超极化（膜电位增大/更负，曲线由 -65 mV 降至更低值再回升）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 单幅图：kind "depol"/"hyper"
#let graph(x0, y0, title, sub, kind) = {
  T(P(x0 + 220, y0), title, size: 15pt)
  T(P(x0 + 220, y0 + 32), sub, size: 13pt)
  // 坐标轴
  draw.line(P(x0, y0 + 280), P(x0, y0 + 100), P(x0 + 420, y0 + 100), stroke: 1.8pt + black)
  // y 轴刻度：0 与 -65
  draw.line(P(x0 - 8, y0 + 115), P(x0 + 8, y0 + 115), stroke: 1.4pt + black)
  T(P(x0 - 20, y0 + 115), [0], size: 12pt, anchor: "end")
  draw.line(P(x0 - 8, y0 + 225), P(x0 + 8, y0 + 225), stroke: 1.4pt + black)
  T(P(x0 - 20, y0 + 225), [-65], size: 12pt, anchor: "end")
  // x 轴刻度
  for i in range(5) {
    let x = x0 + 80 + i * 70
    draw.line(P(x, y0 + 280), P(x, y0 + 288), stroke: 1.4pt + black)
  }
  // 曲线
  if kind == "depol" {
    draw.bezier(P(x0 + 15, y0 + 235), P(x0 + 210, y0 + 150), P(x0 + 80, y0 + 175), P(x0 + 180, y0 + 145), stroke: 2.6pt + black)
    draw.bezier(P(x0 + 210, y0 + 150), P(x0 + 405, y0 + 235), P(x0 + 260, y0 + 150), P(x0 + 360, y0 + 200), stroke: 2.6pt + black)
  } else {
    draw.bezier(P(x0 + 15, y0 + 215), P(x0 + 210, y0 + 285), P(x0 + 80, y0 + 250), P(x0 + 180, y0 + 285), stroke: 2.6pt + black)
    draw.bezier(P(x0 + 210, y0 + 285), P(x0 + 405, y0 + 215), P(x0 + 260, y0 + 290), P(x0 + 360, y0 + 260), stroke: 2.6pt + black)
  }
  draw.content(P(x0 - 60, y0 + 190), text(size: 12pt, rotate(-90deg, reflow: true)[膜电位（mV）]))
  T(P(x0 + 220, y0 + 320), [时间（msec）], size: 13pt)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  graph(110, 40, [去极化], [降低内膜电位], "depol")
  graph(700, 40, [超极化], [增加内膜电位], "hyper")
})
