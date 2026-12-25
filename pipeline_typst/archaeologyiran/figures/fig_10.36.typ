// =====================================================================
// 图 10.36 —— 塔勒-马利扬（Tal-i Malyan / Anšan）高台建筑群与墓葬建筑轴测平面
// 原图：figures/fig_10.36.jpg（532×907）
// 说明：等轴测地面平面，标注三组建筑：Tomb Building（右上）、Terrace Complex I
//       （中，含 Earlier 早阶段）、Terrace Complex II（下）；建筑块以竖直排线表示，
//       房间/探方编号 1–12；外侧虚线探方网格标以罗马数字 XIV–XXXVIII 与字母 A–X；
//       右下为指北针与 0–50 m 比例尺。此处按原图布局以简化等轴测排线块重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 532
#let H = 907
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let soft = rgb("#888888")

// 点是否在多边形内
#let inside(poly, x, y) = {
  let c = false
  let n = poly.len()
  for i in range(n) {
    let p1 = poly.at(i)
    let p2 = poly.at(calc.rem(i + 1, n))
    let x1 = p1.at(0); let y1 = p1.at(1)
    let x2 = p2.at(0); let y2 = p2.at(1)
    if (y1 > y) != (y2 > y) {
      let xint = (x2 - x1) * (y - y1) / (y2 - y1) + x1
      if x < xint { c = not c }
    }
  }
  c
}
// 等轴测排线块：多边形轮廓 + 竖直平行排线
#let slab(pts, step: 4.5, th: 0.7pt, hatch: true) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), fill: white,
    stroke: (paint: ink, thickness: th))
  if hatch {
    let x0 = 1000; let x1 = 0; let y0 = 1000; let y1 = 0
    for p in pts {
      x0 = calc.min(x0, p.at(0)); x1 = calc.max(x1, p.at(0))
      y0 = calc.min(y0, p.at(1)); y1 = calc.max(y1, p.at(1))
    }
    // 逐列扫竖直排线（与多边形相交的 y 区间）
    let n = int((x1 - x0) / step)
    for i in range(n + 1) {
      let xx = x0 + i * step
      // 找该竖线与多边形交点的 y 列表
      let ys = ()
      let m = pts.len()
      for k in range(m) {
        let a = pts.at(k)
        let b = pts.at(calc.rem(k + 1, m))
        let xa = a.at(0); let ya = a.at(1)
        let xb = b.at(0); let yb = b.at(1)
        if (xa > xx) != (xb > xx) {
          let yy = ya + (yb - ya) * (xx - xa) / (xb - xa)
          ys.push(yy)
        }
      }
      // 交点两两成对
      let kk = 0
      while kk + 1 < ys.len() {
        let ya = calc.min(ys.at(kk), ys.at(kk + 1))
        let yb = calc.max(ys.at(kk), ys.at(kk + 1))
        if yb - ya > 1.5 {
          draw.line(P(xx, ya + 0.6), P(xx, yb - 0.6), stroke: (paint: ink, thickness: 0.55pt))
        }
        kk += 2
      }
    }
  }
}
// 虚线导引线
#let dash(pts, col: soft, th: 0.6pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, dash: (3pt, 2.5pt)))
}
// 罗马数字标签
#let rn(x, y, s, rot: -35deg) = {
  draw.content(P(x, y), text(size: 6.6pt, rotate(rot, reflow: true)[#s]), anchor: "center")
}
// 字母标签
#let lt(x, y, s) = {
  draw.content(P(x, y), text(size: 7.4pt, style: "italic")[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 虚线探方网格导引线 ====================
  // 上部左侧斜向虚线（罗马数字 XIV–XXV 所在）
  dash(((52, 92), (70, 160), (95, 260), (140, 290)))
  dash(((70, 80), (88, 150), (112, 245)))
  // 上部复合体下缘斜向虚线（XXVI–XXXVIII）
  dash(((120, 292), (300, 430), (470, 470)))
  dash(((145, 285), (330, 420), (490, 462)))
  // 中部与下部之间的虚线网格
  dash(((60, 470), (110, 500), (170, 560)))
  dash(((75, 455), (85, 520), (150, 610), (250, 600), (300, 575)))
  dash(((150, 610), (150, 640), (170, 690)))
  // 下部左侧的虚线探方框
  dash(((10, 790), (65, 780), (70, 820), (15, 830), (10, 790)))
  dash(((10, 830), (70, 820), (75, 860), (15, 870), (10, 830)))
  dash(((15, 870), (75, 860), (80, 900), (20, 907)))
  dash(((65, 780), (120, 770), (130, 810), (70, 820)))
  // 右侧斜向虚线（字母 H–X 所在）
  dash(((440, 495), (390, 560), (320, 610), (270, 660)))
  dash(((455, 500), (420, 560), (370, 600)))

  // ==================== Tomb Building（上部复合体） ====================
  // 主要排线块
  slab(((178, 38), (200, 42), (198, 78), (176, 74)))            // 块 1
  slab(((150, 40), (178, 38), (176, 74), (148, 72)))
  slab(((235, 40), (258, 50), (255, 60), (234, 48)))
  slab(((255, 50), (288, 58), (288, 110), (258, 105)))          // 块 2
  slab(((198, 62), (235, 70), (232, 105), (200, 100)))          // 块 3
  slab(((118, 118), (212, 112), (218, 200), (160, 212), (115, 180))) // 块 4（大墓台）
  slab(((68, 105), (110, 100), (112, 150), (70, 158)))
  slab(((115, 105), (148, 100), (150, 112), (116, 116)))
  slab(((70, 160), (110, 152), (112, 185), (75, 195)))
  slab(((215, 110), (250, 115), (248, 140), (215, 135)))
  slab(((290, 62), (320, 76), (318, 100), (288, 92)))
  slab(((300, 105), (345, 115), (340, 142), (298, 133)))
  slab(((118, 90), (150, 88), (150, 104), (118, 106)))
  slab(((212, 55), (236, 58), (235, 76), (211, 74)))
  // 块 4 内的小矩形（墓室）
  draw.rect(P(148, 160), P(166, 178), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 编号
  for (x, y, s) in ((188, 62, "1"), (272, 78, "2"), (216, 84, "3"), (160, 154, "4")) {
    draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
  }
  // Tomb Building 标注与引线
  draw.content(P(410, 72), text(size: 9pt)[墓 建筑], anchor: "center")
  draw.line(P(345, 72), P(355, 72), stroke: (paint: ink, thickness: 0.6pt))

  // ==================== 上部网格字母 A–H 与罗马数字 ====================
  for (x, y, s) in ((247, 24, "A"), (227, 30, "B"), (196, 48, "C"), (180, 50, "D"),
    (152, 47, "E"), (133, 62, "F"), (57, 88, "G"), (52, 128, "H")) {
    lt(x, y, s)
  }
  let rns1 = (("XXV", 58, 106), ("XXIV", 50, 130), ("XXIII", 41, 152), ("XXII", 39, 170),
    ("XXI", 40, 186), ("XX", 49, 206), ("XIX", 61, 224), ("XVIII", 73, 241),
    ("XVII", 84, 256), ("XVI", 101, 272), ("XV", 122, 284), ("XIV", 148, 292))
  for (s, x, y) in rns1 { rn(x, y, s) }
  let rns2 = (("XXVI", 180, 300), ("XXVII", 204, 315), ("XXVIII", 228, 330),
    ("XXIX", 252, 345), ("XXX", 276, 360), ("XXXI", 300, 375),
    ("XXXII", 324, 390), ("XXXIII", 348, 405), ("XXXIV", 372, 420),
    ("XXXV", 396, 435), ("XXXVI", 420, 450), ("XXXVII", 442, 462),
    ("XXXVIII", 466, 472))
  for (s, x, y) in rns2 { rn(x, y, s) }

  // ==================== Terrace Complex I（中部复合体） ====================
  // 台阶/坡道块
  slab(((225, 325), (250, 335), (248, 360), (222, 352)))        // 7
  slab(((212, 348), (255, 360), (252, 390), (212, 380)))        // 6
  slab(((232, 372), (280, 385), (280, 420), (238, 412)))        // 5
  slab(((245, 425), (290, 415), (295, 450), (252, 462)))        // 8
  slab(((255, 455), (292, 448), (296, 470), (260, 478)))        // 9
  slab(((165, 400), (230, 385), (245, 420), (180, 440)))
  slab(((180, 440), (245, 420), (252, 450), (190, 468)))
  // 大台阶（块 10：两段竖向排线大梯形）
  slab(((95, 490), (270, 470), (290, 560), (140, 600), (105, 580)), step: 4.0)
  slab(((120, 590), (295, 565), (300, 610), (160, 635)), step: 4.0)
  slab(((75, 500), (100, 490), (105, 520), (80, 530)))
  slab(((75, 540), (95, 535), (100, 560), (80, 568)))
  // 编号
  for (x, y, s) in ((268, 392, "5"), (250, 360, "6"), (235, 330, "7"), (268, 430, "8"),
    (280, 462, "9"), (225, 540, "10")) {
    draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
  }
  draw.content(P(142, 414), text(size: 8.2pt)[阶地 建筑群 I], anchor: "center")
  draw.content(P(350, 570), text(size: 8pt)[较早], anchor: "center")
  // 中部左侧罗马数字（XXIX–XXXVIII）
  let rns3 = (("XXIX", 64, 480), ("XXX", 72, 495), ("XXXI", 82, 510), ("XXXII", 94, 524),
    ("XXXIII", 108, 538), ("XXXIV", 122, 550), ("XXXV", 138, 562),
    ("XXXVI", 155, 574), ("XXXVII", 172, 590), ("XXXVIII", 190, 605))
  for (s, x, y) in rns3 { rn(x, y, s) }
  // 中部右侧字母 H–O 与 M–N
  for (x, y, s) in ((440, 500, "H"), (415, 516, "I"), (392, 531, "J"), (372, 548, "K"),
    (355, 562, "L"), (330, 574, "M"), (305, 590, "N"), (290, 598, "O")) {
    lt(x, y, s)
  }
  // 建筑块（C 与 "Earlier" 旁的小灰方块）
  slab(((315, 520), (350, 512), (356, 540), (322, 548)))
  slab(((300, 545), (330, 540), (334, 566), (302, 572)))
  // 中部小排线块（文字块）
  slab(((345, 565), (368, 562), (372, 592), (348, 596)))

  // ==================== Terrace Complex II（下部复合体） ====================
  slab(((120, 720), (152, 725), (150, 752), (118, 747)))
  slab(((165, 735), (200, 740), (195, 770), (160, 765)))        // 11
  slab(((150, 775), (195, 780), (190, 800), (145, 795)))        // 12
  slab(((72, 810), (150, 795), (155, 840), (80, 855)), step: 4.0)
  slab(((80, 860), (160, 845), (165, 880), (90, 890)), step: 4.0)
  slab(((160, 800), (185, 795), (190, 830), (165, 835)))
  slab(((95, 720), (118, 715), (120, 738), (96, 742)))
  draw.content(P(186, 752), text(size: 8pt)[11], anchor: "center")
  draw.content(P(135, 812), text(size: 8pt)[12], anchor: "center")
  draw.content(P(325, 705), text(size: 9pt)[阶地 建筑群 II], anchor: "center")
  // 下部罗马数字（XXVII–XXXVIII 沿左下斜线）
  let rns4 = (("XXVII", 28, 585), ("XXVIII", 34, 605), ("XXIX", 42, 625), ("XXX", 52, 645),
    ("XXXI", 62, 665), ("XXXII", 74, 685), ("XXXIII", 86, 705), ("XXXIV", 100, 725),
    ("XXXV", 116, 748), ("XXXVI", 132, 772), ("XXXVII", 150, 800), ("XXXVIII", 170, 828))
  for (s, x, y) in rns4 { rn(x, y, s) }
  // 下部右侧字母 P–X
  for (x, y, s) in ((275, 626, "P"), (260, 649, "Q"), (240, 667, "R"), (225, 690, "S"),
    (214, 706, "T"), (190, 726, "U"), (170, 752, "V"), (140, 772, "W"), (118, 796, "X")) {
    lt(x, y, s)
  }
  // 下部零散小排线块
  slab(((205, 710), (228, 715), (226, 735), (203, 730)))
  slab(((228, 690), (248, 694), (246, 718), (226, 714)))

  // ==================== 指北针与比例尺 ====================
  // 指北针（菱形箭头，左半黑右半白）
  draw.content(P(470, 650), text(size: 9pt)[N], anchor: "center")
  draw.line(close: true, P(470, 662), P(482, 700), P(470, 690), fill: black, stroke: none)
  draw.line(close: true, P(470, 662), P(458, 700), P(470, 690), fill: white,
    stroke: (paint: ink, thickness: 0.6pt))
  // 比例尺 0–50 m（黑白段）
  let bx = 355
  let bw = 31
  for i in range(5) {
    draw.rect(P(bx + i * bw, 890), P(bx + (i + 1) * bw, 897),
      fill: if calc.even(i) { black } else { white }, stroke: (paint: ink, thickness: 0.7pt))
  }
  draw.rect(P(bx, 890), P(bx + 5 * bw, 897), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  for (i, s) in ((0, "0"), (1, "10"), (2, "20"), (3, "30"), (4, "40"), (5, "50 m")).enumerate() {
    draw.content(P(bx + i * bw, 878), text(size: 7.2pt)[#s], anchor: "center")
  }
})
