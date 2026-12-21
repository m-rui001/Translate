#import "@preview/cetz:0.5.0": canvas, draw
#import draw: *
#import "template.typ": *
#let ink = rgb("#242424")
#let blue = rgb("#2f5597")
#let red = rgb("#a83a2c")
#let green = rgb("#2e7d32")
#let orange = rgb("#b26a00")
#let purple = rgb("#6a3d8a")
#let gray = luma(120)
#let light = luma(242)
#let pale-blue = rgb("#e8eef7")
#let pale-green = rgb("#e6f2e7")
#let t(x, y, body, size: 8.8pt, fill: ink, anchor: "center", weight: "regular") = content(
  (x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body),
)
#let arr(a, b, col: ink, thick: 0.9pt, sym: ">") = line(
  a, b, stroke: (paint: col, thickness: thick), mark: (end: (symbol: sym, fill: col)),
)

// ============================================================
// 图 9.1 晶界滑动的观察与测量示意图
// ============================================================
#let fig_9_1() = canvas({
  let panel(x0, label, after) = {
    // 晶粒与晶界：一条水平晶界，左右两条倾斜晶界
    let c = (x0 + 3.4, 2.8)
    line((x0 + 0.4, 1.35), (x0 + 2.0, 2.8), (x0 + 4.8, 2.8), (x0 + 6.4, 1.35), stroke: 1.2pt + ink)
    line((x0 + 2.0, 2.8), (x0 + 1.35, 4.5), stroke: 1.0pt + ink)
    line((x0 + 4.8, 2.8), (x0 + 5.45, 4.5), stroke: 1.0pt + ink)
    // 刻线
    if not after {
      line((x0 + 1.3, 4.45), (x0 + 3.1, 1.1), stroke: (paint: red, thickness: 1.0pt, dash: "dashed"))
      t(x0 + 0.95, 4.85, [刻线], size: 8.4pt, fill: red)
      t(x0 + 5.55, 3.55, [晶界], size: 8.4pt, fill: blue)
      line((x0 + 5.25, 3.45), (x0 + 4.95, 2.95), stroke: 0.6pt + blue)
    } else {
      // 滑动后：晶界上下错开，刻线发生剪切错位
      line((x0 + 1.3, 4.45), (x0 + 2.48, 2.95), stroke: (paint: red, thickness: 1.0pt, dash: "dashed"))
      line((x0 + 2.48, 2.95), (x0 + 2.55, 2.75), stroke: 1.0pt + red)
      line((x0 + 3.05, 2.85), (x0 + 3.15, 2.55), stroke: 1.0pt + red)
      line((x0 + 3.15, 2.55), (x0 + 4.25, 1.15), stroke: (paint: red, thickness: 1.0pt, dash: "dashed"))
      // 剪切错位标记
      line((x0 + 2.48, 3.25), (x0 + 3.05, 3.25), stroke: 0.8pt + green)
      line((x0 + 2.48, 3.12), (x0 + 2.48, 3.38), stroke: 0.8pt + green)
      line((x0 + 3.05, 3.12), (x0 + 3.05, 3.38), stroke: 0.8pt + green)
      t(x0 + 2.78, 3.62, [剪切错位], size: 8.0pt, fill: green)
      // 剪应力方向
      arr((x0 + 4.7, 3.55), (x0 + 5.8, 3.55), col: purple, thick: 0.9pt)
      t(x0 + 3.75, 3.55, [$sigma$], size: 7.5pt, fill: purple)
      arr((x0 + 5.8, 2.15), (x0 + 4.7, 2.15), col: purple, thick: 0.9pt)
      t(x0 + 6.25, 2.15, [$sigma$], size: 7.5pt, fill: purple)
      t(x0 + 3.0, 1.75, [GBS 位移], size: 8.0pt, fill: red)
    }
    t(x0 + 3.4, 0.55, label, size: 9.2pt, fill: accent, weight: "bold")
  }
  panel(0.4, [(a) 试验前], false)
  panel(8.2, [(b) 试验后], true)
  line((7.4, 0.5), (7.4, 4.9), stroke: 0.5pt + luma(190))
})

