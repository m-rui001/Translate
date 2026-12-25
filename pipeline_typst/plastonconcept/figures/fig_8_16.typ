// =====================================================================
// 图 8.16 —— 某特征参数随成分/温度变化的散点图（线性拟合）
// 原图：figures/fig_8_16.png（665×457）
// 横轴 13.6–14.6，纵轴 −0.6–−0.4；空心圆数据点 + 虚线拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 665
#let H = 457
#let wcm = 10.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：绘图框 px 105–645，py 24–374
#let px(v) = 105 + (v - 13.6) / 1.0 * 540
#let py(v) = 24 + (-0.4 - v) / 0.2 * 350

// 原图量取的数据点（像素 → 数据坐标）
#let pts = (
  (13.77, -0.438), (13.80, -0.454), (13.93, -0.456), (13.98, -0.452),
  (14.065, -0.474), (14.09, -0.486), (14.122, -0.477), (14.16, -0.474),
  (14.24, -0.500), (14.258, -0.503), (14.32, -0.508),
  (14.358, -0.520), (14.37, -0.528), (14.398, -0.535),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ------------------------- 坐标框与刻度 -------------------------
  rect(105, 24, 645, 374, stroke: black + 0.9pt)
  // x 轴：小刻度 0.1，标注 13.6–14.6（步长 0.2）
  let xlabels = ((13.6, "13.6"), (13.8, "13.8"), (14.0, "14.0"), (14.2, "14.2"), (14.4, "14.4"), (14.6, "14.6"))
  for i in range(0, 11) {
    let v = 13.6 + i * 0.1
    let x = px(v)
    let len = if calc.rem(i, 2) == 0 { 7 } else { 4 }
    draw.line(P(x, 374), P(x, 374 - len), stroke: black + 0.8pt)
  }
  for (v, s) in xlabels {
    txt(px(v), 394, s, size: 8.5pt)
  }
  // y 轴：小刻度 0.05，标注 −0.4 / −0.5 / −0.6
  let ylabels = ((-0.4, "−0.4"), (-0.5, "−0.5"), (-0.6, "−0.6"))
  for i in range(1, 4) {
    // 0.05 间隔的小刻度（不含端点）
    if i == 1 or i == 3 {
      let y = py(-0.4 - i * 0.05)
      draw.line(P(105, y), P(105 + 4, y), stroke: black + 0.8pt)
    }
  }
  for (v, s) in ylabels {
    let y = py(v)
    draw.line(P(105, y), P(105 + 7, y), stroke: black + 0.8pt)
    txt(100, y, s, size: 8.5pt, anchor: "east")
  }

  // ------------------------- 轴标题 -------------------------
  txt(20, 199, [剪切应力，log $tau$], size: 8.5pt, rot: -90deg)
  txt(375, 430, [位错密度，log $rho$], size: 8.5pt)

  // ------------------------- 虚线拟合线 -------------------------
  // 拟合线由左下 (13.72, −0.410) 延伸到右上 (14.49, −0.530)
  draw.line(P(px(13.72), py(-0.410)), P(px(14.49), py(-0.530)), stroke: (paint: black, thickness: 1.3pt, dash: "dashed"))

  // ------------------------- 数据点（空心圆） -------------------------
  for p in pts {
    circ(px(p.at(0)), py(p.at(1)), 4.2, stroke: black + 1.0pt)
  }
})
