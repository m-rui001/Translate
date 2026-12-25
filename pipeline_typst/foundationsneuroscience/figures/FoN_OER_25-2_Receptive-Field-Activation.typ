// ============================================================
//  图：感受野的激活与放电（FoN_OER_25-2_Receptive-Field-Activation，1281x~550）
//  面板 A：未刺激感受野 → 基线（少量）动作电位；
//  面板 B：钝头探针刺激感受野 → 动作电位放电增多。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 3D 皮肤块（顶面 + 正面）
#let skin-block(x0, y0, w: 250, h: 210, fields: true) = {
  // 正面
  draw.rect(P(x0, y0 + 60), P(x0 + w, y0 + h), fill: rgb("#e8e8e8"), stroke: 2pt + black)
  // 顶面（平行四边形）
  draw.line(..(P(x0, y0 + 60), P(x0 + 40, y0), P(x0 + w + 40, y0), P(x0 + w, y0 + 60)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 表皮紫色波浪（正面顶部）
  draw.line(..(P(x0, y0 + 60), P(x0 + 40, y0 + 60), P(x0 + 55, y0 + 95), P(x0 + 75, y0 + 60), P(x0 + 120, y0 + 60), P(x0 + 140, y0 + 100), P(x0 + 160, y0 + 60), P(x0 + 210, y0 + 60), P(x0 + 225, y0 + 92), P(x0 + 240, y0 + 60), P(x0 + w, y0 + 60), P(x0 + w, y0 + 100), P(x0 + 225, y0 + 110), P(x0 + 210, y0 + 85), P(x0 + 160, y0 + 85), P(x0 + 140, y0 + 120), P(x0 + 120, y0 + 85), P(x0 + 75, y0 + 85), P(x0 + 55, y0 + 115), P(x0 + 40, y0 + 85), P(x0, y0 + 85)), close: true, fill: rgb("#d8a0d0"), stroke: 1.4pt + black)
  // 皮下层灰块
  for i in range(6) {
    draw.circle(P(x0 + 30 + i * 40, y0 + h - 10), radius: (18 * u, 12 * u), fill: rgb("#9a9a9a"), stroke: 1pt + black)
  }
  // 顶面感受野（黄色椭圆）
  if fields {
    draw.circle(P(x0 + 70, y0 + 28), radius: (28 * u, 15 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
    draw.circle(P(x0 + 145, y0 + 28), radius: (24 * u, 13 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
  }
  // Pacinian 小体（左下黄色同心圆）
  for r in (22, 15, 8) {
    draw.circle(P(x0 + 45, y0 + 170), radius: r * u, fill: none, stroke: 1.4pt + rgb("#c8a020"))
  }
  // 记录电极 + 黄细胞体 + 虚线纤维
  draw.circle(P(x0 + 160, y0 + 180), radius: 0.10, fill: rgb("#e8c040"), stroke: 1pt + black)
  draw.bezier(P(x0 + 45, y0 + 170), P(x0 + 160, y0 + 180), P(x0 + 90, y0 + 180), P(x0 + 130, y0 + 185), stroke: (paint: black, thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.line(P(x0 + 160, y0 + 180), P(x0 + 250, y0 + 215), stroke: 2pt + black)
}
// 放电图：spikes 数量
#let spike-graph(x0, y0, spikes: 2) = {
  draw.line(P(x0, y0 + 150), P(x0, y0), P(x0 + 160, y0), stroke: 1.6pt + black)
  let base = y0 + 115
  let pts = (P(x0 + 8, base),)
  for i in range(spikes) {
    let sx = x0 + 25 + i * (120 / spikes)
    pts.push(P(sx, base))
    pts.push(P(sx + 5, y0 + 30))
    pts.push(P(sx + 10, base))
    pts.push(P(sx + 18, base))
  }
  pts.push(P(x0 + 150, base))
  draw.line(..pts, stroke: 1.6pt + black)
  draw.content(P(x0 - 20, y0 + 75), text(size: 7pt, rotate(-90deg, reflow: true)[膜电位（mV）]))
  T(P(x0 + 80, y0 + 175), [时间（msec）], size: 7.5pt)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 面板 A ----------
  T(P(15, 40), [A], size: 13pt)
  T(P(140, 45), [无刺激：], size: 11pt)
  T(P(140, 75), [感受野], size: 11pt)
  skin-block(60, 120)
  T(P(60, 200), [帕西尼], size: 10pt, anchor: "start")
  T(P(60, 228), [小体], size: 10pt, anchor: "start")
  T(P(395, 115), [少量 (基线)], size: 11pt)
  T(P(395, 145), [动作电位], size: 11pt)
  spike-graph(420, 190, spikes: 2)
  T(P(330, 290), [感受野], size: 10pt, anchor: "start")
  T(P(345, 420), [记录], size: 10pt, anchor: "start")
  T(P(345, 448), [电极], size: 10pt, anchor: "start")

  // 分隔线
  draw.line(P(620, 20), P(620, 530), stroke: 1.4pt + black)

  // ---------- 面板 B ----------
  T(P(640, 40), [B], size: 13pt)
  T(P(760, 45), [刺激：], size: 11pt)
  T(P(760, 75), [感受野], size: 11pt)
  skin-block(690, 120)
  // 钝头探针（棕色竖杆压在黄色感受野上）
  draw.line(P(775, 140), P(775, 60), stroke: 7pt + rgb("#8a5a2a"))
  draw.circle(P(775, 140), radius: 0.10, fill: rgb("#8a5a2a"), stroke: 1pt + black)
  T(P(760, 55), [钝], size: 10pt)
  T(P(760, 82), [探头], size: 10pt)
  T(P(865, 200), [帕西尼], size: 10pt, anchor: "start")
  T(P(865, 228), [小体], size: 10pt, anchor: "start")
  T(P(1000, 115), [动作电位增加], size: 11pt)
  T(P(1000, 145), [放电], size: 11pt)
  spike-graph(1020, 190, spikes: 5)
  T(P(900, 420), [记录], size: 10pt, anchor: "start")
  T(P(900, 448), [电极], size: 10pt, anchor: "start")
})