// ============================================================
// 图 11.1 蠕变—疲劳损伤机制的表现形式
// ============================================================
#let fig_11_1() = canvas({
  let grain(x, y, s: 0.62, crack: none, cavities: none) = {
    let pts = ((x, y + s), (x + 0.9 * s, y + 0.5 * s), (x + 0.9 * s, y - 0.5 * s),
               (x, y - s), (x - 0.9 * s, y - 0.5 * s), (x - 0.9 * s, y + 0.5 * s), (x, y + s))
    line(..pts, stroke: 0.55pt + luma(125))
  }
  let net(x0, y0, kind) = {
    // 六边形晶粒网格（简化）
    for i in range(4) {
      for j in range(3) {
        let x = x0 + i * 1.45 + (if calc.odd(j) { 0.72 } else { 0 })
        let y = y0 + j * 1.25
        grain(x, y)
      }
    }
    if kind == "fatigue" {
      // 表面向内的穿晶疲劳裂纹
      line((x0 + 0.10, y0 + 3.35), (x0 + 0.65, y0 + 2.95), (x0 + 0.95, y0 + 2.35),
           (x0 + 1.55, y0 + 1.95), (x0 + 1.85, y0 + 1.25), stroke: 1.2pt + red)
      t(x0 + 0.55, y0 + 3.72, [表面裂纹], size: 6.6pt, fill: red)
    } else if kind == "creep" {
      // 晶界空洞与沿晶裂纹
      for p in ((x0 + 1.4, y0 + 1.9), (x0 + 2.4, y0 + 1.9), (x0 + 3.4, y0 + 1.9),
                (x0 + 2.8, y0 + 0.7), (x0 + 3.8, y0 + 0.7)) {
        circle(p, radius: 0.08, fill: red, stroke: none)
      }
      line((x0 + 1.3, y0 + 1.9), (x0 + 3.55, y0 + 1.9), stroke: 0.6pt + red, dash: "dashed")
    } else if kind == "seq" {
      line((x0 + 0.15, y0 + 3.35), (x0 + 0.7, y0 + 2.95), (x0 + 1.25, y0 + 2.35), stroke: 1.1pt + red)
      circle((x0 + 2.1, y0 + 1.9), radius: 0.09, fill: purple)
      circle((x0 + 2.6, y0 + 1.9), radius: 0.09, fill: purple)
      circle((x0 + 3.1, y0 + 1.9), radius: 0.09, fill: purple)
      line((x0 + 1.8, y0 + 1.9), (x0 + 3.4, y0 + 1.9), stroke: 0.6pt + purple, dash: "dashed")
    } else {
      line((x0 + 0.15, y0 + 3.35), (x0 + 0.75, y0 + 2.95), (x0 + 1.2, y0 + 2.4), stroke: 1.1pt + red)
      circle((x0 + 1.8, y0 + 1.9), radius: 0.09, fill: purple)
      circle((x0 + 2.3, y0 + 1.9), radius: 0.09, fill: purple)
      circle((x0 + 2.8, y0 + 1.9), radius: 0.09, fill: purple)
      line((x0 + 1.5, y0 + 1.9), (x0 + 3.2, y0 + 1.9), stroke: 0.6pt + purple, dash: "dashed")
      line((x0 + 2.3, y0 + 2.9), (x0 + 2.3, y0 + 2.2), stroke: 0.8pt + red)
    }
  }
  net(0.2, 5.0, "fatigue")
  t(2.8, 9.15, [(a) 疲劳主导（穿晶裂纹）], size: 8.0pt, fill: accent)
  net(6.9, 5.0, "creep")
  t(9.45, 9.15, [(b) 蠕变主导（晶界空洞化）], size: 8.0pt, fill: accent)
  net(0.2, 0.1, "seq")
  t(2.8, 4.25, [(c) 蠕变—疲劳交互（顺序）], size: 8.0pt, fill: accent)
  net(6.9, 0.1, "sim")
  t(9.45, 4.25, [(d) 蠕变—疲劳交互（同时）], size: 8.0pt, fill: accent)
  line((6.5, 0.4), (6.5, 9.45), stroke: 0.45pt + luma(190))
  line((0.4, 4.55), (12.2, 4.55), stroke: 0.45pt + luma(190))
})

