// 图 4.10 粘结强度退化：a 粘结应力与裂缝宽度关系；b 粘结应力与腐蚀损失关系
#set page(width: 14.5cm, height: 7.14cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 7.14)

  // ---------- (a) 粘结应力 vs 裂缝宽度 ----------
  let m1 = mapper(1.0, 1.0, 5.6, 4.85, (0, 0.5), (0, 4.0))
  axes(1.0, 1.0, 5.6, 4.85, xr: (0, 0.5), yr: (0, 4.0), xt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yt: (0, 1, 2, 3, 4),
       xf: v => str(calc.round(v, digits: 1)), xl: [裂缝宽度（mm）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (0.55, 3.4))
  let cw = (0.08, 0.11, 0.14, 0.17, 0.2, 0.23, 0.26, 0.29, 0.32, 0.35, 0.38, 0.42, 0.46)
  // τc（蓝圆）、τy（红三角）、τu（紫叉）
  let tc = cw.map(x => (x, 2.85 - 0.55 * x))
  let ty = cw.map(x => (x, 3.68 - 1.6 * x))
  let tu = cw.map(x => (x, 4.02 - 2.1 * x))
  marks(m1, tc, col: blue, kind: "circle", r: 0.06, filled: false)
  marks(m1, ty, col: red, kind: "tri", r: 0.065, filled: false)
  marks(m1, tu, col: purple, kind: "cross", r: 0.05)
  curry(m1, tc, col: blue, th: 0.9pt)
  curry(m1, ty, col: red, th: 0.9pt)
  curry(m1, tu, col: purple, th: 0.9pt)
  // ACI 允许值（水平虚线）
  line(m1(0, 2.7), m1(0.5, 2.7), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // 竖向虚线（0.14mm、0.31mm）
  line(m1(0.14, 0), m1(0.14, 4.0), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  line(m1(0.31, 0), m1(0.31, 4.0), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  lbl(m1(0.14, 4.0).at(0) - 0.15, m1(0.14, 4.0).at(1) + 0.16, [0.14mm], size: 6.4pt)
  lbl(m1(0.31, 4.0).at(0) + 0.05, m1(0.31, 4.0).at(1) + 0.16, [0.31mm], size: 6.4pt)
  // τc/τy/τu 标注
  lbl(1.72, 2.65, [$τ_c$], size: 7.6pt)
  lbl(1.95, 3.35, [$τ_y$], size: 7.6pt)
  lbl(4.6, 3.85, [$τ_u$], size: 7.6pt)
  // 图例
  let lx = 3.3
  let ly = 1.75
  line((lx, ly), (lx + 0.55, ly), stroke: blue, th: 0.9pt)
  content((lx + 0.65, ly), anchor: "west", text(size: 6pt, [线性趋势（$τ_c$）]))
  line((lx, ly - 0.3), (lx + 0.55, ly - 0.3), stroke: red, th: 0.9pt)
  content((lx + 0.65, ly - 0.3), anchor: "west", text(size: 6pt, [线性趋势（$τ_y$）]))
  line((lx, ly - 0.6), (lx + 0.55, ly - 0.6), stroke: purple, th: 0.9pt)
  content((lx + 0.65, ly - 0.6), anchor: "west", text(size: 6pt, [线性趋势（$τ_u$）]))
  line((lx, ly - 0.9), (lx + 0.55, ly - 0.9), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  content((lx + 0.65, ly - 0.9), anchor: "west", text(size: 6pt, [ACI 允许值]))
  lbl(3.8, 0.2, [(a)], size: 9.5pt)

  // ---------- (b) 粘结应力 vs 腐蚀损失 ----------
  let m2 = mapper(8.0, 1.0, 5.6, 4.85, (0, 10), (0, 5.0))
  axes(8.0, 1.0, 5.6, 4.85, xr: (0, 10), yr: (0, 5.0), xt: (0, 2, 4, 6, 8, 10), yt: (0, 1, 2, 3, 4, 5),
       xl: [腐蚀损失（%）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (7.45, 3.4))
  let xr = (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
  let tc2 = xr.map(x => (x, 2.82 - 0.03 * x))
  let ty2 = xr.map(x => (x, 3.68 - 0.06 * x - 0.001 * x * x))
  let tu2 = xr.map(x => (x, 4.05 - 0.11 * x - 0.006 * (x - 3) * (x - 3) * (if x > 3 { 1 } else { 0 })))
  curry(m2, tc2, col: blue, th: 0.9pt)
  curry(m2, ty2, col: red, th: 0.9pt)
  curry(m2, tu2, col: purple, th: 0.9pt)
  marks(m2, ((3.0, 2.78), (4.8, 2.75), (5.0, 2.72), (6.5, 2.66), (7.6, 2.64), (7.9, 2.62), (8.1, 2.63), (9.1, 2.58)), col: blue, kind: "circle", r: 0.06, filled: false)
  marks(m2, ((2.9, 3.66), (3.15, 3.65), (3.4, 3.62), (4.8, 3.55), (5.0, 3.5), (6.5, 3.38), (7.5, 3.25), (7.8, 3.28), (8.0, 3.23), (9.1, 3.05)), col: red, kind: "tri", r: 0.065, filled: false)
  marks(m2, ((2.9, 4.0), (3.1, 3.98), (4.9, 3.88), (5.0, 3.9), (6.4, 3.62), (7.3, 3.35), (7.7, 3.3), (8.0, 3.32), (9.0, 2.65)), col: purple, kind: "cross", r: 0.05)
  line(m2(0, 2.7), m2(10, 2.7), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  line(m2(4.4, 0), m2(4.4, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  line(m2(5.25, 0), m2(5.25, 4.5), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  lbl(m2(4.4, 4.5).at(0), m2(4.4, 4.5).at(1) + 0.18, [4.4%], size: 6.4pt)
  lbl(m2(5.25, 4.5).at(0) + 0.25, m2(5.25, 4.5).at(1) + 0.18, [5.25%], size: 6.4pt)
  lbl(10.9, 3.4, [$τ_u$], size: 7.6pt)
  lbl(10.65, 3.35, [$τ_y$], size: 7.6pt)
  lbl(9.4, 2.55, [$τ_c$], size: 7.6pt)
  // 图例
  let lx2 = 10.2
  let ly2 = 1.75
  line((lx2, ly2), (lx2 + 0.55, ly2), stroke: blue, th: 0.9pt)
  content((lx2 + 0.65, ly2), anchor: "west", text(size: 6pt, [线性趋势（$τ_c$）]))
  line((lx2, ly2 - 0.3), (lx2 + 0.55, ly2 - 0.3), stroke: red, th: 0.9pt)
  content((lx2 + 0.65, ly2 - 0.3), anchor: "west", text(size: 6pt, [线性趋势（$τ_y$）]))
  line((lx2, ly2 - 0.6), (lx2 + 0.55, ly2 - 0.6), stroke: purple, th: 0.9pt)
  content((lx2 + 0.65, ly2 - 0.6), anchor: "west", text(size: 6pt, [线性趋势（$τ_u$）]))
  line((lx2, ly2 - 0.9), (lx2 + 0.55, ly2 - 0.9), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  content((lx2 + 0.65, ly2 - 0.9), anchor: "west", text(size: 6pt, [ACI 允许值]))
  lbl(10.8, 0.2, [(b)], size: 9.5pt)
})
