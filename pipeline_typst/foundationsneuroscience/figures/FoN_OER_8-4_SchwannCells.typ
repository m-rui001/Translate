// ============================================================
//  图：施万细胞（FoN_OER_8-4_SchwannCells，1281x~520）
//  周围神经轴突由施万细胞逐节段包裹形成髓鞘（蓝色）；
//  放大框：施万细胞多层膜包裹轴突，含细胞核。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let neuron(cx, cy, sc: 0.9) = {
  draw.circle(P(cx, cy), radius: (26 * u * sc, 20 * u * sc), fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: (9 * u * sc, 7 * u * sc), fill: white, stroke: 1.4pt + black)
  for k in range(11) {
    let a = (k * 33 + 5) * 1deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let ex = cx + dx * 75 * sc
    let ey = cy + dy * 75 * sc
    draw.bezier(P(cx + dx * 26 * sc, cy + dy * 26 * sc), P(ex, ey), P(cx + dx * 50 * sc + dy * 12, cy + dy * 50 * sc - dx * 12), P(ex, ey), stroke: 1.6pt + black)
    draw.line(P(ex, ey), P(ex + dx * 18 + dy * 10, ey + dy * 18 - dx * 10), stroke: 1.4pt + black)
    draw.line(P(ex, ey), P(ex + dx * 18 - dy * 10, ey + dy * 18 + dx * 10), stroke: 1.4pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  let blu = rgb("#4a9ad0")
  // ---------- 神经元与施万细胞髓鞘 ----------
  neuron(330, 150)
  // 轴突（向右上弯曲）
  draw.bezier(P(390, 220), P(560, 330), P(470, 270), P(525, 305), stroke: 2.2pt + black)
  draw.bezier(P(560, 330), P(760, 340), P(660, 345), P(720, 345), stroke: 2.2pt + black)
  draw.bezier(P(760, 340), P(940, 250), P(850, 310), P(910, 270), stroke: 2.2pt + black)
  // 髓鞘（蓝色节段，每段一个施万细胞）
  let segs = ((430, 250), (500, 290), (570, 325), (650, 340), (730, 340), (810, 320), (880, 285))
  for (x, y) in segs {
    draw.rect(P(x - 28, y - 15), P(x + 28, y + 15), radius: 0.18, fill: blu, stroke: 1.8pt + black)
  }
  // 末梢
  for (dx, dy) in ((20, -50), (40, -15), (45, 25), (30, 55)) {
    draw.bezier(P(955, 245), P(1000 + dx, 245 + dy), P(975, 245), P(1000 + dx, 245 + dy), stroke: 1.8pt + black)
  }
  // 标签
  T(P(1080, 220), [髓鞘], size: 15pt)
  draw.line(P(1075, 225), P(960, 200), stroke: 1.8pt + black)
  draw.line(P(1075, 230), P(900, 250), stroke: 1.8pt + black)

  // 小框 + 放大线
  draw.rect(P(770, 320), P(850, 360), fill: none, stroke: 1.4pt + black)
  draw.line(P(770, 320), P(480, 370), stroke: 1.4pt + black)
  draw.line(P(850, 320), P(1080, 370), stroke: 1.4pt + black)

  // ---------- 放大框 ----------
  draw.rect(P(480, 370), P(1080, 510), fill: white, stroke: 1.8pt + black)
  // 施万细胞（同心圆层，蓝色）
  let cx = 760
  let cy = 440
  for r in range(5) {
    draw.circle(P(cx, cy), radius: (48 - r * 6) * u, fill: if r == 0 { rgb("#4a9ad0") } else { rgb("#6ab0e0") }, stroke: 1.2pt + black)
  }
  // 胞核（粉红椭圆）
  draw.circle(P(cx - 28, cy - 4), radius: (18 * u, 10 * u), fill: rgb("#e8a0b0"), stroke: 1.4pt + black)
  // 轴突（白色圆柱穿过）
  draw.rect(P(cx + 20, cy - 20), P(1020, cy + 20), radius: 0.12, fill: rgb("#e8e8e8"), stroke: 1.8pt + black)
  // 标签
  T(P(500, 360), [核团], size: 15pt)
  draw.line(P(555, 370), P(735, 430), stroke: 1.8pt + black)
  T(P(500, 470), [施万细胞], size: 15pt)
  draw.line(P(555, 470), P(710, 450), stroke: 1.8pt + black)
  T(P(1040, 460), [轴突], size: 15pt)
  draw.line(P(1035, 450), P(1015, 440), stroke: 1.8pt + black)
})
