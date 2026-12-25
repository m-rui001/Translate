// 图 15.18：矩形波导内射线折返（T₁、T₁′、k、k′、k+k′、θ/2、U₂Δt 与 U_phΔt 标注）
#set page(width: 14cm, height: 4.22cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 338
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 波导上下壁与左边界
  draw.line(P(55, 18), P(1105, 18), stroke: 2.4pt + ink)
  draw.line(P(55, 308), P(1105, 308), stroke: 2.4pt + ink)
  draw.line(P(12, 18), P(12, 308), stroke: 2.4pt + ink)
  // 折返射线
  draw.line(P(55, 30), P(462, 300), stroke: 2pt + ink)
  draw.line(P(462, 300), P(845, 18), stroke: 2pt + ink)
  draw.line(P(845, 18), P(1082, 196), stroke: 2pt + ink)
  // 虚线（波前/参考）
  draw.line(P(940, 30), P(1040, 154), stroke: (paint: ink, thickness: 1.4pt, dash: (9pt, 6pt)))
  draw.line(P(1040, 154), P(1105, 154), stroke: 1.6pt + ink)
  draw.line(P(1105, 154), P(1090, 148), stroke: 1.6pt + ink)
  draw.line(P(1105, 154), P(1090, 160), stroke: 1.6pt + ink)
  // 第 1 个角度标注（θ/2）
  draw.line(P(242, 158), P(320, 158), stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt)))
  draw.line(P(282, 160), P(292, 108), stroke: 1.6pt + ink)
  draw.line(P(292, 108), P(280, 118), stroke: 1.4pt + ink)
  draw.line(P(292, 108), P(296, 122), stroke: 1.4pt + ink)
  draw.content(P(256, 120), anchor: "center", text(size: 13pt, fill: ink)[$k$])
  draw.content(P(310, 138), anchor: "center", text(size: 13pt, fill: ink)[$theta / 2$])
  let arc1 = range(0, 15).map(i => {
    let a = -70deg + i * 3deg
    P(282, 158 + 0pt) + (46 * u * calc.cos(a + 90deg), -46 * u * calc.sin(a + 90deg))
  })
  draw.line(..arc1, stroke: 1.2pt + ink)
  // k 与 k' 相加小图
  let O = (415, 168)
  draw.line(P(415, 168), P(472, 70), stroke: 1.8pt + ink)
  draw.line(P(472, 70), P(460, 84), stroke: 1.4pt + ink)
  draw.line(P(472, 70), P(472, 88), stroke: 1.4pt + ink)
  draw.line(P(415, 168), P(478, 214), stroke: 1.8pt + ink)
  draw.line(P(478, 214), P(464, 206), stroke: 1.4pt + ink)
  draw.line(P(478, 214), P(466, 220), stroke: 1.4pt + ink)
  draw.line(P(415, 168), P(525, 168), stroke: 1.8pt + ink)
  draw.line(P(525, 168), P(511, 162), stroke: 1.4pt + ink)
  draw.line(P(525, 168), P(511, 174), stroke: 1.4pt + ink)
  draw.content(P(430, 88), anchor: "center", text(size: 13pt, fill: ink)[$k$])
  draw.content(P(436, 218), anchor: "center", text(size: 13pt, fill: ink)[$k'$])
  draw.content(P(470, 108), anchor: "center", text(size: 13pt, fill: ink)[$k + k'$])
  // 第 2 个角度标注（θ/2）
  draw.line(P(668, 158), P(742, 158), stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt)))
  draw.line(P(690, 158), P(700, 108), stroke: 1.6pt + ink)
  draw.line(P(700, 108), P(688, 118), stroke: 1.4pt + ink)
  draw.line(P(700, 108), P(704, 122), stroke: 1.4pt + ink)
  draw.content(P(672, 120), anchor: "center", text(size: 13pt, fill: ink)[$k$])
  draw.content(P(712, 138), anchor: "center", text(size: 13pt, fill: ink)[$theta / 2$])
  let arc2 = range(0, 15).map(i => {
    let a = -70deg + i * 3deg
    P(690, 158) + (46 * u * calc.cos(a + 90deg), -46 * u * calc.sin(a + 90deg))
  })
  draw.line(..arc2, stroke: 1.2pt + ink)
  // T 标注
  draw.content(P(180, 165), anchor: "center", text(size: 16pt, fill: ink)[$T_1$])
  draw.content(P(638, 162), anchor: "center", text(size: 16pt, fill: ink)[$T'_1$])
  draw.content(P(1035, 162), anchor: "center", text(size: 16pt, fill: ink)[$T_1$])
  // 右上 U₂Δt 与 U_phΔt 标注
  draw.content(P(1024, 90), anchor: "center", text(size: 16pt, fill: ink, rotate(-55deg, reflow: true)[$U_2 thin space Delta t$]))
  draw.content(P(1018, 136), anchor: "center", text(size: 16pt, fill: ink)[$U_("ph") thin space Delta t$]))
  // 左下坐标轴
  draw.line(P(60, 268), P(60, 192), stroke: 1.6pt + ink)
  draw.line(P(60, 192), P(53, 204), stroke: 1.6pt + ink)
  draw.line(P(60, 192), P(67, 204), stroke: 1.6pt + ink)
  draw.line(P(60, 228), P(130, 228), stroke: 1.6pt + ink)
  draw.line(P(130, 228), P(118, 222), stroke: 1.6pt + ink)
  draw.line(P(130, 228), P(118, 234), stroke: 1.6pt + ink)
  draw.content(P(48, 186), anchor: "center", text(size: 14pt, fill: ink)[$z$])
  draw.content(P(142, 230), anchor: "center", text(size: 14pt, fill: ink)[$x$])
})
