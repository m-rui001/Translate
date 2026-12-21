// 图 9.16  火山成因块状硫化物（VHMS）海底热液系统示意（据原图重绘，中文标注）
// 坐标：x ∈ [-6, 6]，y ∈ [-4, 4.3]
let sea = rgb("#cfe8f4")
let deep = rgb("#a8d0e2")
let tan = rgb("#e7cfb0")
let tan2 = rgb("#d8b98f")
let grn = rgb("#6aa84f")
let grn2 = rgb("#4b8b3b")
let mag = rgb("#e07b4f")
let red = rgb("#b03a2e")
let blue = rgb("#2e6fa8")
let ink = rgb("#263238")

// 海水
draw.rect((-6, 2.0), (6, 4.2), fill: sea, stroke: none)
// 火山-沉积岩堆积
draw.rect((-6, -3.8), (6, 1.3), fill: tan, stroke: none)
draw.rect((-6, -3.8), (6, -2.2), fill: tan2, stroke: none)
// 火山机构
draw.line((-5.2, 1.3), (-1.9, 1.3), (-0.55, 2.55), (0.55, 2.55), (1.9, 1.3), (5.2, 1.3), close: true, fill: rgb("#cdb892"), stroke: 0.45pt + ink)
// 块状硫化物矿体
draw.line((-0.95, 1.25), (0.95, 1.25), (0.62, 2.42), (-0.62, 2.42), close: true, fill: grn, stroke: 0.5pt + grn2)
// 中央热液通道
draw.line((0, -2.4), (0, 2.55), stroke: 1.6pt + red)
// 分支网脉
for (x0, y0, x1, y1) in ((-0.35, 0.2, -0.85, 1.1), (0.35, 0.1, 0.85, 1.1), (-0.2, -0.8, -0.75, 0.0), (0.2, -0.9, 0.8, 0.1)) {
  draw.line((x0, y0), (x1, y1), stroke: 0.9pt + red)
}
// 岩浆房
draw.line((-1.8, -3.75), (1.8, -3.75), (1.15, -2.55), (0.25, -2.35), (-0.25, -2.35), (-1.15, -2.55), close: true, fill: mag, stroke: 0.5pt + red)
// 黑烟囱
draw.rect((-0.12, 2.55), (0.12, 3.05), fill: rgb("#5d6d7e"), stroke: 0.3pt + ink)
draw.rect((-0.65, 2.45), (-0.43, 2.82), fill: rgb("#5d6d7e"), stroke: 0.3pt + ink)
draw.circle((0, 3.25), radius: 0.16, fill: rgb("#aab7b8"), stroke: none)
draw.circle((-0.14, 3.48), radius: 0.18, fill: rgb("#bdc3c7"), stroke: none)
draw.circle((0.17, 3.55), radius: 0.14, fill: rgb("#d5dbdb"), stroke: none)
draw.circle((-0.8, 2.92), radius: 0.12, fill: rgb("#aab7b8"), stroke: none)
// 等温线（虚线）
draw.bezier((-5.6, 1.7), (-3.2, 1.45), (-2.2, 1.2), (-1.55, 1.0), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((1.55, 1.0), (2.25, 1.25), (3.3, 1.5), (5.6, 1.75), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((-5.6, 0.6), (-3.2, 0.35), (-2.0, 0.1), (-1.3, -0.1), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((1.3, -0.1), (2.0, 0.15), (3.3, 0.4), (5.6, 0.65), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((-5.6, -0.55), (-3.3, -0.8), (-2.0, -1.05), (-1.25, -1.2), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((1.25, -1.2), (2.0, -1.0), (3.3, -0.75), (5.6, -0.5), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((-5.6, -1.7), (-3.5, -1.85), (-2.0, -2.0), (-1.2, -2.05), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
draw.bezier((1.2, -2.05), (2.0, -1.95), (3.5, -1.8), (5.6, -1.65), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))

// 下渗海水（蓝色箭头）
draw.line((-5.0, 2.15), (-3.0, 1.55), stroke: 0.9pt + blue, mark: (end: "stealth", scale: 0.38))
draw.line((-5.0, 2.15), (-4.6, 0.95), stroke: 0.7pt + blue, mark: (end: "stealth", scale: 0.32))
draw.line((5.0, 2.15), (3.0, 1.55), stroke: 0.9pt + blue, mark: (end: "stealth", scale: 0.38))
draw.line((5.0, 2.15), (4.6, 0.95), stroke: 0.7pt + blue, mark: (end: "stealth", scale: 0.32))
// 上升热液（红色箭头）
draw.line((-0.45, -2.1), (-0.45, 1.15), stroke: 0.75pt + red, mark: (end: "stealth", scale: 0.35))
draw.line((0.45, -2.1), (0.45, 1.15), stroke: 0.75pt + red, mark: (end: "stealth", scale: 0.35))
// TSR 星号
draw.content((2.45, 0.75), text(size: 15pt, fill: red)[★])
draw.line((2.4, 0.55), (1.05, -0.1), stroke: 0.6pt + red, mark: (end: "stealth", scale: 0.32))

// 中文标注
draw.content((0, 4.02), text(size: 7.6pt, fill: ink)[黑烟囱 / 热液喷口], anchor: "center")
draw.content((-3.8, 3.72), text(size: 7.2pt, fill: rgb("#1b4f72"))[海水（SO₄²⁻ 含量随时代变化）], anchor: "center")
draw.content((-4.15, 2.38), text(size: 6.8pt, fill: rgb("#1b4f72"))[下渗海水], anchor: "center")
draw.content((4.2, 2.38), text(size: 6.8pt, fill: rgb("#1b4f72"))[下渗海水], anchor: "center")
draw.content((-4.8, 1.2), text(size: 6.2pt, fill: blue)[硬石膏沉淀], anchor: "center")
draw.content((0, 1.95), text(size: 6.8pt, fill: white)[H₂S 混合带], anchor: "center")
draw.content((-2.2, 2.28), text(size: 6.7pt, fill: grn2)[块状硫化物矿体], anchor: "center")
draw.line((-1.15, 2.15), (-0.7, 2.2), stroke: 0.4pt + grn2)
draw.content((0.0, 1.45), text(size: 6.0pt, fill: white)[网脉带], anchor: "center")
draw.content((-0.15, -1.55), text(size: 6.8pt, fill: ink)[火山成因 H₂S], anchor: "center")
draw.content((0, -3.15), text(size: 7.4pt, fill: white)[岩浆房], anchor: "center")
draw.content((3.65, -1.4), text(size: 6.8pt, fill: red)[热 + 岩浆-热液；H₂S ± SO₂], anchor: "center")
draw.content((3.3, 1.12), text(size: 6.6pt, fill: red)[硫酸盐热化学还原（TSR）；SO₄²⁻ + FeO → H₂S], anchor: "center")
draw.content((-3.75, -1.45), text(size: 6.8pt, fill: ink)[浸出火山成因硫化物], anchor: "center")
draw.line((-3.2, -1.2), (-1.4, -1.15), stroke: 0.45pt + ink)
draw.content((-3.6, -3.1), text(size: 6.8pt, fill: ink)[火山-沉积岩堆积], anchor: "center")
draw.content((4.35, -2.55), text(size: 6.8pt, fill: ink)[火山-沉积岩堆积], anchor: "center")
// 温度标注
draw.content((-5.55, 1.85), text(size: 5.8pt, fill: red)[100 °C], anchor: "west")
draw.content((-5.55, 0.75), text(size: 5.8pt, fill: red)[200 °C], anchor: "west")
draw.content((-5.55, -0.4), text(size: 5.8pt, fill: red)[300 °C], anchor: "west")
draw.content((-5.55, -1.55), text(size: 5.8pt, fill: red)[400 °C], anchor: "west")
