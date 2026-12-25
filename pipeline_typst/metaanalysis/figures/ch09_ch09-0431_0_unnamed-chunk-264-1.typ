// ============================================================
// 图 9.12 统计图形：moderate 与 severe 选择模型阶跃曲线对比
// 原图：ch09_ch09-0431_0_unnamed-chunk-264-1.png（768×768）
// 黑色实线 = moderate；灰色虚线 = severe。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 768
#let k = kit(W, H, wcm: 9.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 9.0cm, height: 9.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 映射：p 0→126，1→708；ω 0→650，1→122
#let px(p) = 126 + p * 582
#let py(w) = 650 - w * 528

// 阶跃点：(p, ω) 分段
#let moderate = ((0.0, 1.0), (0.02, 1.0), (0.02, 0.95), (0.10, 0.95), (0.10, 0.80), (0.25, 0.80), (0.25, 0.75), (0.35, 0.75), (0.35, 0.65), (0.50, 0.65), (0.50, 0.60), (0.65, 0.60), (0.65, 0.55), (0.75, 0.55), (0.75, 0.50), (1.0, 0.50))
#let severe = ((0.0, 1.0), (0.02, 1.0), (0.02, 0.91), (0.05, 0.91), (0.05, 0.77), (0.10, 0.77), (0.10, 0.75), (0.25, 0.75), (0.25, 0.60), (0.35, 0.60), (0.35, 0.50), (0.50, 0.50), (0.50, 0.40), (0.65, 0.40), (0.65, 0.35), (0.75, 0.35), (0.75, 0.30), (0.85, 0.30), (0.85, 0.25), (0.90, 0.25), (0.90, 0.10), (1.0, 0.10))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 图例 ----
  txt(226, 54, [Selection], size: 15pt)
  ln((360, 54), (416, 54), stroke: st(ink, 3.6pt))
  txt(430, 54, [moderate], size: 13pt, anchor: "west")
  draw.line(P(522, 54), P(576, 54), stroke: st(rgb("#6b6b6b"), 3.2pt), dash: (5pt, 5pt))
  txt(592, 54, [severe], size: 13pt, anchor: "west")

  // ---- 曲线 ----
  draw.line(..moderate.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(ink, 3.4pt))
  draw.line(..severe.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(rgb("#6b6b6b"), 3.2pt), dash: (5pt, 5pt))

  // ---- 坐标轴 ----
  ln((126, 95), (126, 650), stroke: st(ink, 1.4pt))
  ln((126, 650), (722, 650), stroke: st(ink, 1.4pt))
  for (w, lab) in ((0.0, "0%"), (0.25, "25%"), (0.50, "50%"), (0.75, "75%"), (1.0, "100%")) {
    ln((116, py(w)), (126, py(w)), stroke: st(ink, 1.1pt))
    txt(105, py(w), lab, size: 11pt, anchor: "east")
  }
  for i in range(1, 21) {
    let p = i * 0.05
    ln((px(p), 650), (px(p), 660), stroke: st(ink, 1.1pt))
    txt(px(p), 676, [ #(i / 20 * 1.0) ], size: 8pt, angle: -90deg, anchor: "east")
  }
  txt(22, 400, [Probability of Selection ( $omega$ )], size: 15pt, angle: -90deg)
  txt(415, 742, [p-value], size: 17pt)
})
