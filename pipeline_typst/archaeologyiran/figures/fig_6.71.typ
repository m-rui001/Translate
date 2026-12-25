// =====================================================================
// 图 6.71 —— 建筑期 VC（Period VC）房址平面图
// 原图：figures/fig_6.71.jpg（562×758）
// 说明：编号 Room 1–20 为房址，Pit 20 为椭圆形灰坑；黑块为储藏罐，
//       点纹小方块/黑点为灶、石臼、儿童葬与绿松石珠；虚线为重建墙与探沟界；
//       右上为图例，左下为指北针与 0–2 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 562
#let H = 758
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wallc = rgb("#8c8c8c")
#let w4 = (paint: rgb("#333333"), thickness: 4.2pt)
#let w3 = (paint: wallc, thickness: 3.2pt)
#let ln = (paint: ink, thickness: 0.6pt)
#let dash = (paint: ink, thickness: 0.6pt, dash: (4pt, 2.5pt))
#let dash2 = (paint: ink, thickness: 0.6pt, dash: (2pt, 2pt))

// 墙体：外深内浅，形成双线墙效果
#let w(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: w4)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: w3)
}
#let wdot(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1pt, dash: (2pt, 2pt)))
#let wdash(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: dash)

// 灶（点纹半圆/扇形）
#let hearth(cx, cy, r, sx: 1, sy: 1) = {
  let pts = (P(cx, cy),)
  for k in range(0, 11) {
    let a = calc.pi * k / 10
    pts.push(P(cx + sx * r * calc.cos(a), cy + sy * r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#dedede"), stroke: ln)
  for k in range(0, 6) {
    let a = calc.pi * (0.1 + k * 0.16)
    draw.circle(P(cx + sx * r * 0.55 * calc.cos(a), cy + sy * r * 0.55 * calc.sin(a)), radius: 1.6 * u, fill: ink, stroke: none)
    draw.circle(P(cx + sx * r * 0.85 * calc.cos(a), cy + sy * r * 0.85 * calc.sin(a)), radius: 1.6 * u, fill: ink, stroke: none)
  }
}
// 储藏罐（黑色梯形）
#let vessel(cx, cy) = draw.line(P(cx - 5, cy - 7), P(cx + 5, cy - 7), P(cx + 3, cy + 7), P(cx - 3, cy + 7), close: true, fill: ink, stroke: none)
// 石臼
#let mortar(cx, cy) = {
  draw.circle(P(cx, cy), radius: 7 * u, fill: rgb("#d8d8d8"), stroke: ln)
  draw.circle(P(cx - 1, cy), radius: 2.2 * u, fill: white, stroke: ln)
}
// 编号房间
#let room(x, y, name) = {
  draw.content(P(x, y - 5), text(size: 7pt)[房间], anchor: "center")
  draw.content(P(x, y + 7), text(size: 7pt)[#name], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部塔楼 =================
  draw.rect(P(268, 14), P(410, 210), stroke: ln)
  // 顶部厚墙（斜线填充带）
  draw.line(P(270, 20), P(410, 30), P(408, 52), P(270, 46), close: true, fill: rgb("#c8c8c8"), stroke: ln)
  for k in range(0, 22) {
    draw.line(P(276 + k * 6, 22 + k * 0.2), P(280 + k * 6, 45 + k * 0.2), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
  }
  // 门道/凹口
  draw.line(P(300, 14), P(300, 0), stroke: ln)
  draw.line(P(330, 14), P(330, 0), stroke: ln)
  // Hearth D（半圆）
  hearth(270, 95, 24, sx: 1, sy: 1)
  draw.content(P(305, 112), text(size: 7pt)[火塘 D], anchor: "center")
  // 下缘虚线及剖面标记
  draw.line(P(8, 185), P(330, 185), stroke: dash)
  draw.line(P(410, 185), P(420, 185), stroke: dash)
  draw.line(P(275, 195), P(275, 205), stroke: ln)
  draw.line(P(275, 205), P(263, 198), stroke: ln)
  draw.line(P(275, 205), P(287, 198), stroke: ln)
  draw.content(P(404, 180), text(size: 7pt)[B], anchor: "center")
  draw.content(P(404, 192), text(size: 7pt)[C], anchor: "center")

  // ================= 主体房址墙体 =================
  // 西侧外墙与上部
  w(((8, 185), (8, 290)))
  w(((8, 290), (90, 290)))
  w(((90, 290), (90, 560)))
  w(((90, 560), (100, 560)))
  // Room 7 弧形外墙
  let arc7 = ()
  for k in range(0, 11) {
    let a = calc.pi / 2 + k * calc.pi / 2 / 10
    arc7.push(P(160 + 72 * calc.cos(a), 390 - 72 * calc.sin(a)))
  }
  draw.line(..arc7, stroke: w3)
  w(((90, 390), (95, 390)))
  // 纵向主墙 x=170
  w(((170, 215), (170, 610)))
  // 横向墙
  w(((170, 225), (330, 225)))
  w(((170, 385), (330, 385)))
  w(((170, 400), (240, 400)))
  w(((170, 480), (275, 480)))
  w(((170, 565), (330, 565)))
  w(((170, 645), (300, 645)))
  // 竖向隔墙
  w(((240, 225), (240, 385)))
  w(((240, 400), (240, 480)))
  w(((270, 480), (270, 565)))
  w(((330, 215), (330, 565)))
  // Room 2/3/4 外侧
  w(((330, 210), (410, 210)))
  w(((410, 210), (410, 300)))
  w(((330, 300), (410, 300)))
  w(((410, 300), (410, 565)))
  w(((240, 565), (330, 565)))
  // Room 5/6 分隔
  w(((240, 385), (330, 385)))
  w(((240, 480), (240, 565)))
  // 小走道墙
  w(((215, 400), (215, 480)))
  w(((170, 480), (170, 700)))
  w(((170, 565), (170, 645)))
  // 底部房间 17/18/19
  w(((100, 650), (170, 650)))
  w(((170, 650), (300, 650)))
  w(((100, 700), (170, 700)))
  w(((170, 700), (220, 700)))
  w(((220, 650), (220, 745)))
  w(((220, 700), (300, 700)))
  w(((300, 645), (300, 745)))
  w(((220, 745), (300, 745)))
  // 格间小墙（Room 9/11/13 下缘）
  w(((90, 645), (170, 645)))
  w(((100, 700), (100, 620)))
  w(((100, 620), (170, 620)))
  // 右侧 CDE 区
  w(((410, 480), (540, 480)))
  w(((540, 480), (540, 700)))
  w(((540, 700), (420, 700)))
  w(((410, 565), (540, 565)))
  w(((410, 565), (410, 610)))
  w(((410, 610), (540, 610)))
  w(((300, 565), (410, 565)))
  // Room 16 墙
  w(((360, 480), (360, 565)))
  w(((470, 480), (470, 565)))
  // CDE 左侧短墙
  w(((330, 480), (330, 565)))
  w(((410, 700), (410, 745)))

  // ================= 虚线：重建墙/发掘界 =================
  wdash(((240, 225), (310, 225)))
  wdash(((310, 225), (310, 170), (410, 170)))
  wdash(((410, 185), (410, 210)))
  wdash(((300, 645), (300, 565)))
  // 平台 E（虚线圆角矩形）
  draw.rect(P(350, 300), P(392, 350), stroke: dash, radius: 4pt)
  draw.content(P(371, 318), text(size: 6.5pt)[平台], anchor: "center")
  draw.content(P(371, 330), text(size: 6.5pt)[E], anchor: "center")
  // CDE 平台
  draw.rect(P(500, 515), P(540, 565), stroke: dash)
  draw.content(P(520, 534), text(size: 6.5pt)[平台], anchor: "center")
  // C/D 剖面虚线
  draw.line(P(8, 635), P(540, 635), stroke: dash)
  draw.content(P(10, 626), text(size: 6.5pt)[C], anchor: "west")
  draw.content(P(10, 644), text(size: 6.5pt)[D], anchor: "west")
  draw.content(P(330, 626), text(size: 6.5pt)[C], anchor: "center")
  draw.content(P(330, 644), text(size: 6.5pt)[D], anchor: "center")
  draw.content(P(535, 470), text(size: 7pt)[CDE], anchor: "center")

  // ================= 灶 =================
  hearth(222, 300, 20, sx: -1, sy: 1)   // Hearth A
  draw.content(P(220, 285), text(size: 7pt)[火塘 A], anchor: "center")
  hearth(100, 480, 22, sx: 1, sy: 1)    // Hearth B
  draw.content(P(108, 465), text(size: 7pt)[火塘 B], anchor: "center")
  // Hearth C（Pit 20 下方小半圆）
  hearth(390, 625, 16, sx: 1, sy: -1)
  draw.content(P(390, 648), text(size: 6.8pt)[火塘 C], anchor: "center")

  // ================= 储藏罐与特殊遗迹 =================
  vessel(205, 380)
  vessel(270, 380)
  vessel(200, 420)
  vessel(272, 415)
  vessel(190, 590)
  // 黑点：儿童葬；灰点：绿松石珠
  draw.circle(P(185, 463), radius: 3.5 * u, fill: ink, stroke: none)
  draw.circle(P(420, 560), radius: 3 * u, fill: ink, stroke: none)
  draw.circle(P(430, 590), radius: 3 * u, fill: ink, stroke: none)
  // 石臼
  mortar(150, 430)
  mortar(390, 700)
  // 门槛石（小椭圆）
  draw.line(P(150, 290), P(160, 290), P(160, 300), P(150, 300), close: true, stroke: ln)

  // ================= Pit 20 =================
  let pit = ()
  for k in range(0, 41) {
    let a = k / 40 * 2 * calc.pi
    pit.push(P(400 + 70 * calc.cos(a), 575 + 48 * calc.sin(a)))
  }
  draw.line(..pit, stroke: (paint: ink, thickness: 1.8pt))
  // 双线（下半部）
  let pit2 = ()
  for k in range(21, 41) {
    let a = (k - 20) / 20 * calc.pi
    pit2.push(P(400 + 74 * calc.cos(a), 575 + 52 * calc.sin(a)))
  }
  draw.line(..pit2, stroke: dash)
  draw.content(P(410, 575), text(size: 8pt)[坑 20], anchor: "center")
  // 室内小短墙（Pit 左缘）
  w(((378, 585), (378, 625)))

  // ================= 房址编号 =================
  let rooms = (
    (270, 272, "1"), (368, 238, "2"), (368, 356, "3"), (368, 440, "4"),
    (300, 435, "5"), (196, 445, "6"), (126, 340, "7"), (128, 560, "8"),
    (126, 682, "9"), (234, 520, "10"), (250, 682, "11"), (300, 520, "12"),
    (246, 608, "13"), (355, 500, "14"), (315, 592, "15"), (488, 520, "16"),
    (140, 725, "17"), (258, 725, "18"), (296, 675, "19"),
  )
  for r in rooms {
    room(r.at(0), r.at(1), r.at(2))
  }

  // ================= 图例 =================
  draw.rect(P(430, 10), P(555, 430), fill: white, stroke: ln)
  draw.content(P(492, 32), text(size: 11pt, weight: "bold")[时期 VC], anchor: "center")
  let ly = 58
  let step = 22.5
  // 1 Wall
  draw.line(P(440, ly + 5), P(450, ly + 5), P(450, ly + 15), P(460, ly + 15), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(440, ly + 10), P(450, ly + 10), P(450, ly + 5), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(468, ly + 7), text(size: 6.2pt)[墙], anchor: "west")
  ly += step
  // 2 Reconstructed wall
  draw.line(P(440, ly + 6), P(462, ly + 6), stroke: dash)
  draw.line(P(440, ly + 12), P(462, ly + 12), stroke: dash)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[复原墙], anchor: "west")
  ly += step
  // 3 Period VIIb.2 wall
  draw.rect(P(438, ly), P(462, ly + 12), fill: rgb("#bdbdbd"), stroke: ln)
  for k in range(0, 6) {
    draw.line(P(440 + k * 4, ly + 1), P(442 + k * 4, ly + 11), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
  }
  draw.content(P(468, ly + 7), text(size: 6.2pt)[时期 VIIb. 2 墙], anchor: "west")
  ly += step
  // 4 Bricked up
  draw.rect(P(438, ly), P(462, ly + 12), fill: rgb("#9a9a9a"), stroke: ln)
  draw.line(P(438, ly + 4), P(462, ly + 4), stroke: ln)
  draw.line(P(438, ly + 8), P(462, ly + 8), stroke: ln)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[砖砌封闭], anchor: "west")
  ly += step
  // 5 Later addition
  draw.line(P(438, ly + 6), P(462, ly + 6), stroke: ln)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[后期增建], anchor: "west")
  ly += step
  // 6 Edge of mound
  draw.line(P(438, ly + 4), P(462, ly + 4), stroke: (paint: ink, thickness: 1pt))
  draw.content(P(468, ly + 5), text(size: 6.2pt)[土丘边缘], anchor: "west")
  ly += step
  // 7 Edge of excavated area
  draw.line(P(438, ly + 4), P(462, ly + 4), stroke: (paint: ink, thickness: 1.4pt))
  draw.content(P(468, ly + 5), text(size: 6.2pt)[发掘区边缘], anchor: "west")
  ly += step
  // 8 Platform
  draw.rect(P(440, ly), P(460, ly + 12), stroke: dash)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[平台], anchor: "west")
  ly += step
  // 9 Hearth
  draw.rect(P(440, ly + 1), P(460, ly + 11), fill: rgb("#dedede"), stroke: ln)
  for k in range(0, 5) {
    draw.circle(P(444 + k * 3.5, ly + 6), radius: 1.2 * u, fill: ink, stroke: none)
  }
  draw.content(P(468, ly + 7), text(size: 6.2pt)[火塘], anchor: "west")
  ly += step
  // 10 Pit
  draw.circle(P(450, ly + 6), radius: 6 * u, stroke: ln)
  draw.line(P(446, ly + 4), P(452, ly + 8), stroke: ln)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[坑], anchor: "west")
  ly += step
  // 11 Stone mortar
  draw.circle(P(450, ly + 6), radius: 6 * u, fill: rgb("#d8d8d8"), stroke: ln)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[石臼], anchor: "west")
  ly += step
  // 12 Child burial
  draw.circle(P(450, ly + 6), radius: 3.5 * u, fill: ink, stroke: none)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[儿童葬], anchor: "west")
  ly += step
  // 13 Threshold stone
  draw.line(P(440, ly + 4), P(452, ly + 4), P(456, ly + 8), P(448, ly + 12), P(438, ly + 10), close: true, stroke: ln)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[门槛石], anchor: "west")
  ly += step
  // 14 Turquoise necklace
  draw.line(P(444, ly + 12), P(450, ly + 2), P(456, ly + 12), close: true, fill: ink, stroke: none)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[绿松石项链], anchor: "west")
  ly += step
  // 15 Storage vessel
  vessel(450, ly + 6)
  draw.content(P(468, ly + 7), text(size: 6.2pt)[储存 器皿], anchor: "west")
  ly += step
  // 16 Edge of Trenches
  draw.line(P(438, ly + 4), P(444, ly + 4), stroke: ln)
  draw.line(P(448, ly + 4), P(454, ly + 4), stroke: ln)
  draw.line(P(458, ly + 4), P(462, ly + 4), stroke: ln)
  draw.content(P(468, ly + 7), text(size: 5.6pt)[边缘 的 探沟 B, C, D, 与 CDE], anchor: "west")

  // ================= 指北针与比例尺 =================
  draw.line(P(48, 668), P(48, 720), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(48, 668), P(43, 680), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(48, 668), P(53, 680), stroke: (paint: ink, thickness: 1pt))
  draw.content(P(48, 732), text(size: 8pt)[N], anchor: "center")
  // 比例尺
  let sx = 128
  let sy = 730
  draw.line(P(sx, sy), P(sx + 130, sy), stroke: (paint: ink, thickness: 0.8pt))
  for k in range(0, 3) {
    draw.line(P(sx + k * 65, sy - 4), P(sx + k * 65, sy + 4), stroke: (paint: ink, thickness: 0.8pt))
  }
  draw.content(P(sx, sy - 14), text(size: 7pt)[0], anchor: "center")
  draw.content(P(sx + 65, sy - 14), text(size: 7pt)[1], anchor: "center")
  draw.content(P(sx + 130, sy - 14), text(size: 7pt)[2m], anchor: "center")

  // 底部坡线（发掘区界）
  draw.line(P(20, 700), P(100, 740), P(200, 752), P(330, 752), P(420, 748), P(540, 740),
    stroke: (paint: ink, thickness: 0.8pt, dash: (6pt, 3pt)))
})