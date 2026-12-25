// ============================================================
// 图 5.3 影响诊断图：逐一剔除研究后的敏感性分析（influence plot）
// 原图：ch05_ch05-0196_0_influence_col_sep.png（1060×724）
// 2 列 × 4 行共 8 个面板，横轴为 18 项研究缩写；Dan 研究以红点标出。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1060
#let H = 724
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot
#let vline = k.vline
#let hline = k.hline

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let xs = ("Cal", "Cav", "Dan", "de", "Fra", "Fro", "Gal", "Haz", "Hin", "Kan", "Kuh", "Lev", "Pha", "Ras", "Rat", "Sha", "Son", "War")
// 8 个面板的纵轴数据（按 xs 顺序）
#let panels = (
  (label: [Stand. Residual], ymin: -1.6, ymax: 3.3, ticks: (-1, 0, 1, 2, 3),
    vals: (0.45, -0.75, 3.2, -1.35, -0.5, 0.0, 0.3, 0.15, -1.0, 1.75, -1.6, -0.2, -0.25, -0.15, -0.45, 2.55, 0.05, 0.05)),
  (label: [DFFITS], ymin: -0.5, ymax: 0.9, ticks: (-0.5, 0.0, 0.5),
    vals: (0.05, -0.25, 0.85, -0.35, -0.1, 0.02, 0.08, -0.02, -0.28, 0.38, -0.22, -0.08, -0.08, -0.02, -0.25, 0.62, -0.05, -0.03)),
  (label: [Cook's Distance], ymin: 0.0, ymax: 0.66, ticks: (0.0, 0.2, 0.4, 0.6),
    vals: (0.0, 0.03, 0.64, 0.14, 0.04, 0.01, 0.0, 0.01, 0.08, 0.17, 0.11, 0.03, 0.0, 0.0, 0.01, 0.4, 0.0, 0.0)),
  (label: [Covariance Ratio], ymin: 0.5, ymax: 1.25, ticks: (0.6, 0.8, 1.0, 1.2),
    vals: (1.12, 1.13, 0.58, 1.02, 1.18, 1.19, 1.14, 1.16, 1.15, 0.9, 1.01, 1.15, 1.16, 1.14, 1.11, 0.72, 1.15, 1.15)),
  (label: [tau-squared (L-0-0)], ymin: -0.02, ymax: 0.2, ticks: (0.0, 0.1, 0.2),
    vals: (0.16, 0.16, 0.0, 0.08, 0.18, 0.18, 0.18, 0.18, 0.16, 0.12, 0.15, 0.18, 0.18, 0.18, 0.16, 0.03, 0.18, 0.18)),
  (label: [Q (L-0-0)], ymin: 29, ymax: 46.5, ticks: (35, 40, 45),
    vals: (44.5, 44.8, 32.2, 38.0, 45.0, 45.0, 44.8, 45.0, 44.0, 40.0, 41.5, 44.8, 45.0, 44.8, 44.2, 35.0, 45.0, 45.0)),
  (label: [hat], ymin: -0.03, ymax: 0.155, ticks: (0.0, 0.05, 0.1, 0.15),
    vals: (0.06, 0.09, -0.01, 0.14, 0.12, 0.095, 0.075, 0.082, 0.10, 0.04, 0.11, 0.085, 0.07, 0.06, 0.03, 0.06, 0.07, 0.06)),
  (label: [weight], ymin: 3.0, ymax: 8.2, ticks: (4, 5, 6, 7, 8),
    vals: (5.15, 6.25, 3.85, 7.85, 7.4, 6.45, 5.85, 6.05, 6.85, 3.85, 6.35, 5.85, 5.5, 5.3, 3.65, 4.1, 5.65, 5.35)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for pi in range(8) {
    let p = panels.at(pi)
    let col = calc.rem(pi, 2)
    let row = calc.floor(pi / 2)
    let x0 = if col == 0 { 94 } else { 615 }
    let x1 = if col == 0 { 486 } else { 1015 }
    let y0 = 18 + row * 176
    let y1 = y0 + 120
    let ystep = 176
    // 面板实际行高不统一，按 4 行均匀布置
    y0 = 18 + row * 173
    y1 = y0 + 122
    let n = xs.len()
    let xpos(i) = x0 + (i + 0.5) * (x1 - x0) / n
    let ypos(v) = y1 - (v - p.ymin) / (p.ymax - p.ymin) * (y1 - y0)

    // 网格
    for t in p.ticks { hline(x0, x1, ypos(t), col: gridc, t: 0.5pt) }
    vline(x0, y0, y1, col: rgb("#d0d0d0"), t: 0.5pt)
    // 纵轴标题
    txt(x0 - 30, (y0 + y1) / 2, p.label, size: 5.5pt, angle: -90deg)
    // 纵轴刻度
    for t in p.ticks { txt(x0 - 6, ypos(t), str(t), size: 5.5pt, anchor: "east") }

    // 折线与点
    let pts = range(n).map(i => (xpos(i), ypos(p.vals.at(i))))
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#222222"), 0.7pt))
    for i in range(n) {
      let q = pts.at(i)
      dot(q.at(0), q.at(1), 3.0, fill: if i == 2 { rgb("#e01010") } else { rgb("#1a1aff") })
    }
    // 横轴研究缩写（倾斜 45°）
    for i in range(n) {
      txt(xpos(i) + 2, y1 + 10, xs.at(i), size: 5.5pt, angle: 45deg, anchor: "north-east")
    }
  }
})
