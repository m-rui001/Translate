// 单连接聚类：两簇最近点之间的距离（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 12.26cm, margin: 0pt)
#let u = 10.0 / 1193
#context canvas({
  bg(u, 1193, 1463)
  draw.rect((0, 0), (10, -12.26), fill: rgb("#4C7A4C"), stroke: none)
  let orange = rgb("#FC6C4C"); let green = rgb("#56C55A"); let dark = rgb("#2B2B2B")
  // 上方橙色块（不规则多边形）
  let top-pts = ((0, 350), (90, 60), (380, 20), (620, 90), (700, 360), (730, 520), (640, 660), (480, 720), (250, 700), (150, 600), (60, 520))
  draw.line(..top-pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: orange, stroke: rgb("#FF9E5E"))
  // 下方绿色块
  let bot-pts = ((80, 1350), (120, 1120), (300, 960), (620, 880), (900, 800), (1150, 850), (1180, 1000), (1120, 1150), (900, 1250), (600, 1320), (300, 1400))
  draw.line(..bot-pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: green, stroke: rgb("#7EE07E"))
  // 上方簇的点（空心圆）
  let ptop = ((60, 360), (230, 60), (590, 100), (420, 300), (175, 555), (360, 490), (475, 545), (560, 535), (70, 545), (280, 700), (640, 410), (690, 470), (530, 690))
  for p in ptop {
    draw.circle(P(u, p.at(0), p.at(1)), radius: 24 * u, fill: none, stroke: 6pt + dark)
  }
  // 下方簇的点
  let pbot = ((130, 1200), (370, 990), (580, 1310), (800, 950), (930, 1060), (1120, 980), (1150, 1140), (880, 1150), (410, 1260), (600, 1400), (560, 1150), (900, 1220))
  for p in pbot {
    draw.circle(P(u, p.at(0), p.at(1)), radius: 24 * u, fill: none, stroke: 6pt + dark)
  }
  // 最近点连线（红褐色）与标签 d_1,2
  ln(u, 535, 690, 560, 930, stroke: 7pt + rgb("#8B1A12"))
  txt(u, 600, 820, [d#sub[1,2]], size: 46pt, fill: black)
  // 橙色内部凸包线
  pl(u, ((60, 360), (230, 60), (590, 100), (690, 470), (530, 690), (280, 700), (60, 360)), stroke: 3pt + rgb("#FF9A3C"))
})
