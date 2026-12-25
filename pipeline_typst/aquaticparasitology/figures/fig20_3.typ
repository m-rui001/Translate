// =====================================================================
// 图 20.3 —— 鱼类体内金属离子吸收途径与棘头虫（Acanthocephalan）寄生部位
// 原图：figures/fig20_3.png（1670 × 1166 px）
//   · 上部：鱼体侧视解剖——口、鳃（Gills，红色鳃丝）、心脏（Heart）、
//     肝动脉（Hepatic artery）、肾脏（Kidney，深红卵形）、消化道（粉红
//     胃/肠回路）、血管（红为动脉，蓝为静脉）；左侧“Metal ion”三支黑箭头
//     指向口与鳃，示金属离子主要吸收门户；
//   · 下部：虚线引出的腹腔局部放大框——肝（Liver）、胆囊（Gall）、
//     脾（Spleen）、门静脉（Portal vein）、肠（Intestine），以及寄生于
//     肠腔内的橙色棘头虫（Acanthocephalan）；黑粗箭头表示金属离子在
//     器官间的转运方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1166
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(28), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(28), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 平滑闭合轮廓
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n)); let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n)); let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",)); cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, th: 3, col: black) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  draw.svg-path(..cmds, stroke: (paint: col, thickness: S(th)), fill: none)
}
// 鱼鳍（基部两点 + 尖端列 + 鳍条）
#let fin(b1, b2, tips, fill, ray_n: 10, edge: rgb("#7a5a28")) = {
  let all = (b1,) + tips + (b2,)
  poly(all, fill: fill, stroke: (paint: edge, thickness: S(2.6)))
  let bx = (b1.at(0) + b2.at(0)) / 2; let by = (b1.at(1) + b2.at(1)) / 2
  for i in range(0, tips.len()) {
    let t = tips.at(i)
    draw.line(P(bx, by), P(t.at(0), t.at(1)), stroke: (paint: edge, thickness: S(1.6)))
  }
}
#let dline(x1, y1, x2, y2, th: 2.6) = {
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let n = int(len / 22) + 1
  for i in range(0, n) {
    let t0 = i * 22 / len; let t1 = calc.min(1.0, (i * 22 + 13) / len)
    if t0 < 1 { draw.line(P(x1 + dx * t0, y1 + dy * t0), P(x1 + dx * t1, y1 + dy * t1), stroke: (paint: black, thickness: S(th))) }
  }
}
#let bmarrow(x1, y1, x2, y2, w: 10) = {
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy); let ux = dx / len; let uy = dy / len
  let bx = x2 - ux * 22; let by = y2 - uy * 22
  draw.line(P(x1, y1), P(bx, by), stroke: (paint: black, thickness: S(w)))
  let px = -uy; let py = ux
  draw.line(P(x2, y2), P(bx + px * 11, by + py * 11), P(bx - px * 11, by - py * 11), close: true, fill: black, stroke: none)
}
// 血管（平滑曲线）
#let vessel(pts, th: 9, col: rgb("#d42a2a")) = curve(pts, th: th, col: col)
// 橙色棘头虫（分节带纹）
#let worm(pts, th: 30, col: rgb("#e08a3a")) = {
  curve(pts, th: th + 5, col: rgb("#7a4a1a"))
  curve(pts, th: th, col: col)
  // 横纹
  let n = pts.len()
  for i in range(0, n - 1) {
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    for k in range(0, 4) {
      let t = k / 4.0
      let x = p1.at(0) + (p2.at(0) - p1.at(0)) * t; let y = p1.at(1) + (p2.at(1) - p1.at(1)) * t
      draw.line(P(x, y - th / 2), P(x + 3, y + th / 2), stroke: (paint: rgb("#9a5a20"), thickness: S(1.6)))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================================================
  //  上部：鱼体侧视解剖
  // ============================================================
  // 尾鳍
  fin((1520, 280), (1520, 400), ((1600, 190), (1650, 150), (1662, 230), (1648, 300), (1660, 360), (1650, 440), (1655, 510), (1600, 470), (1560, 440)),
      rgb("#c8944a"), edge: rgb("#6a4a1c"))
  // 背鳍（前后两个）
  fin((590, 130), (735, 140), ((620, 80), (660, 52), (700, 44), (735, 56), (760, 78), (780, 100), (790, 118)),
      rgb("#d8a84a"), edge: rgb("#6a4a1c"))
  fin((940, 125), (1090, 125), ((970, 96), (1010, 74), (1050, 68), (1090, 78), (1120, 92), (1150, 108), (1170, 120)),
      rgb("#d8a84a"), edge: rgb("#6a4a1c"))
  // 臀鳍
  fin((1040, 480), (1210, 470), ((1080, 508), (1120, 528), (1160, 540), (1200, 544), (1235, 530), (1255, 510), (1265, 492)),
      rgb("#d8a84a"), edge: rgb("#6a4a1c"))
  // 腹鳍
  fin((600, 500), (680, 520), ((630, 545), (660, 565), (700, 570), (730, 560), (750, 545)),
      rgb("#d8a84a"), edge: rgb("#6a4a1c"))
  // 胸鳍
  fin((520, 400), (590, 430), ((545, 445), (575, 462), (610, 468), (640, 460), (655, 445)),
      rgb("#d8a84a"), edge: rgb("#6a4a1c"))

  // 鱼体（含头部）
  let body = (
    (155, 250), (175, 215), (215, 190), (275, 170), (350, 150), (440, 135), (540, 122), (650, 115),
    (760, 115), (880, 120), (1000, 128), (1120, 140), (1240, 158), (1350, 180), (1440, 208), (1510, 238),
    (1550, 262), (1550, 400), (1510, 425), (1440, 448), (1350, 468), (1250, 482), (1140, 488), (1020, 488),
    (900, 482), (780, 470), (680, 455), (600, 445), (530, 440), (470, 445), (410, 460), (350, 468),
    (285, 462), (225, 445), (180, 415), (155, 380), (148, 330), (148, 285),
  )
  shape(body, fill: rgb("#c9c2b6"), stroke: (paint: rgb("#4a4034"), thickness: S(4)))
  // 背部橄榄黄带
  shape(((170, 240), (240, 185), (360, 150), (500, 130), (660, 118), (820, 118), (980, 128), (1140, 145), (1300, 170), (1440, 210), (1540, 250),
         (1520, 262), (1420, 224), (1280, 192), (1120, 172), (960, 160), (800, 152), (660, 154), (520, 162), (390, 178), (280, 198), (210, 222), (180, 250)),
        fill: rgb("#9d8a54"), stroke: none)
  // 腹部银白
  shape(((190, 390), (270, 440), (380, 458), (500, 448), (650, 462), (820, 476), (1000, 484), (1200, 480), (1400, 455), (1530, 410),
         (1520, 425), (1400, 452), (1200, 476), (1000, 478), (820, 466), (650, 448), (500, 436), (380, 444), (270, 426), (200, 390)),
        fill: rgb("#e6e1d6"), stroke: none)
  // 体侧黑斑
  for s in ((330, 200, 4), (420, 180, 5), (480, 210, 4), (540, 175, 5), (610, 200, 4), (680, 180, 4), (750, 210, 5),
            (830, 190, 4), (900, 215, 4), (980, 195, 5), (1060, 215, 4), (1140, 200, 4), (1220, 225, 5), (1300, 210, 4),
            (1380, 235, 4), (1450, 230, 4), (1010, 250, 4), (660, 150, 4), (1260, 250, 4), (1140, 290, 4), (520, 240, 4),
            (820, 270, 4), (980, 340, 4), (1220, 330, 4), (1360, 310, 4), (740, 330, 4), (1100, 360, 4)) {
    draw.circle(P(s.at(0), s.at(1)), radius: S(s.at(2)), fill: rgb("#3a342a"), stroke: none)
  }

  // 鳃（红色鳃弓与鳃丝）
  draw.circle(P(355, 330), radius: (S(40), S(78)), fill: rgb("#c04a4a"), stroke: (paint: rgb("#6a2020"), thickness: S(3)))
  for i in range(0, 7) {
    let yy = 270 + i * 20
    curve(((340 + i * 2, yy), (360, yy + 8), (378, yy + 2)), th: 3.4, col: rgb("#f0a0a0"))
  }
  draw.circle(P(286, 247), radius: S(26), fill: rgb("#e8e2d0"), stroke: (paint: rgb("#2a241c"), thickness: S(4)))
  draw.circle(P(288, 247), radius: S(13), fill: rgb("#1a1612"), stroke: none)
  draw.circle(P(282, 242), radius: S(4), fill: white, stroke: none)
  // 口（下颌）
  curve(((160, 300), (220, 320), (290, 345), (350, 360)), th: 4, col: rgb("#4a4034"))
  curve(((160, 300), (210, 332), (280, 356), (340, 372)), th: 3, col: rgb("#4a4034"))

  // 血管：红（动脉）
  vessel(((380, 330), (480, 300), (620, 285), (780, 280), (950, 278), (1120, 282), (1280, 300)), th: 9, col: rgb("#d42a2a"))
  // 肝动脉分支
  vessel(((700, 285), (760, 250), (850, 235)), th: 8, col: rgb("#d42a2a"))
  // 入鳃动脉
  vessel(((360, 300), (420, 320), (470, 350), (520, 380)), th: 8, col: rgb("#d42a2a"))
  // 背主动脉向后分支到肾
  vessel(((950, 278), (980, 300), (1040, 320)), th: 7, col: rgb("#d42a2a"))
  // 肾血管
  vessel(((880, 340), (960, 340), (1080, 360), (1220, 360)), th: 7, col: rgb("#d42a2a"))
  // 蓝静脉：鳃→心脏
  vessel(((410, 330), (450, 370), (480, 400), (510, 420)), th: 8, col: rgb("#3a8ac4"))
  vessel(((400, 360), (440, 400), (500, 440), (600, 450), (720, 440), (820, 420), (900, 400), (1000, 360)), th: 7, col: rgb("#3a8ac4"))
  // 肾脏（深红卵形）
  draw.circle(P(920, 267), radius: (S(86), S(26)), fill: rgb("#8a3a3a"), stroke: (paint: rgb("#4a1a1a"), thickness: S(3)))
  T(930, 267, [肾脏], size: S(28), fill: white)
  // 肠道（粉红回路）
  curve(((455, 400), (500, 370), (570, 360), (640, 380), (700, 420), (780, 430), (860, 420), (930, 440), (1000, 460), (1080, 460), (1150, 440)), th: 22, col: rgb("#e8a0a0"))
  curve(((640, 420), (680, 460), (760, 470), (840, 462), (920, 466), (980, 470)), th: 16, col: rgb("#e8a0a0"))
  // 心脏
  draw.circle(P(390, 490), radius: S(30), fill: rgb("#b03a3a"), stroke: (paint: rgb("#5a1a1a"), thickness: S(3)))
  // 棘头虫（肠内橙色虫体）
  worm(((1020, 440), (1060, 448), (1110, 444), (1160, 430)), th: 22)
  // 标注
  T(22, 345, [金属], size: S(32), anchor: "west", weight: "bold"); T(22, 372, [离子], size: S(32), anchor: "west", weight: "bold")
  for y in (338, 362, 386) {
    draw.line(P(98, y), P(140, y), stroke: (paint: black, thickness: S(4)))
    draw.line(P(152, y), P(132, y - 7), P(132, y + 7), close: true, fill: black, stroke: none)
  }
  T(365, 350, [鳃], size: S(28), fill: white)
  T(390, 560, [心脏], size: S(24), fill: black)
  T(830, 225, [肝动脉], size: S(28))
  // 鱼体内黑箭头（金属离子转运）
  bmarrow(450, 248, 510, 248, w: 9)
  bmarrow(560, 300, 610, 340, w: 9)
  bmarrow(820, 360, 850, 400, w: 9)

  // 局部放大提示虚线
  dline(580, 610, 258, 646)
  dline(1205, 615, 1427, 646)

  // ============================================================
  //  下部：腹腔局部放大框
  // ============================================================
  draw.rect(P(258, 646), P(1427, 1161), fill: white, stroke: (paint: black, thickness: S(3.4)))
  // 胃盲囊（左上粉红大叶）
  shape(((275, 760), (300, 700), (380, 680), (460, 700), (520, 730), (540, 760), (500, 790), (420, 800), (340, 790), (290, 780)),
        fill: rgb("#e8a4a4"), stroke: (paint: rgb("#8a4a4a"), thickness: S(3)))
  // 肠管回路（粉红）
  curve(((540, 760), (620, 730), (720, 735), (820, 760), (930, 800), (1040, 830), (1150, 850), (1240, 860)), th: 40, col: rgb("#e8a0a0"))
  curve(((1240, 860), (1320, 850), (1370, 880), (1350, 905), (1280, 905)), th: 28, col: rgb("#e8a0a0"))
  curve(((1150, 870), (1120, 930), (1060, 960), (980, 960), (890, 950), (830, 970), (800, 1030), (820, 1090), (880, 1120), (960, 1110), (1030, 1070), (1050, 1010), (1090, 960), (1150, 930)), th: 34, col: rgb("#e8a0a0"))
  // 肠腔白色带纹（肠壁皱襞）
  for i in range(0, 9) {
    draw.line(P(842 + i * 14, 1040 + i * 2), P(848 + i * 14, 1080 + i * 2), stroke: (paint: rgb("#c07a7a"), thickness: S(2)))
  }
  // 肝（棕红大叶）
  shape(((525, 762), (560, 735), (610, 742), (650, 780), (660, 840), (640, 885), (600, 895), (560, 880), (530, 840), (520, 795)),
        fill: rgb("#a85a2a"), stroke: (paint: rgb("#5a2a10"), thickness: S(3)))
  T(540, 820, [肝脏], size: S(26), fill: white)
  // 胆囊（绿色）
  draw.circle(P(660, 830), radius: (S(22), S(34)), fill: rgb("#a8c86a"), stroke: (paint: rgb("#4a6a20"), thickness: S(3)))
  T(682, 836, [胆囊], size: S(21))
  // 脾（深红长条）
  draw.circle(P(880, 830), radius: (S(70), S(34)), fill: rgb("#b84a4a"), stroke: (paint: rgb("#6a2020"), thickness: S(3)))
  T(865, 878, [脾脏], size: S(28))
  // 血管：红色肝动脉分支
  vessel(((575, 648), (585, 700), (600, 740)), th: 12, col: rgb("#d42a2a"))
  vessel(((860, 648), (900, 700), (950, 740), (1000, 760)), th: 12, col: rgb("#d42a2a"))
  // 门静脉（蓝色，沿肠管）
  vessel(((520, 740), (560, 795), (640, 840), (760, 860), (860, 858), (980, 840), (1100, 860), (1230, 870), (1360, 880)), th: 12, col: rgb("#3a8ac4"))
  T(1298, 818, [门静脉], size: S(26), fill: black)
  // 棘头虫（橙色，肠腔内）
  worm(((900, 950), (960, 960), (1020, 975), (1070, 990), (1100, 1010)), th: 38)
  T(890, 1095, [肠], size: S(28))
  // 放大框内黑粗箭头（金属离子/血液转运）
  bmarrow(600, 672, 618, 728, w: 12)
  bmarrow(530, 872, 480, 872, w: 12)
  bmarrow(770, 868, 820, 868, w: 12)
  T(960, 1034, [棘头虫], size: S(24), fill: black)
  bmarrow(1145, 870, 1100, 870, w: 12)
  bmarrow(1040, 960, 1000, 995, w: 10)
  bmarrow(1100, 945, 1065, 980, w: 10)
  bmarrow(940, 1110, 980, 1078, w: 10)
  bmarrow(730, 840, 700, 800, w: 10)
  bmarrow(700, 860, 660, 880, w: 10)
})
