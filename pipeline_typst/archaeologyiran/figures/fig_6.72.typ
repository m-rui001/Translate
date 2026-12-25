// =====================================================================
// 图 6.72 —— 建筑平面图（房间编号 1–15，附建筑构件图例）
// 原图：figures/fig_6.72.jpg（502×382）
// 说明：黑色粗带为土坯墙（Mud Brick Wall），网格/斜线区为灰烬炭屑、
//       泥抹面与火塘；左侧为图例，上方 2 m 比例尺与指北针。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 502
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = (paint: ink, thickness: 4.2pt)
#let thin = (paint: ink, thickness: 0.6pt)
#let dashed = (paint: rgb("#333333"), thickness: 0.6pt, dash: (4pt, 2.5pt))

// 粗墙线
#let w(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: wall)
// 矩形墙体块
#let wb(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), fill: ink, stroke: none)
// 斜线填充矩形（灰烬/炭屑）
#let ash(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#dcdcdc"), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
  let k = x1 - (y2 - y1)
  while k < x2 {
    let xa = x1 + calc.max(k - x1, 0)
    let ya = y1 + calc.max(x1 - k, 0)
    let xb = x1 + calc.min(k + (y2 - y1) - x1, x2 - x1)
    let yb = y1 + calc.min((x2 - k), (y2 - y1))
    draw.line(P(xa, ya), P(xb, yb), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
    k += 4
  }
}
// 网格填充（火塘）
#let gridfill(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#eeeeee"), stroke: thin)
  let x = x1 + 3
  while x < x2 {
    draw.line(P(x, y1), P(x, y2), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
    x += 4
  }
  let y = y1 + 3
  while y < y2 {
    draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
    y += 4
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 图例（左上） ----------------
  let lx = 6
  let ly = 12
  let items = (
    ("二次建造", "sparse"),
    ("区 的 毁坏", "destr"),
    ("界限 的 发掘", "dash"),
    ("灰烬-木炭", "灰烬"),
    ("泥砖墙", "墙"),
    ("单砖", "单"),
    ("泥灰泥", "灰泥"),
    ("火塘", "fire"),
  )
  for (i, it) in items.enumerate() {
    let y = ly + i * 21
    let (nm, kind) = it
    if kind == "dash" {
      draw.line(P(lx, y + 5), P(lx + 14, y + 5), stroke: dashed)
    } else if kind == "墙" {
      draw.rect(P(lx, y), P(lx + 14, y + 11), fill: ink, stroke: none)
    } else if kind == "单" {
      draw.rect(P(lx, y), P(lx + 14, y + 11), fill: white, stroke: thin)
    } else if kind == "灰烬" {
      ash(lx, y, lx + 14, y + 11)
    } else if kind == "灰泥" {
      draw.rect(P(lx, y), P(lx + 14, y + 11), fill: rgb("#cfcfcf"), stroke: thin)
    } else if kind == "fire" {
      gridfill(lx, y, lx + 14, y + 11)
    } else if kind == "destr" {
      draw.rect(P(lx, y), P(lx + 14, y + 11), fill: rgb("#333333"), stroke: none)
    } else {
      // sparse dotted/irregular
      draw.line(P(lx, y + 3), P(lx + 10, y + 6), P(lx + 14, y + 2), stroke: thin)
      draw.line(P(lx + 2, y + 9), P(lx + 12, y + 8), stroke: thin)
    }
    draw.content(P(lx + 18, y + 5), text(size: 8pt)[#nm], anchor: "west")
  }

  // ---------------- 比例尺与指北针 ----------------
  draw.content(P(285, 6), text(size: 7.6pt)[2 米], anchor: "center")
  draw.line(P(256, 16), P(326, 16), stroke: (paint: ink, thickness: 1.4pt))
  for k in range(0, 5) {
    draw.line(P(256 + k * 17.5, 12), P(256 + k * 17.5, 20), stroke: thin)
  }
  // 指北针（圆内黑色三角，指向左上）
  draw.circle(P(258, 65), radius: 20 * u, stroke: (paint: ink, thickness: 1pt))
  draw.line(P(240, 55), P(274, 65), P(252, 80), P(250, 66), close: true, fill: ink, stroke: none)

  // ---------------- 发掘边界虚线 ----------------
  draw.line(P(102, 70), P(162, 70), P(162, 48), P(195, 48), P(195, 70), P(300, 70), P(330, 35), P(390, 35),
    stroke: dashed)
  draw.line(P(102, 70), P(102, 302), stroke: dashed)
  draw.line(P(102, 302), P(185, 320), P(260, 330), P(330, 352), P(360, 372), stroke: dashed)
  draw.line(P(360, 372), P(400, 372), stroke: dashed)

  // ---------------- 主要墙体 ----------------
  // 左外墙及凸出墙墩
  wb(168, 110, 176, 145)
  wb(140, 148, 168, 160)
  wb(150, 138, 168, 148)
  wb(128, 172, 150, 182)
  // 中横墙（庭院/9-11 上缘）
  w(((215, 148), (388, 150)))
  // 垂直隔墙 9/10/11
  wb(236, 150, 243, 200)
  wb(298, 150, 305, 200)
  wb(334, 150, 340, 200)
  // 9-11 下缘横墙
  w(((240, 196), (388, 198)))
  // 中列竖墙（1 | 7 5 3）
  wb(236, 198, 242, 282)
  // 7/5/3 隔墙
  wb(292, 200, 297, 242)
  wb(334, 200, 340, 242)
  // 7/5/3 下缘横墙
  w(((238, 238), (388, 242)))
  // 8 与 4 下方横墙
  w(((238, 278), (388, 286)))
  // 左外墙（庭院西侧）
  wb(164, 150, 172, 300)
  wb(150, 240, 172, 262)
  wb(158, 282, 172, 300)
  // 底部横墙（8/15/4 下缘）
  w(((168, 298), (300, 300)))
  w(((330, 300), (386, 298)))
  // 右侧主竖墙
  wb(384, 62, 394, 295)
  wb(388, 295, 396, 372)
  // 右室 2 外墙
  wb(468, 150, 478, 275)
  wb(388, 196, 478, 203)
  wb(390, 268, 478, 276)
  // 12/13 分隔横墙
  wb(390, 62, 470, 72)
  wb(390, 188, 470, 198)
  wb(462, 22, 478, 300)
  // 13 上缘墙
  wb(410, 32, 470, 40)
  wb(408, 40, 416, 72)
  // 小隔断（房间 2 内）
  wb(400, 232, 430, 238)
  wb(400, 238, 406, 258)
  wb(424, 238, 430, 250)

  // ---------------- 填充构件 ----------------
  // 庭院中灰烬堆（半圆拱形）
  ash(302, 108, 342, 148)
  ash(330, 132, 355, 148)
  ash(436, 168, 466, 192)
  ash(436, 262, 466, 288)
  // 左侧墙旁灰烬
  ash(148, 150, 164, 172)
  // 房间 2 内火塘/石台
  gridfill(398, 210, 428, 224)
  // 房间 4 下方双格（单砖）
  draw.rect(P(240, 300), P(252, 310), fill: white, stroke: thin)
  draw.rect(P(252, 300), P(264, 310), fill: white, stroke: thin)

  // 门道虚线
  draw.line(P(410, 20), P(418, 66), P(470, 66), stroke: dashed)
  draw.line(P(376, 200), P(336, 242), stroke: dashed)
  draw.line(P(386, 282), P(356, 286), stroke: dashed)
  draw.line(P(400, 64), P(408, 72), stroke: thin)

  // 东侧剖面线与外缘坡线
  let east = ()
  for k in range(0, 30) {
    let y = 6 + k * 12
    let x = 482 + 5 * calc.sin(k * 0.6)
    east.push(P(x, y))
  }
  draw.line(..east, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  let east2 = ()
  for k in range(0, 30) {
    let y = 6 + k * 12
    let x = 492 + 4 * calc.sin(k * 0.5 + 0.4)
    east2.push(P(x, y))
  }
  draw.line(..east2, stroke: (paint: rgb("#777777"), thickness: 0.5pt))
  // 西侧凸出墙
  wb(100, 70, 108, 115)
  wb(106, 130, 120, 200)

  // ---------------- 房间编号与文字 ----------------
  let labs = (
    (262, 176, "9"), (318, 176, "10"), (360, 176, "11"),
    (196, 234, "1"), (265, 220, "7"), (315, 220, "5"), (360, 220, "3"),
    (250, 262, "8"), (325, 272, "4"), (345, 314, "15"),
    (420, 240, "2"), (430, 130, "12"), (438, 58, "13"), (390, 338, "14"),
    (280, 132, "庭院 院落?"),
  )
  for l in labs {
    draw.content(P(l.at(0), l.at(1)), text(size: 8pt)[#l.at(2)], anchor: "center")
  }
  let notes = (
    (10, 178, "外 的", "w"), (10, 190, "结构?", "w"),
    (392, 212, "可能", "c"), (392, 224, "门道", "c"),
    (190, 272, "砖", "c"),
    (400, 76, "可能", "c"), (562, 76, "门道", "c"),
    (388, 286, "封堵的门道", "c"),
    (300, 322, "可能 房间", "c"),
    (380, 330, "可能", "c"), (380, 342, "门道", "c"),
    (404, 216, "石", "c"), (404, 228, "Block", "c"),
    (432, 246, "平台", "c"), (432, 258, "卵石", "c"),
  )
  for n in notes {
    draw.content(P(n.at(0), n.at(1)), text(size: 6.8pt)[#n.at(2)],
      anchor: if n.at(3) == "w" { "west" } else { "center" })
  }
  // 剖面标记字母
  for p in ((412, 40, "A'"), (412, 338, "A"), (158, 242, "C"), (376, 242, "C'"), (236, 242, "B"), (378, 290, "B'"), (246, 292, "D'"), (318, 292, "D")) {
    draw.content(P(p.at(0), p.at(1)), text(size: 6.6pt)[#p.at(2)], anchor: "center")
  }
})