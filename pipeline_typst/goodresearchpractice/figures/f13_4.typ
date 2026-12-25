// 图 13.4  α = 0.05 与 α = 0.005 时的功效函数（独立样本单尾 Student t 检验）
// 各曲线按精确非中心 t 分布功效公式重算（n 为每组样本量），数据点位置与原图一致
#set page(width: 15cm, height: 6.31cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let PXH = 593
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 数据点的效应量取值（与原图标记位置对应）
#let ds = (0.25, 0.5, 0.75, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0)
// α = 0.05 时各 n 的功效
#let pow-005 = (
  (3, (0.083, 0.129, 0.191, 0.267, 0.452, 0.645, 0.805, 0.910, 0.965, 0.989)),
  (5, (0.100, 0.179, 0.288, 0.421, 0.698, 0.892, 0.974, 0.996, 1.000, 1.000)),
  (10, (0.134, 0.285, 0.488, 0.694, 0.943, 0.996, 1.000, 1.000, 1.000, 1.000)),
  (20, (0.193, 0.463, 0.753, 0.928, 0.999, 1.000, 1.000, 1.000, 1.000, 1.000)),
  (40, (0.296, 0.716, 0.954, 0.997, 1.000, 1.000, 1.000, 1.000, 1.000, 1.000)),
)
// α = 0.005 时各 n 的功效
#let pow-0005 = (
  (3, (0.009, 0.015, 0.025, 0.039, 0.084, 0.157, 0.257, 0.378, 0.508, 0.634)),
  (5, (0.012, 0.027, 0.053, 0.097, 0.251, 0.477, 0.708, 0.874, 0.959, 0.990)),
  (10, (0.019, 0.060, 0.147, 0.294, 0.680, 0.929, 0.993, 1.000, 1.000, 1.000)),
  (20, (0.034, 0.144, 0.379, 0.673, 0.975, 1.000, 1.000, 1.000, 1.000, 1.000)),
  (40, (0.069, 0.349, 0.760, 0.964, 1.000, 1.000, 1.000, 1.000, 1.000, 1.000)),
)

// 标记形状：n=40 实心三角；n=20 空心方；n=10 实心方；n=5 空心圆；n=3 实心圆
#let marker(n, x, y) = {
  let r = 6.5 * u
  if n == 40 {
    draw.line(
      P(x, y - r * 1.15), P(x - r * 1.15, y + r * 0.9), P(x + r * 1.15, y + r * 0.9),
      close: true, fill: black, stroke: black,
    )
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

// 绘制一个面板：x0 为纵轴位置，alpha 为显著性水平，带/不带 y 轴数字
#let panel(x0, curves, alpha, show-ylabels: false, label-positions: ()) = {
  let sx(d) = x0 + 129 * d
  let sy(v) = 448.5 - 412.5 * v
  // 坐标轴
  draw.line(P(x0, 36), P(x0, 448.5), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x0, 448.5), P(x0 + 533, 448.5), stroke: (paint: black, thickness: 0.9pt))
  // y 轴刻度
  for i in range(0, 6) {
    let v = i / 5
    let y = sy(v)
    draw.line(P(x0 - 10, y), P(x0, y), stroke: (paint: black, thickness: 0.8pt))
    if show-ylabels {
      let lab = if i == 5 { "1" } else if i == 0 { "0" } else { "0." + str(i * 2) }
      draw.content(P(x0 - 24, y), anchor: "east", text(size: fs(33))[#lab])
    }
  }
  // x 轴刻度与标签
  for k in range(1, 5) {
    let x = sx(k)
    draw.line(P(x, 448.5), P(x, 464), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x, 487), text(size: fs(33))[#k])
  }
  // 曲线与标记
  for (n, vals) in curves {
    let pts = ((sx(0), sy(alpha)),)
    for (i, v) in vals.enumerate() {
      pts.push((sx(ds.at(i)), sy(v)))
    }
    for i in range(1, pts.len()) {
      draw.line(P(pts.at(i - 1).at(0), pts.at(i - 1).at(1)),
                P(pts.at(i).at(0), pts.at(i).at(1)),
                stroke: (paint: black, thickness: 0.85pt))
    }
    for (i, v) in vals.enumerate() {
      marker(n, sx(ds.at(i)), sy(v))
    }
  }
  // α 标注
  let at = if alpha == 0.05 { "α = 0.05" } else { "α = 0.005" }
  draw.content(P(if alpha == 0.05 { 592 } else { 1298 }, if alpha == 0.05 { 390 } else { 406 }),
    text(size: fs(35))[#at])
  // 曲线标签（白底遮住曲线）
  for (x, y, s) in label-positions {
    draw.rect(P(x - 24, y - 20), P(x + 24 + 16 * (s.len() - 1), y + 20), fill: white, stroke: none)
    draw.content(P(x, y), text(size: fs(32))[#s])
  }
}

// 旋转的纵轴标题（在 draw 作用域外生成）
#let ypower = text(size: fs(35), rotate(-90deg, reflow: true)[功效])

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左面板：α = 0.05
  panel(157.5, pow-005, 0.05, show-ylabels: true,
    label-positions: ((225, 100, "40"), (282, 104, "20"), (328, 115, "10"),
                      (376, 131, "n=5"), (433, 181, "n=3")))
  // 右面板：α = 0.005
  panel(870.5, pow-0005, 0.005, show-ylabels: false,
    label-positions: ((972, 93, "40"), (1028, 106, "20"), (1087, 121, "10"),
                      (1200, 155, "n=5"), (1348, 210, "n=3")))

  // 纵轴标题
  content(P(42, 250), ypower)
  content(P(752, 250), ypower)
  // 横轴标题
  content(P(415, 533), text(size: fs(35))[效应量 (δ/σ)])
  content(P(1128, 533), text(size: fs(35))[效应量 (δ/σ)])
})
