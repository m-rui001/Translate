// =====================================================================
// 图 3.4 —— 线性与非线性系统的不确定性传播
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-04.png（784×1056 px）
// 画面：上下两幅：
//   (a) 线性近似：输出 θ ≈ h_0 + ∂h/∂θ_1|_0 δθ_1，输入分布 p_1(θ_1) 经斜线
//       映射为输出分布 p(θ)；
//   (b) 非线性：θ = h(θ_1)，输入分布经曲线映射为偏斜的输出分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 784
#set page(width: 14cm, height: 1056 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 11 * ux + 5 * uy, y1 - 11 * uy - 5 * ux),
            P(x1 - 11 * ux - 5 * uy, y1 - 11 * uy + 5 * ux),
            close: true, fill: ink, stroke: none)
}

// 水平轴上的高斯分布（基线 y，中心 cx，宽 w，高 h）
#let gauss-h(cx, yb, w, h) = {
  let pts = ()
  for i in range(0, 31) {
    let t = i / 30
    let xx = cx - w / 2 + w * t
    let yy = yb - h * calc.exp(-((t - 0.5) * 4.2) * ((t - 0.5) * 4.2))
    pts.push(P(xx, yy))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(784, 1056), fill: white, stroke: none)

  // ================= (a) 线性近似 =================
  // 坐标轴
  arr(160, 430, 680, 430)
  arr(160, 430, 160, 70)
  draw.content(P(690, 450), text(size: 10pt)[$theta_1$], anchor: "center")
  draw.content(P(650, 80), text(size: 10pt)[$theta$], anchor: "center")
  // 输入分布 p1(θ1) 贴在横轴下方
  draw.line(..gauss-h(260, 475, 150, 80), stroke: 1.1pt + ink)
  draw.line(P(185, 475), P(335, 475), stroke: 1.0pt + ink)
  draw.content(P(260, 520), text(size: 10pt)[$p_1(theta_1)$], anchor: "center")
  // 线性映射斜线
  draw.line(P(210, 420), P(530, 170), stroke: 1.2pt + ink)
  draw.content(P(470, 300), text(size: 10pt)[$theta approx h_0 + (partial h) / (partial theta_1) |_0 delta theta_1$], anchor: "center")
  // 输出分布 p(θ) 贴在纵轴左侧（水平方向）
  let outp = ()
  for i in range(0, 31) {
    let t = i / 30
    let yy = 170 + (t - 0.5) * 240
    let xx = 120 - 80 * calc.exp(-((t - 0.5) * 4.2) * ((t - 0.5) * 4.2))
    outp.push(P(xx, yy))
  }
  draw.line(..outp, stroke: 1.1pt + ink)
  draw.line(P(120, 50), P(120, 290), stroke: 1.0pt + ink)
  draw.content(P(60, 150), text(size: 10pt)[$p(theta)$], anchor: "center")
  // 中心虚线
  draw.line(P(260, 475), P(260, 430), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(370, 314), P(120, 314), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(400, 600), text(size: 11pt)[(a)], anchor: "center")

  // ================= (b) 非线性 =================
  // 坐标轴
  arr(160, 920, 680, 920)
  arr(160, 920, 160, 560)
  draw.content(P(690, 940), text(size: 10pt)[$theta_1$], anchor: "center")
  draw.content(P(650, 570), text(size: 10pt)[$theta$], anchor: "center")
  // 输入分布
  draw.line(..gauss-h(280, 965, 160, 75), stroke: 1.1pt + ink)
  draw.line(P(200, 965), P(360, 965), stroke: 1.0pt + ink)
  draw.content(P(280, 1010), text(size: 10pt)[$p_1(theta_1)$], anchor: "center")
  // 非线性曲线 θ = h(θ1)：S 形
  let curve = ()
  for i in range(0, 41) {
    let t = i / 40
    let xx = 200 + 430 * t
    let yy = 890 - 300 * t - 45 * calc.sin(t * 6.28)
    curve.push(P(xx, yy))
  }
  draw.line(..curve, stroke: 1.2pt + ink)
  draw.content(P(500, 760), text(size: 10pt)[$theta = h(theta_1)$], anchor: "center")
  // 输出分布（偏斜）
  let outp2 = ()
  for i in range(0, 41) {
    let t = i / 40
    let yy = 640 + t * 250
    let xx = 128 - 95 * calc.exp(-((t - 0.35) * 5) * ((t - 0.35) * 5))
    outp2.push(P(xx, yy))
  }
  draw.line(..outp2, stroke: 1.1pt + ink)
  draw.line(P(128, 620), P(128, 910), stroke: 1.0pt + ink)
  draw.content(P(60, 690), text(size: 10pt)[$p(theta)$], anchor: "center")
  draw.content(P(400, 1030), text(size: 11pt)[(b)], anchor: "center")
})
