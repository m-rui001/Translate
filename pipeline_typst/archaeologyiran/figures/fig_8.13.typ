// =====================================================================
// 图 8.13 —— 新石器时代圆形房址聚落平面
// 原图：figures/fig_8.13.jpg（1049×684）
// 多座圆形/椭圆形房址（编号 1–22），双线墙体；标注 Threshold、Bin、
// Oven、Tray、Post Hole、Bench、Yard、ENTRANCE、Room、GUARD ROOM 等；
// 左下为石铺“GUARD ROOM”，附 0–5 m 比例尺与指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1049
#let H = 684
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = rgb("#444444")
#let lw = (paint: ink, thickness: 0.8pt)
#let thin = (paint: ink, thickness: 0.5pt)

// 圆形房址：外墙 + 内墙（双线），可带虚线外圈
#let roundhouse(cx, cy, r, dashed: false, num: none, numpos: none) = {
  if dashed {
    draw.circle(P(cx, cy), radius: r * u, stroke: (paint: ink, thickness: 0.6pt, dash: (4pt, 3pt)))
  } else {
    draw.circle(P(cx, cy), radius: r * u, stroke: (paint: wall, thickness: 2.4pt))
    draw.circle(P(cx, cy), radius: (r - 8) * u, stroke: (paint: wall, thickness: 1.0pt))
  }
  if num != none {
    let (nx, ny) = if numpos == none { (cx, cy) } else { numpos }
    draw.content(P(nx, ny), text(size: 7.6pt)[#num], anchor: "center")
  }
}
// 径向隔墙（角度自 +x 轴逆时针，屏幕 y 向下）
#let radial(cx, cy, r1, r2, ang) = {
  let a = ang * 1deg
  draw.line(P(cx + r1 * calc.cos(a), cy - r1 * calc.sin(a)), P(cx + r2 * calc.cos(a), cy - r2 * calc.sin(a)), stroke: (paint: wall, thickness: 1.4pt))
}
// 小标签
#let lab(x, y, s, size: 6.0pt) = draw.content(P(x, y), text(size: size)[#s], anchor: "center")
// 石铺区：随机感但确定性的小卵石
#let pebbles(x1, y1, x2, y2, n: 70, seed: 1) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fy = calc.rem(st, 1000) / 1000
    let px = x1 + (x2 - x1) * fx
    let py = y1 + (y2 - y1) * fy
    let rx = 3.5 + 2.5 * calc.rem(st, 7) / 7
    draw.circle(P(px, py), radius: rx * u, stroke: (paint: ink, thickness: 0.45pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 斜向边界线（发掘区/围墙）
  draw.line(P(40, 400), P(450, 300), P(480, 620), P(40, 660), close: true, stroke: thin)
  draw.line(P(450, 300), P(790, 40), P(1040, 20), P(990, 620), P(860, 590), P(860, 500), P(480, 620), close: true, stroke: thin)

  // ---------------- 房址（按原图位置） ----------------
  roundhouse(470, 170, 48, num: "13", numpos: (455, 150))
  roundhouse(570, 125, 55, num: "11", numpos: (552, 130))
  roundhouse(700, 130, 45, num: "10", numpos: (698, 135))
  roundhouse(898, 195, 80, num: "2", numpos: (900, 200))
  roundhouse(480, 275, 65, num: "12", numpos: (472, 275))
  roundhouse(660, 270, 85, num: "1", numpos: (655, 275))
  roundhouse(880, 420, 78, dashed: true, num: "22", numpos: (850, 420))
  roundhouse(725, 495, 65, num: "4", numpos: (715, 490))
  roundhouse(490, 545, 60, num: "17", numpos: (490, 550))
  roundhouse(630, 550, 48, num: "16", numpos: (630, 550))
  roundhouse(810, 575, 50, num: "20", numpos: (810, 575))
  roundhouse(80, 640, 45, num: "14", numpos: (85, 650))
  roundhouse(920, 80, 60, dashed: true, num: "3", numpos: (960, 60))

  // ---------------- 房址内部细部 ----------------
  // 13 号房 threshold
  draw.line(P(470, 170), P(520, 150), stroke: lw); lab(505, 140, "门槛", size: 5.4pt)
  // 11 号门槛
  for ang in (200, 240, 300) { radial(570, 125, 36, 52, ang) }
  lab(538, 150, "门槛", size: 5.0pt)
  // 10 号 bench
  draw.line(P(680, 100), P(720, 130), stroke: lw); lab(730, 125, "台", size: 5.2pt)
  radial(700, 130, 25, 44, 60)
  // 2 号内部：bin/oven/tray/threshold
  draw.line(P(840, 180), P(870, 150), P(900, 152), P(925, 170), stroke: lw)
  draw.rect(P(850, 168), P(890, 196), stroke: lw); lab(850, 180, "仓", size: 5.0pt)
  draw.circle(P(900, 185), radius: 18 * u, stroke: lw); lab(925, 200, "烤炉", size: 5.4pt)
  draw.line(P(980, 118), P(1000, 140), stroke: lw); lab(968, 118, "门槛", size: 5.2pt)
  draw.line(P(812, 200), P(842, 216), stroke: lw); lab(812, 220, "托盘", size: 5.2pt)
  // 1 号中央灶/柱洞
  draw.circle(P(660, 270), radius: 44 * u, stroke: lw)
  for ang in (15, 105, 200, 290) { radial(660, 270, 0, 44, ang) }
  draw.line(P(635, 255), P(690, 290), stroke: lw); draw.line(P(635, 290), P(690, 255), stroke: lw)
  lab(688, 272, "柱", size: 5.4pt); lab(688, 284, "孔洞", size: 5.4pt)
  // 4 号内部
  for ang in (60, 150, 250, 340) { radial(725, 495, 25, 62, ang) }
  lab(728, 500, "柱", size: 5.0pt); lab(728, 510, "孔洞", size: 5.0pt)
  lab(670, 525, "台", size: 5.0pt)
  draw.line(P(700, 470), P(740, 440), stroke: lw); lab(725, 440, "台", size: 5.0pt)
  // 16 号内部
  for ang in (20, 100, 190, 280) { radial(630, 550, 20, 46, ang) }
  lab(630, 540, "仓", size: 5.0pt); lab(655, 565, "托盘", size: 5.0pt); lab(600, 575, "托盘", size: 5.0pt)
  lab(645, 515, "台", size: 5.0pt); lab(590, 565, "柱", size: 5.0pt)
  // 20 号内部
  for ang in (30, 150, 240, 310) { radial(810, 575, 25, 48, ang) }
  lab(815, 560, "托盘", size: 5.0pt); lab(800, 590, "托盘", size: 5.0pt)

  // ---------------- Yard / Entrance / Room / Guard room ----------------
  // Yard 标注
  lab(475, 400, "院落", size: 6.4pt); lab(810, 505, "院落", size: 6.4pt); lab(760, 550, "院落", size: 6.4pt)
  draw.rect(P(448, 380), P(490, 420), stroke: lw); lab(450, 400, "院落", size: 6.4pt)
  // ENTRANCE
  lab(588, 415, "ENTRANCE", size: 6.4pt)
  draw.line(P(595, 428), P(610, 460), P(585, 500), stroke: (paint: wall, thickness: 1.8pt))
  // Room
  draw.line(P(370, 450), P(410, 430), P(430, 470), P(390, 490), close: true, stroke: lw)
  lab(398, 462, "房间", size: 5.6pt)
  // GUARD ROOM 石铺区
  pebbles(60, 430, 340, 600, n: 260, seed: 3)
  pebbles(150, 500, 220, 620, n: 80, seed: 9)
  draw.line(P(300, 430), P(360, 400), P(380, 410), P(330, 445), close: true, stroke: lw)
  lab(290, 480, "\"GUARD", size: 6.0pt); lab(290, 492, "房间\"", size: 6.0pt)

  // 左下两个弧形石堆
  for i in range(2) {
    let cx = 85 + i * 30
    draw.line(P(cx - 25, 590 + i * 12), P(cx, 575 + i * 12), P(cx + 25, 590 + i * 12), stroke: (paint: wall, thickness: 2.0pt))
  }

  // 比例尺与指北针
  draw.line(P(248, 622), P(410, 622), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(0, 6) { draw.line(P(248 + i * 32.4, 617), P(248 + i * 32.4, 627), stroke: thin) }
  for (i, s) in (("0", 0), ("1", 1), ("2", 2), ("3", 3), ("4", 4), ("5", 5)) { draw.content(P(248 + s * 32.4, 636), text(size: 6.0pt)[#s], anchor: "center") }
  lab(330, 650, "米", size: 6.2pt)
  // 指北针
  draw.line(P(420, 570), P(420, 620), stroke: lw)
  draw.line(P(420, 570), P(410, 595), P(420, 590), P(430, 595), close: true, fill: ink, stroke: lw)
  draw.content(P(420, 560), text(size: 7.0pt)[N], anchor: "center")
})