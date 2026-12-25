// =====================================================================
// 图 8.4 —— 核燃料循环各实践（Enrichment/Fuel Fabrication/Milling/
// Mining/Reactor Operation/Reprocessing/Research）的平均与集体有效剂量
// 原图：fig_8.4.png（1248×1308 px）
// 纯 CeTZ 手绘：上下两个分组柱状图（7 类实践 × 6 个时期）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 1308
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let periods = (
  ("1975-1979", rgb("#c8c8c8")),
  ("1980-1984", rgb("#1a4a9a")),
  ("1985-1989", rgb("#8a4a8a")),
  ("1990-1994", rgb("#8fd0e8")),
  ("1995-1999", rgb("#3a1a5a")),
  ("2000-2002", rgb("#6a6a6a")),
)

#let barplot(px0, py0, px1, py1, ymax, ystep, ylab, rows) = {
  let nrows = rows.len()
  let ncat = periods.len()
  let plotw = px1 - px0
  let plotl = py1 - py0
  let Y(v) = py1 - v / ymax * plotl
  draw.line(P(px0, py1), P(px0, py0), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  draw.line(P(px0, py1), P(px1, py1), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  let nstep = int(ymax / ystep)
  for k in range(0, nstep + 1) {
    let v = k * ystep
    draw.line(P(px0 - 6, Y(v)), P(px0, Y(v)), stroke: 1pt)
    T(px0 - 10, Y(v), str(v), size: 9pt, anchor: "east")
  }
  draw.content(P(px0 - 54, (py0 + py1) / 2), text(size: 10pt, rotate(-90deg, reflow: true)[#ylab]), anchor: "center")
  // 图例
  let lx = px0 + 60
  for (i, (name, col)) in periods.enumerate() {
    let x = lx + i * 140
    draw.rect(P(x, py0 - 18), P(x + 14, py0 - 4), fill: col, stroke: none)
    T(x + 20, py0 - 10, name, size: 10pt, anchor: "west")
  }
  let gap = plotw / nrows
  let bw = gap * 0.66 / ncat
  for (r, (lab, vals)) in rows.enumerate() {
    let gx = px0 + r * gap + gap * 0.17
    for (c, v) in vals.enumerate() {
      let x1 = gx + c * bw
      let (_, col) = periods.at(c)
      for s in range(8) {
        let t0 = s / 8
        let t1 = (s + 1) / 8
        draw.rect(P(x1 + 1, Y(v * t1)), P(x1 + bw - 1, Y(v * t0)), fill: col.lighten(t0 * 30%), stroke: none)
      }
    }
    if lab.contains(" ") or lab.contains("/") {
      let parts = lab.split(" ")
      if parts.len() > 1 {
        T(px0 + r * gap + gap / 2, py1 + 18, parts.at(0), size: 9pt)
        T(px0 + r * gap + gap / 2, py1 + 34, parts.at(1), size: 9pt)
      } else {
        T(px0 + r * gap + gap / 2, py1 + 20, lab, size: 9pt)
      }
    } else {
      T(px0 + r * gap + gap / 2, py1 + 20, lab, size: 9pt)
    }
  }
  T((px0 + px1) / 2, py1 + 70, [实践], size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上图：平均有效剂量
  let rows1 = (
    ("浓缩", (0.45, 0.12, 0.10, 0.10, 0.10, 0.08)),
    ("燃料制造", (1.75, 0.9, 0.8, 0.95, 1.3, 1.55)),
    ("研磨", (10.0, 5.0, 6.3, 3.3, 1.55, 1.05)),
    ("采矿", (5.5, 5.0, 4.45, 4.5, 3.9, 1.85)),
    ("反应堆运行", (4.05, 3.55, 2.5, 0.95, 1.45, 0.95)),
    ("后处理", (7.1, 4.9, 2.95, 1.45, 1.0, 0.8)),
    ("研究", (1.3, 1.05, 0.8, 0.7, 0.38, 0.3)),
  )
  barplot(110, 118, 1210, 500, 12, 2, "平均有效剂量（mSv）", rows1)

  // 下图：集体有效剂量
  let rows2 = (
    ("浓缩", (4, 1, 1, 1, 1, 1)),
    ("燃料制造", (32, 25, 25, 20, 25, 30)),
    ("研磨", (100, 105, 110, 20, 2, 1)),
    ("采矿", (1340, 1615, 1140, 320, 80, 18)),
    ("反应堆运行", (620, 1035, 1135, 930, 800, 640)),
    ("后处理", (50, 45, 45, 55, 50, 45)),
    ("研究", (170, 160, 105, 95, 45, 40)),
  )
  barplot(110, 716, 1210, 1180, 1800, 200, "集体有效剂量（人·Sv）", rows2)
})
