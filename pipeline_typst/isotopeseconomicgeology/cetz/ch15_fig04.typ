// 图 15.4  沉积岩容矿型锌矿体周围 δ⁶⁶Zn 分带示意（重绘，中文标注）
let ink = rgb("#263238")
let host = rgb("#eceff1")
let layerc = rgb("#b0bec5")
let red = rgb("#b03a2e")

// 围岩与沉积层理
draw.rect((-5.8, -3.5), (3.3, 3.7), fill: host, stroke: 0.5pt + ink)
for k in range(0, 13) {
  let y = -3.25 + k * 0.56
  draw.line((-5.75, y), (3.25, y + 0.04 * calc.sin(k * 1.7)), stroke: 0.35pt + layerc)
}
// 断层 / 流体通道
draw.line((0.25, -3.5), (0.55, -1.4), (0.85, 0.15), stroke: 2.0pt + rgb("#5c6bc0"))
draw.line((0.25, -3.5), (0.55, -1.4), (0.85, 0.15), stroke: 0.7pt + rgb("#283593"))
// 热液羽状体（由外向内：蓝—绿—黄—橙—红）
draw.line((0.35, -3.45), (-0.4, -2.35), (-0.75, -1.25), (-1.0, -0.35), (-0.55, 0.15), (0.35, 0.45), (1.55, 0.35), (2.05, -0.25), (1.95, -1.3), (1.35, -2.25), (0.8, -3.45), close: true, fill: rgb("#63b7e6"), stroke: none)
draw.line((0.42, -3.3), (-0.25, -2.25), (-0.55, -1.2), (-0.72, -0.3), (-0.3, 0.18), (0.45, 0.35), (1.35, 0.25), (1.7, -0.3), (1.55, -1.25), (1.05, -2.2), (0.72, -3.3), close: true, fill: rgb("#7bc96f"), stroke: none)
draw.line((0.48, -3.05), (-0.05, -2.1), (-0.3, -1.1), (-0.4, -0.25), (-0.05, 0.16), (0.55, 0.25), (1.05, 0.12), (1.28, -0.35), (1.12, -1.15), (0.75, -2.0), (0.6, -3.0), close: true, fill: rgb("#f4e04d"), stroke: none)
draw.line((0.52, -2.7), (0.1, -1.9), (-0.08, -1.0), (-0.12, -0.15), (0.15, 0.15), (0.62, 0.18), (0.95, 0.02), (0.88, -0.35), (0.78, -1.05), (0.58, -1.85), (0.55, -2.7), close: true, fill: rgb("#f39c12"), stroke: none)
draw.line((0.55, -1.5), (0.28, -0.8), (0.22, -0.1), (0.45, 0.12), (0.78, 0.05), (0.78, -0.45), (0.62, -0.95), (0.58, -1.45), close: true, fill: rgb("#d9472b"), stroke: none)
// 主矿体（黑色透镜）与卫星矿体（紫色透镜）
draw.line((0.55, 1.25), (1.55, 1.05), (2.45, 1.28), (1.75, 1.58), (0.62, 1.5), close: true, fill: rgb("#263238"), stroke: 0.4pt + ink)
draw.line((-4.3, 1.52), (-3.65, 1.28), (-2.95, 1.42), (-3.45, 1.75), (-4.1, 1.72), close: true, fill: rgb("#6a1b9a"), stroke: 0.35pt + ink)
draw.line((-1.45, 1.5), (-1.05, 1.05), (-0.62, 0.55), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.32))
// 矿体与热液的指示线
draw.content((-3.55, 2.25), text(size: 7.3pt, fill: ink)[卫星矿体], anchor: "center")
draw.line((-3.55, 2.02), (-3.6, 1.82), stroke: 0.55pt + ink)
draw.content((1.45, 2.35), text(size: 7.4pt, fill: ink)[矿体], anchor: "center")
draw.line((1.45, 2.12), (1.48, 1.66), stroke: 0.55pt + ink)
draw.content((1.6, 3.25), text(size: 7.1pt, fill: ink)[弱矿化远景区], anchor: "center")
draw.line((1.75, 3.02), (2.1, 2.35), (2.4, 1.65), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.34))
draw.content((2.25, 1.95), text(size: 6.1pt, fill: ink)[氧化还原锋面], anchor: "west")
draw.line((0.35, -3.1), (0.55, -1.25), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.32))
draw.content((-0.75, -3.2), text(size: 7.0pt, fill: ink)[含金属热液流体], anchor: "center")
draw.content((-2.9, -1.9), text(size: 6.7pt, fill: ink)[盆地卤水向上运移], anchor: "center")
draw.line((-2.1, -1.55), (-0.35, -0.8), stroke: 0.65pt + rgb("#283593"), mark: (end: "stealth", scale: 0.32))
// 右侧色标
draw.rect((3.65, -1.7), (3.95, 2.75), fill: white, stroke: 0.45pt + ink)
let cols = (rgb("#3b83bd"), rgb("#2e9e5b"), rgb("#f1c40f"), rgb("#e67e22"), rgb("#d9472b"), rgb("#8e2a86"), rgb("#5c1a5c"))
let vals = (-0.1, 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6)
for i in range(7) {
  let y0 = -1.7 + i * (4.45 / 7)
  draw.rect((3.65, y0), (3.95, y0 + 4.45 / 7), fill: cols.at(6 - i), stroke: none)
}
for (i, v) in vals.enumerate() {
  let y = -1.7 + i * (4.45 / 7)
  draw.line((3.95, y), (4.06, y), stroke: 0.35pt + ink)
  draw.content((4.14, y), text(size: 6.2pt, fill: ink)[#v], anchor: "west")
}
draw.content((4.55, 3.42), text(size: 6.8pt, fill: ink)[δ⁶⁶Zn（‰）], anchor: "center")
draw.content((4.55, 3.08), text(size: 6.1pt, fill: ink)[MC-ICP-MS], anchor: "center")
// 图例框
draw.rect((3.55, -3.15), (5.95, -2.05), fill: white, stroke: 0.35pt + luma(160))
draw.content((4.75, -2.35), text(size: 6.1pt, fill: ink)[相对流体：；轻 Zn → 重 Zn], anchor: "center")
draw.content((4.8, -2.88), text(size: 6.0pt, fill: ink)[矿体中心富集重 Zn], anchor: "center")
