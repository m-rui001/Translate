// 图 4.21 粘结强度随锈蚀退化：a 与腐蚀损失关系；b 与裂缝宽度关系
#set page(width: 14.5cm, height: 6.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 6.7)

  // ---------- (a) 粘结应力 vs 腐蚀损失 ----------
  let m1 = mapper(0.95, 0.95, 5.6, 4.75, (0, 10), (0, 5.0))
  axes(0.95, 0.95, 5.6, 4.75, xr: (0, 10), yr: (0, 5.0), xt: (0, 2, 4, 6, 8, 10), yt: (0, 1, 2, 3, 4, 5),
       xl: [腐蚀损失（%）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (0.5, 3.3))
  // 三条拟合线：τc（下，蓝）、τy（中，红）、τu（上，紫）
  curry(m1, ((0, 2.85), (9.1, 2.62)), col: blue, th: 0.9pt)
  curry(m1, ((0, 3.68), (9.1, 3.10)), col: red, th: 0.9pt)
  curry(m1, ((0, 4.05), (4.4, 4.02), (6.4, 3.65), (9.1, 3.10)), col: purple, th: 0.9pt)
  // 散点
  marks(m1, ((2.95, 2.78), (3.2, 2.75), (4.85, 2.72), (5.05, 2.74), (6.45, 2.66), (7.5, 2.63), (7.85, 2.6), (8.1, 2.6), (9.1, 2.55)), col: blue, kind: "circle", r: 0.06, filled: false)
  marks(m1, ((2.95, 3.65), (3.2, 3.66), (4.85, 3.5), (5.05, 3.5), (6.45, 3.38), (7.5, 3.22), (7.85, 3.24), (8.1, 3.2), (9.1, 3.02)), col: red, kind: "tri", r: 0.065, filled: false)
  marks(m1, ((2.95, 4.0), (3.2, 4.0), (4.85, 3.9), (5.05, 3.88), (6.45, 3.6), (7.5, 3.3), (7.85, 3.3), (8.1, 3.3), (9.1, 2.62)), col: purple, kind: "cross", r: 0.05)
  // 竖向虚线（4.4%、5.25%）
  line(m1(4.4, 0), m1(4.4, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  line(m1(5.25, 0), m1(5.25, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  lbl(m1(4.4, 4.5).at(0) - 0.12, m1(4.4, 4.5).at(1) + 0.2, [4.4%], size: 6.4pt)
  lbl(m1(5.25, 4.5).at(0) + 0.2, m1(5.25, 4.5).at(1) + 0.2, [5.25%], size: 6.4pt)
  line(m1(0, 2.7), m1(10, 2.7), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // τ 标注
  lbl(2.6, 4.25, [$τ_u$], size: 7.4pt)
  arrow((3.0, 4.15), (3.3, 4.0), th: 0.55pt)
  lbl(2.35, 3.35, [$τ_y$], size: 7.4pt)
  arrow((2.75, 3.45), (3.1, 3.65), th: 0.55pt)
  lbl(2.55, 2.55, [$τ_c$], size: 7.4pt)
  arrow((2.9, 2.62), (3.1, 2.75), th: 0.55pt)
  // 图例
  let lx = 3.35
  let ly = 1.95
  line((lx, ly), (lx + 0.55, ly), stroke: blue, th: 0.9pt)
  content((lx + 0.68, ly), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_c$）]))
  line((lx, ly - 0.3), (lx + 0.55, ly - 0.3), stroke: red, th: 0.9pt)
  content((lx + 0.68, ly - 0.3), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_y$）]))
  line((lx, ly - 0.6), (lx + 0.55, ly - 0.6), stroke: purple, th: 0.9pt)
  content((lx + 0.68, ly - 0.6), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_u$）]))
  line((lx, ly - 0.9), (lx + 0.55, ly - 0.9), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  content((lx + 0.68, ly - 0.9), anchor: "west", text(size: 6.2pt, [ACI 允许值]))
  lbl(3.75, 0.12, [(a)], size: 9.5pt)

  // ---------- (b) 粘结应力 vs 裂缝宽度 ----------
  let m2 = mapper(7.9, 0.95, 5.6, 4.75, (0, 0.5), (0, 5.0))
  axes(7.9, 0.95, 5.6, 4.75, xr: (0, 0.5), yr: (0, 5.0), xt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yt: (0, 1, 2, 3, 4, 5),
       xf: v => str(calc.round(v, digits: 1)), xl: [裂缝宽度（mm）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (7.48, 3.3))
  curry(m2, ((0, 2.85), (0.36, 2.62)), col: blue, th: 0.9pt)
  curry(m2, ((0, 3.68), (0.36, 3.12)), col: red, th: 0.9pt)
  curry(m2, ((0, 4.05), (0.14, 4.02), (0.24, 3.68), (0.36, 3.12)), col: purple, th: 0.9pt)
  marks(m2, ((0.09, 2.82), (0.12, 2.8), (0.16, 2.75), (0.19, 2.74), (0.22, 2.7), (0.28, 2.68), (0.32, 2.67), (0.36, 2.64), (0.42, 2.62)), col: blue, kind: "circle", r: 0.06, filled: false)
  marks(m2, ((0.09, 3.68), (0.12, 3.65), (0.16, 3.55), (0.19, 3.55), (0.22, 3.42), (0.28, 3.32), (0.32, 3.26), (0.36, 3.18), (0.42, 3.05)), col: red, kind: "tri", r: 0.065, filled: false)
  marks(m2, ((0.09, 4.02), (0.12, 4.0), (0.16, 3.9), (0.19, 3.85), (0.22, 3.68), (0.28, 3.4), (0.32, 3.35), (0.36, 3.3), (0.42, 2.62)), col: purple, kind: "cross", r: 0.05)
  line(m2(0.14, 0), m2(0.14, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  line(m2(0.24, 0), m2(0.24, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  lbl(m2(0.14, 4.5).at(0) - 0.12, m2(0.14, 4.5).at(1) + 0.2, [0.14mm], size: 6.4pt)
  lbl(m2(0.24, 4.5).at(0) + 0.15, m2(0.24, 4.5).at(1) + 0.2, [0.31mm], size: 6.4pt)
  line(m2(0, 2.7), m2(0.5, 2.7), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // τ 标注
  lbl(10.05, 4.25, [$τ_u$], size: 7.4pt)
  arrow((10.4, 4.1), (10.14, 3.95), th: 0.55pt)
  lbl(9.85, 3.42, [$τ_y$], size: 7.4pt)
  arrow((10.2, 3.5), (10.6, 3.62), th: 0.55pt)
  lbl(9.9, 2.55, [$τ_c$], size: 7.4pt)
  arrow((10.05, 2.65), (9.9, 2.78), th: 0.55pt)
  // 图例
  let lx2 = 10.2
  let ly2 = 1.95
  line((lx2, ly2), (lx2 + 0.55, ly2), stroke: blue, th: 0.9pt)
  content((lx2 + 0.68, ly2), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_c$）]))
  line((lx2, ly2 - 0.3), (lx2 + 0.55, ly2 - 0.3), stroke: red, th: 0.9pt)
  content((lx2 + 0.68, ly2 - 0.3), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_y$）]))
  line((lx2, ly2 - 0.6), (lx2 + 0.55, ly2 - 0.6), stroke: purple, th: 0.9pt)
  content((lx2 + 0.68, ly2 - 0.6), anchor: "west", text(size: 6.2pt, [线性趋势（$τ_u$）]))
  line((lx2, ly2 - 0.9), (lx2 + 0.55, ly2 - 0.9), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  content((lx2 + 0.68, ly2 - 0.9), anchor: "west", text(size: 6.2pt, [ACI 允许值]))
  lbl(10.7, 0.12, [(b)], size: 9.5pt)
})
