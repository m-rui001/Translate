// ============================================================
//  ch6_fig6_2 —— 图 6.2 不同 λ 下主动收缩力（无/有 I_SACs）
//  原图 1613×579 px。A：Active Force: without I_SACs；B：with I_SACs。
//  y 轴 Active Force (kPa) 0–120；x 轴 Time (ms) 0–1000；
//  5 条曲线 λ = 0.90/0.95/1.00/1.05/1.10。曲线按原图形态定性重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 579
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let lams = (0.90, 0.95, 1.00, 1.05, 1.10)
#let lam-names = ("0.90", "0.95", "1.00", "1.05", "1.10")
#let cols = (rgb("#1f77b4"), rgb("#d68a20"), rgb("#2ca02c"), rgb("#d62728"), rgb("#8a5ab0"))

// 主动力波形：峰值随 λ 增大，λ≥1.05 显著升高
#let force(t, lam) = {
  let peak = if lam <= 0.90 { 12.0 } else if lam <= 0.95 { 16.0 } else if lam <= 1.00 { 21.0 } else if lam <= 1.05 { 99.0 } else { 124.0 }
  let tp = if lam <= 1.00 { 140.0 } else if lam <= 1.05 { 190.0 } else { 210.0 }
  let w = if lam <= 1.00 { 120.0 } else if lam <= 1.05 { 250.0 } else { 330.0 }
  if t <= 0 { return 0 }
  // 快速上升 + 缓慢衰减的偏态峰
  let rise = 1 - calc.exp(-((t + 6) / (tp * 0.42)) * ((t + 6) / (tp * 0.42)))
  let fall = calc.exp(-calc.max(0, t - tp) / (if lam <= 1.0 { 110.0 } else if lam <= 1.05 { 260.0 } else { 380.0 }))
  let y = peak * rise * fall
  // 基线下的小幅残余（λ=1.10 在 0 时刻约 12 kPa）
  if lam > 1.05 { y = y + 0 }
  y
}

#let family(box, title) = {
  let (x0, y0, x1, y1) = box
  let X(t) = x0 + t / 1000 * (x1 - x0)
  let Y(v) = y1 - v / 128 * (y1 - y0)
  for (i, lam) in lams.enumerate() {
    let pts = ()
    for j in range(401) {
      let t = 1000 * j / 400
      pts.push((X(t), Y(calc.max(0, force(t, lam)))))
    }
    p-line(u, pts, color: cols.at(i), thickness: 1.25pt)
  }
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: none, stroke: 0.9pt + rgb("#333333"))
  p-xticks(u, (0, 200, 400, 600, 800, 1000).map(t => X(t)), ("0", "200", "400", "600", "800", "1000"), y1, fs: 8.4pt, len: 5, lw: 0.9pt)
  p-yticks(u, (0, 20, 40, 60, 80, 100, 120).map(v => Y(v)), ("0", "20", "40", "60", "80", "100", "120"), x0, fs: 8.4pt, len: 5, lw: 0.9pt)
  p-text(u, (x0 + x1) / 2, y1 + 44, [时间 (ms)], size: 10pt)
  p-text(u, x0 - 66, (y0 + y1) / 2, [主动力 (kPa)], size: 10pt, angle: -90deg)
  p-text(u, (x0 + x1) / 2, y0 - 22, title, size: 11pt)
  // 图例
  let lx = x1 - 172
  draw.rect(p-pt(lx, y0 + 8, u), p-pt(x1 - 8, y0 + 156, u), fill: white, stroke: 0.8pt + rgb("#aaaaaa"))
  for (i, lam) in lams.enumerate() {
    let yy = y0 + 26 + i * 24
    draw.line(p-pt(lx + 10, yy, u), p-pt(lx + 46, yy, u), stroke: 1.4pt + cols.at(i))
    p-text(u, lx + 54, yy, [λ = #(lam-names.at(i))], size: 8.6pt, anchor: "west")
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  p-text(u, 40, 40, [A], size: 17pt, anchor: "west")
  family((120, 78, 700, 512), [主动力：无 $I_("SACs")$], )
  p-text(u, 808, 40, [B], size: 17pt, anchor: "west")
  family((890, 78, 1470, 512), [主动力：有 $I_("SACs")$])
})
