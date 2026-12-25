// =====================================================================
// 图 6.33 —— 建筑群平面图：房号 1–23 与出土数字泥板/封泥/投石/几何筹码
// 原图：figures/fig_6.33.jpg（998×758）
// 说明：黑色粗实线为墙体（烧毁/坍塌墙体），圆形编号为房间号；
//       圆角灰条为数字泥板（Numerical tablets），椭圆为投石（Sling balls），
//       三角为封泥/封口（Clay sealings or jar stoppers），六边形为几何筹码；
//       右下为图例、指北针与 0–10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 758
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#555555")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: rgb("#777777"), thickness: 0.5pt)

// 厚黑墙体
#let wl(pts, th: 6.5pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: th))
#let wl2(pts, th: 9pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: th))

// 房间号圆圈
#let rno(x, y, s) = {
  draw.circle(P(x, y), radius: 16 * u, fill: white, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
}
// 数字泥板（圆角灰条）
#let tablet(x, y, s, w: 44) = {
  draw.rect(P(x - w / 2, y - 11), P(x + w / 2, y + 11), fill: gray, stroke: (paint: ink, thickness: 0.6pt), radius: 3pt)
  draw.content(P(x, y), text(size: 7pt, fill: white)[#s], anchor: "center")
}
// 投石（椭圆）
#let sling(x, y, w: 24, h: 13) = {
  let pts = ()
  for k in range(0, 21) {
    let a = k / 20 * 2 * calc.pi
    pts.push(P(x + w / 2 * calc.cos(a), y + h / 2 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: gray, stroke: (paint: ink, thickness: 0.6pt))
}
// 封泥/封口（三角形）
#let tri(x, y, s) = {
  draw.line(P(x - 14, y + 12), P(x + 14, y + 12), P(x, y - 14), close: true, fill: gray, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(x, y + 3), text(size: 6.8pt, fill: white)[#s], anchor: "center")
}
// 几何筹码（六边形）
#let hex(x, y) = {
  let pts = ()
  for k in range(0, 6) {
    let a = k * calc.pi / 3
    pts.push(P(x + 12 * calc.cos(a), y + 12 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: gray, stroke: (paint: ink, thickness: 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 外围地形线（顶部与右侧） ----------------
  draw.line(P(0, 150), P(70, 142), P(140, 130), P(250, 118), P(400, 78), P(520, 65),
    P(640, 58), P(720, 70), P(790, 100), P(860, 150), P(880, 30), stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  draw.line(P(870, 30), P(870, 195), stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  draw.line(P(22, 150), P(22, 720), P(700, 748), stroke: (paint: rgb("#444444"), thickness: 0.8pt))

  // ---------------- 外墙（粗黑） ----------------
  // 西侧弧形厚墙
  wl(((100, 150), (76, 205), (60, 270), (50, 340), (45, 400), (52, 455), (68, 505), (96, 558), (132, 610), (175, 660), (220, 705), (270, 738), (320, 752)), th: 4pt)
  // 左上斜墙
  wl(((100, 150), (140, 125), (180, 108)), th: 4pt)
  // 顶部厚墙
  wl(((190, 112), (300, 95), (420, 80), (520, 72), (610, 68), (650, 78), (700, 85), (740, 100), (770, 140), (780, 180), (760, 195), (720, 190)), th: 7.5pt)
  // 右上横墙（房 23 上方）
  wl(((690, 190), (790, 205), (850, 218), (852, 250), (820, 255), (790, 240)), th: 6.5pt)
  // 底部长墙
  wl(((320, 752), (400, 748), (500, 742), (600, 742), (700, 748)), th: 9.5pt)
  wl(((390, 650), (430, 720), (470, 760)), th: 4pt)
  wl(((590, 680), (640, 720), (700, 745)), th: 4pt)

  // ---------------- 内部隔墙 ----------------
  // 房 13/14/15 上方斜墙
  wl(((185, 165), (240, 155), (300, 160)), th: 5pt)
  wl(((300, 160), (330, 160)), th: 4.5pt)
  // 房 13 与 14 之间竖墙
  wl(((270, 195), (285, 340)), th: 7pt)
  // 房 14/15 之间
  wl(((310, 165), (325, 350)), th: 7pt)
  // 房 15/18 上方
  wl(((325, 170), (420, 175), (470, 182)), th: 5pt)
  wl(((420, 182), (425, 240)), th: 5.5pt)
  // 房 15/18 横墙（带门道）
  wl(((335, 250), (430, 240)), th: 5pt)
  wl(((480, 232), (450, 232)), th: 4.5pt)
  wl(((450, 232), (450, 255)), th: 5pt)
  // 房 18/19 竖墙
  wl(((480, 200), (485, 340)), th: 7.5pt)
  wl(((540, 180), (540, 350)), th: 7pt)
  // 房 19/20 之间
  wl(((595, 200), (600, 330)), th: 7.5pt)
  // 房 20 下方横墙
  wl(((600, 285), (700, 290)), th: 5pt)
  // 房 20/23 上横墙
  wl(((610, 195), (690, 200), (730, 215)), th: 5.5pt)
  // 房 22/23 竖墙
  wl(((770, 215), (765, 285)), th: 6.5pt)
  wl(((700, 255), (760, 260)), th: 5pt)
  // 房 17 与 21 下方长横墙
  wl(((600, 330), (680, 345), (760, 365)), th: 5pt)
  wl(((760, 365), (770, 290)), th: 5.5pt)
  wl(((690, 330), (700, 290)), th: 5pt)
  // 房 12 斜墙
  wl(((130, 300), (160, 390), (185, 455)), th: 5.5pt)
  wl(((100, 300), (185, 250)), th: 5pt)
  wl(((185, 250), (195, 330)), th: 5pt)
  wl(((150, 420), (200, 430), (200, 500)), th: 5pt)
  // 房 6 矩形（斜）
  wl(((245, 490), (330, 510), (365, 580), (340, 650), (270, 620), (230, 560)), th: 7pt)
  wl(((330, 510), (310, 560)), th: 5pt)
  // 房 4/3/2 隔墙
  wl(((470, 690), (475, 545), (490, 530)), th: 5.5pt)
  wl(((475, 560), (520, 560)), th: 5pt)
  wl(((475, 610), (520, 610)), th: 4.5pt)
  wl(((570, 600), (575, 700)), th: 5.5pt)
  wl(((570, 640), (700, 640)), th: 5pt)
  wl(((650, 600), (655, 700)), th: 5.5pt)
  wl(((570, 620), (650, 620)), th: 4.5pt)
  // 房 21 竖墙
  wl(((760, 365), (755, 420)), th: 4.5pt)
  // 房 11 小墙
  wl(((240, 350), (250, 380)), th: 4pt)

  // ---------------- 房间号 ----------------
  for (x, y, s) in (
    (690, 462, "1"), (680, 675, "2"), (608, 690, "3"), (492, 688, "4"), (390, 728, "5"),
    (292, 590, "6"), (265, 440, "7"), (390, 452, "8"), (160, 330, "9"), (205, 418, "10"),
    (268, 392, "11"), (196, 282, "12"), (240, 188, "13"), (315, 286, "14"), (380, 165, "15"),
    (570, 130, "17"), (480, 280, "18"), (578, 205, "19"), (648, 235, "20"), (675, 296, "21"),
    (773, 250, "22"), (773, 182, "23")) {
    rno(x, y, s)
  }

  // ---------------- 数字泥板 ----------------
  tablet(300, 168, "10", w: 40)
  tablet(658, 180, ">10", w: 44)
  tablet(512, 240, "1", w: 36)
  tablet(400, 318, "2", w: 36)
  tablet(482, 293, "1759", w: 46)
  tablet(748, 268, "1", w: 36)
  tablet(812, 270, ">10", w: 42)
  tablet(545, 490, "1", w: 36)
  tablet(622, 686, "1", w: 36)
  tablet(490, 720, ">100", w: 50)
  tablet(270, 485, "7", w: 40)
  tablet(268, 455, ">10", w: 42)
  tablet(128, 448, "2", w: 30)
  tablet(150, 466, "2", w: 30)
  tablet(180, 490, ">100", w: 46)
  tablet(196, 372, ">10", w: 42)
  tablet(630, 662, "10", w: 40)
  // 图例旁小样本

  // ---------------- 投石（椭圆） ----------------
  for e in ((206, 260, 18, 12), (218, 250, 14, 10), (540, 360, 0, 0)) {
    if e.at(2) > 0 {
      sling(e.at(0), e.at(1), w: e.at(2), h: e.at(3))
    }
  }
  // ---------------- 封泥/封口（三角） ----------------
  tri(405, 168, "5")
  tri(160, 332, "9")
  tri(265, 445, "7")
  tri(150, 440, "9")
  tri(630, 690, "1")
  tri(690, 725, "1")
  // ---------------- 几何筹码 ----------------
  hex(570, 235)

  // ---------------- 图例 ----------------
  // 房间号示意
  rno(788, 360, "3")
  draw.content(P(815, 360), text(size: 8pt)[房间 数量], anchor: "west")
  tablet(790, 405, "", w: 40)
  draw.content(P(815, 405), text(size: 8pt)[数字 泥板], anchor: "west")
  sling(790, 438, w: 26, h: 14)
  draw.content(P(815, 438), text(size: 8pt)[‘投石弹’], anchor: "west")
  tri(790, 472, "")
  draw.content(P(815, 470), text(size: 8pt)[泥封 或], anchor: "west")
  draw.content(P(815, 488), text(size: 8pt)[罐 stoppers], anchor: "west")
  hex(790, 520)
  draw.content(P(815, 520), text(size: 8pt)[几何 筹码], anchor: "west")

  // 指北针
  draw.line(P(935, 650), P(925, 600), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(925, 600), P(920, 625), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(925, 600), P(936, 620), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(936, 620), P(918, 635), stroke: (paint: ink, thickness: 1pt))
  draw.content(P(930, 590), text(size: 9pt)[N], anchor: "center")

  // 比例尺
  let sx = 786
  let sy = 716
  draw.line(P(838, sy - 8), P(812, sy - 22), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(852, sy - 10), text(size: 10pt)[米], anchor: "center")
  for k in range(0, 8) {
    let fc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * 25, sy), P(sx + (k + 1) * 25, sy + 12), fill: fc, stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.content(P(sx, sy - 10), text(size: 10pt)[0], anchor: "center")
  draw.content(P(sx + 200, sy - 10), text(size: 10pt)[10], anchor: "center")
})