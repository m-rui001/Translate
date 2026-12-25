// =====================================================================
// 图 5.7 —— 测定酶促反应动力学（量取不同 [S] 下的初速率）
// 原图：figures/fig_5.7.png（869×443）
// 上方：移液管向一排试管滴加底物；下方两步实验方案说明。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 869
#let H = 443
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.91pt, lang: "zh", region: "cn")

#let greenc = rgb("#2a9a2a")
#let bluec = rgb("#2a5ad0")
#let yellowc = rgb("#e8d040")
#let tealc = rgb("#2a9a9a")
#let pipec = rgb("#b8d8f0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(430, 25, [确定反应的动力学], size: 8.3pt, weight: "bold")

  // 反应式：E + S → P（E 绿色）
  txt(438, 78, [E], size: 9.28pt, weight: "bold", fill: greenc)
  txt(466, 78, [+], size: 9.28pt, weight: "bold")
  txt(492, 78, [S], size: 9.28pt, weight: "bold")
  ln((515, 75), (552, 75), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(568, 78, [P], size: 9.28pt, weight: "bold")

  // ---------------- 移液管 ----------------
  // 斜置移液管：经旋转矩形/多边形模拟（左上→右下倾斜）
  let ang = 40deg
  // 用变换后多边形近似移液管（管身 + 尖端）
  let body = (
    (232, 78), (270, 78), (392, 222), (382, 230), (222, 96)
  )
  poly(body, fill: pipec, stroke: st(rgb("#5a8ab0"), 1.2pt), close: true)
  // 管口吸球
  ellipse(245, 80, 16, 12, fill: rgb("#e8a0a0"), stroke: st(rgb("#a05050"), 1pt))
  // 黄色吸头/液柱
  let tip = ((345, 172), (360, 165), (395, 212), (382, 220))
  poly(tip, fill: yellowc, stroke: st(rgb("#a09020"), 1pt), close: true)
  // 管身刻度线
  for i in range(4) {
    let t = 0.15 + i * 0.15
    ln((232 + 140 * t, 78 + 144 * t), (246 + 140 * t, 78 + 152 * t), stroke: st(rgb("#5a8ab0"), 0.8pt))
  }
  // 滴下的液滴
  curve(((378, 238), (370, 252), (378, 262), (386, 252)), fill: yellowc, stroke: st(rgb("#a09020"), 1pt), close: true)
  txt(450, 255, [S], size: 9.28pt, weight: "bold", fill: yellowc, style: "italic")

  // ---------------- 一排试管 ----------------
  let tubes = (
    (292, yellowc, 292), (350, yellowc, 300),
    (412, tealc, 300), (484, tealc, 300), (554, tealc, 300), (620, tealc, 300),
  )
  for (tx, col, fillh) in tubes {
    // 管口椭圆
    ellipse(tx, 272, 20, 7, fill: rgb("#e8f4f8"), stroke: st(ink, 1.2pt))
    // 管身（底部半圆）
    rect(tx - 20, 272, tx + 20, 330, fill: rgb("#eef8fc"), stroke: st(ink, 1.2pt))
    // 液体
    rect(tx - 18, fillh, tx + 18, 332, fill: col, stroke: none)
    ellipse(tx, fillh, 18, 5, fill: col, stroke: none)
    ellipse(tx, 332, 20, 8, fill: col, stroke: st(ink, 1.2pt))
    // 管壁描边（覆盖液体边缘）
    ln((tx - 20, 272), (tx - 20, 330), stroke: st(ink, 1.2pt))
    ln((tx + 20, 272), (tx + 20, 330), stroke: st(ink, 1.2pt))
    ellipse(tx, 330, 20, 8, fill: none, stroke: st(ink, 1.2pt))
  }

  // ---------------- 底部说明 ----------------
  draw.content(P(8, 392), anchor: "west", text(size: 7.81pt, weight: "bold")[
    1. Hold #text(fill: greenc)[E] constant while varying [S]
  ])
  draw.content(P(8, 430), anchor: "west", text(size: 7.81pt, weight: "bold")[
    2. Measure the #text(fill: bluec, style: "italic")[初始速率] of [P] formation at each [S].
  ])
})
