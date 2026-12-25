// 图 5.2  电子感应加速器（betatron）原理图
// 左：剖面图（磁轭、线圈、间隙中的感应电场与磁场）；右：平面图（真空室、平衡轨道半径 R）
// 坐标按原图像素（213×141，y 向下）手工量取后按比例绘制
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 213
#let H = 141
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#d33a2c")
// 椭圆采样点（CeTZ 无内建 ellipse，用折线近似）
#let ell(cx, cy, rx, ry, n: 64) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
})
#let blue = rgb("#2a3fb5")

#context canvas({
  // 满幅白底固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左半：剖面 =====
  // 磁轭轮廓（C 形）
  draw.line(P(12, 22), P(55, 22), stroke: 0.6pt)
  draw.line(P(12, 22), P(12, 122), stroke: 0.6pt)
  draw.line(P(12, 122), P(55, 122), stroke: 0.6pt)
  draw.line(P(55, 22), P(55, 62), stroke: 0.6pt)
  draw.line(P(55, 122), P(55, 82), stroke: 0.6pt)
  for yy in (62, 82) {
    draw.line(P(30, yy), P(54, yy), stroke: 0.6pt)
  }
  // 上、下线圈（红框 + 对角叉）
  draw.rect(P(18, 31), P(38, 55), stroke: (paint: red, thickness: 0.8pt), fill: none)
  draw.line(P(18, 31), P(38, 55), stroke: (paint: red, thickness: 0.6pt))
  draw.line(P(38, 31), P(18, 55), stroke: (paint: red, thickness: 0.6pt))
  draw.rect(P(18, 90), P(38, 114), stroke: (paint: red, thickness: 0.8pt), fill: none)
  draw.line(P(18, 90), P(38, 114), stroke: (paint: red, thickness: 0.6pt))
  draw.line(P(38, 90), P(18, 114), stroke: (paint: red, thickness: 0.6pt))
  // 间隙中的磁场/电场：红色向上箭头
  for xx in (46, 57) {
    draw.line(P(xx, 84), P(xx, 58), stroke: (paint: red, thickness: 0.6pt),
      mark: (end: "stealth", fill: red, scale: 0.4))
  }
  // 上下磁极处的短竖线
  for xx in (64, 75) {
    draw.line(P(xx, 84), P(xx, 68), stroke: (paint: red, thickness: 0.5pt), mark: (end: "stealth", fill: red, scale: 0.35))
  }
  draw.line(P(64, 60), P(64, 72), stroke: (paint: red, thickness: 0.5pt), mark: (end: "stealth", fill: red, scale: 0.35))
  draw.line(P(75, 60), P(75, 72), stroke: (paint: red, thickness: 0.5pt), mark: (end: "stealth", fill: red, scale: 0.35))
  // 轨道（椭圆）与电子束
  draw.line(..ell(57, 72, 14, 5.5), stroke: 0.6pt)
  draw.circle(P(57, 72), radius: 2.0 * u, fill: blue, stroke: none)
  // 外侧红色虚线磁通回路
  let loop1 = (
    P(30, 22), P(24, 5), P(10, 4), P(4, 18), P(4, 48), P(4, 95), P(4, 125),
    P(10, 138), P(24, 139), P(30, 122),
  )
  draw.line(..loop1, stroke: (paint: red, thickness: 0.6pt, dash: "dashed"))
  // B(t) 标注
  draw.line(P(67, 118), P(67, 102), stroke: (paint: red, thickness: 0.5pt), mark: (end: "stealth", fill: red, scale: 0.35))
  draw.line(P(53, 102), P(81, 108), stroke: (paint: red, thickness: 0.5pt), mark: (end: "stealth", fill: red, scale: 0.35))
  draw.content(P(70, 108), anchor: "center", text(size: 8pt, fill: red)[B(t)])

  // ===== 右半：平面图 =====
  // 磁轭（竖直条）与线圈
  for xx in (168, 200) {
    draw.rect(P(xx, 26), P(xx + 12, 120), stroke: 0.6pt, fill: none)
  }
  for yy in (36, 100) {
    draw.rect(P(172, yy), P(182, yy + 16), stroke: (paint: red, thickness: 0.6pt), fill: none)
    draw.circle(P(177, yy + 8), radius: 0.7 * u, fill: red, stroke: none)
  }
  // 真空室（椭圆）
  draw.line(..ell(160, 73, 35, 14), stroke: 0.6pt)
  draw.circle(P(160, 73), radius: 2.0 * u, fill: blue, stroke: none)
  // 半径 R 引线
  draw.line(P(160, 73), P(160, 126), stroke: 0.5pt)
  draw.line(P(140, 126), P(160, 126), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.35))
  draw.line(P(160, 73), P(172, 126), stroke: (paint: black, thickness: 0.4pt, dash: "dashed"))
  draw.content(P(166, 117), anchor: "center", text(size: 9pt)[$R$])
  // 电子束方向箭头与蓝色说明
  draw.line(P(136, 30), P(152, 44), stroke: (paint: blue, thickness: 0.6pt), mark: (end: "stealth", fill: blue, scale: 0.4))
  draw.line(P(152, 44), P(160, 68), stroke: (paint: blue, thickness: 0.6pt), mark: (end: "stealth", fill: blue, scale: 0.4))
  draw.content(P(146, 20), anchor: "center", text(size: 8pt, fill: blue)[e-束流 \ into page])
  // 红色虚线磁通回路（右侧）
  let loop2 = (
    P(180, 26), P(186, 10), P(200, 6), P(210, 18), P(211, 50), P(211, 95),
    P(210, 128), P(200, 137), P(186, 134), P(180, 118),
  )
  draw.line(..loop2, stroke: (paint: red, thickness: 0.6pt, dash: "dashed"))
  // 间隙箭头
  for xx in (98, 112, 126) {
    draw.line(P(xx, 84), P(xx, 58), stroke: (paint: red, thickness: 0.6pt), mark: (end: "stealth", fill: red, scale: 0.4))
  }
})
