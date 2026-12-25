// 图 13.9：电容传声器/谐振腔结构剖视图（(b) 正面图与 (a) 剖视图）
#set page(width: 14cm, height: 7.04cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 563
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let circle(cx, cy, r, stroke: 1.6pt + ink, n: 72) = {
  let pts = range(0, n).map(i => {
    let a = i * 2 * calc.pi / n
    P(cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
  draw.line(..pts, close: true, stroke: stroke)
}
#let hatch-rect(x0, y0, x1, y1, n: 10) = {
  for i in range(0, n) {
    let t = i / n
    draw.line(P(x0 + (x1 - x0) * t, y1), P(x0 + (x1 - x0) * t + 30, y0), stroke: 0.9pt + luma(70))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== (b) 正面图（左侧圆形） =====
  let cx = 158
  let cy = 185
  circle(cx, cy, 156, stroke: 1.8pt + ink)
  circle(cx, cy, 122, stroke: 1.2pt + ink)
  circle(cx, cy, 98, stroke: 1.2pt + ink)
  circle(cx, cy, 82, stroke: 1.6pt + ink)
  circle(cx, cy, 60, stroke: 1.6pt + ink)
  // 交叉网纹（内部）
  let clip = 60
  for i in range(-8, 9) {
    let d = i * 9
    let x = if d >= 0 { calc.sqrt(clip * clip - d * d) } else { calc.sqrt(clip * clip - d * d) }
    draw.line(P(cx - x, cy + d), P(cx + x, cy - d), stroke: 0.8pt + luma(80))
    draw.line(P(cx - x, cy - d), P(cx + x, cy + d), stroke: 0.8pt + luma(80))
  }
  // 安装孔
  for k in range(0, 8) {
    let a = k * 45deg + 22.5deg
    draw.circle(P(cx + 140 * calc.cos(a), cy + 140 * calc.sin(a)), radius: 5 * u, stroke: 1pt + ink)
  }
  // 标注引线
  draw.content(P(318, 128), anchor: "west", text(size: 8.5pt, fill: ink)[ELECTRET])
  draw.content(P(318, 146), anchor: "west", text(size: 8.5pt, fill: ink)[SHEET])
  draw.line(P(300, 138), P(312, 128), stroke: 1pt + ink)
  draw.line(P(300, 138), P(215, 175), stroke: 1pt + ink)
  draw.content(P(196, 420), anchor: "west", text(size: 8.5pt, fill: ink)[TRANSDUCER])
  draw.content(P(196, 440), anchor: "west", text(size: 8.5pt, fill: ink)[RETAINING])
  draw.content(P(196, 460), anchor: "west", text(size: 8.5pt, fill: ink)[BRACKETS])
  draw.line(P(190, 412), P(150, 355), stroke: 1pt + ink)
  draw.content(P(182, 540), anchor: "center", text(size: 11pt, fill: ink)[( b )])

  // ===== (a) 剖视图（中间组件 + 右侧谐振腔） =====
  // 中心线
  draw.line(P(420, 185), P(1070, 185), stroke: (paint: ink, thickness: 0.8pt, dash: (14pt, 4pt, 2pt, 4pt)))
  // 中间传感器组件（阶梯形）
  draw.line(P(485, 28), P(535, 28), P(535, 180), P(560, 180), P(560, 230), P(535, 230), P(535, 410), P(485, 410), close: true, stroke: 1.6pt + ink)
  draw.line(P(455, 150), P(485, 150), P(485, 270), P(455, 270), close: true, stroke: 1.4pt + ink)
  // BNC 接头
  draw.line(P(410, 160), P(455, 160), P(455, 270), P(410, 270), close: true, stroke: 1.6pt + ink)
  draw.line(P(410, 185), P(455, 185), stroke: 1.2pt + ink)
  draw.content(P(405, 300), anchor: "center", text(size: 9pt, fill: ink)[BNC])
  // 环氧层与支架
  hatch-rect(485, 110, 535, 170, n: 6)
  draw.line(P(560, 210), P(590, 210), stroke: 1.4pt + ink)
  // 中心电极
  draw.rect(P(585, 150), P(632, 270), stroke: 1.6pt + ink)
  draw.content(P(650, 258), anchor: "west", text(size: 8.5pt, fill: ink)[CENTER])
  draw.content(P(650, 276), anchor: "west", text(size: 8.5pt, fill: ink)[ELECTRODE])
  draw.line(P(648, 262), P(622, 250), stroke: 1pt + ink)
  // 标注 1266 环氧
  draw.content(P(590, 118), anchor: "west", text(size: 8.5pt, fill: ink)[1266 LOADED])
  draw.content(P(590, 136), anchor: "west", text(size: 8.5pt, fill: ink)[EPOXY])
  draw.line(P(587, 128), P(560, 142), stroke: 1pt + ink)
  // 保持支架标注
  draw.content(P(590, 330), anchor: "west", text(size: 8.5pt, fill: ink)[TRANSDUCER])
  draw.content(P(590, 348), anchor: "west", text(size: 8.5pt, fill: ink)[RETAINING])
  draw.content(P(590, 366), anchor: "west", text(size: 8.5pt, fill: ink)[BRACKETS])
  draw.line(P(587, 340), P(535, 340), stroke: 1pt + ink)

  // 右侧谐振腔体
  let rx0 = 745
  let rx1 = 1005
  draw.rect(P(rx0, 38), P(rx1, 285), stroke: 1.8pt + ink)
  // 顶部填料（环氧密封填充线）
  hatch-rect(rx0, 38, rx1, 70, n: 16)
  draw.line(P(898, 38), P(898, 70), stroke: 1.2pt + ink)
  draw.line(P(925, 38), P(925, 70), stroke: 1.2pt + ink)
  // 底部实体（谐振腔体，斜线阴影）
  draw.line(P(rx0, 300), P(rx1, 300), stroke: 1.6pt + ink)
  draw.line(P(rx0, 285), P(rx0, 300), stroke: 1.6pt + ink)
  draw.line(P(rx1, 285), P(rx1, 300), stroke: 1.6pt + ink)
  draw.line(P(rx0, 300), P(rx0, 520), stroke: 1.6pt + ink)
  draw.line(P(rx1, 300), P(rx1, 520), stroke: 1.6pt + ink)
  for i in range(0, 22) {
    let x = rx0 + 8 + i * 12
    draw.line(P(x, 520), P(x + 55, 300), stroke: 1pt + luma(50))
  }
  // O 形圈座
  draw.circle(P(782, 78), radius: 8 * u, stroke: 1.4pt + ink)
  draw.circle(P(974, 78), radius: 8 * u, stroke: 1.4pt + ink)
  draw.content(P(640, 62), anchor: "west", text(size: 8.5pt, fill: ink)[INDIUM])
  draw.content(P(640, 80), anchor: "west", text(size: 8.5pt, fill: ink)[O-RING SEAT])
  draw.line(P(760, 70), P(776, 74), stroke: 1pt + ink)
  // 尺寸 L（水平）
  draw.line(P(rx0, 168), P(rx1, 168), stroke: 1.2pt + ink)
  draw.line(P(rx0, 168), P(rx0 + 18, 160), stroke: 1.2pt + ink)
  draw.line(P(rx0, 168), P(rx0 + 18, 176), stroke: 1.2pt + ink)
  draw.line(P(rx1, 168), P(rx1 - 18, 160), stroke: 1.2pt + ink)
  draw.line(P(rx1, 168), P(rx1 - 18, 176), stroke: 1.2pt + ink)
  draw.content(P(875, 150), anchor: "center", text(size: 10pt, fill: ink)[L])
  // 尺寸 a（竖直）
  draw.line(P(815, 190), P(815, 380), stroke: 1.2pt + ink)
  draw.line(P(815, 190), P(807, 208), stroke: 1.2pt + ink)
  draw.line(P(815, 190), P(823, 208), stroke: 1.2pt + ink)
  draw.line(P(815, 380), P(807, 362), stroke: 1.2pt + ink)
  draw.line(P(815, 380), P(823, 362), stroke: 1.2pt + ink)
  draw.content(P(825, 285), anchor: "west", text(size: 10pt, fill: ink)[a])
  // 环氧填充线标注
  draw.content(P(958, 20), anchor: "west", text(size: 8.5pt, fill: ink)[EPOXY SEALED])
  draw.content(P(958, 38), anchor: "west", text(size: 8.5pt, fill: ink)[FILL LINE])
  draw.line(P(950, 28), P(930, 42), stroke: 1pt + ink)
  // 谐振腔体标注
  draw.content(P(1015, 250), anchor: "west", text(size: 8.5pt, fill: ink)[RESONATOR])
  draw.content(P(1015, 268), anchor: "west", text(size: 8.5pt, fill: ink)[BODY])
  draw.line(P(1008, 260), P(985, 290), stroke: 1pt + ink)
  draw.line(P(1008, 260), P(1000, 310), stroke: 1pt + ink)
  draw.content(P(690, 540), anchor: "center", text(size: 11pt, fill: ink)[( a )])
})