// ============================================================
// 图 13.1 蠕变延性示意图
// ============================================================
#let fig_13_1() = canvas({
  let axis(x0, y0, w, h, xlabel, ylabel) = {
    line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
    line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
    t(x0 + w / 2, y0 - 0.38, xlabel, size: 7.2pt)
    t(x0 - 0.45, y0 + h + 0.38, ylabel, size: 7.2pt, anchor: "east")
  }
  // (a) 延性与应力
  axis(0.9, 0.55, 5.0, 3.3, [应力], [蠕变延性])
  for (yy, lab) in ((0.55, [0]), (1.375, [0.2]), (2.2, [0.4]), (3.025, [0.6]), (3.85, [0.8])) {
    t(0.75, yy, lab, size: 6.3pt, anchor: "east")
  }
  let curve(col, shift) = {
    let pts = ()
    let n = 40
    for i in range(n + 1) {
      let x = 0.95 + i / n * 4.8
      let y = 0.55 + 3.0 / (1 + calc.exp(-(i / n - 0.35 - shift) / 0.10))
      pts.push((x, y))
    }
    line(..pts, stroke: 1.0pt + col)
  }
  curve(blue, 0.12)
  curve(green, 0.05)
  curve(purple, 0.0)
  curve(red, -0.05)
  t(2.6, 4.55, [(a) 延性转变], size: 8.0pt, fill: accent, weight: "bold")
  t(5.25, 3.70, [高平台], size: 6.5pt, fill: luma(80), anchor: "east")
  t(5.25, 0.35, [低平台], size: 6.5pt, fill: luma(80), anchor: "east")
  // 图例
  rect((3.85, 0.72), (5.65, 1.92), fill: white, stroke: 0.4pt + luma(180))
  t(4.75, 1.68, [600 °C], size: 6.2pt, fill: blue)
  t(4.75, 1.40, [650 °C], size: 6.2pt, fill: green)
  t(4.75, 1.12, [700 °C], size: 6.2pt, fill: purple)
  t(4.75, 0.84, [750 °C], size: 6.2pt, fill: red)

  // (b) 延性与断裂时间
  axis(7.4, 0.55, 4.5, 3.3, [断裂时间 / h（对数）], [蠕变延性])
  let pts = ((7.45, 3.50), (8.00, 3.40), (8.50, 3.30), (9.00, 3.10), (9.50, 2.20),
             (10.00, 1.00), (10.50, 0.70), (10.90, 1.30), (11.35, 1.65), (11.80, 1.80))
  line(..pts, stroke: 1.0pt + ink)
  t(9.65, 4.55, [(b) 延性区], size: 8.0pt, fill: accent, weight: "bold")
  t(8.05, 3.35, [I], size: 7.2pt, fill: luma(70))
  t(9.35, 2.65, [II], size: 7.2pt, fill: luma(70))
  t(10.50, 0.88, [III], size: 7.2pt, fill: luma(70))
  t(11.35, 2.15, [IV], size: 7.2pt, fill: luma(70))
})

// ============================================================
// 图 14.6 用于拟合蠕变断裂数据的神经网络结构
// ============================================================
#let fig_14_6() = canvas({
  let box(x, y, w, h, body, fill: pale-blue, stroke: blue, size: 7.4pt) = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: 0.8pt + stroke, radius: 2pt)
    content(((x + w / 2), (y + h / 2)), anchor: "center", text(size: size, body))
  }
  box(0.2, 1.65, 1.35, 1.35, [输入层\ 3 个输入], fill: pale-green, stroke: green)
  box(3.0, 1.45, 2.55, 1.75, [], fill: luma(246), stroke: luma(150))
  box(3.35, 2.18, 0.55, 0.55, [W], fill: pale-blue, stroke: blue)
  box(3.35, 1.55, 0.55, 0.55, [b], fill: pale-blue, stroke: blue)
  circle((4.35, 2.38), radius: 0.22, fill: white, stroke: blue)
  t(4.35, 2.38, [+], size: 10pt, fill: blue)
  rect((4.82, 2.05), (5.25, 2.70), fill: pale-blue, stroke: blue)
  line((4.86, 2.38), (5.21, 2.38), stroke: 0.9pt + blue)
  line((5.03, 2.08), (5.03, 2.68), stroke: 0.9pt + blue)
  t(4.35, 1.15, [隐藏层], size: 7.6pt, fill: accent)
  box(3.0, 1.45, 2.55, 1.75, [], fill: none, stroke: luma(150))
  box(7.2, 1.65, 1.55, 1.35, [输出层\ 1 个输出], fill: pale-green, stroke: green)
  // 箭头
  arr((1.55, 2.33), (3.0, 2.33), thick: 1.0pt)
  arr((5.55, 2.33), (7.2, 2.33), thick: 1.0pt)
  arr((3.02, 2.45), (3.35, 2.45), thick: 0.8pt)
  arr((3.02, 1.82), (3.35, 1.82), thick: 0.8pt)
  t(2.25, 2.68, [权重], size: 6.8pt, fill: luma(60))
  t(1.95, 0.65, [输入变量：应力、温度、时间], size: 7.0pt, fill: luma(55))
  t(5.85, 0.65, [预测断裂时间], size: 7.0pt, fill: luma(55))
  t(4.3, 3.55, [隐藏层计算：$bold(v) = bold(W) bold(p) + bold(b)$，$bold(a) = phi(bold(v))$], size: 7.2pt, fill: luma(55))
})
