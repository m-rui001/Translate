// 图 15.1  锌同位素在矿床勘查中的示踪框架（重绘，中文标注）
let ink = rgb("#263238")
let blue = rgb("#2e6fa8")
let brown = rgb("#9a6b3f")
let orange = rgb("#d99a4e")
let grayb = rgb("#d9dee2")

// 流体源
draw.rect((-5.65, 1.75), (-3.95, 3.05), fill: rgb("#3d7fb5"), stroke: 0.55pt + rgb("#1f4e79"), radius: 0.05)
draw.content((-4.8, 2.58), text(size: 8.2pt, fill: white)[流体源], anchor: "center")
draw.content((-4.8, 2.08), text(size: 6.1pt, fill: white)[FLUID SOURCE], anchor: "center")
// 金属源
draw.rect((-2.15, -2.65), (-0.25, -1.2), fill: brown, stroke: 0.55pt + rgb("#6e4b32"), radius: 0.05)
draw.content((-1.2, -1.72), text(size: 8.2pt, fill: white)[金属源], anchor: "center")
draw.content((-1.2, -2.22), text(size: 6.1pt, fill: white)[METAL SOURCE], anchor: "center")
// 圈闭
draw.rect((0.85, -1.0), (2.75, 1.4), fill: rgb("#efc07a"), stroke: 0.55pt + rgb("#9a6b20"), radius: 0.06)
draw.content((1.8, 1.08), text(size: 8.3pt, fill: ink, weight: "bold")[圈闭], anchor: "center")
for (x, y, r) in ((1.25, 0.35, 0.10), (1.75, 0.12, 0.09), (2.28, 0.38, 0.12), (1.35, -0.28, 0.11), (1.95, -0.42, 0.09), (2.42, -0.08, 0.08), (1.68, -0.78, 0.10), (2.25, -0.72, 0.09)) {
  draw.circle((x, y), radius: r, fill: rgb("#fff2cc"), stroke: 0.4pt + rgb("#7d5a1d"))
}
draw.content((1.8, 0.67), text(size: 5.9pt, fill: ink)[金属硫化物], anchor: "center")
// 流体 → 金属源
draw.line((-4.8, 1.7), (-4.8, 0.0), (-3.1, -0.85), (-2.2, -1.38), stroke: 1.15pt + ink, mark: (end: "stealth", scale: 0.42))
draw.line((-4.2, 1.7), (-4.2, -0.45), (-2.95, -1.55), (-2.2, -1.8), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.40))
// 金属源 → 圈闭
draw.line((-0.2, -1.45), (0.25, -1.15), (0.8, -0.55), stroke: 1.15pt + ink, mark: (end: "stealth", scale: 0.42))
draw.line((-0.2, -2.08), (0.35, -2.1), (0.82, -0.95), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.40))
// 圈闭 → 流出区与找矿标志
draw.line((2.75, 0.95), (3.55, 1.55), (4.05, 2.05), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.38))
draw.line((2.15, 1.45), (2.35, 2.25), (3.1, 2.95), (3.85, 3.3), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.38))
// 表生分馏（顶部波浪线）
draw.bezier((-1.6, 3.45), (-0.95, 3.7), (-0.25, 3.25), (0.55, 3.48), stroke: 1.5pt + rgb("#8e6b4f"))
draw.content((-0.45, 3.92), text(size: 6.8pt, fill: ink)[表生过程中的同位素分馏], anchor: "center")
// 右侧与下部说明框
draw.rect((3.4, 0.15), (5.85, 1.28), fill: grayb, stroke: 0.45pt + luma(120), radius: 0.05)
draw.content((4.62, 0.9), text(size: 6.5pt, fill: ink)[沉积效率 · 同位素晕], anchor: "center")
draw.content((4.62, 0.5), text(size: 6.5pt, fill: ink)[成矿肥力标志], anchor: "center")
draw.line((2.8, 0.35), (3.35, 0.55), stroke: 0.6pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((4.45, 1.78), text(size: 6.5pt, fill: ink)[硫化物沉淀期间的同位素分馏], anchor: "center")
draw.content((4.55, 3.42), text(size: 6.9pt, fill: ink, weight: "bold")[找矿标志（矿化带）], anchor: "center")
draw.content((4.55, 2.55), text(size: 6.5pt, fill: ink)[流出区：金属亏损的排空流体], anchor: "center")
draw.rect((-5.85, -3.75), (-2.8, -2.55), fill: grayb, stroke: 0.45pt + luma(120), radius: 0.05)
draw.content((-4.32, -2.95), text(size: 6.5pt, fill: ink)[金属来源 · 萃取效率], anchor: "center")
draw.content((-4.32, -3.38), text(size: 6.5pt, fill: ink)[萃取过程], anchor: "center")
draw.content((-1.2, -3.3), text(size: 6.5pt, fill: ink)[金属浸出期间的同位素分馏], anchor: "center")
draw.content((0.65, -2.75), text(size: 6.7pt, fill: ink, weight: "bold")[追踪流体路径], anchor: "west")
draw.line((0.35, -3.2), (1.35, -3.2), (1.35, -2.95), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((4.3, -1.95), text(size: 6.5pt, fill: ink)[与含水层岩石相互作用], anchor: "center")
draw.content((4.3, -2.35), text(size: 6.5pt, fill: ink)[期间的同位素分馏], anchor: "center")
draw.line((2.3, -1.05), (3.35, -1.65), stroke: 0.55pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((1.8, -1.35), text(size: 6.4pt, fill: ink)[流体—岩石相互作用], anchor: "center")
draw.line((1.8, -1.12), (1.8, -1.0), stroke: 0.45pt + ink)
// 顶部小注
draw.content((3.95, 3.85), text(size: 6.3pt, fill: rgb("#6e4b32"))[成矿期 / 成矿后], anchor: "east")
