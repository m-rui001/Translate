// ============================================================
//  ch6_fig6_1 —— 图 6.1 不同 λ 下的膜电位与胞内钙瞬变
//  原图 1613×600 px。A：Membrane Potential（−90–40 mV）；B：
//  Intracellular calcium concentration（0–0.0025 mM）；x 轴 Time (ms)
//  0–1000；6 条曲线 λ = 0.90/0.95/1.00/1.05/1.10/1.20。
//  曲线为按原图形态的定性重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 600
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let lams = (0.90, 0.95, 1.00, 1.05, 1.10, 1.20)
#let lam-names = ("0.90", "0.95", "1.00", "1.05", "1.10", "1.20")
#let cols = (rgb("#1f77b4"), rgb("#d68a20"), rgb("#2ca02c"), rgb("#d62728"), rgb("#8a5ab0"), rgb("#8a4a3a"))

// 动作电位波形：t 时间(ms)，lam 参数
#let ap(t, lam) = {
  if lam >= 1.2 {
    // λ=1.20：早平台、不产生动作电位峰
    return -88 + 72 * (1 - calc.exp(-t / 4)) - 2 * calc.exp(-((t - 60) / 70) * ((t - 60) / 70))
  }
  let dur = if lam <= 1.0 { 290.0 } else if lam < 1.09 { 300.0 } else { 440.0 }
  let up = 1 - calc.exp(-(t / 4.5))
  // 平台段：0→dur 之间由 35 缓降至 -25，然后陡降至 -88
  let plat(t) = {
    if t < 0 { -88.0 }
    else if t < 8 { -88 + 123 * (1 - calc.exp(-t / 3.5)) }
    else if t < dur * 0.62 { 35 - 60 * ((t - 8) / (dur * 0.62 - 8)) }
    else if t < dur {
      let f = (t - dur * 0.62) / (dur * 0.38)
      -25 - 63 * (f * f * (3 - 2 * f))
    } else { -88.0 }
  }
  let v = plat(t)
  // 峰值修正：λ=1.0 峰值稍低
  if lam <= 1.0 { v = v - 3 * calc.exp(-((t - 10) / 12) * ((t - 10) / 12)) }
  v
}

// 钙瞬变：t 时间(ms)，lam 参数
#let ca(t, lam) = {
  if lam >= 1.2 { return 0.00030 + 0.00002 * (1 - calc.exp(-t / 30)) }
  let peak = if lam <= 0.90 { 0.00052 } else if lam <= 0.95 { 0.00056 } else if lam <= 1.0 { 0.00060 } else if lam <= 1.05 { 0.00122 } else { 0.00250 }
  let tau = if lam <= 1.0 { 120.0 } else if lam <= 1.05 { 190.0 } else { 260.0 }
  let rise = 1 - calc.exp(-t / 22)
  let base = 0.00006
  base + (peak - base) * rise * calc.exp(-t / tau) + (if lam > 1.05 { 0.00022 } else { 0.00004 }) * (1 - calc.exp(-t / 400))
}

// 画一幅折线族
#let family(box, xmax, ymin, ymax, fn, ticks, tlabels) = {
  let (x0, y0, x1, y1) = box
  let X(t) = x0 + t / xmax * (x1 - x0)
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  for (i, lam) in lams.enumerate() {
    let pts = ()
    for j in range(501) {
      let t = 1000 * j / 500
      pts.push((X(t), Y(fn(t, lam))))
    }
    p-line(u, pts, color: cols.at(i), thickness: 1.25pt)
  }
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: none, stroke: 0.9pt + rgb("#333333"))
  p-xticks(u, (0, 200, 400, 600, 800, 1000).map(t => X(t)), ("0", "200", "400", "600", "800", "1000"), y1, fs: 8.4pt, len: 5, lw: 0.9pt)
  p-yticks(u, ticks.map(v => Y(v)), ticks.map(v => str(v)), x0, fs: 8.4pt, len: 5, lw: 0.9pt)
  p-text(u, (x0 + x1) / 2, y1 + 44, [时间 (ms)], size: 10pt)
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // ============ A：膜电位 ============
  let boxA = (120, 88, 700, 520)
  family(boxA, 1000, -90, 45, ap, (-80, -60, -40, -20, 0, 20, 40), ())
  p-text(u, 40, 44, [A], size: 17pt, anchor: "west")
  p-text(u, 410, 66, [膜电位], size: 11pt)
  p-text(u, 58, 304, [跨膜电位 (mV)], size: 10pt, angle: -90deg)
  // 图例
  draw.rect(p-pt(528, 96, u), p-pt(688, 258, u), fill: white, stroke: 0.8pt + rgb("#aaaaaa"))
  for (i, lam) in lams.enumerate() {
    let yy = 114 + i * 24
    draw.line(p-pt(538, yy, u), p-pt(574, yy, u), stroke: 1.4pt + cols.at(i))
    p-text(u, 582, yy, [λ = ] + box(lam-names.at(i)), size: 8.6pt, anchor: "west")
  }

  // ============ B：胞内钙 ============
  let boxB = (890, 88, 1470, 520)
  family(boxB, 1000, 0, 0.0027, ca, (0, 0.0005, 0.0010, 0.0015, 0.0020, 0.0025), ())
  p-text(u, 808, 44, [B], size: 17pt, anchor: "west")
  p-text(u, 1180, 66, [胞内钙浓度], size: 11pt)
  p-text(u, 828, 304, [胞内钙 (mM)], size: 10pt, angle: -90deg)
  // 图例
  draw.rect(p-pt(1300, 96, u), p-pt(1462, 258, u), fill: white, stroke: 0.8pt + rgb("#aaaaaa"))
  for (i, lam) in lams.enumerate() {
    let yy = 114 + i * 24
    draw.line(p-pt(1310, yy, u), p-pt(1346, yy, u), stroke: 1.4pt + cols.at(i))
    p-text(u, 1354, yy, [λ = ] + box(lam-names.at(i)), size: 8.6pt, anchor: "west")
  }
})
