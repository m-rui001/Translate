// 图 13.7：声学混响室（圆柱形腔体、声源/传声器波导、膜片与密封结构）剖视示意
#set page(width: 14cm, height: 15.91cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 815
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let ell-pts(cx, cy, rx, ry, a0, a1, n: 40) = range(0, n + 1).map(i => {
  let a = a0 + (a1 - a0) * i / n
  P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部两个方框标注
  draw.rect(P(48, 8), P(186, 84), stroke: 2pt + ink)
  draw.content(P(117, 32), anchor: "center", text(size: 14pt, fill: ink)[声])
  draw.content(P(117, 60), anchor: "center", text(size: 14pt, fill: ink)[源])
  draw.rect(P(558, 8), P(700, 84), stroke: 2pt + ink)
  draw.content(P(629, 32), anchor: "center", text(size: 14pt, fill: ink)[传声器])
  draw.content(P(629, 60), anchor: "center", text(size: 14pt, fill: ink)[检测器])
  // 两条引线箭头
  draw.line(P(210, 30), P(270, 30), P(270, 100), stroke: 1.6pt + ink)
  draw.line(P(270, 100), P(263, 86), stroke: 1.6pt + ink)
  draw.line(P(270, 100), P(277, 86), stroke: 1.6pt + ink)
  draw.line(P(475, 100), P(475, 35), P(552, 35), stroke: 1.6pt + ink)
  draw.line(P(552, 35), P(538, 29), stroke: 1.6pt + ink)
  draw.line(P(552, 35), P(538, 41), stroke: 1.6pt + ink)

  // 左侧波导与膜片法兰
  draw.line(P(268, 132), P(268, 285), stroke: 1.6pt + ink)
  draw.line(P(286, 132), P(286, 285), stroke: 1.6pt + ink)
  draw.line(P(258, 132), P(296, 132), stroke: 1.6pt + ink)
  draw.line(P(258, 140), P(268, 132), stroke: 1.4pt + ink)
  draw.line(P(296, 140), P(286, 132), stroke: 1.4pt + ink)
  // 法兰（圆盘）
  draw.line(..ell-pts(277, 292, 38, 22, 0, 2 * calc.pi), close: true, stroke: 1.6pt + ink)
  draw.line(P(239, 292), P(239, 272), stroke: 1.6pt + ink)
  draw.line(P(315, 292), P(315, 272), stroke: 1.6pt + ink)
  draw.line(..ell-pts(277, 272, 38, 20, 0, calc.pi), stroke: 1.6pt + ink)
  draw.line(..ell-pts(277, 292, 38, 22, 0, calc.pi), stroke: 1.6pt + ink)
  draw.line(P(270, 260), P(270, 285), stroke: 1.4pt + ink)
  draw.line(P(284, 260), P(284, 285), stroke: 1.4pt + ink)

  // 右侧波导与丝网/膜片组件
  draw.line(P(460, 132), P(460, 245), stroke: 1.6pt + ink)
  draw.line(P(476, 132), P(476, 245), stroke: 1.6pt + ink)
  draw.line(P(450, 132), P(486, 132), stroke: 1.6pt + ink)
  draw.line(P(450, 140), P(460, 132), stroke: 1.4pt + ink)
  draw.line(P(486, 140), P(476, 132), stroke: 1.4pt + ink)
  // 螺母/丝网压环
  draw.rect(P(444, 236), P(496, 278), stroke: 1.6pt + ink)
  for i in range(0, 6) {
    draw.line(P(448 + i * 8, 240), P(448 + i * 8, 274), stroke: 1.2pt + ink)
  }
  draw.line(P(452, 278), P(478, 278), P(478, 292), stroke: 1.6pt + ink)
  draw.line(P(486, 278), P(486, 292), stroke: 1.6pt + ink)
  draw.line(P(452, 278), P(452, 292), stroke: 1.6pt + ink)
  draw.line(P(452, 292), P(486, 292), stroke: 1.6pt + ink)

  // 圆柱壳体
  // 顶面椭圆（上半段）
  draw.line(..ell-pts(357, 263, 168, 78, calc.pi, 2 * calc.pi), stroke: 1.8pt + ink)
  // 左侧轮廓与底部圆弧
  draw.line(P(189, 263), P(189, 720), stroke: 1.8pt + ink)
  draw.line(..ell-pts(357, 720, 168, 58, calc.pi, 2 * calc.pi), stroke: 1.8pt + ink)
  draw.line(..ell-pts(357, 263, 168, 78, 0, calc.pi), stroke: 1.8pt + ink)
  draw.line(P(525, 263), P(525, 700), stroke: 1.8pt + ink)
  // 剖切面：外壳壁厚（斜线阴影）
  // 顶壁剖面
  let hatch(x0, y0, x1, y1, n: 8) = {
    for i in range(0, n) {
      let t = i / n
      draw.line(P(x0 + (x1 - x0) * t, y0), P(x0 + (x1 - x0) * t - 14, y1), stroke: 1pt + ink)
    }
  }
  draw.line(P(316, 300), P(522, 300), stroke: 1.6pt + ink)
  draw.line(P(316, 300), P(316, 280), stroke: 1.6pt + ink)
  draw.line(P(316, 280), P(510, 280), stroke: 1.6pt + ink)
  hatch(320, 282, 510, 298, n: 16)
  // 右壁剖面
  draw.line(P(502, 300), P(502, 700), stroke: 1.6pt + ink)
  draw.line(P(522, 300), P(522, 700), stroke: 1.6pt + ink)
  for i in range(0, 16) {
    draw.line(P(504, 312 + i * 24), P(520, 326 + i * 24), stroke: 1pt + ink)
  }
  // 左内壁（剖切内圆柱面）
  draw.line(P(316, 300), P(316, 720), stroke: 1.6pt + ink)
  draw.line(P(336, 288), P(336, 700), stroke: 1pt + ink)
  // 底壁剖面
  draw.line(P(316, 700), P(522, 700), stroke: 1.6pt + ink)
  draw.line(P(316, 720), P(522, 720), stroke: 1.6pt + ink)
  for i in range(0, 12) {
    draw.line(P(330 + i * 16, 702), P(316 + i * 16, 718), stroke: 1pt + ink)
  }
  draw.line(P(316, 720), P(336, 705), stroke: 1.6pt + ink)
  // 底部内表面弧线
  draw.line(..ell-pts(357, 700, 166, 55, 0, calc.pi), stroke: 1.4pt + ink)

  // 标注与引线箭头
  let arrow(x0, y0, x1, y1) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: 1.6pt + ink)
    let dx = x1 - x0
    let dy = y1 - y0
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    let px = -uy
    let py = ux
    draw.line(P(x1, y1), P(x1 - ux * 14 + px * 6, y1 - uy * 14 + py * 6), stroke: 1.6pt + ink)
    draw.line(P(x1, y1), P(x1 - ux * 14 - px * 6, y1 - uy * 14 - py * 6), stroke: 1.6pt + ink)
  }
  draw.content(P(82, 190), anchor: "center", text(size: 14pt, fill: ink)[振膜])
  draw.content(P(78, 218), anchor: "center", text(size: 14pt, fill: ink)[法兰])
  arrow(165, 215, 233, 268)
  draw.content(P(32, 300), anchor: "center", text(size: 14pt, fill: ink)[顶板])
  arrow(98, 300, 185, 300)
  draw.content(P(95, 452), anchor: "center", text(size: 14pt, fill: ink)[圆柱])
  arrow(138, 465, 188, 490)
  draw.content(P(578, 160), anchor: "center", text(size: 14pt, fill: ink)[波导])
  arrow(560, 166, 482, 166)
  draw.content(P(592, 232), anchor: "center", text(size: 14pt, fill: ink)[筛网])
  draw.line(P(500, 244), P(552, 244), stroke: 1.6pt + ink)
  draw.content(P(566, 340), anchor: "center", text(size: 14pt, fill: ink)[金])
  draw.content(P(570, 368), anchor: "center", text(size: 14pt, fill: ink)[O 形圈])
  arrow(542, 336, 502, 318)
  draw.content(P(600, 420), anchor: "center", text(size: 14pt, fill: ink)[振膜])
  arrow(540, 408, 472, 330)
  draw.content(P(600, 612), anchor: "center", text(size: 14pt, fill: ink)[底板])
  arrow(540, 600, 465, 688)
})
