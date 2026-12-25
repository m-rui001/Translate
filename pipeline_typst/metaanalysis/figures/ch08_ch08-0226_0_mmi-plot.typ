// ============================================================
// 图 8.9 多模型推断：各预测变量的模型重要性（mmi plot）
// 原图：ch08_ch08-0226_0_mmi-plot.png（1152×384）
// 水平条形图：pubyear / continent / reputation / quality；粗黑线为 0.8 阈值。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1152
#let H = 384
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let rect = k.rect

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// (变量名, 重要性, 条形顶 y, 底 y)
#let bars = (
  ([pubyear], 1.03, 28, 92),
  ([continent], 0.99, 90, 155),
  ([reputation], 0.97, 156, 218),
  ([quality], 0.46, 225, 286),
)
#let x0 = 178
#let xs = 890

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 背景网格 ----
  for (v, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    ln((x0 + v * xs, 12), (x0 + v * xs, 300), stroke: st(gridc, 0.7pt))
    txt(x0 + v * xs, 322, lab, size: 7pt)
  }
  for b in bars {
    ln((160, (b.at(2) + b.at(3)) / 2), (1135, (b.at(2) + b.at(3)) / 2), stroke: st(gridc, 0.7pt))
  }

  // ---- 条形 ----
  for b in bars {
    let (name, val, y0, y1) = b
    txt(158, (y0 + y1) / 2, name, size: 8pt, anchor: "east")
    draw.rect(P(x0, y0), P(x0 + val * xs, y1), fill: rgb("#4d4d4d"), stroke: none)
  }

  // ---- 0.8 阈值粗线 ----
  ln((913, 16), (913, 298), stroke: st(rgb("#111111"), 5.0pt))

  // ---- 轴标题 ----
  txt(648, 350, [Predictor Importance], size: 10pt)
})
