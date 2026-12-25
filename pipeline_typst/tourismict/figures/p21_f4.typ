// =====================================================================
// p21_f4 —— 基于游客流量的网络图（CeTZ 手工重绘近似）
// 原图：pipeline_typst/tourismict/figures/p21_f4.png（953×593 px）
// 以 High Tatras / Spiš 地区主要节点（Pieniny、Stará Ľubovňa、
// Tatranská Javorina、Ľadová dolina、Tatranská Kotlina、Hrebienok、
// Lomnica、Štrbské pleso、Štrba、Poprad、Kežmarok、Levoča、Spišský hrad）
// 为枢纽的密集有向游客流网络；细黑/灰线表示流动关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 953×593，宽 15.5 cm
#let u = 15.5 / 953
#set page(width: 15.5cm, height: 612 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#5f5f5f")

// 核心节点：(x, y, 标签, 标签 dx, dy, anchor)
#let hubs = (
  (250, 72, "Pieniny", 0, -14, "south"),
  (680, 128, "Stará Ľubovňa", 0, -14, "south"),
  (100, 168, "Tatranská Javorina", 0, -14, "south"),
  (345, 152, "Ľadová dolina", 10, -10, "south-west"),
  (410, 120, "Tatranská Kotlina", 0, -14, "south"),
  (420, 186, "Skalnaté pleso", 8, -12, "south-west"),
  (280, 268, "Hrebienok", 0, -14, "south"),
  (445, 280, "Lomnica", 8, -12, "south-west"),
  (315, 340, "Štrbské pleso", 0, 16, "north"),
  (305, 392, "Štrba", 0, 16, "north"),
  (410, 430, "Poprad", 0, 16, "north"),
  (505, 310, "Kežmarok", 0, 16, "north"),
  (585, 330, "Levoča", 0, 16, "north"),
  (640, 292, "Spišský hrad", 0, -14, "south"),
)

// 边：核心节点之间按确定规则生成（较粗），并加入背景节点
#let n = hubs.len()
#let edges = {
  let out = ()
  for i in range(n) {
    for j in range(n) {
      if i != j and calc.rem(i * 7 + j * 13, 5) < 2 {
        out.push((i, j))
      }
    }
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(953, 593), fill: white, stroke: none)

  // 背景小节点（游客流路径上的细小节点）
  let bg = ()
  for k in range(70) {
    let px = 70 + calc.rem(k * 131 + 17, 780)
    let py = 60 + calc.rem(k * 89 + 31, 450)
    bg.push((px, py))
  }
  // 背景节点与最近的两个核心枢纽相连
  for (px, py) in bg {
    let best1 = 0
    let best2 = 1
    let d1 = 1e9
    let d2 = 1e9
    for i in range(n) {
      let (hx, hy, _, _, _, _) = hubs.at(i)
      let d = calc.sqrt(calc.pow(px - hx, 2) + calc.pow(py - hy, 2))
      if d < d1 { d2 = d1; best2 = best1; d1 = d; best1 = i }
      else if d < d2 { d2 = d; best2 = i }
    }
    let (x1, y1, _, _, _, _) = hubs.at(best1)
    let (x2, y2, _, _, _, _) = hubs.at(best2)
    draw.line(P(x1, y1), P(px, py), stroke: 0.4pt + rgb("#8a8a8a"))
    draw.line(P(px, py), P(x2, y2), stroke: 0.4pt + rgb("#8a8a8a"))
    draw.circle(P(px, py), radius: 1.8 * u, fill: ink, stroke: none)
  }

  // 核心节点之间的有向边
  for (i, j) in edges {
    let (ax, ay, _, _, _, _) = hubs.at(i)
    let (bx, by, _, _, _, _) = hubs.at(j)
    let w = 0.45 + 0.25 * calc.rem(i + j, 3)
    draw.line(P(ax, ay), P(bx, by), stroke: w * 1pt + gray,
      mark: (end: "stealth", fill: gray, scale: 0.45))
  }

  // 核心节点与标签
  for (hx, hy, lab, dx, dy, anc) in hubs {
    draw.circle(P(hx, hy), radius: 4.2 * u, fill: ink, stroke: none)
    draw.content(P(hx + dx, hy + dy), anchor: anc, text(size: 7.0pt, weight: "bold", fill: ink, lab))
  }
})
