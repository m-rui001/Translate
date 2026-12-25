// ============================================================
//  ch6_fig6_5 —— 图 6.5 对照组与两种药物（Bepridil、Diltiazem）在
//  λ=1.0 与 λ=1.05 下的膜电压（两次刺激）
//  原图 1613×605 px。单幅宽图：x 轴 Time (ms) 0–2000，y 轴 V_m (mV)
//  −90–45；图例右上（6 条曲线，实/虚线区分 λ=1.0/1.05）。
//  曲线按原图动作电位时程定性重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 605
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let black = rgb("#111111")
#let blue = rgb("#1f77b4")
#let ochre = rgb("#d68a20")
#let green = rgb("#2ca02c")
#let orange = rgb("#e06020")

// 动作电位：t 为时间，t0 起搏时刻，dur 时程，amp 峰值
#let ap(t, t0, dur, amp) = {
  let uu = t - t0
  if uu < 0 { return -88.0 }
  if uu < 7 { return -88 + (amp + 88) * (1 - calc.exp(-uu / 2.5)) }
  if uu < dur * 0.60 { return amp - (amp + 28) * ((uu - 7) / (dur * 0.60 - 7)) }
  if uu < dur {
    let f = (uu - dur * 0.60) / (dur * 0.40)
    return -28 - 60 * (f * f * (3 - 2 * f))
  }
  -88.0
}

// 曲线定义：(颜色, 虚线, t0=0 时程, t0=1000 时程, 幅值)
#let curves = (
  (black, none, 285.0, 285.0, 35.0),
  (black, (5.5pt, 3.5pt), 310.0, 310.0, 35.0),
  (blue, none, 375.0, 355.0, 37.0),
  (ochre, (5.5pt, 3.5pt), 560.0, 510.0, 33.0),
  (green, none, 235.0, 235.0, 34.0),
  (orange, (5.5pt, 3.5pt), 350.0, 330.0, 32.0),
)

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  let (x0, y0, x1, y1) = (147, 73, 1579, 486)
  let X(t) = x0 + t / 2000 * (x1 - x0)
  let Y(v) = y1 - (v + 92) / 140 * (y1 - y0)

  // 两条起搏时刻（0 与 1000 ms）的动作电位叠加
  for (col, dash, d1, d2, amp) in curves {
    let pts = ()
    for j in range(801) {
      let t = 2000 * j / 800
      let v = calc.max(ap(t, 0, d1, amp), ap(t, 1000, d2, amp))
      pts.push((X(t), Y(v)))
    }
    p-line(u, pts, color: col, thickness: 1.5pt, dash: dash)
  }

  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: none, stroke: 0.9pt + rgb("#333333"))
  p-xticks(u, (0, 250, 500, 750, 1000, 1250, 1500, 1750, 2000).map(t => X(t)), ("0", "250", "500", "750", "1000", "1250", "1500", "1750", "2000"), y1, fs: 7.8pt, len: 5, lw: 0.9pt)
  p-yticks(u, (-75, -50, -25, 0, 25).map(v => Y(v)), ("−75", "−50", "−25", "0", "25"), x0, fs: 7.8pt, len: 5, lw: 0.9pt)
  p-text(u, (x0 + x1) / 2, 30, [膜电压], size: 13pt)
  p-text(u, (x0 + x1) / 2, y1 + 62, [时间 (ms)], size: 11pt)
  p-text(u, 78, (y0 + y1) / 2, [$V_("m")$ (mV)], size: 11pt, angle: -90deg)

  // 图例（右上）
  let lx = 1220
  let ly = 88
  draw.rect(p-pt(lx, ly, u), p-pt(1568, ly + 196, u), fill: white, stroke: 0.8pt + rgb("#aaaaaa"))
  let names = ([对照 $lambda = 1.0$], [对照 $lambda = 1.05$], [贝普地尔 $lambda = 1.0$], [贝普地尔 $lambda = 1.05$], [地尔硫䓬 $lambda = 1.0$], [地尔硫䓬 $lambda = 1.05$])
  for (i, (col, dash, _, _, _)) in curves.enumerate() {
    let yy = ly + 22 + i * 29
    p-line(u, ((lx + 12, yy), (lx + 56, yy)), color: col, thickness: 1.6pt, dash: dash)
    p-text(u, lx + 66, yy, names.at(i), size: 10pt, anchor: "west")
  }
})
