// 图 14.3  岩浆演化过程中硫化物熔体不混溶分离与 Cu 同位素分馏示意（重绘，中文标注）
let ink = rgb("#263238")
let green = rgb("#6aa84f")
let green2 = rgb("#8fc96f")
let olive = rgb("#9a9a4f")
let yellow = rgb("#e8d96b")
let orange = rgb("#e69138")
let brown = rgb("#b45f06")
let red = rgb("#b03a2e")
let blue = rgb("#2e6fa8")

// 地幔源
draw.line((-5.45, -3.45), (-3.85, -3.45), (-3.55, -2.45), (-3.95, -1.75), (-5.25, -1.65), (-5.65, -2.45), close: true, fill: green, stroke: 0.5pt + rgb("#3b6d2f"))
draw.content((-4.65, -2.55), text(size: 8.2pt, fill: white)[地幔源], anchor: "center")
draw.content((-4.65, -3.03), text(size: 6.2pt, fill: white)[δ⁶⁵Cu = 0.06 ± 0.20‰], anchor: "center")
// 原生岩浆通道
draw.line((-4.95, -1.65), (-4.05, -0.75), (-2.85, -0.35), (-2.15, 0.2), (-1.68, 1.0), (-1.2, 1.42), (-0.72, 1.12), (-1.25, 0.38), (-1.95, -0.55), (-3.05, -1.15), (-4.15, -1.78), close: true, fill: green2, stroke: 0.5pt + olive)
draw.content((-3.45, -0.25), text(size: 7.5pt, fill: ink)[原生岩浆], anchor: "center")
draw.content((-3.4, -0.72), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = 0.06 ± 0.20‰], anchor: "center")
// 演化岩浆房
draw.line((-2.2, 0.95), (-2.0, 1.75), (-1.35, 2.45), (-0.25, 2.85), (1.1, 2.9), (2.35, 2.55), (3.15, 1.9), (3.35, 1.05), (2.95, 0.28), (1.95, -0.15), (0.55, -0.2), (-0.7, 0.12), (-1.65, 0.5), close: true, fill: yellow, stroke: 0.55pt + olive)
draw.content((0.6, 2.12), text(size: 7.9pt, fill: ink)[演化岩浆], anchor: "center")
draw.content((0.55, 1.68), text(size: 6.5pt, fill: ink)[δ⁶⁵Cu = 0.08 ± 0.05‰], anchor: "center")
// 不混溶硫化物液滴
let drops = ((-1.05, 1.25, 0.09), (-0.55, 0.98, 0.10), (0.02, 1.22, 0.07), (0.45, 0.82, 0.09), (0.95, 0.58, 0.08), (1.5, 0.9, 0.10), (2.05, 1.18, 0.07), (2.55, 0.82, 0.09), (2.2, 0.35, 0.10), (1.45, 0.15, 0.08), (0.72, 0.1, 0.09), (-0.08, 0.25, 0.08), (-0.65, 0.52, 0.09), (1.75, 1.95, 0.06), (0.28, 2.1, 0.07))
for (x, y, r) in drops {
  draw.circle((x, y), radius: r, fill: orange, stroke: 0.35pt + brown)
}
// 富 Fe 硫化物熔体（MSS）
draw.line((-1.65, 0.28), (-0.55, -0.02), (0.3, 0.02), (0.72, -0.32), (0.28, -0.72), (-0.5, -0.88), (-1.28, -0.62), (-1.72, -0.18), close: true, fill: brown, stroke: 0.45pt + rgb("#7a4a08"))
draw.content((-0.5, -0.42), text(size: 6.7pt, fill: white)[富 Fe 硫化物熔体], anchor: "center")
draw.content((-0.5, -0.72), text(size: 6.5pt, fill: white)[MSS], anchor: "center")
// 富 Cu 硫化物熔体
draw.line((1.12, 0.15), (1.82, -0.05), (2.55, 0.02), (2.92, -0.35), (2.68, -0.78), (1.92, -0.92), (1.25, -0.62), (0.95, -0.22), close: true, fill: rgb("#f6b26b"), stroke: 0.45pt + brown)
draw.content((1.95, -0.4), text(size: 6.7pt, fill: ink)[富 Cu 硫化物熔体], anchor: "center")
// 分离的硫化物小滴团
draw.circle((4.35, -1.25), radius: 0.4, fill: rgb("#f7dcb4"), stroke: 0.4pt + brown)
for (dx, dy) in ((-0.14, 0.1), (0.11, 0.14), (0.02, -0.1), (-0.17, -0.13), (0.19, -0.11), (0.0, 0.0)) {
  draw.circle((4.35 + dx, -1.25 + dy), radius: 0.065, fill: orange, stroke: 0.3pt + brown)
}
// 左上角小插图：氧逸度升高
draw.rect((-5.65, 1.55), (-3.65, 3.45), fill: rgb("#f5f7fa"), stroke: 0.4pt + luma(150), radius: 0.05)
draw.circle((-5.0, 2.55), radius: 0.38, fill: rgb("#6d9eeb"), stroke: 0.35pt + ink)
draw.circle((-4.3, 2.55), radius: 0.38, fill: rgb("#5b8bd4"), stroke: 0.35pt + ink)
for (x, y) in ((-5.12, 2.68), (-4.9, 2.42), (-4.15, 2.68), (-4.38, 2.42), (-4.25, 2.72)) {
  draw.circle((x, y), radius: 0.06, fill: yellow, stroke: 0.25pt + brown)
}
draw.line((-5.45, 3.12), (-4.1, 3.12), stroke: 0.6pt + red, mark: (end: "stealth", scale: 0.30))
draw.content((-4.65, 3.32), text(size: 5.7pt, fill: red)[氧逸度升高], anchor: "center")
draw.content((-4.6, 1.08), text(size: 6.4pt, fill: ink)[原生岩浆上升], anchor: "center")
draw.line((-4.15, 0.82), (-3.78, 0.48), stroke: 0.55pt + ink, mark: (end: "stealth", scale: 0.28))
// 顶部标题
draw.content((0.75, 4.15), text(size: 8.1pt, fill: blue, weight: "bold")[硫化物熔体从硅酸盐岩浆中不混溶分离], anchor: "center")
// 下方标注与引线
draw.line((-0.45, -0.95), (-0.45, -1.18), stroke: 0.45pt + ink)
draw.content((-0.9, -1.42), text(size: 6.5pt, fill: ink)[富 Fe 硫化物熔体（MSS）], anchor: "west")
draw.content((-0.9, -1.82), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = −0.42 ± 0.11‰], anchor: "west")
draw.line((1.95, -1.0), (1.95, -1.22), stroke: 0.45pt + ink)
draw.content((1.3, -1.46), text(size: 6.5pt, fill: ink)[富 Cu 硫化物熔体], anchor: "west")
draw.content((1.3, -1.86), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = 0.50 ± 0.02‰], anchor: "west")
// 分离硫化物说明
draw.content((4.4, -0.62), text(size: 6.2pt, fill: ink)[分离硫化物内部的分馏], anchor: "center")
draw.content((4.4, -1.98), text(size: 6.4pt, fill: ink)[分离的硫化物], anchor: "center")
draw.content((4.4, -2.36), text(size: 6.2pt, fill: ink)[δ⁶⁵Cu = −0.54 ± 0.41‰], anchor: "center")
draw.content((4.65, -3.45), text(size: 6.2pt, fill: ink)[不按比例], anchor: "center")
