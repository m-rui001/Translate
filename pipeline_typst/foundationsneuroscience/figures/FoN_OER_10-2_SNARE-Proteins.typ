// ============================================================
//  图：SNARE 蛋白复合体（FoN_OER_10-2_SNARE-Proteins，1281x702）
//  突触囊泡（上，淡紫脂双层）膜上的 Synaptobrevin 与突触前膜上的
//  SNAP-25、Syntaxin 相互盘绕，介导囊泡锚定与融合；右侧为图例。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 702 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let MB = rgb("#b9b3e6")
#let SB = rgb("#7a8b3a")   // Synaptobrevin 黄绿色
#let S25 = rgb("#4f8a3d")  // SNAP-25 绿色
#let SYN = rgb("#2d6e5a")  // Syntaxin 深绿色
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 702), fill: white, stroke: none)

  // ---------- 突触囊泡（大圆，双层膜） ----------
  draw.circle(P(520, 290), radius: 215 * u, fill: white, stroke: none)
  draw.circle(P(520, 290), radius: 215 * u, fill: none, stroke: 4.5pt + MB)
  draw.circle(P(520, 290), radius: 203 * u, fill: none, stroke: 1pt + rgb("#8f88c8"))
  // 囊泡内 5 个蓝色神经递质
  for (cx, cy) in ((420, 190), (560, 175), (660, 245), (455, 365), (575, 380)) {
    draw.circle(P(cx, cy), radius: 42 * u, fill: rgb("#25a9e0"), stroke: 1.2pt + DBLUE)
  }

  // ---------- 突触前膜（底部水平双层膜） ----------
  draw.line(P(20, 640), P(1260, 640), stroke: 4.5pt + MB)
  draw.line(P(20, 652), P(1260, 652), stroke: 1pt + rgb("#8f88c8"))

  // ---------- 左侧 SNARE 复合体（Syntaxin + SNAP-25） ----------
  // Syntaxin：黑色长杆，跨膜锚定
  draw.line(P(140, 560), P(150, 610), P(150, 640), stroke: 3pt + SYN)
  draw.line(P(150, 560), P(260, 520), P(340, 500), stroke: 3.4pt + black)
  // SNAP-25：两段绿色螺旋（小圈连成的盘绕线）
  for i in range(18) {
    let x = 160 + i * 10
    let y = 560 - i * 2.2
    draw.circle(P(x, y - 4), radius: 0.055, fill: white, stroke: 1.1pt + S25)
    draw.circle(P(x + 4, y + 5), radius: 0.055, fill: white, stroke: 1.1pt + S25)
  }
  draw.line(P(250, 590), P(250, 640), stroke: 2pt + S25)
  // 囊泡侧 Synaptobrevin（自囊泡膜向下伸向复合体）
  draw.line(P(350, 475), P(360, 540), stroke: 3pt + SB)
  for i in range(8) {
    let x = 365 + i * 9
    let y = 545 - i * 2
    draw.circle(P(x, y), radius: 0.06, fill: white, stroke: 1.1pt + SB)
  }

  // ---------- 右侧 SNARE 复合体 ----------
  for i in range(16) {
    let x = 850 + i * 10
    let y = 560 - i * 2
    draw.circle(P(x, y - 4), radius: 0.055, fill: white, stroke: 1.1pt + S25)
    draw.circle(P(x + 4, y + 5), radius: 0.055, fill: white, stroke: 1.1pt + S25)
  }
  draw.line(P(850, 590), P(850, 640), stroke: 2pt + S25)
  draw.line(P(850, 560), P(840, 520), P(800, 470), stroke: 3.4pt + black)
  // 囊泡侧 Synaptobrevin（右）
  draw.line(P(690, 480), P(720, 565), stroke: 3pt + SB)
  for i in range(8) {
    let x = 730 + i * 9
    let y = 560 - i * 2
    draw.circle(P(x, y), radius: 0.06, fill: white, stroke: 1.1pt + SB)
  }
  // 垂直的 Syntaxin 片段
  draw.line(P(880, 560), P(880, 640), stroke: 2.4pt + SYN)
  draw.line(P(880, 560), P(900, 520), stroke: 2.4pt + SYN)

  // 右侧膜上的紫色通道蛋白
  draw.rect(P(1060, 610), P(1100, 652), fill: LPURPLE, stroke: 1.4pt + PURPLE, radius: 0.05)

  // ---------- 图例（右上） ----------
  // Synaptobrevin：黄色螺旋
  for i in range(6) {
    draw.circle(P(880 + i * 12, 90), radius: 0.05, fill: white, stroke: 1.2pt + SB)
  }
  draw.line(P(870, 90), P(850, 78), stroke: 1pt + SB)
  T(P(1000, 85), [突触小泡蛋白], size: 9.5pt, anchor: "start")
  // SNAP-25：绿色螺旋
  for i in range(6) {
    draw.circle(P(880 + i * 12, 120), radius: 0.05, fill: white, stroke: 1.2pt + S25)
  }
  T(P(1000, 115), [SNAP-25], size: 9.5pt, anchor: "start")
  // Syntaxin：黑色螺旋 + 折角锚
  for i in range(6) {
    draw.circle(P(880 + i * 12, 150), radius: 0.05, fill: white, stroke: 1.2pt + black)
  }
  draw.line(P(870, 150), P(850, 155), P(850, 175), P(870, 175), stroke: 1.6pt + black)
  T(P(1000, 150), [突触融合蛋白], size: 9.5pt, anchor: "start")
})
