// 图 3.22 混凝土损伤塑性（CDP）单轴应力—应变关系：a 受拉；b 受压
#set page(width: 11cm, height: 8.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.3)
  // ---------- (a) 单轴受拉 ----------
  let m = mapper(1.15, 4.35, 4.4, 3.25, (0, 1.0), (0, 1.0))
  axes(1.15, 4.35, 4.4, 3.25, xr: (0, 1.0), yr: (0, 1.0), xt: (0, 0.25, 0.5, 0.75, 1.0), yt: (0, 0.25, 0.5, 0.75, 1.0),
       xf: v => str(calc.round(v, digits: 2)), yf: v => str(calc.round(v, digits: 2)), fs: 6pt,
       xl: [应变], yl: [应力], yl-pos: (0.55, 6.0))
  // 受拉弹性段 → 峰值 → 软化
  let tpts = ((0, 0), (0.32, 0.96), (0.4, 1.0), (0.5, 0.86), (0.64, 0.66), (0.8, 0.45), (0.95, 0.3))
  curry(m, tpts, col: ink, th: 1.1pt)
  // 峰值点与弹性段投影虚线
  line(m(0.32, 0), m(0.32, 0.96), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  line(m(0, 1.0), m(0.4, 1.0), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  // 损伤演化段（红色虚线，从峰值后下降支）
  curry(m, ((0.36, 0.98), (0.48, 0.85), (0.62, 0.66), (0.78, 0.46), (0.92, 0.32)), col: red, th: 0.8pt, dash: "dashed")
  // 标注
  lbl(m(0.40, 1.0).at(0), m(0.40, 1.0).at(1) + 0.26, [$σ_(t 0)$], size: 8pt, style: "italic")
  lbl(m(0, 0).at(0) - 0.35, m(0, 0).at(1) - 0.1, [0], size: 6.4pt)
  lbl(3.35, 4.05, [(a) 受拉], size: 9pt)

  // ---------- (b) 单轴受压 ----------
  let m2 = mapper(6.75, 4.35, 3.75, 3.25, (0, 0.9), (0, 1.1))
  axes(6.75, 4.35, 3.75, 3.25, xr: (0, 0.9), yr: (0, 1.1), xt: (0, 0.2, 0.4, 0.6, 0.8), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)), fs: 6pt,
       xl: [应变], yl: [应力], yl-pos: (6.15, 6.0))
  // 受压上升段 → 峰值 → 缓慢软化
  let cpts = ((0, 0), (0.12, 0.55), (0.22, 0.86), (0.29, 0.98), (0.35, 1.02), (0.42, 1.0), (0.52, 0.93), (0.64, 0.82), (0.78, 0.7), (0.88, 0.62))
  curry(m2, cpts, col: ink, th: 1.1pt)
  line(m2(0.35, 0), m2(0.35, 1.02), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  line(m2(0, 1.02), m2(0.35, 1.02), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  // 损伤段红色虚线
  curry(m2, ((0.35, 1.02), (0.42, 1.0), (0.52, 0.93), (0.64, 0.82), (0.78, 0.7), (0.88, 0.62)), col: red, th: 0.8pt, dash: "dashed")
  lbl(m2(0.42, 1.02).at(0) + 0.12, m2(0.42, 1.02).at(1) + 0.28, [$σ_(c 0)$], size: 8pt, style: "italic")
  lbl(8.6, 4.05, [(b) 受压], size: 9pt)

  // ---------- 下部：拉伸/压缩损伤软化曲线 d—ε ----------
  let m3 = mapper(1.15, 0.8, 9.35, 2.55, (0, 1.0), (0, 1.0))
  axes(1.15, 0.8, 9.35, 2.55, xr: (0, 1.0), yr: (0, 1.0), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)), fs: 6pt,
       xl: [非弹性应变], yl: [损伤因子 $d$], yl-pos: (0.55, 2.1))
  // 拉伸损伤快速上升
  curry(m3, ((0, 0), (0.08, 0.3), (0.18, 0.55), (0.32, 0.75), (0.5, 0.88), (0.75, 0.96), (1.0, 0.99)), col: blue, th: 1.0pt)
  // 压缩损伤缓慢上升
  curry(m3, ((0, 0), (0.15, 0.12), (0.3, 0.25), (0.45, 0.4), (0.6, 0.55), (0.78, 0.72), (1.0, 0.86)), col: red, th: 1.0pt, dash: "dashed")
  // 图例
  line((7.55, 2.85), (8.1, 2.85), stroke: 1.0pt + blue)
  lbl(8.18, 2.85, [受拉损伤], anchor: "west", size: 7pt)
  line((7.55, 2.55), (8.1, 2.55), stroke: (paint: red, thickness: 1.0pt, dash: "dashed"))
  lbl(8.18, 2.55, [受压损伤], anchor: "west", size: 7pt)
})
