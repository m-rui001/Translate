// 图 13.4　CodIA 在生产环境中作为自动编码器与编码助手对 CNAE-2025 小类代码的结果
// Precision–Recall 散点图，颜色表示 Avg. Num. Output Codes（黑→红→黄），标注 0.8/0.5/0.25/0.1/0.01。
#set page(width: 15cm, height: 15cm * 672 / 1370, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1370
#let H = 672
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let heat(t) = {
  let r = if t < 0.35 { 90 + (t / 0.35) * 140 } else { 230 }
  let g = if t < 0.35 { 25 + (t / 0.35) * 45 } else if t < 0.75 { 70 + ((t - 0.35) / 0.4) * 115 } else { 185 + ((t - 0.75) / 0.25) * 35 }
  let b = if t < 0.35 { 25 } else if t < 0.75 { 25 + ((t - 0.35) / 0.4) * 30 } else { 55 + ((t - 0.75) / 0.25) * 50 }
  rgb(r / 2.55 * 1%, g / 2.55 * 1%, b / 2.55 * 1%)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 75
  let x1 = 1200
  let y0 = 55
  let y1 = 590
  let tv = (0.19, 0.60, 0.80, 0.90, 0.95, 0.975, 0.99, 0.997, 1.0)
  let tp = (0.0, 0.38, 0.52, 0.61, 0.69, 0.77, 0.84, 0.91, 1.0)
  let X(v) = {
    let uu = 0.0
    for k in range(1, 9) {
      if v >= tv.at(k - 1) and v <= tv.at(k) {
        uu = tp.at(k - 1) + (v - tv.at(k - 1)) / (tv.at(k) - tv.at(k - 1)) * (tp.at(k) - tp.at(k - 1))
      }
    }
    x0 + uu * (x1 - x0)
  }
  let Y(v) = y1 - (v - 0.5) / 0.5 * (y1 - y0)

  draw.content(P((x0 + x1) / 2, 25), text(size: 10.5pt, fill: luma(15))[Precision vs Recall for CNAE-2025 class])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(45))
  for k in range(0, 6) {
    let v = 0.5 + k * 0.1
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(215))
    draw.content(P(x0 - 10, yy), anchor: "east", text(size: 7.6pt, fill: luma(25))[#(calc.round(v * 10) / 10)])
  }
  let xt = ((0.200, "0.200"), (0.600, "0.600"), (0.800, "0.800"), (0.900, "0.900"), (0.950, "0.950"), (0.975, "0.975"), (0.990, "0.990"), (0.997, "0.997"), (1.0, "1.000"))
  for (v, lab) in xt {
    let xx = X(v)
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.4pt + luma(225))
    draw.content(P(xx, y1 + 14), text(size: 6.6pt, fill: luma(25), lab))
  }
  draw.content(P((x0 + x1) / 2, y1 + 42), text(size: 9.4pt, fill: luma(15))[Recall])
  draw.content(P(28, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.4pt, fill: luma(15))[Precision]))

  // 散点：几乎单调下降的阈值轨道
  for i in range(140) {
    let t = i / 139
    let r = 0.205 + 0.795 * t
    let p = 0.955 - 0.205 * t + 0.02 * calc.sin(i * 1.7)
    let hv = calc.rem(i * 5, 10) / 10
    let rr = if t > 0.99 { 17.0 } else if t > 0.955 { 6.0 } else { 3.0 }
    draw.circle(P(X(r), Y(p)), radius: rr * u, fill: heat(hv), stroke: none)
  }
  let labels = ((0.62, 0.865, [0.8]), (0.82, 0.785, [0.5]), (0.90, 0.755, [0.25]), (0.955, 0.73, [0.1]), (0.997, 0.725, [0.01]))
  for (r, p, lab) in labels { draw.content(P(X(r), Y(p)), text(size: 7.0pt, fill: luma(20), lab)) }

  // 色标
  let bx = 1265
  let bh = (y1 - y0) / 40
  for k in range(40) {
    draw.rect(P(bx, y0 + k * bh), P(bx + 28, y0 + (k + 1) * bh), fill: heat(1 - k / 39), stroke: none)
  }
  draw.rect(P(bx, y0), P(bx + 28, y1), fill: none, stroke: 0.5pt + luma(80))
  draw.content(P(bx + 102, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.0pt, fill: luma(20))[Avg. Num. Output Codes]))
  for (k, lab) in ("1", "2", "3", "4", "5", "6", "7", "8").enumerate() {
    draw.content(P(bx + 34, y1 - k * (y1 - y0) / 7), anchor: "west", text(size: 7.0pt, fill: luma(25), lab))
  }
})
