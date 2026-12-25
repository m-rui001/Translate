// ============================================================
// 图 1-7：三组曝光直方图
// (a) Typical exposure  (b) ETTR  (c) ETTL
// 横轴为曝光档位 -7…+7，深色面板上为白色柱形；标注阴影削波、
// 噪声底、高光削波与非线性区。坐标沿用原图 849×800 像素。
// ============================================================
#set page(width: 849pt, height: 800pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let bg = rgb("#1f1f1f")

// 画一个直方图面板：top 为面板上沿，heights 为 -7..+7 共 15 个柱高（按面板高度比例）
#let hist-panel(top, heights, dashed: (), shading: none, rot-label: none) = {
  let ph = 205
  let bottom = top + ph
  // 深色背景
  draw.rect(P(14, top), P(836, bottom), fill: bg, stroke: none)
  // 高光非线性区阴影
  if shading != none {
    let (x0, x1) = shading
    draw.rect(P(x0, top), P(x1, bottom - 28), fill: rgb(80, 80, 80), stroke: none)
  }
  // 柱形（每档宽约 44.8 px，居中于刻度）
  let xof(k) = 84 + k * 46.0
  for k in range(15) {
    let h = heights.at(k)
    if h > 0 {
      let x0 = xof(k) - 22
      let x1 = xof(k) + 22
      let y0 = bottom - 34 - h * 150
      draw.rect(P(x0, y0), P(x1, bottom - 34), fill: white, stroke: none)
    }
  }
  // 横轴与刻度
  let ay = bottom - 34
  draw.line(P(36, ay), P(820, ay), stroke: 1.1pt + white, mark: (end: "stealth", scale: 0.55, fill: white))
  for k in range(15) {
    let v = k - 7
    let x = xof(k)
    draw.line(P(x, ay - 4), P(x, ay + 4), stroke: 1pt + white)
    let lab = if v > 0 { "+" + str(v) } else { str(v) }
    draw.content(P(x, ay + 17), anchor: "center", text(size: 12pt, fill: white)[#lab])
  }
  // 竖直虚线标注
  for d in dashed {
    let (x, label) = d
    draw.line(P(x, top + 8), P(x, ay), stroke: (paint: white, thickness: 1pt, dash: "dashed"))
    draw.content(P(x - 6, (top + ay) / 2), anchor: "center", text(size: 12pt, fill: white, rotate(-90deg, reflow: true)[#label]))
  }
  // 非线性区竖排文字
  if rot-label != none {
    let (x, label) = rot-label
    draw.content(P(x, (top + ay) / 2), anchor: "center", text(size: 12pt, fill: white, rotate(-90deg, reflow: true)[#label]))
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 800), fill: white, stroke: none)

  // (a) Typical exposure：曝光适中，峰值在 +4 档附近
  let ha = (0.03, 0.08, 0.10, 0.14, 0.20, 0.16, 0.22, 0.22, 0.20, 0.24, 0.42, 0.78, 0.56, 0.12, 0.02)
  hist-panel(15, ha)
  draw.content(P(14, 240), anchor: "west", text(size: 14pt, style: "italic")[（a）典型曝光])

  // (b) ETTR：向右曝光，整体右移并标出削波/噪声底
  let hb = (0.02, 0.02, 0.06, 0.10, 0.16, 0.22, 0.18, 0.26, 0.32, 0.44, 0.84, 0.52, 0.10, 0.02, 0.0)
  hist-panel(280, hb, dashed: (
    (150, "暗部截断"),
    (206, "噪声基底"),
    (726, "高光截断"),
  ))
  draw.content(P(14, 505), anchor: "west", text(size: 14pt, style: "italic")[（b）向右曝光（ETTR）])

  // (c) ETTL：向左曝光，高光处进入非线性区
  let hc = (0.01, 0.03, 0.05, 0.08, 0.14, 0.24, 0.30, 0.22, 0.30, 0.38, 0.48, 0.62, 0.86, 1.00, 0.02)
  hist-panel(545, hc, dashed: (
    (203, "暗部截断"),
    (294, "噪声基底"),
    (680, "高光截断"),
  ), shading: (680, 790), rot-label: (735, "非线性"))
  draw.content(P(14, 770), anchor: "west", text(size: 14pt, style: "italic")[（c）向左曝光（ETTL）])

  // 底部深绿色分隔线
  draw.line(P(14, 791), P(836, 791), stroke: 4pt + rgb(0, 71, 49))
})
