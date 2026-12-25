// 图 24.4　图版 VIII：瓦托姆拉皮塔陶器纹饰（原图 948×1289 px）
// 语义：19 组陶片线图与纹饰展开图：上部 1–11 为口沿/器底残片及彩绘带，
// 中部 12–14 与 16 为拍印/刻划几何纹饰展开，15 为同心螺线与射线纹，底部 17–19 为带状纹饰。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 12.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.0pt, lang: "zh", region: "cn")

#let W = 948
#let H = 1289
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let ink = rgb(22, 22, 22)
#let paper = rgb(249, 249, 247)
#let st = (paint: ink, thickness: 0.65pt)
#let thin = (paint: ink, thickness: 0.45pt)
#let bold = (paint: ink, thickness: 2.2pt)

// 水平锯齿折线
#let zig(x0, x1, y, amp: 8, n: 14, th: thin) = {
  let pts = ()
  for i in range(n * 2 + 1) {
    let x = x0 + (x1 - x0) * i / (n * 2)
    let yy = y + (if calc.rem(i, 2) == 0 { -amp } else { amp })
    pts.push(P(x, yy))
  }
  draw.line(..pts, stroke: th)
}

// 矩形/梯形陶片轮廓
#let slab(pts, fill: paper) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: st)

// 单穿孔圆点
#let dot(x, y, r: 1.8) = draw.circle(P(x, y), radius: r * u, fill: none, stroke: thin)

// 扇贝/波浪带
#let scallops(x0, x1, y, r: 9, th: thin) = {
  let n = int((x1 - x0) / (r * 2))
  for k in range(n) {
    let cx = x0 + r + k * r * 2
    draw.line(
      ..range(0, 13).map(i => {
        let a = 180deg + i * 15deg
        P(cx + r * calc.cos(a), y + r * calc.sin(a) * 0.75)
      }),
      stroke: th,
    )
  }
}

