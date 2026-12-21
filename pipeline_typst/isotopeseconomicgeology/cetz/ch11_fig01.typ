// 图 11.1  碎屑岩主导型 Pb–Zn 成矿系统盆地卤水循环与圈闭示意（上下两面板重绘，中文标注）
let ink = rgb("#263238")
let fillc = rgb("#e7d7b8")
let base = rgb("#cfd8dc")
let sea = rgb("#cfe8f4")
let red = rgb("#b03a2e")
let blue = rgb("#2e6fa8")
let trap = rgb("#d9534f")
let brine = rgb("#3f6fa8")

// ================= 面板 a：盆地尺度流体循环 =================
// 海水
draw.rect((-6.3, 0.7), (6.3, 4.3), fill: sea, stroke: 0.45pt + ink)
draw.content((-5.75, 4.02), text(size: 6.6pt, fill: rgb("#1b4f72"))[含硫酸盐海水 / 蒸发海水], anchor: "west")
// 盆地充填与基底
draw.line((-6.3, -4.2), (-6.3, 0.7), (-3.2, 0.7), (-1.5, 1.35), (0.8, 1.1), (2.4, 0.55), (4.4, 0.55), (4.8, 2.2), (6.3, 2.2), (6.3, -4.2), close: true, fill: fillc, stroke: 0.45pt + ink)
draw.line((-6.3, -4.2), (-4.4, -4.2), (-3.6, -0.8), (-4.7, 0.35), (-6.3, 0.35), close: true, fill: base, stroke: 0.45pt + ink)
draw.line((4.2, -4.2), (6.3, -4.2), (6.3, 1.25), (5.0, 1.25), (4.6, -1.0), close: true, fill: base, stroke: 0.45pt + ink)
// 补给断层
draw.line((3.75, -4.1), (3.15, 1.4), stroke: 1.15pt + red)
// 补给带与圈闭
draw.line((2.55, 0.55), (3.45, -0.15), (3.1, -0.9), (2.2, -0.45), close: true, fill: red.lighten(45%), stroke: 0.5pt + red)
draw.content((2.65, -0.2), text(size: 6.2pt, fill: red)[补给带], anchor: "center")
draw.line((0.4, 0.8), (1.55, 1.05), (1.75, 0.55), (0.65, 0.35), close: true, fill: trap, stroke: 0.4pt + red)
draw.content((1.05, 0.72), text(size: 6.2pt, fill: white)[圈闭], anchor: "center")
// 卤水池与硫化物沉淀
draw.line((-3.5, 1.65), (-0.6, 1.65), (-1.0, 1.1), (-3.1, 1.1), close: true, fill: brine, stroke: 0.35pt + rgb("#1f4068"))
draw.content((-2.05, 1.35), text(size: 6.5pt, fill: white)[卤水池], anchor: "center")
for i in range(8) {
  draw.circle((-3.0 + i * 0.38, 1.78), radius: 0.055, fill: rgb("#f1c40f"), stroke: none)
}
// 流体运移路径
draw.line((3.9, -3.5), (2.2, -2.0), (0.2, -1.2), (-2.0, -0.8), stroke: 0.8pt + blue, mark: (end: "stealth", scale: 0.33))
draw.line((-2.0, -0.8), (-3.4, -1.3), (-4.6, -1.9), stroke: 0.8pt + blue, mark: (end: "stealth", scale: 0.33))
draw.line((3.15, 0.2), (2.3, 0.75), (1.75, 0.9), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.33))
draw.line((-3.8, 2.2), (-3.1, 0.8), (-2.9, 0.2), stroke: 0.8pt + blue, mark: (end: "stealth", scale: 0.33))
// 面板 a 标注
draw.content((4.45, -3.1), text(size: 6.8pt, fill: ink)[基底], anchor: "center")
draw.content((5.5, -1.75), text(size: 6.8pt, fill: ink)[补给断层], anchor: "center")
draw.content((-5.2, -0.65), text(size: 6.6pt, fill: ink)[盆地充填], anchor: "west")
draw.content((-5.15, -2.25), text(size: 6.6pt, fill: blue)[盆地流体], anchor: "west")
draw.content((-1.9, 2.58), text(size: 6.4pt, fill: ink)[硫化物矿物沉淀], anchor: "center")
draw.line((-1.8, 2.32), (-2.05, 1.9), stroke: 0.4pt + ink)
draw.content((-1.35, 2.05), text(size: 6.0pt, fill: ink)[路径 1], anchor: "center")
draw.content((2.7, 1.55), text(size: 6.0pt, fill: ink)[路径 2], anchor: "center")
draw.content((5.95, 3.85), text(size: 7.2pt, weight: "bold")[a], anchor: "east")

// ================= 面板 b：深部圈闭与可能的排泄区 =================
draw.rect((-6.3, -9.2), (6.3, -4.65), fill: fillc, stroke: 0.45pt + ink)
draw.line((-6.3, -9.2), (-6.3, -7.95), (-4.4, -7.85), (-3.7, -5.65), (-2.0, -5.1), (0.4, -4.8), (1.8, -5.2), (3.4, -5.9), (4.0, -9.2), close: true, fill: base, stroke: 0.45pt + ink)
draw.line((-1.9, -5.0), (0.2, -4.85), (0.8, -5.35), (-1.2, -5.65), close: true, fill: red.lighten(45%), stroke: 0.45pt + red)
draw.content((-0.45, -5.22), text(size: 6.1pt, fill: red)[补给带], anchor: "center")
draw.line((0.9, -5.15), (2.1, -4.88), (2.4, -5.35), (1.15, -5.68), close: true, fill: trap, stroke: 0.4pt + red)
draw.content((1.65, -5.28), text(size: 6.1pt, fill: white)[圈闭], anchor: "center")
draw.line((3.2, -9.1), (2.6, -4.95), stroke: 1.15pt + red)
draw.content((4.15, -8.05), text(size: 6.7pt, fill: ink)[基底], anchor: "center")
draw.content((3.55, -6.35), text(size: 6.3pt, fill: red)[补给断层], anchor: "center")
draw.line((0.3, -4.82), (1.65, -4.82), stroke: 0.7pt + blue, mark: (end: "stealth", scale: 0.3))
draw.content((-1.85, -7.1), text(size: 6.6pt, fill: blue)[盆地流体], anchor: "west")
draw.line((-0.2, -7.0), (2.8, -6.2), (2.55, -5.0), stroke: 0.75pt + blue, mark: (end: "stealth", scale: 0.32))
draw.content((-5.35, -6.1), text(size: 6.6pt, fill: ink)[盆地充填], anchor: "west")
draw.content((-5.35, -5.05), text(size: 6.4pt, fill: red)[可能的排泄区], anchor: "west")
draw.line((-4.3, -5.3), (-1.15, -5.38), stroke: 0.55pt + red, mark: (end: "stealth", scale: 0.3))
draw.content((5.95, -8.85), text(size: 7.2pt, weight: "bold")[b], anchor: "east")
