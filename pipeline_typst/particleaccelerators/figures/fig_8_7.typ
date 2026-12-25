// 图 8.7  扇形磁铁边缘场（ε<0 与 ε>0）对轨道的影响：三组动量 p 的入射、出射轨道与 n=0 基准
// 原图 1181×378 px，左右两个面板
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.5cm, height: 5.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
#let W = 1181
#let H = 378
#let u = 16.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

#let panel(imgx, flip) = {
  // 面板偏移 imgx（像素），局部坐标原点在 (imgx, 0)
  let Q(x, y) = P(imgx + x, y)
  // 扇形磁铁：圆心 O=(240,360)，弧度约 40°，半径 235–275
  let ox = 240
  let oy = 360
  // 径向边界
  draw.line(Q(ox, oy), Q(110, 100), stroke: 1.3pt)
  draw.line(Q(ox, oy), Q(356, 104), stroke: 1.3pt)
  // 外弧与内弧
  draw.line(..range(0, 25).map(i => {
    let a = (-35 + i * 2.1) * calc.pi / 180
    let r = 268
    Q(ox + r * calc.sin(-a), oy - r * calc.cos(a))
  }), stroke: 1.3pt)
  draw.line(..range(0, 25).map(i => {
    let a = (-35 + i * 2.1) * calc.pi / 180
    let r = 228
    Q(ox + r * calc.sin(-a), oy - r * calc.cos(a))
  }), stroke: 1.3pt)
  // 三条蓝色入射轨道
  draw.line(Q(0, 138), Q(120, 122), Q(268, 118), Q(390, 154), Q(460, 198), stroke: (paint: blue, thickness: 1.6pt))
  draw.line(Q(0, 200), Q(130, 190), Q(278, 188), Q(398, 222), Q(466, 260), stroke: (paint: blue, thickness: 1.6pt))
  draw.line(Q(0, 286), Q(150, 278), Q(300, 280), Q(420, 312), Q(480, 344), stroke: (paint: blue, thickness: 1.6pt))
  // 虚线基准轨道 n=0
  draw.line(Q(60, 92), Q(200, 86), Q(320, 100), Q(430, 138), Q(520, 190), stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  draw.line(Q(300, 272), Q(420, 280), Q(500, 310), Q(560, 356), stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  // O 点与两边界延长虚线
  draw.line(Q(ox, oy), Q(110, 100), stroke: (paint: blk, thickness: 0.9pt, dash: "dashed"))
  draw.line(Q(ox, oy), Q(356, 104), stroke: (paint: blk, thickness: 0.9pt, dash: "dashed"))
  draw.content(Q(ox, oy + 16), anchor: "center", text(size: 14pt)[$O$])
  // 标签
  draw.content(Q(24, 146), anchor: "center", text(size: 12pt)[$p$])
  draw.content(Q(64, 208), anchor: "center", text(size: 12pt)[$p$])
  draw.content(Q(92, 292), anchor: "center", text(size: 12pt)[$p$])
  draw.content(Q(208, 126), anchor: "center", text(size: 12pt)[$n=0$])
  draw.content(Q(122, 188), anchor: "center", text(size: 10pt)[$Delta x$])
  draw.content(Q(206, 334), anchor: "center", text(size: 11pt)[$alpha$])
  // 边缘场文字与引线（左右面板的差异部分）
  if flip {
    draw.content(Q(424, 44), anchor: "center", text(size: 10pt, fill: blue)[$epsilon > 0$])
    draw.line(Q(400, 60), Q(346, 100), stroke: 1.0pt)
    draw.content(Q(436, 170), anchor: "center", text(size: 9.8pt)[磁场缺失])
    draw.line(Q(420, 170), Q(384, 160), stroke: 0.9pt)
    draw.content(Q(428, 296), anchor: "center", text(size: 9.8pt)[磁场加入])
    draw.line(Q(400, 292), Q(360, 240), stroke: 0.9pt)
  } else {
    draw.content(Q(452, 56), anchor: "center", text(size: 10pt, fill: blue)[$epsilon < 0$])
    draw.line(Q(432, 70), Q(376, 108), stroke: 1.0pt)
    draw.content(Q(440, 128), anchor: "center", text(size: 9.8pt)[磁场加入])
    draw.line(Q(424, 128), Q(386, 120), stroke: 0.9pt)
    draw.content(Q(412, 310), anchor: "center", text(size: 9.8pt)[磁场缺失])
    draw.line(Q(388, 302), Q(356, 276), stroke: 0.9pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, false)
  panel(591, true)
})