// 水平波浪线
#let waveline(x0, x1, y, amp: 3, period: 18, th: thin) = {
  let pts = ()
  for i in range(41) {
    let x = x0 + (x1 - x0) * i / 40
    pts.push(P(x, y + amp * calc.sin((x - x0) * 360deg / period)))
  }
  draw.line(..pts, stroke: th)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)

  // ================= 上部：1–11 陶片与口沿残片 =================
  // 1 大型口沿/器底残片：黑色弧带 + 右侧斜线网纹
  draw.line(P(208, 18), P(690, 22), P(688, 32), P(600, 78), P(520, 122), P(430, 130),
    P(400, 128), P(300, 70), P(230, 30), close: true, stroke: st)
  // 右侧网纹填充区
  draw.line(P(430, 32), P(640, 32), P(600, 78), P(520, 122), P(430, 130), close: true, stroke: thin)
  for k in range(0, 22) {
    let y = 34 + k * 4.6
    draw.line(P(432 + k * 4, y), P(620 - k * 3, y - 4), stroke: (paint: ink, thickness: 0.4pt))
  }
  for k in range(0, 14) {
    let x = 440 + k * 13
    draw.line(P(x, 32), P(x + 18, 125 - k * 3), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 黑色斜带（粗笔）
  draw.line(P(215, 24), P(300, 85), P(365, 128), P(412, 135), stroke: (paint: ink, thickness: 9pt))
  draw.content(P(255, 132), text(size: 5.2pt)[1], anchor: "center")

  // 2 口沿残片：窄纹饰带 + 黑斜带
  draw.line(P(75, 182), P(355, 185), P(355, 292), stroke: st)
  draw.line(P(82, 194), P(350, 196), stroke: thin)
  for k in range(0, 34) {
    draw.line(P(88 + k * 7.6, 186), P(94 + k * 7.6, 194), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.line(P(80, 190), P(200, 260), P(250, 292), stroke: (paint: ink, thickness: 7pt))
  draw.content(P(338, 240), text(size: 5.2pt)[2], anchor: "center")

  // 3 口沿残片
  draw.line(P(468, 185), P(652, 188), P(652, 290), stroke: st)
  draw.line(P(472, 196), P(648, 198), stroke: thin)
  for k in range(0, 24) {
    draw.line(P(478 + k * 7.2, 188), P(484 + k * 7.2, 197), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.line(P(478, 188), P(512, 250), P(520, 292), stroke: (paint: ink, thickness: 6pt))
  draw.content(P(625, 240), text(size: 5.2pt)[3], anchor: "center")

  // 4 窄口沿残片
  draw.line(P(710, 190), P(872, 192), P(872, 285), stroke: st)
  draw.line(P(714, 204), P(870, 205), stroke: thin)
  for k in range(0, 20) {
    draw.line(P(718 + k * 7.6, 194), P(724 + k * 7.6, 203), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.line(P(716, 196), P(736, 250), P(750, 280), stroke: (paint: ink, thickness: 4pt))
  draw.content(P(852, 240), text(size: 5.2pt)[4], anchor: "center")

  // 5 大残片
  draw.line(P(45, 320), P(355, 330), P(355, 430), stroke: st)
  draw.line(P(48, 332), P(352, 340), stroke: thin)
  draw.line(P(50, 325), P(98, 380), P(108, 405), stroke: (paint: ink, thickness: 7pt))
  draw.content(P(335, 392), text(size: 5.2pt)[5], anchor: "center")

  // 6 口沿残片
  draw.line(P(430, 342), P(650, 345), P(650, 435), stroke: st)
  draw.line(P(432, 354), P(648, 356), stroke: thin)
  for k in range(0, 29) {
    draw.line(P(438 + k * 7.2, 344), P(444 + k * 7.2, 354), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.line(P(435, 350), P(495, 400), P(540, 420), stroke: (paint: ink, thickness: 5.5pt))
  draw.content(P(625, 398), text(size: 5.2pt)[6], anchor: "center")

  // 7 口沿残片（含交叉纹带）
  draw.line(P(752, 316), P(905, 318), P(905, 432), stroke: st)
  draw.line(P(756, 328), P(902, 330), stroke: thin)
  for k in range(0, 18) {
    draw.line(P(760 + k * 8, 320), P(766 + k * 8, 330), stroke: (paint: ink, thickness: 0.35pt))
  }
  for k in range(0, 17) {
    draw.line(P(762 + k * 8, 330), P(768 + k * 8, 320), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.line(P(755, 318), P(775, 350), P(790, 362), stroke: (paint: ink, thickness: 4.5pt))
  draw.content(P(860, 345), text(size: 5.2pt)[7], anchor: "center")

  // 8 残片：左折角黑带 + 虚线
  draw.line(P(50, 425), P(180, 442), P(180, 560), stroke: st)
  draw.line(P(52, 470), P(140, 462), stroke: (paint: ink, thickness: 7pt))
  draw.line(P(60, 452), P(150, 470), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(180, 458), P(420, 452), stroke: (paint: ink, thickness: 0.5pt, dash: (4pt, 2pt)))
  draw.content(P(335, 522), text(size: 5.2pt)[8], anchor: "center")

  // 9 斜向残片
  draw.line(P(470, 465), P(500, 500), P(640, 510), P(640, 545), P(522, 530), stroke: st)
  draw.line(P(470, 472), P(510, 505), P(635, 520), stroke: (paint: ink, thickness: 6pt))
  draw.line(P(505, 492), P(530, 482), stroke: (paint: ink, thickness: 2pt))
  draw.content(P(625, 485), text(size: 5.2pt)[9], anchor: "center")

  // 10 小残片
  draw.line(P(752, 355), P(790, 368), P(800, 430), stroke: st)
  draw.line(P(755, 360), P(792, 400), stroke: (paint: ink, thickness: 3pt))
  draw.content(P(850, 415), text(size: 5.2pt)[10], anchor: "center")

  // 11 三角形残片：刺状短线 + 点描
  draw.line(P(725, 470), P(875, 475), P(878, 570), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 2pt)))
  draw.line(P(725, 470), P(745, 548), P(760, 568), stroke: (paint: ink, thickness: 4pt))
  for k in range(0, 12) {
    let x = 748 + k * 11
    draw.line(P(x, 472), P(x + 5, 488), P(x + 2, 482), stroke: thin)
    for j in range(0, 5) {
      let yy = 492 + j * 3 + k * 0.5
      draw.circle(P(x + 2 + j * 0.8, yy), radius: 0.4 * u, fill: ink, stroke: none)
    }
  }
  draw.content(P(855, 505), text(size: 5.2pt)[11], anchor: "center")

  // ================= 中部：12–14 纹饰展开 =================
  // 12 矩形陶片：密集折线/T 形拍印
  slab(((48, 588), (330, 590), (322, 838), (52, 840)))
  let y = 604
  while y < 835 {
    zig(56, 320, y, amp: 10, n: 9)
    y += 20
  }
  for k in range(0, 13) {
    let x = 70 + k * 19
    draw.line(P(x, 596), P(x, 832), stroke: (paint: ink, thickness: 0.35pt))
    draw.line(P(x + 6, 600), P(x + 6, 828), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.content(P(67, 822), text(size: 5.2pt)[12], anchor: "center")

  // 13 梯形陶片：回纹/曲尺纹
  slab(((342, 600), (455, 588), (560, 600), (556, 815), (520, 828), (360, 828), (340, 815)))
  for k in range(0, 5) {
    let yy = 620 + k * 40
    let pts = ()
    for i in range(13) {
      let xx = 350 + i * 16
      let dy = if calc.rem(i, 4) == 0 { -16 } else if calc.rem(i, 4) == 1 { 0 } else if calc.rem(i, 4) == 2 { 14 } else { 0 }
      pts.push(P(xx, yy + dy))
    }
    draw.line(..pts, stroke: thin)
  }
  scallops(350, 552, 606, r: 12, th: thin)
  scallops(360, 540, 822, r: 12, th: thin)
  draw.content(P(356, 814), text(size: 5.2pt)[13], anchor: "center")

  // 14 梯形陶片：环带 + 波浪/双环带
  slab(((602, 600), (750, 590), (858, 602), (860, 800), (840, 822), (620, 822), (602, 800)))
  waveline(610, 850, 610, amp: 4, period: 24)
  waveline(610, 850, 622, amp: 4, period: 24)
  // 双环带
  for k in range(0, 11) {
    let cx = 630 + k * 20
    draw.line(
      ..range(0, 15).map(i => {
        let a = 90deg + i * 24deg
        P(cx + 9 * calc.cos(a), 648 + 10 * calc.sin(a))
      }),
      stroke: thin,
    )
  }
  waveline(610, 850, 690, amp: 6, period: 18)
  waveline(610, 850, 710, amp: 6, period: 18)
  // 竖 S 形波纹带
  for k in range(0, 10) {
    let cx = 632 + k * 22
    draw.line(P(cx, 715), P(cx + 8, 735), P(cx - 4, 755), P(cx + 8, 780), stroke: thin)
  }
  for k in range(0, 11) {
    let cx = 630 + k * 20
    draw.line(
      ..range(0, 15).map(i => {
        let a = 90deg + i * 24deg
        P(cx + 9 * calc.cos(a), 800 + 9 * calc.sin(a))
      }),
      stroke: thin,
    )
  }
  waveline(610, 850, 675, amp: 3, period: 26)
  waveline(610, 850, 765, amp: 3, period: 26)
  draw.content(P(610, 814), text(size: 5.2pt)[14], anchor: "center")

  // ================= 下部：15–16 =================
  // 15 圆形螺线与放射纹陶片
  slab(((80, 880), (390, 875), (395, 1085), (300, 1128), (110, 1125), (75, 1060)))
  // 圆心与螺线
  for k in range(1, 6) {
    let r = k * 13
    draw.line(
      ..range(0, 29).map(i => {
        let a = i * 12.5deg + k * 0.6deg
        P(250 + r * calc.cos(a), 1015 + r * calc.sin(a))
      }),
      close: true, stroke: thin,
    )
  }
  // 外圈同心弧
  for k in range(0, 4) {
    let r = 78 + k * 12
    draw.line(
      ..range(0, 26).map(i => {
        let a = -80deg + i * 10deg
        P(250 + r * calc.cos(a), 1015 + r * calc.sin(a) * 0.85)
      }),
      stroke: thin,
    )
  }
  // 放射状短线
  for k in range(0, 28) {
    let a = -80deg + k * 9deg
    let r0 = 80
    let r1 = 108
    draw.line(P(250 + r0 * calc.cos(a), 1015 + r0 * calc.sin(a) * 0.85), P(250 + r1 * calc.cos(a), 1015 + r1 * calc.sin(a) * 0.85), stroke: thin)
  }
  // 左上/右上叶状弧带
  for k in range(0, 3) {
    draw.line(P(100 + k * 12, 915), P(190, 890 + k * 8), P(260, 910 + k * 8), stroke: thin)
    draw.line(P(280, 900 + k * 8), P(340, 920 + k * 8), P(375, 980 + k * 8), stroke: thin)
  }
  // 内部小三角填充
  for (x, y) in ((150, 980), (170, 1010), (120, 1040), (200, 1050), (320, 1040), (340, 1000), (330, 1070)) {
    draw.line(P(x, y), P(x + 12, y + 4), P(x + 4, y + 14), close: true, stroke: thin)
  }
  draw.content(P(75, 1108), text(size: 5.2pt)[15], anchor: "center")

  // 16 矩形陶片：斜向回纹
  slab(((528, 862), (850, 868), (840, 1118), (532, 1122)))
  for k in range(0, 8) {
    let x0 = 540 + k * 34
    let x1 = calc.min(828, x0 + 265)
    let y1 = 880 + (x1 - x0) * 0.85
    if y1 > 1114 {
      let xb = x0 + (1114 - 880) / 0.85
      draw.line(P(x0, 880), P(xb, 1114), stroke: thin)
    } else {
      draw.line(P(x0, 880), P(x1, y1), stroke: thin)
    }
  }
  for k in range(0, 8) {
    let yy = 890 + k * 30
    zig(540, 835, yy, amp: 11, n: 17)
  }
  draw.content(P(520, 1100), text(size: 5.2pt)[16], anchor: "center")

  // ================= 底部：17–19 带状纹饰 =================
  // 17 扇贝-圆点带
  slab(((58, 1178), (350, 1178), (350, 1252), (60, 1252)))
  scallops(62, 345, 1192, r: 20, th: thin)
  for k in range(0, 28) {
    let x = 75 + k * 9.6
    draw.line(P(x, 1210), P(x + 4, 1228), stroke: thin)
    draw.circle(P(x + 7, 1222 - (if calc.rem(k, 3) == 0 { 8 } else { 0 })), radius: 2.5 * u, stroke: thin)
  }
  draw.line(P(62, 1240), P(348, 1240), stroke: thin)
  draw.content(P(85, 1236), text(size: 5.2pt)[17], anchor: "center")

  // 19 两窄片：三角纹带
  slab(((360, 1150), (390, 1150), (388, 1250), (362, 1250)), fill: paper)
  slab(((405, 1148), (500, 1145), (502, 1248), (408, 1252)))
  draw.line(P(362, 1152), P(390, 1152), stroke: st)
  for k in range(0, 10) {
    let x = 408 + k * 9
    draw.line(P(x, 1150), P(x + 4.5, 1166), P(x + 9, 1150), stroke: thin)
    draw.line(P(x, 1172), P(x + 4.5, 1188), P(x + 9, 1172), stroke: thin)
  }
  for k in range(0, 9) {
    let x = 412 + k * 9.5
    draw.line(P(x, 1200), P(x + 4.7, 1220), P(x + 9.4, 1200), stroke: thin)
    draw.line(P(x, 1228), P(x + 4.7, 1246), P(x + 9.4, 1228), stroke: thin)
  }
  // 黑色锯齿边
  draw.line(P(390, 1155), P(405, 1155), P(392, 1180), P(406, 1210), P(390, 1246), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(496, 1150), P(506, 1170), P(498, 1200), P(505, 1230), P(498, 1250), stroke: (paint: ink, thickness: 4pt))
  draw.content(P(360, 1240), text(size: 5.2pt)[19], anchor: "center")

  // 18 扇贝-波浪带
  slab(((590, 1146), (865, 1150), (868, 1248), (592, 1245)))
  scallops(600, 860, 1164, r: 16, th: thin)
  for k in range(0, 20) {
    draw.line(P(610 + k * 13, 1158), P(618 + k * 13, 1168), stroke: thin)
  }
  for yy in (1195, 1210, 1228) {
    waveline(600, 862, yy, amp: 3.5, period: 22)
  }
  draw.content(P(592, 1240), text(size: 5.2pt)[18], anchor: "center")
})
