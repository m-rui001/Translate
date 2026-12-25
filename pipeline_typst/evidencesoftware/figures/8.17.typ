// =====================================================================
// 图 8.17 —— 维护任务开发者估算工时与实际工时（小时）
// 原图：figures/8.17.png（770×1318 px）
// 上：原始数据（整数小时，点重叠）；中：抖动值；下：圆面积 ∝ 测量次数。
// 三面板横轴均为估计工时（0–40），纵轴均为实际工时（0–40）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.5
#let u = W / 770
#set page(width: W*1cm, height: 1330 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#CD6F53")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 3.7) * 43758.5453; v - calc.floor(v) }

// 生成离散的（估计, 实际）工时对：多数集中在 5–25 小时，少量到 40
#let raw = {
  let out = ()
  for i in range(260) {
    let r = rnd(i + 1)
    let r2 = rnd(i + 500)
    let r3 = rnd(i + 1300)
    let ex = 1 + 39 * calc.pow(r, 1.5)
    let ay = 1 + 39 * calc.pow(r2, 1.5) * (0.55 + 0.45 * ex / 40) + 4 * (r3 - 0.5)
    out.push((calc.max(1, calc.min(40, calc.round(ex))), calc.max(1, calc.min(40, calc.round(ay)))))
  }
  out
}

#let panel(yb, jitter: false, bubbles: false) = {
  let x0 = 130; let x1 = 745; let yt = yb - 370
  let X(v) = x0 + v / 40 * (x1 - x0)
  let Y(v) = yb - v / 40 * (yb - yt)
  draw.line(P(x0, yt), P(x0, yb), stroke: 1.1pt + K)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.1pt + K)
  for v in (0, 10, 20, 30, 40) {
    draw.line(P(X(v), yb), P(X(v), yb + 7), stroke: 1pt + K)
    draw.content(P(X(v), yb + 26), text(size: 9pt)[#v], anchor: "center")
    draw.line(P(x0 - 7, Y(v)), P(x0, Y(v)), stroke: 1pt + K)
    draw.content(P(x0 - 12, Y(v)), text(size: 9pt)[#v], anchor: "east")
  }
  if not bubbles {
    for (i, (ex, ay)) in raw.enumerate() {
      let jx = if jitter { 0.7 * (rnd(i + 200) - 0.5) } else { 0 }
      let jy = if jitter { 0.7 * (rnd(i + 300) - 0.5) } else { 0 }
      let px = X(ex + jx); let py = Y(ay + jy)
      draw.line(P(px - 4.5, py), P(px + 4.5, py), stroke: 1.0pt + BR)
      draw.line(P(px, py - 4.5), P(px, py + 4.5), stroke: 1.0pt + BR)
    }
  } else {
    // 按网格统计次数，圆半径 ∝ sqrt(次数)
    let counts = (:)
    for (ex, ay) in raw {
      let key = str(ex) + "," + str(ay)
      counts.insert(key, if key in counts { counts.at(key) + 1 } else { 1 })
    }
    for (key, n) in counts {
      let parts = key.split(",")
      let ex = int(parts.at(0)); let ay = int(parts.at(1))
      let r = 1.8 + 2.4 * calc.sqrt(n)
      draw.circle(P(X(ex), Y(ay)), radius: r * u, fill: rgb("#F2B9A6").transparentize(25%), stroke: 0.9pt + BR)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(770, 1330), fill: white, stroke: none)
  panel(410)
  panel(850, jitter: true)
  panel(1285, bubbles: true)
  draw.content(P(440, 445), [估计工时], anchor: "center")
  draw.content(P(440, 885), [估计工时], anchor: "center")
  draw.content(P(440, 1320), [估计工时], anchor: "center")
  draw.content(P(45, 228), text(rotate(-90deg, reflow: true)[实际工时]), anchor: "center")
  draw.content(P(45, 665), text(rotate(-90deg, reflow: true)[实际工时]), anchor: "center")
  draw.content(P(45, 1100), text(rotate(-90deg, reflow: true)[实际工时]), anchor: "center")
})
