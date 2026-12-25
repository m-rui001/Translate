// 图 3.7 裂缝倾角正切 tanθ 与腐蚀损失关系（Group S / Group RS 散点与回归线）
#set page(width: 10.5cm, height: 8.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 8.6)
  // 坐标原点位于 y=1.15（y 轴范围 -1~5）
  let m = mapper(1.15, 1.15, 8.65, 6.65, (3, 7), (-1, 5))
  axes(1.15, 1.15, 8.65, 6.65, xr: (3, 7), yr: (-1, 5), xt: (3, 3.5, 4, 4.5, 5, 5.5, 6, 6.5, 7), yt: (-1, 0, 1, 2, 3, 4, 5),
       xf: v => str(calc.round(v, digits: 1)), xl: [腐蚀损失 /%], yl: [tan θ /‰], fs: 7.2pt, yl-pos: (0.42, 4.45))
  // 水平零线
  line(m(3, 0), m(7, 0), stroke: 0.8pt + ink)
  // Group S 回归线：tanθ = 0.1309 ρ - 0.0048（y 单位‰，ρ 为 %）
  curry(m, ((3, -0.1), (6.65, 4.38)), col: green, th: 1.0pt)
  // Group RS 回归线（虚线）
  curry(m, ((3.4, -0.34), (6.65, 2.69)), col: red, th: 1.0pt, dash: "dashed")
  // Group S 散点（绿色三角）
  let S = ((3.3, 0.48), (3.55, 1.12), (3.72, -0.3), (3.86, 1.25), (3.95, 0.68), (4.12, 0.75), (4.3, 1.3), (4.35, -0.35), (4.5, 1.45), (4.68, 1.5),
           (4.85, 2.0), (4.95, 1.95), (5.05, 2.78), (5.18, 0.5), (5.42, 0.55), (5.52, 1.65), (5.6, 2.75), (5.82, 0.6), (5.88, 1.75), (6.05, 2.85),
           (6.18, 3.4), (6.27, 2.72), (6.42, 4.15), (6.55, 4.35), (6.62, 4.55))
  for p in S { tri(m(p.at(0), p.at(1)).at(0), m(p.at(0), p.at(1)).at(1), s: 0.07, fill: white, stroke: 1.1pt + green) }
  // Group RS 散点（红色空心圆）
  let RS = ((3.6, 1.15), (3.68, -0.28), (3.95, 0.68), (4.15, 0.75), (4.32, 0.72), (4.45, -0.35), (4.55, 0.75), (4.78, 0.1), (4.88, 0.65), (5.05, 0.1),
            (5.18, 1.3), (5.25, 1.05), (5.32, 1.28), (5.5, 1.05), (5.55, 1.6), (5.58, 1.2), (5.86, 1.7), (6.02, 2.2), (6.08, 2.05), (6.08, 2.88),
            (6.15, 1.35), (6.42, 2.25), (6.55, 2.45), (6.6, 3.25), (6.62, 3.85))
  for p in RS { circle(m(p.at(0), p.at(1)), radius: 0.065, fill: white, stroke: (paint: red, thickness: 1.0pt)) }
  // 回归方程文字
  content((1.95, 8.15), anchor: "north-west", text(size: 7.2pt, fill: ink, [S 组：tan θ = 0.1309ρ − 0.0048]))
  content((3.1, 7.72), anchor: "north-west", text(size: 7.2pt, fill: ink, [R² = 0.729]))
  content((1.95, 7.42), anchor: "north-west", text(size: 7.2pt, fill: ink, [RS 组：tan θ = 0.0999ρ − 0.0040]))
  content((3.1, 7.0), anchor: "north-west", text(size: 7.2pt, fill: ink, [R² = 0.7004]))
  // 图例
  let lx = 8.0
  let ly = 3.55
  tri(lx + 0.12, ly, s: 0.07, fill: white, stroke: 1.1pt + green)
  lbl(lx + 0.3, ly, [S 组], anchor: "west", size: 7.6pt)
  circle((lx + 0.12, ly - 0.42), radius: 0.065, fill: white, stroke: 1.0pt + red)
  lbl(lx + 0.3, ly - 0.42, [RS 组], anchor: "west", size: 7.6pt)
  line((lx + 0.02, ly - 0.84), (lx + 0.28, ly - 0.84), stroke: 1.0pt + green)
  lbl(lx + 0.3, ly - 0.84, [S 组], anchor: "west", size: 7.6pt)
  line((lx + 0.02, ly - 1.26), (lx + 0.28, ly - 1.26), stroke: (paint: red, thickness: 1.0pt, dash: "dashed"))
  lbl(lx + 0.3, ly - 1.26, [RS 组], anchor: "west", size: 7.6pt)
})
