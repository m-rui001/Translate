// ============================================================
// 图 1-8：线性伽马与对数伽马的直方图对比
// 顶部保留原图截得的一行英文图注；下方 (a) Linear gamma、
// (b) Logarithmic gamma 两个深色直方图面板。坐标沿用原图 884×638 像素。
// ============================================================
#set page(width: 884pt, height: 638pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let bg = rgb("#1f1f1f")

// 深色直方图面板：top 为面板上沿，heights 为 -7..+7 共 15 档柱高比例
#let hist-panel(top, heights, dashed: (), shading: none, rot-label: none) = {
  let ph = 190
  let left = 51
  let right = 868
  let bottom = top + ph
  draw.rect(P(left, top), P(right, bottom), fill: bg, stroke: none)
  if shading != none {
    let (x0, x1) = shading
    draw.rect(P(x0, top), P(x1, bottom - 30), fill: rgb(80, 80, 80), stroke: none)
  }
  let xof(k) = 114 + k * 46.5
  for k in range(15) {
    let h = heights.at(k)
    if h > 0 {
      let y0 = bottom - 36 - h * 140
      draw.rect(P(xof(k) - 23, y0), P(xof(k) + 23, bottom - 36), fill: white, stroke: none)
    }
  }
  let ay = bottom - 36
  draw.line(P(72, ay), P(846, ay), stroke: 1pt + white, mark: (end: "stealth", scale: 0.55, fill: white))
  for k in range(15) {
    let v = k - 7
    let x = xof(k)
    draw.line(P(x, ay - 4), P(x, ay + 4), stroke: 0.9pt + white)
    let lab = if v > 0 { "+" + str(v) } else { str(v) }
    draw.content(P(x, ay + 18), anchor: "center", text(size: 11.5pt, fill: white)[#lab])
  }
  for d in dashed {
    let (x, label) = d
    draw.line(P(x, top + 8), P(x, ay), stroke: (paint: white, thickness: 1pt, dash: "dashed"))
    draw.content(P(x - 6, (top + ay) / 2), anchor: "center", text(size: 11.5pt, fill: white, rotate(-90deg, reflow: true)[#label]))
  }
  if rot-label != none {
    let (x, label) = rot-label
    draw.content(P(x, (top + ay) / 2), anchor: "center", text(size: 11.5pt, fill: white, rotate(-90deg, reflow: true)[#label]))
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 638), fill: white, stroke: none)

  // 顶部英文残句（原图截取）
  draw.content(P(16, 28), anchor: "west", text(size: 26pt)[effects of log recording can be seen in Figure 1-7.])

  // (a) Linear gamma：柱形集中在高光端，高光削波区在 +3..+4
  let ha = (0.01, 0.02, 0.03, 0.04, 0.05, 0.07, 0.10, 0.12, 0.16, 0.24, 0.42, 0.68, 0.86, 0.44, 0.02)
  hist-panel(88, ha, dashed: (
    (240, "暗部截断"),
    (333, "噪声基底"),
    (556, "高光截断"),
  ), shading: (556, 650), rot-label: (600, "高光截断"))
  draw.content(P(51, 318), anchor: "west", text(size: 14pt, style: "italic")[（a）线性 gamma])

  // (b) Logarithmic gamma：柱形整体左移
  let hb = (0.01, 0.02, 0.04, 0.06, 0.08, 0.12, 0.18, 0.22, 0.30, 0.50, 0.78, 1.00, 0.42, 0.04, 0.01)
  hist-panel(337, hb, dashed: (
    (220, "暗部截断"),
    (310, "噪声基底"),
    (640, "高光截断"),
  ), shading: (640, 730), rot-label: (682, "高光截断"))
  draw.content(P(51, 572), anchor: "west", text(size: 14pt, style: "italic")[（b）对数 gamma])

  draw.line(P(14, 622), P(870, 622), stroke: 4pt + rgb(0, 71, 49))
})
