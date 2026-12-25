// 图 9.7：x4–x7 平面上的响应面（y 值）与随机采样点
#set page(width: 14cm, height: 14cm * 685 / 1201, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1201
#let H = 685
#let u = 14cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 面板 x 80..1010, y 50..500；x4 ∈ [-12, 10]，x7 ∈ [-12, 9]
  let X(v) = 80 + (v + 12) / 22 * 930
  let Y(v) = 500 - (v + 12) / 21 * 450
  // 绿色背景
  rect(u, X(-12), Y(9), X(10), Y(-12), fill: rgb("#26B42A"), color: none)
  // 右侧竖向渐变条带（x4 从 7.5 到 10）：绿→黄→粉
  for i in range(0, 40) {
    let t = i / 39
    let x0 = X(7.5 + t * 2.5)
    let x1 = X(7.5 + (i + 1) / 39 * 2.5)
    let col = if t < 0.45 { rgb(int(40 + 215 * t / 0.45), 200, 40) }
      else if t < 0.75 { rgb(230, int(220 - 80 * (t - 0.45) / 0.30), int(40 + 20 * (t - 0.45) / 0.30)) }
      else { rgb(235, int(140 - 40 * (t - 0.75) / 0.25), int(60 + 80 * (t - 0.75) / 0.25)) }
    rect(u, x0, Y(9), x1, Y(-12), fill: col, color: none)
  }
  // 红色散点
  let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 9.31) * 43758.5453), 1.0)
  for i in range(0, 32) {
    let x = -9.2 + rnd(i * 2 + 1) * 17.5
    let y = -9.2 + rnd(i * 2 + 2) * 15.8
    circ(u, X(x), Y(y), 4.8, fill: rgb("#E4341E"), color: none)
  }

  rect(u, X(-12), Y(9), X(10), Y(-12), fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((-10, "−10"), (-5, "−5"), (0, "0"), (5, "5")) { seg(u, X(v), Y(-12), X(v), Y(-12) + 12, color: ink, thick: 1.1pt); lbl(u, X(v), Y(-12) + 38, s, size: 10pt) }
  for (v, s) in ((-10, "−10"), (-5, "−5"), (0, "0"), (5, "5")) { seg(u, X(-12) - 12, Y(v), X(-12), Y(v), color: ink, thick: 1.1pt); lbl(u, X(-12) - 20, Y(v), s, size: 10pt, rot: -90deg) }
  lbl(u, 555, Y(-12) + 85, [x4], size: 11.5pt)
  lbl(u, 28, 300, [x7], size: 11.5pt, rot: -90deg)

  // 色标（离散分阶，绿→黄→粉）
  let cbx = 1045
  let cby0 = 55
  let cby1 = 470
  let nlev = 20
  for k in range(0, nlev) {
    let t = 1 - k / (nlev - 1)
    let col = if t < 0.45 { rgb(int(40 + 215 * t / 0.45), 200, 40) }
      else if t < 0.75 { rgb(230, int(220 - 80 * (t - 0.45) / 0.30), int(40 + 20 * (t - 0.45) / 0.30)) }
      else { rgb(235, int(140 - 40 * (t - 0.75) / 0.25), int(60 + 80 * (t - 0.75) / 0.25)) }
    let y0 = cby0 + k * (cby1 - cby0) / nlev
    rect(u, cbx, y0, cbx + 50, y0 + (cby1 - cby0) / nlev, fill: col, color: ink, thick: 0.7pt)
  }
  lbl(u, cbx + 25, 30, [y], size: 12pt)
  for (v, s) in ((40, "40"), (30, "30"), (20, "20"), (10, "10")) {
    let yy = cby1 - (v - 5) / 38 * (cby1 - cby0)
    lbl(u, cbx + 65, yy, s, size: 10pt, anchor: "west")
  }
})
