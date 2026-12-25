// =====================================================================
// 图 2.10  表示对齐与分布对齐前后对比（4 面板）
// 原图：fig_2_10.png（1032×266 px）。
// 1) 对齐前特征散点（两团分离）；2) 对齐后特征散点（重叠）；
// 3) 对齐前分布（target 绿 vs source 红，错开）；4) 对齐后分布（重合）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1032
#let H = 266
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let green = rgb("#2f9a2f")
#let red = rgb("#e01a1a")
#let blue = rgb("#2f6fd0")

#let gauss(cx, sig) = {
  // 返回采样点集（使用确定性伪随机）
  let pts = ()
  for i in range(0, 80) {
    let u1 = calc.rem(calc.abs(i * 37 + 11), 97) / 97.0
    let u2 = calc.rem(calc.abs(i * 53 + 7), 89) / 89.0
    let r = calc.sqrt(-2 * calc.ln(calc.max(0.01, u1))) * calc.cos(2 * calc.pi * u2)
    let u3 = calc.rem(calc.abs(i * 29 + 3), 83) / 83.0
    let r2 = calc.sqrt(-2 * calc.ln(calc.max(0.01, u3))) * calc.sin(2 * calc.pi * u2)
    pts.push((cx.at(0) + sig * u1 * r + cx.at(1) * 0, cx.at(1) + sig * (0.35 * r + 0.9 * r2)))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(1032, 266), fill: white, stroke: none)
  // 特征散点面板（1,2）：旋转长条团
  let scatter-panel(x1, y1, x2, y2, aligned: false) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.8pt + black)
    let draw-cloud(cx, cy, col, n) = {
      for i in range(n) {
        let a = calc.rem(calc.abs(i * 41 + 7), 101) / 101.0
        let b = calc.rem(calc.abs(i * 67 + 13), 97) / 97.0 - 0.5
        let x = cx + (a - 0.5) * (x2 - x1) * 0.52 - b * 18
        let y = cy - b * (y2 - y1) * 0.85 + (a - 0.5) * 20
        draw.circle(P(x, y), radius: 2.2 * u, fill: col, stroke: none)
      }
    }
    let c1 = (x1 + (x2 - x1) * 0.42, (y1 + y2) / 2)
    let c2 = (x1 + (x2 - x1) * 0.62, (y1 + y2) / 2)
    if aligned {
      draw-cloud(c1.at(0), c1.at(1), blue, 70)
    } else {
      draw-cloud(c1.at(0), c1.at(1), blue, 60)
      draw-cloud(c2.at(0), c2.at(1), blue, 60)
    }
    // 图例
    draw.rect(P(x1 + 8, y1 + 6), P(x2 - 16, y1 + 50), fill: rgb("#ffffffdd"), stroke: 0.5pt + luma(160))
    draw.circle(P(x1 + 18, y1 + 18), radius: 3 * u, fill: white, stroke: 1pt + blue)
    draw.circle(P(x1 + 18, y1 + 18), radius: 1.4 * u, fill: blue, stroke: none)
    draw.content(P(x1 + 24, y1 + 18), text(size: 6.6pt)[目标域], anchor: "west")
    draw.circle(P(x1 + 18, y1 + 36), radius: 3 * u, fill: blue, stroke: none)
    draw.content(P(x1 + 24, y1 + 36), text(size: 6.6pt)[源域], anchor: "west")
    if aligned {
      draw.content(P(x1 + 24, y1 + 46), text(size: 6.6pt)[（已对齐）], anchor: "west")
    }
  }
  scatter-panel(40, 26, 250, 250, aligned: false)
  scatter-panel(292, 26, 500, 250, aligned: true)
  // 密度面板（3,4）
  let dist-panel(x1, y1, x2, y2, mu1, mu2, aligned: false) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.8pt + black)
    let X(v) = x1 + (v + 3.5) / 7 * (x2 - x1)
    let Y(d) = y2 - d * (y2 - y1) * 0.82
    let curve(mu, col) = {
      let pts = ()
      for i in range(0, 81) {
        let v = -3.2 + i * 6.4 / 80
        let d = calc.exp(-0.5 * ((v - mu) / 0.75) * ((v - mu) / 0.75))
        pts.push(P(X(v), Y(d)))
      }
      draw.line(..pts, stroke: 1.6pt + col)
    }
    curve(mu1 + 0.75, green)
    if aligned { curve(mu2, red); curve(mu1 + 0.75, blue) } else { curve(mu2, red) }
    // 图例
    draw.rect(P(x1 + 4, y2 - 46), P(x2 - 6, y2 - 4), fill: rgb("#ffffffdd"), stroke: 0.5pt + luma(160))
    draw.line(P(x1 + 10, y2 - 36), P(x1 + 26, y2 - 36), stroke: 1.6pt + green)
    draw.content(P(x1 + 30, y2 - 36), text(size: 6.4pt)[目标域], anchor: "west")
    draw.line(P(x1 + 10, y2 - 24), P(x1 + 26, y2 - 24), stroke: 1.6pt + red)
    draw.content(P(x1 + 30, y2 - 24), text(size: 6.4pt)[源域], anchor: "west")
    if aligned {
      draw.line(P(x1 + 10, y2 - 12), P(x1 + 26, y2 - 12), stroke: 1.6pt + blue)
      draw.content(P(x1 + 30, y2 - 12), text(size: 6.4pt)[（已对齐）], anchor: "west")
    }
  }
  dist-panel(548, 26, 740, 250, 0, -1.1, aligned: false)
  dist-panel(810, 26, 1002, 250, 0, 0, aligned: true)
  draw.content(P(20, 130), text(size: 8pt)[#rotate(-90deg)[分布]], anchor: "center")
  draw.content(P(793, 130), text(size: 8pt)[#rotate(-90deg)[分布]], anchor: "center")
})
