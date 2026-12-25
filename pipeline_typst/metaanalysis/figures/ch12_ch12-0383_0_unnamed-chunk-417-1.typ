// ============================================================
// 图 12.22 SUCRA 累积排序概率曲线（各治疗 SUCRA 柱状图）
// 原图：ch12_ch12-0383_0_unnamed-chunk-417-1.png（960×768）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 768
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let cats = (([ind], 182, 0.92), ([tel], 300, 0.83), ([gsh], 420, 0.63), ([grp], 538, 0.57), ([ush], 657, 0.32), ([cau], 775, 0.18), ([wlc], 890, 0.0))
#let base = 633
#let scale = 640

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格 ----
  for i in range(0, 8) {
    let y = base - i * 0.125 * scale
    ln((85, y), (940, y), stroke: st(rgb("#e6e6e6"), 0.8pt))
  }
  for c in cats { ln((c.at(1), 20), (c.at(1), base), stroke: st(rgb("#e6e6e6"), 0.8pt)) }

  // ---- 柱 ----
  for c in cats {
    let (nm, cx, v) = c
    let top = base - v * scale
    draw.rect(P(cx - 53, top), P(cx + 53, base), fill: rgb("#4d4d52"), stroke: none)
    txt(cx, base + 22, nm, size: 11pt, angle: -45deg, anchor: "east")
  }

  // ---- 坐标轴刻度 ----
  for (v, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75")) {
    let y = base - v * scale
    txt(75, y, lab, size: 12pt, anchor: "east")
  }
  txt(18, 330, [SUCRA], size: 15pt, angle: -90deg)
  txt(485, 742, [Treatment], size: 15pt)
})
