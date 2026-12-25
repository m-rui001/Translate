// ============================================================
//  ch6_fig6_3 —— 图 6.3 无泵阻滞时的膜电位与主动力（λ=1.00/1.05/1.10）
//  原图 1613×580 px。A：Membrane Potential（−90–40 mV）；B：Active
//  Force（0–120 kPa）；x 轴 Time (ms) 0–1000。注意 t=600 ms 处
//  主动力曲线出现阶跃下降（模拟刺激撤除）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 580
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let lams = (1.00, 1.05, 1.10)
#let lam-names = ("1.00", "1.05", "1.10")
#let cols = (rgb("#1f77b4"), rgb("#d68a20"), rgb("#2ca02c"))

// 膜电位：λ=1.10 复极明显延长
#let ap(t, lam) = {
  let dur = if lam <= 1.0 { 280.0 } else if lam <= 1.06 { 310.0 } else { 440.0 }
  if t < 0 { return -88.0 }
  if t < 8 { return -88 + 123 * (1 - calc.exp(-t / 3.5)) }
  if t < dur * 0.62 { return 35 - 60 * ((t - 8) / (dur * 0.62 - 8)) }
  if t < dur {
    let f = (t - dur * 0.62) / (dur * 0.38)
    return -25 - 63 * (f * f * (3 - 2 * f))
  }
  -88.0
}

// 主动力：t=600 处阶跃
#let force(t, lam) = {
  let peak = if lam <= 1.0 { 21.0 } else if lam <= 1.05 { 99.0 } else { 124.0 }
  let tp = if lam <= 1.0 { 140.0 } else if lam <= 1.05 { 190.0 } else { 210.0 }
  let falltau = if lam <= 1.0 { 110.0 } else if lam <= 1.05 { 250.0 } else { 340.0 }
  let rise = 1 - calc.exp(-((t + 6) / (tp * 0.42)) * ((t + 6) / (tp * 0.42)))
  let fall = calc.exp(-calc.max(0, t - tp) / falltau)
  let y = peak * rise * fall
  // t=600 处阶跃：降到原值的一部分后继续衰减
  if t >= 600 {
    let y600 = peak * (1 - calc.exp(-((606) / (tp * 0.42)) * ((606) / (tp * 0.42)))) * calc.exp(-(600 - tp) / falltau)
    let drop = if lam <= 1.0 { 0.02 } else if lam <= 1.05 { 0.55 } else { 0.58 }
    y = y600 * drop * calc.exp(-(t - 600) / 220.0)
  }
  calc.max(0, y)
}

#let family(box, fn, ymin, ymax, ticks) = {
  let (x0, y0, x1, y1) = box
  let X(t) = x0 + t / 1000 * (x1 - x0)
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
  // 图例
  let lx = x1 - 172
  draw.rect(p-pt(lx, y0 + 8, u), p-pt(x1 - 8, y0 + 110, u), fill: white, stroke: 0.8pt + rgb("#aaaaaa"))
  for (i, lam) in lams.enumerate() {
    let yy = y0 + 26 + i * 24
    draw.line(p-pt(lx + 10, yy, u), p-pt(lx + 46, yy, u), stroke: 1.4pt + cols.at(i))
    p-text(u, lx + 54, yy, [λ = #(lam-names.at(i))], size: 8.6pt, anchor: "west")
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  p-text(u, 40, 40, [A], size: 17pt, anchor: "west")
  family((120, 78, 700, 512), ap, -90, 45, (-80, -60, -40, -20, 0, 20, 40))
  p-text(u, 410, 60, [膜电位], size: 11pt)
  p-text(u, 58, 300, [跨膜电位 (mV)], size: 10pt, angle: -90deg)

  p-text(u, 808, 40, [B], size: 17pt, anchor: "west")
  family((890, 78, 1470, 512), force, 0, 132, (0, 20, 40, 60, 80, 100, 120))
  p-text(u, 1180, 60, [主动力], size: 11pt)
  p-text(u, 828, 300, [主动力 (kPa)], size: 10pt, angle: -90deg)
})
