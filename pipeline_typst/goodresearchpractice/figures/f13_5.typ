// 图 13.5  期望 P 值函数：左图为中位数（第 50 百分位），右图为第 90 百分位
// 曲线数值由双尾独立样本 t 检验的 P 值分布按分位数计算得到（n 为每组样本量）
#set page(width: 15cm, height: 6.17cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let PXH = 580
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let ds = (0.25, 0.5, 0.75, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0)
// 中位数（第 50 百分位）P 值
#let med = (
  (40, (0.252, 0.0276, 0.00119, 2.45e-5, 2.55e-9, 1.17e-13, 5.97e-18, 4.76e-22, 7e-26, 1.92e-29)),
  (20, (0.367, 0.119, 0.0222, 0.00293, 2.69e-5, 1.78e-7, 1.28e-9, 1.18e-11, 1.52e-13, 2.68e-15)),
  (10, (0.434, 0.257, 0.106, 0.0358, 0.00317, 0.000254, 2.18e-5, 2.2e-6, 2.65e-7, 3.75e-8)),
  (5, (0.468, 0.374, 0.246, 0.141, 0.0399, 0.0113, 0.00345, 0.00116, 0.000429, 0.000174)),
  (3, (0.481, 0.424, 0.341, 0.25, 0.12, 0.0578, 0.0298, 0.0165, 0.00966, 0.00601)),
)
// 第 90 百分位 P 值
#let q90 = (
  (40, (0.813, 0.341, 0.0422, 0.00222, 9.31e-7, 9.85e-11, 7.67e-15, 7.94e-19, 1.33e-22, 3.92e-26)),
  (20, (0.865, 0.679, 0.284, 0.0693, 0.00163, 1.87e-5, 1.81e-7, 2.01e-9, 2.77e-11, 5.16e-13)),
  (10, (0.884, 0.815, 0.631, 0.35, 0.0576, 0.00659, 0.000683, 7.62e-5, 9.56e-6, 1.39e-6)),
  (5, (0.891, 0.864, 0.801, 0.68, 0.311, 0.108, 0.0357, 0.0125, 0.00472, 0.00193)),
  (3, (0.896, 0.879, 0.848, 0.793, 0.571, 0.317, 0.168, 0.0932, 0.0548, 0.0338)),
)

// 颜色与线型
#let c-dash = rgb(86, 100, 160)

// 标记形状（与图 13.4 一致）
#let marker(n, x, y) = {
  let r = 6.5 * u
  if n == 40 {
    draw.line(P(x, y - r * 1.15), P(x - r * 1.15, y + r * 0.9), P(x + r * 1.15, y + r * 0.9),
      close: true, fill: black, stroke: black)
  } else if n == 20 {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: white, stroke: (paint: black, thickness: 1.0pt))
  } else if n == 10 {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: black, stroke: black)
  } else if n == 5 {
    draw.circle(P(x, y), radius: r, fill: white, stroke: (paint: black, thickness: 1.0pt))
  } else {
    draw.circle(P(x, y), radius: r, fill: black, stroke: black)
  }
}

#let panel(x0, curves, ytitle, label-positions) = {
  // 坐标映射：纵轴每十倍 50.25 px，10^0 在 y=37，10^-8 在 y=439
  let sx(d) = x0 + 126 * d
  let sy(p) = 37 - calc.log(p) / calc.log(10) * 50.25
  let ymin = 439.5
  // 坐标轴
  draw.line(P(x0, 37), P(x0, 440), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x0, 440), P(x0 + 530, 440), stroke: (paint: black, thickness: 0.9pt))
  // y 轴刻度与 10^0 … 10^-8 标签
  for d in range(0, 9) {
    let y = 37 + d * 50.25
    draw.line(P(x0 - 10, y), P(x0, y), stroke: (paint: black, thickness: 0.8pt))
    let lab = if d == 0 { $10^0$ } else { $10^(-#d)$ }
    draw.content(P(x0 - 16, y), anchor: "east", text(size: fs(31), lab))
    // 十倍之间的短次刻度
    for k in range(2, 10) {
      let yy = y - calc.log(k) / calc.log(10) * 50.25
      draw.line(P(x0 - 6, yy), P(x0, yy), stroke: (paint: black, thickness: 0.6pt))
    }
  }
  // 两条参考虚线（P = 0.05 与 P = 0.005）
  for pv in (0.05, 0.005) {
    let yy = sy(pv)
    draw.line(P(x0, yy), P(x0 + 520, yy),
      stroke: (paint: c-dash, thickness: 0.65pt, dash: (5pt, 3.2pt)))
  }
  // x 轴刻度与标签
  for k in range(0, 5) {
    let x = sx(k)
    draw.line(P(x, 440), P(x, 455), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x, 475), text(size: fs(33))[#k])
  }
  // 曲线（裁剪到坐标区内，低于 10^-8 的部分不显示）
  draw.clip({
    draw.rect(P(x0, 37), P(x0 + 520, ymin), fill: none, stroke: none)
  }, {
    for (n, vals) in curves {
      for i in range(1, vals.len()) {
        draw.line(P(sx(ds.at(i - 1)), sy(vals.at(i - 1))),
                  P(sx(ds.at(i)), sy(vals.at(i))),
                  stroke: (paint: black, thickness: 0.9pt))
      }
    }
  })
  // 标记（仅显示在 10^-8 以上的点）
  for (n, vals) in curves {
    for (i, v) in vals.enumerate() {
      if v >= 1e-8 {
        marker(n, sx(ds.at(i)), sy(v))
      }
    }
  }
  // 曲线标签（白底遮住曲线）
  for (x, y, s, w) in label-positions {
    draw.rect(P(x - w / 2, y - 17), P(x + w / 2, y + 19), fill: white, stroke: none)
    draw.content(P(x, y), text(size: fs(33))[#s])
  }
  // 坐标轴标题
  draw.content(P(x0 + 252, 512), text(size: fs(33))[效应量 (δ/σ)])
}

// 旋转的纵轴标题（在 draw 作用域外生成）
#let ylab-l = text(size: fs(33), rotate(-90deg, reflow: true)[P 值中位数])
#let ylab-r = text(size: fs(33), rotate(-90deg, reflow: true)[P 值第 90 百分位])

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  panel(157.5, med, "", (
    (590, 127, "n=3", 62), (547, 194, "n=5", 62), (495, 282, "10", 40),
    (300, 336, "40", 42), (375, 329, "20", 42),
  ))
  panel(876.5, q90, "", (
    (1273, 85, "n=3", 62), (1256, 136, "n=5", 62), (1213, 218, "10", 40),
    (1036, 272, "40", 42), (1118, 248, "20", 42),
  ))

  content(P(55, 238), ylab-l)
  content(P(774, 238), ylab-r)
})
