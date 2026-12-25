// 图 5.8 受拉开裂混凝土的双线性模型（σ/σ_t — w/w_u）
#set page(width: 9cm, height: 7.08cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(9, 7.08)
  let m = mapper(1.15, 0.95, 6.35, 5.1, (0, 1.05), (0, 1.05))
  axes(1.15, 0.95, 6.35, 5.1, xr: (0, 1.05), yr: (0, 1.05), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)), fs: 6.8pt)

  // 双线性软化曲线：点 (0,1)→(α,β)→(1,0)，α=0.15, β=0.15
  let a = 0.15
  let b = 0.15
  // 第一段（红）：y = -(1-β)/α x + 1
  line(m(0, 1), m(a, b), stroke: 2.0pt + red)
  // 第二段（蓝）：y = -β/(1-α) x + β/(1-α)
  line(m(a, b), m(1, 0), stroke: 2.0pt + blue)
  // 虚线辅助线
  line(m(0, b), m(a, b), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  line(m(a, 0), m(a, b), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  // 坐标轴标签
  content((m(0, 1).at(0) - 0.1, m(0, 1).at(1)), anchor: "east", text(size: 8pt, [$1$]))
  content((m(0, b).at(0) - 0.1, m(0, b).at(1)), anchor: "east", text(size: 8pt, [$β$]))
  content((m(0, 0).at(0) - 0.1, m(0, 0).at(1)), anchor: "east", text(size: 8pt, [$0$]))
  content((m(a, 0).at(0), m(a, 0).at(1) - 0.14), anchor: "north", text(size: 8pt, [$α$]))
  content((m(1, 0).at(0), m(1, 0).at(1) - 0.14), anchor: "north", text(size: 8pt, [$1$]))
  content((m(0, 1).at(0) + 0.1, m(0, 1).at(1) + 0.15), anchor: "south-west", text(size: 8.6pt, [$σ\/σ_t$]))
  content((m(1, 0).at(0) - 0.05, m(1, 0).at(1) + 0.28), anchor: "south-east", text(size: 8.6pt, [$w\/w_u$]))
  content((m(0, 1).at(0) + 0.16, m(0, 1).at(1) - 0.25), text(size: 8.6pt, [$y$]))
  content((m(0, 1).at(0) + 0.42, m(0, 1).at(1) + 0.18), text(size: 8.4pt)[$α = 0.15$])
  content((m(0, 1).at(0) + 0.42, m(0, 1).at(1) - 0.08), text(size: 8.4pt)[$β = 0.15$])
  // 公式标注
  content((m(0.55, 0.62).at(0), m(0.55, 0.62).at(1)), text(size: 8pt, fill: red)[$y = -frac(1 - β, α) x + 1$])
  content((m(0.58, 0.22).at(0), m(0.58, 0.22).at(1)), text(size: 8pt, fill: blue)[$y = -frac(β, 1 - α) x + frac(β, 1 - α)$])
  // 引线箭头
  arrow((m(0.36, 0.67).at(0), m(0.36, 0.67).at(1)), (m(0.12, 0.78).at(0), m(0.12, 0.78).at(1)), col: red, th: 0.65pt)
  arrow((m(0.47, 0.28).at(0), m(0.47, 0.28).at(1)), (m(0.78, 0.17).at(0), m(0.78, 0.17).at(1)), col: blue, th: 0.65pt)
})
