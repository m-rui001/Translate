// =====================================================================
// 图 5.7  吸虫（Trematoda）生活史各期形态与解剖六联图（a–f）
// 原图 1670 x 2326 px；坐标沿用原图像素（左上原点，y 向下）。
// a：胞蚴/雷蚴→尾蚴发育系列 + 成虫外观与内部解剖（口吸盘、肠、生殖孔、
//    腹吸盘、子宫、睾丸、卵巢、卵黄腺、排泄孔等）。
// b：尾蚴/囊蚴形成阶段（4 个小图）。
// c：纤毛幼虫（毛蚴）发育 3 期 + 毛蚴内部构造（顶腺、侧腺、神经团、
//    焰细胞、排泄管、生发细胞、排泄孔、纤毛）。
// d：雷蚴（Echinoparyphium aconiatum）与胞蚴（Cotylurus sp.）照片及结构图。
// e：尾蚴形态 6 型 + 尾蚴内部解剖（穿刺腺、腹吸盘、排泄囊、尾、尾鳍褶）。
// f：囊蚴形成 3 期 + 后囊蚴（metacercaria）囊内构造（口吸盘、囊壁、腹吸盘）。
// 全部为手写 CeTZ 矢量，照片部分以灰阶/色带矢量近似示意。
// =====================================================================
#set page(width: 15cm, height: 20.8922cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 2326
#let u = 15cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 6.6pt, fill: black, anchor: "center", ang: 0deg, bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" },
    rotate(ang, reflow: true, body)), anchor: anchor)
#let circ(cx, cy, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(cx, cy), radius: r * u, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, sw: 1pt, ang: 0deg) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), angle: ang, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let smooth(pts, closed: true, n: 10) = {
  let m = pts.len()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  let out = ()
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: none, sw: 1pt, n: 10) = {
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
    stroke: if stroke == none { none } else { sw + stroke })
}
#let curve(pts, stroke: 1pt, n: 10) = {
  let s = smooth(pts, closed: false, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}
// 面板外框（青色圆角框）
#let panelBox(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1), radius: 4pt, fill: none, stroke: rgb("#6ea4ae"), sw: 1.8pt)
// 黑色指示箭头（自 (ax,ay) 指向 (hx,hy)）
#let arw(ax, ay, hx, hy, sw: 2.4pt) = draw.line(
  P(ax, ay), P(hx, hy), stroke: (paint: rgb("#1a1a1a"), thickness: sw),
  mark: (end: "stealth", fill: rgb("#1a1a1a"), scale: 1.35))
// 蓝色幼体底色与描边
#let blue = rgb("#bfe1e8")
#let blueDark = rgb("#1f5c68")
#let organ = rgb("#2a8093")
#let organLight = rgb("#5aa7b5")
// 蓝色虫体内的深青色细胞团（固定分布）
#let cellCluster(cx, cy, rx, ry, n: 16, seed: 1, rmin: 3.0, rmax: 7.0) = {
  for i in range(n) {
    let a = i * 2.39996 + seed * 0.7
    let rr = calc.sqrt(calc.rem(i * 37 + seed * 11, 100) / 100)
    let px = cx + rx * rr * calc.cos(a) * 0.92
    let py = cy + ry * rr * calc.sin(a) * 0.92
    let r = rmin + (rmax - rmin) * calc.rem(i * 53 + seed * 7, 10) / 10
    circ(px, py, r, fill: organ, stroke: rgb("#1b5a6a"), sw: 0.8pt)
  }
}
// 蓝色圆/椭圆小体
#let blueOval(cx, cy, rx, ry, ang: 0deg, col: organ) = ell(cx, cy, rx, ry,
  fill: col, stroke: rgb("#1b5a6a"), sw: 1.2pt, ang: ang)
// 吸盘（淡黄白，放射状肌纹）
#let sucker(cx, cy, r, fill: rgb("#f6f1d8")) = {
  circ(cx, cy, r, fill: fill, stroke: rgb("#3a2f14"), sw: 2pt)
  for k in range(14) {
    let a = k * 2 * calc.pi / 14
    draw.line(P(cx + r * 0.3 * calc.cos(a), cy + r * 0.3 * calc.sin(a)),
              P(cx + r * 0.88 * calc.cos(a), cy + r * 0.88 * calc.sin(a)),
              stroke: (paint: rgb("#5a4a24"), thickness: 1.1pt))
  }
  circ(cx, cy, r * 0.24, fill: rgb("#6a5a38"), stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ==================================================================
  // 面板 a：生活史幼体 + 成虫外观 + 成虫解剖
  // ==================================================================
  panelBox(8, 8, 982, 1058)
  T(20, 40, [a], size: 14pt, bold: true)

  // ---- 顶部第 1 图：胞蚴（含胚胎） ----
  blob(((66, 60), (86, 38), (116, 34), (146, 52), (168, 96), (190, 152), (206, 212),
        (200, 250), (176, 272), (146, 280), (112, 266), (82, 232), (62, 190), (50, 148),
        (48, 108), (54, 80)), fill: blue, stroke: blueDark, sw: 2pt)
  // 顶端开口
  circ(104, 44, 11, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.6pt)
  // 内部浅色带
  curve(((72, 90), (84, 150), (96, 210), (130, 255)), stroke: (paint: rgb("#d9f0f4"), thickness: 8pt))
  // 中央大胚胎（放射纹球）
  circ(108, 146, 31, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 2pt)
  for k in range(12) {
    let a = k * calc.pi / 6
    draw.line(P(108 + 8 * calc.cos(a), 146 + 8 * calc.sin(a)), P(108 + 27 * calc.cos(a), 146 + 27 * calc.sin(a)),
      stroke: (paint: rgb("#6fb4c0"), thickness: 1.6pt))
  }
  circ(108, 146, 9, fill: rgb("#1b5a6a"), stroke: none)
  // 其余细胞团
  cellCluster(100, 200, 42, 42, n: 22, seed: 1, rmin: 3.5, rmax: 8)
  cellCluster(160, 170, 24, 34, n: 9, seed: 2, rmin: 3.5, rmax: 7)
  blueOval(88, 222, 11, 9, ang: 20deg)
  blueOval(140, 128, 12, 9, ang: -25deg)

  // ---- 顶部第 2 图：雷蚴（弯曲囊状，内含发育中的尾蚴） ----
  blob(((304, 52), (318, 32), (340, 36), (356, 62), (360, 110), (368, 160), (388, 202),
        (418, 230), (458, 244), (496, 222), (520, 178), (528, 128), (518, 100), (506, 138),
        (488, 180), (462, 204), (432, 204), (406, 178), (392, 140), (382, 96), (362, 62),
        (334, 42)), fill: blue, stroke: blueDark, sw: 2pt)
  // 前端开口与咽
  ell(332, 42, 14, 9, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.6pt, ang: -40deg)
  circ(338, 62, 8, fill: organ, stroke: rgb("#174e5c"), sw: 1.2pt)
  // 内部深青色弯曲尾蚴（3 条）
  curve(((344, 92), (330, 126), (356, 158), (398, 188)), stroke: (paint: organ, thickness: 11pt))
  curve(((352, 74), (392, 82), (422, 114), (446, 152)), stroke: (paint: organ, thickness: 10pt))
  curve(((380, 214), (414, 228), (454, 222), (482, 194)), stroke: (paint: organ, thickness: 9pt))
  // 点状细胞
  cellCluster(420, 160, 46, 54, n: 16, seed: 3, rmin: 2.2, rmax: 5.5)
  cellCluster(360, 210, 30, 24, n: 8, seed: 4, rmin: 2.5, rmax: 5)

  // ---- 顶部第 3 图：胞蚴（圆囊状，含两个胚胎） ----
  blob(((638, 66), (650, 42), (668, 34), (686, 46), (698, 82), (700, 132), (692, 186),
        (680, 232), (664, 264), (646, 270), (630, 250), (622, 206), (618, 152), (622, 104)),
       fill: blue, stroke: blueDark, sw: 2pt)
  circ(666, 46, 14, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.6pt)
  circ(666, 46, 8, fill: rgb("#2a7f92"), stroke: none)
  // 大胚胎（椭圆，带放射纹）
  ell(652, 122, 34, 27, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.8pt, ang: -8deg)
  for k in range(9) {
    let a = k * calc.pi / 9
    draw.line(P(652 - 28 * calc.cos(a), 122 + 8 * calc.sin(a)), P(652 + 28 * calc.cos(a), 122 - 6 * calc.sin(a)),
      stroke: (paint: rgb("#6fb4c0"), thickness: 1.2pt))
  }
  blueOval(652, 214, 13, 17, ang: 15deg)
  blueOval(672, 236, 10, 12, ang: 15deg)
  cellCluster(656, 172, 24, 16, n: 9, seed: 5, rmin: 2.5, rmax: 5)

  // ---- 顶部第 4 图：含尾蚴的囊（豆形，顶部圆帽） ----
  blob(((820, 84), (834, 46), (860, 32), (886, 48), (898, 90), (898, 126), (884, 140),
        (908, 150), (920, 200), (912, 250), (892, 280), (862, 286), (834, 268), (816, 228),
        (810, 170), (812, 122)), fill: blue, stroke: blueDark, sw: 2pt)
  // 顶帽内胚胎
  ell(850, 84, 24, 30, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  circ(852, 86, 14, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.4pt)
  // 下部两个深色胚胎
  blueOval(846, 222, 14, 18, ang: 10deg)
  blueOval(868, 244, 12, 15, ang: 10deg)
  cellCluster(862, 174, 28, 30, n: 16, seed: 6, rmin: 2.2, rmax: 5)
  // 顶部小孔
  circ(854, 34, 6, fill: rgb("#e9f6f8"), stroke: blueDark, sw: 1.2pt)

  // ---- 成虫外观（左侧，粉红色虫体，纵切观） ----
  // 虫体轮廓：上尖下圆的长叶状
  blob(((272, 336), (292, 352), (322, 388), (350, 446), (374, 520), (390, 604), (398, 690),
        (392, 780), (372, 862), (350, 940), (328, 996), (308, 1026), (284, 1032), (258, 1010),
        (240, 960), (228, 890), (218, 800), (214, 700), (214, 600), (222, 508), (238, 430),
        (256, 370)), fill: rgb("#e58fb8"), stroke: rgb("#b45a88"), sw: 1.6pt)
  // 虫体半透明纹理：上部浅粉
  blob(((268, 350), (300, 392), (338, 470), (360, 560), (372, 660), (350, 690), (310, 660),
        (270, 580), (246, 480), (244, 400)), fill: rgb("#f0b4cf"), stroke: none)
  // 内部深色器官（暗紫红树状子宫/卵）
  for k in range(12) {
    let yy = 440 + k * 20
    let xx = 268 + 14 * calc.sin(k * 1.3)
    circ(xx + 6 * calc.sin(k * 2.1), yy, 12 + 4 * calc.sin(k), fill: rgb("#7d1a3e"), stroke: none)
  }
  curve(((268, 450), (286, 520), (270, 600), (298, 676), (286, 750), (312, 830), (300, 910), (312, 980)),
        stroke: (paint: rgb("#7d1a3e"), thickness: 22pt))
  // 中下部黄褐色发育中的卵团
  for k in range(16) {
    let yy = 690 + calc.rem(k * 11, 17) * 18
    let xx = 254 + 52 * calc.rem(k * 7, 11) / 11
    circ(xx + 8 * calc.sin(k), yy, 13 + 5 * calc.cos(k * 1.7), fill: rgb("#c8822e"), stroke: none)
  }
  for k in range(10) {
    let yy = 780 + k * 22
    let xx = 286 + 30 * calc.sin(k * 1.1)
    circ(xx, yy, 16, fill: rgb("#d99a44"), stroke: none)
  }
  // 虫体表面细小纹理点
  for k in range(30) {
    circ(228 + calc.rem(k * 29, 18) * 10, 380 + calc.rem(k * 53, 60) * 10, 1.6, fill: rgb("#f4c6da"), stroke: none)
  }
  // 顶端小口吸盘
  ell(272, 344, 12, 10, fill: rgb("#c96696"), stroke: rgb("#8a3a62"), sw: 1.2pt)

  // 成虫外观标注
  T(352, 338, [口吸盘], size: 7pt, bold: true, anchor: "west")
  arw(348, 346, 286, 346)
  T(154, 398, [肠], size: 7pt, bold: true, anchor: "east")
  arw(160, 402, 232, 402)
  T(150, 456, [子宫（含], size: 6.6pt, bold: true, anchor: "east")
  T(150, 486, [胚卵）], size: 6.6pt, bold: true, anchor: "east")
  T(150, 502, [], size: 6.6pt, bold: true, anchor: "east")
  arw(156, 450, 226, 450)
  T(336, 500, [精巢], size: 7pt, bold: true, anchor: "west")
  arw(330, 505, 264, 505)
  T(345, 578, [卵巢], size: 7pt, bold: true, anchor: "west")
  arw(340, 582, 266, 582)
  T(368, 672, [卵黄腺], size: 7pt, bold: true, anchor: "west")
  arw(362, 676, 280, 676)
  T(392, 878, [子宫（含], size: 6.2pt, bold: true, anchor: "west")
  T(392, 912, [发育中的卵）], size: 6.2pt, bold: true, anchor: "west")
  T(392, 926, [], size: 6.2pt, bold: true, anchor: "west")
  T(392, 958, [], size: 6.2pt, bold: true, anchor: "west")
  arw(378, 870, 262, 870)

  // ---- 成虫内部解剖模式图（右侧，淡褐色卵圆体） ----
  blob(((634, 346), (676, 352), (714, 384), (748, 438), (772, 512), (786, 596), (788, 680),
        (778, 770), (760, 850), (738, 914), (708, 962), (672, 990), (636, 994), (600, 978),
        (574, 938), (554, 874), (538, 792), (528, 702), (524, 612), (530, 526), (548, 448),
        (568, 390), (594, 358)), fill: rgb("#d3ba84"), stroke: rgb("#7a6438"), sw: 2.2pt)
  // 体表浅色高光带
  blob(((640, 360), (690, 392), (724, 452), (746, 530), (756, 610), (730, 620), (700, 540),
        (668, 460), (636, 400)), fill: rgb("#e2cd9c"), stroke: none)
  // 口吸盘与咽
  sucker(620, 378, 30, fill: rgb("#f2ecd4"))
  circ(620, 434, 16, fill: rgb("#7a5236"), stroke: rgb("#3e2616"), sw: 1.6pt)
  circ(620, 434, 7, fill: rgb("#3e2616"), stroke: none)
  // 肠（自咽向两侧分叉的灰蓝色盲管）
  curve(((620, 450), (618, 462), (596, 470), (572, 476), (566, 498)), stroke: (paint: rgb("#8a95a8"), thickness: 12pt))
  curve(((620, 450), (622, 462), (644, 470), (668, 476), (674, 498)), stroke: (paint: rgb("#8a95a8"), thickness: 12pt))
  curve(((620, 450), (618, 462), (596, 470), (572, 476), (566, 498)), stroke: (paint: rgb("#c3cbd8"), thickness: 5pt))
  curve(((620, 450), (622, 462), (644, 470), (668, 476), (674, 498)), stroke: (paint: rgb("#c3cbd8"), thickness: 5pt))
  // 腹吸盘
  sucker(592, 590, 27, fill: rgb("#f2ecd4"))
  // 生殖系统管道（紫灰色）
  let duct = rgb("#9a94b4")
  let ductL = rgb("#c9c4da")
  curve(((600, 616), (636, 650), (654, 706), (650, 764), (624, 812), (588, 838), (560, 860)),
        stroke: (paint: duct, thickness: 18pt))
  curve(((600, 616), (636, 650), (654, 706), (650, 764), (624, 812), (588, 838), (560, 860)),
        stroke: (paint: ductL, thickness: 8pt))
  // 储精囊（蓝色小椭圆）
  ell(586, 700, 15, 24, fill: rgb("#8fb0c4"), stroke: rgb("#4c6a80"), sw: 1.4pt, ang: -20deg)
  // 卵巢/睾丸（褐色斑点椭圆）
  ell(694, 786, 22, 34, fill: rgb("#d8a674"), stroke: rgb("#8a5a34"), sw: 1.8pt, ang: 12deg)
  ell(620, 862, 24, 38, fill: rgb("#c98a4a"), stroke: rgb("#7a4a22"), sw: 2pt, ang: -6deg)
  for k in range(18) {
    circ(694 + 14 * calc.sin(k * 2.2) * calc.rem(k, 3) / 3, 786 + (calc.rem(k * 7, 13) - 6) * 4.4, 1.8, fill: rgb("#8a5a34"), stroke: none)
    circ(620 + 16 * calc.sin(k * 2.1) * calc.rem(k, 3) / 3, 862 + (calc.rem(k * 5, 13) - 6) * 4.8, 1.9, fill: rgb("#7a4a22"), stroke: none)
  }
  // 焰细胞与肾管（左右两侧小蓝珠链）
  let beadChain(pts) = {
    let s = smooth(pts, closed: false, n: 18)
    for k in range(s.len()) {
      let p = s.at(k)
      circ(p.at(0), p.at(1), 4.2, fill: rgb("#5f7a94"), stroke: rgb("#34485c"), sw: 0.8pt)
    }
  }
  beadChain(((522, 664), (512, 720), (520, 790), (540, 856), (566, 908)))
  beadChain(((736, 610), (744, 670), (740, 740), (730, 800), (716, 862), (690, 912)))
  beadChain(((680, 600), (712, 618), (734, 650)))
  beadChain(((556, 644), (530, 664), (516, 694)))
  // 排泄囊（底部灰色 Y 形）与排泄孔
  curve(((572, 860), (596, 890), (620, 916)), stroke: (paint: rgb("#b4b0c4"), thickness: 16pt))
  curve(((690, 860), (656, 890), (622, 916)), stroke: (paint: rgb("#b4b0c4"), thickness: 16pt))
  curve(((620, 916), (622, 960), (624, 986)), stroke: (paint: rgb("#b4b0c4"), thickness: 14pt))
  circ(624, 990, 7, fill: rgb("#7a7688"), stroke: rgb("#3e3a4c"), sw: 1.4pt)

  // 解剖图标注
  T(806, 362, [口吸盘], size: 6.4pt, bold: true, anchor: "west")
  arw(800, 372, 656, 372)
  T(782, 408, [咽], size: 6.4pt, bold: true, anchor: "west")
  arw(777, 417, 642, 438)
  T(768, 460, [肠], size: 6.4pt, bold: true, anchor: "west")
  arw(763, 469, 692, 470)
  T(760, 560, [腹吸盘], size: 6.4pt, bold: true, anchor: "west")
  arw(755, 568, 620, 584)
  T(792, 736, [焰细胞], size: 6.4pt, bold: true, anchor: "west")
  T(792, 770, [原肾管], size: 6.4pt, bold: true, anchor: "west")
  arw(787, 754, 744, 756)
  T(804, 982, [排泄孔], size: 6.4pt, bold: true, anchor: "west")
  arw(798, 987, 642, 990)

  // 覆盖于解剖图左上方的两条标注（须在解剖图之后绘制，避免被底色遮挡）
  T(400, 406, [生殖孔], size: 6.4pt, bold: true, anchor: "west")
  arw(394, 411, 286, 411)
  T(400, 440, [腹吸盘], size: 6.4pt, bold: true, anchor: "west")
  arw(394, 444, 286, 444)

  // ==================================================================
  // 面板 b：4 个幼体/囊蚴小图
  // ==================================================================
  panelBox(1005, 8, 1660, 232)
  T(1018, 40, [b], size: 14pt, bold: true)
  // b1：泪滴形蓝色幼体
  blob(((1130, 56), (1148, 74), (1164, 112), (1176, 152), (1170, 184), (1152, 206), (1130, 214),
        (1108, 204), (1090, 180), (1082, 148), (1088, 108), (1104, 76)), fill: blue, stroke: blueDark, sw: 2pt)
  cellCluster(1128, 118, 28, 46, n: 22, seed: 11, rmin: 3, rmax: 8)
  cellCluster(1132, 168, 16, 20, n: 6, seed: 12, rmin: 3, rmax: 6)
  // b2：带小尾突的泪滴形幼体
  blob(((1266, 52), (1286, 70), (1304, 110), (1316, 156), (1310, 192), (1292, 214), (1270, 220),
        (1246, 208), (1228, 180), (1220, 144), (1228, 104), (1246, 70)), fill: blue, stroke: blueDark, sw: 2pt)
  blob(((1298, 190), (1318, 196), (1314, 218), (1298, 210)), fill: blue, stroke: blueDark, sw: 1.6pt)
  cellCluster(1266, 120, 30, 46, n: 24, seed: 13, rmin: 3, rmax: 9)
  // b3：带鞭毛的小幼体
  blob(((1396, 142), (1412, 146), (1422, 162), (1418, 180), (1404, 190), (1392, 182), (1386, 164)),
       fill: blue, stroke: blueDark, sw: 1.6pt)
  cellCluster(1404, 164, 8, 10, n: 5, seed: 14, rmin: 2, rmax: 4)
  curve(((1404, 144), (1398, 112), (1400, 76), (1408, 46)), stroke: (paint: blueDark, thickness: 3.2pt))
  curve(((1416, 186), (1448, 216), (1506, 236), (1566, 242), (1596, 236)), stroke: (paint: blueDark, thickness: 3.2pt))
  // b4：圆形囊蚴（多层壁 + 深色细胞团）
  circ(1598, 144, 56, fill: rgb("#a9d6de"), stroke: blueDark, sw: 2.4pt)
  circ(1598, 144, 46, fill: rgb("#c6e6ec"), stroke: rgb("#4e96a4"), sw: 1.6pt)
  cellCluster(1598, 144, 36, 34, n: 20, seed: 15, rmin: 4, rmax: 9)
  // 囊蚴外层薄囊壁
  circ(1598, 144, 60, fill: none, stroke: rgb("#6ea4ae"), sw: 1.2pt)

  // ==================================================================
  // 面板 c：毛蚴（纤毛幼虫）3 期 + 内部构造放大
  // ==================================================================
  panelBox(1005, 238, 1660, 1058)
  T(1018, 274, [c], size: 14pt, bold: true)

  // c-左 1：具纤毛的长形毛蚴
  let cilia(cx0, cx1, y0, y1, step: 7, len: 12) = {
    let n = calc.floor((y1 - y0) / step)
    for k in range(n) {
      let yy = y0 + k * step
      draw.line(P(cx0, yy), P(cx0 - len + 3 * calc.sin(k * 1.7), yy + 3), stroke: (paint: rgb("#3a3a3a"), thickness: 1.1pt))
      draw.line(P(cx1, yy), P(cx1 + len + 3 * calc.sin(k * 1.3), yy + 3), stroke: (paint: rgb("#3a3a3a"), thickness: 1.1pt))
    }
  }
  blob(((1108, 296), (1132, 290), (1156, 300), (1174, 340), (1180, 396), (1176, 450),
        (1164, 486), (1144, 498), (1124, 494), (1106, 470), (1094, 428), (1090, 376),
        (1096, 330)), fill: blue, stroke: blueDark, sw: 2pt)
  // 顶端深色顶盖
  blob(((1104, 302), (1132, 292), (1160, 304), (1150, 322), (1118, 322)), fill: organ, stroke: rgb("#174e5c"), sw: 1.4pt)
  // 两条深青色顶腺
  blueOval(1112, 344, 8, 26, ang: 10deg)
  blueOval(1150, 350, 8, 28, ang: -10deg)
  // 底部细胞团
  cellCluster(1130, 446, 22, 30, n: 12, seed: 21, rmin: 3.5, rmax: 8)
  cilia(1094, 1178, 322, 480, step: 8, len: 13)

  // c-左 2：圆形毛蚴（下端纤毛）
  blob(((1094, 536), (1120, 518), (1150, 518), (1174, 538), (1188, 578), (1188, 626),
        (1180, 670), (1162, 708), (1140, 728), (1118, 724), (1100, 700), (1084, 660),
        (1078, 610), (1080, 566)), fill: blue, stroke: blueDark, sw: 2pt)
  // 顶部深色小斑
  blueOval(1132, 548, 12, 10, ang: 0deg)
  // 底部深青色卵圆团
  ell(1136, 680, 24, 30, fill: organ, stroke: rgb("#174e5c"), sw: 1.6pt)
  for k in range(8) {
    circ(1136 + 12 * calc.sin(k * 1.9), 680 + (k - 3.5) * 6, 2.2, fill: rgb("#6fb4c0"), stroke: none)
  }
  cilia(1092, 1178, 560, 716, step: 8, len: 12)

  // c-左 3：梨形毛蚴（顶部纤毛，内部纵腺）
  blob(((1128, 800), (1150, 808), (1168, 840), (1176, 890), (1180, 940), (1170, 984),
        (1148, 1008), (1122, 1014), (1096, 1000), (1078, 968), (1070, 926), (1072, 878),
        (1086, 840), (1108, 812)), fill: blue, stroke: blueDark, sw: 2pt)
  blob(((1112, 818), (1138, 812), (1158, 836), (1146, 864), (1118, 864), (1104, 842)),
       fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  for k in range(6) {
    circ(1116 + k * 7, 848 + 3 * calc.sin(k), 3, fill: organ, stroke: none)
  }
  // 两条长纵腺（深青色）
  blueOval(1112, 914, 11, 42, ang: 8deg)
  blueOval(1146, 918, 12, 44, ang: -6deg)
  blueOval(1128, 792, 11, 16, ang: 4deg)
  cellCluster(1132, 986, 28, 18, n: 12, seed: 22, rmin: 2.5, rmax: 5)
  cilia(1074, 1178, 846, 992, step: 9, len: 11)

  // ---- 右侧：毛蚴内部构造放大图 ----
  let mx = 1392
  let my = 668
  // 纤毛（围绕虫体的一圈短灰线）
  for k in range(90) {
    let a = k * 2 * calc.pi / 90
    let rx = 152
    let ry = 286
    let bx = mx + rx * calc.cos(a)
    let by = my + ry * calc.sin(a)
    let nx = calc.cos(a) / rx
    let ny = calc.sin(a) / ry
    let nl = calc.sqrt(nx * nx + ny * ny)
    draw.line(P(bx, by), P(bx + 30 * nx / nl, by + 30 * ny / nl),
      stroke: (paint: rgb("#4a4a4a"), thickness: 1pt))
  }
  // 虫体轮廓（倒卵形，tan）
  blob(((1384, 378), (1430, 392), (1478, 440), (1516, 512), (1540, 600), (1548, 700),
        (1534, 800), (1500, 884), (1452, 936), (1400, 950), (1348, 934), (1298, 884),
        (1262, 804), (1244, 700), (1248, 592), (1272, 504), (1312, 434), (1350, 394)),
       fill: rgb("#dcc38e"), stroke: rgb("#7a6438"), sw: 2.4pt)
  // 内部浅色区（体中下部）
  blob(((1330, 520), (1392, 486), (1450, 516), (1444, 610), (1438, 720), (1446, 820),
        (1416, 900), (1372, 896), (1318, 808), (1296, 700), (1300, 580)),
       fill: rgb("#ead8b0"), stroke: none)
  // 顶端顶突（apical papilla）与顶腺通道
  blob(((1372, 388), (1384, 372), (1406, 372), (1418, 390), (1408, 440), (1394, 478), (1380, 438)),
       fill: rgb("#c9a870"), stroke: rgb("#7a6438"), sw: 1.6pt)
  curve(((1394, 392), (1392, 424), (1390, 452)), stroke: (paint: rgb("#7a5a34"), thickness: 6pt))
  // 顶腺（棕色分叶，中央）
  blob(((1352, 476), (1366, 444), (1392, 438), (1420, 446), (1436, 476), (1424, 508), (1394, 518), (1364, 510)),
       fill: rgb("#c98a5a"), stroke: rgb("#7a4a26"), sw: 1.8pt)
  // 两个侧腺（深棕色圆体）
  circ(1322, 502, 15, fill: rgb("#a8642e"), stroke: rgb("#5e3416"), sw: 1.8pt)
  circ(1440, 502, 15, fill: rgb("#a8642e"), stroke: rgb("#5e3416"), sw: 1.8pt)
  // 咽/口锥（顶突下方深色三角）
  blob(((1368, 414), (1416, 414), (1400, 448), (1384, 448)), fill: rgb("#8a6a44"), stroke: rgb("#4c3a22"), sw: 1.4pt)
  // 神经团（粉红色横带）
  blob(((1296, 520), (1340, 514), (1392, 520), (1444, 514), (1488, 524), (1494, 560),
        (1458, 584), (1392, 590), (1324, 584), (1292, 562)), fill: rgb("#eaa8a4"), stroke: rgb("#b06a68"), sw: 1.6pt)
  // 神经连合（横跨中部的浅色带）
  blob(((1268, 570), (1340, 586), (1394, 592), (1452, 588), (1520, 566), (1516, 588),
        (1452, 606), (1392, 610), (1332, 604), (1268, 590)), fill: rgb("#e4d2b8"), stroke: rgb("#9a8660"), sw: 1.2pt)
  // 左侧排泄管（灰色弯曲细管）
  curve(((1300, 590), (1284, 630), (1302, 668), (1286, 704), (1310, 738), (1294, 772), (1326, 800)),
        stroke: (paint: rgb("#8a8a94"), thickness: 6pt))
  curve(((1300, 590), (1284, 630), (1302, 668), (1286, 704), (1310, 738), (1294, 772), (1326, 800)),
        stroke: (paint: rgb("#d4d4dc"), thickness: 2.6pt))
  // 右侧排泄管
  curve(((1470, 606), (1488, 642), (1470, 678), (1490, 716), (1470, 752), (1488, 792), (1470, 824)),
        stroke: (paint: rgb("#8a8a94"), thickness: 6pt))
  curve(((1470, 606), (1488, 642), (1470, 678), (1490, 716), (1470, 752), (1488, 792), (1470, 824)),
        stroke: (paint: rgb("#d4d4dc"), thickness: 2.6pt))
  // 焰细胞（粉色小球，带核）
  circ(1508, 632, 12, fill: rgb("#e8b6b2"), stroke: rgb("#9a6060"), sw: 1.4pt)
  circ(1508, 632, 5, fill: rgb("#8a4a4a"), stroke: none)
  circ(1276, 702, 11, fill: rgb("#e8b6b2"), stroke: rgb("#9a6060"), sw: 1.4pt)
  circ(1276, 702, 4.5, fill: rgb("#8a4a4a"), stroke: none)
  // 生发细胞（中央大量粉色圆细胞，含深色核）
  for k in range(30) {
    let a = k * 2.39996
    let rr = calc.sqrt(calc.rem(k * 41 + 13, 100) / 100)
    let gx = 1392 + rr * 92 * calc.cos(a)
    let gy = 762 + rr * 126 * calc.sin(a)
    if gy > 624 and gy < 900 {
      circ(gx, gy, 11, fill: rgb("#efc6c4"), stroke: rgb("#a06a68"), sw: 1.4pt)
      circ(gx - 1, gy, 4.6, fill: rgb("#8a4a4a"), stroke: none)
    }
  }
  // 排泄孔（右侧小凹口）
  circ(1516, 856, 8, fill: rgb("#e4d2b8"), stroke: rgb("#7a6438"), sw: 1.4pt)
  circ(1516, 856, 3.4, fill: rgb("#5a4038"), stroke: none)

  // 毛蚴标注
  T(1288, 340, [顶端], size: 7.2pt, bold: true, anchor: "west")
  arw(1344, 370, 1388, 416)
  T(1464, 456, [顶端腺], size: 6.2pt, bold: true, anchor: "west")
  arw(1462, 464, 1408, 474)
  T(1480, 512, [侧腺], size: 6.2pt, bold: true, anchor: "west")
  arw(1482, 510, 1452, 506)
  T(1472, 566, [神经团], size: 6.2pt, bold: true, anchor: "west")
  arw(1472, 572, 1452, 570)
  T(1478, 632, [焰细胞], size: 6.2pt, bold: true, anchor: "west")
  arw(1478, 638, 1512, 636)
  T(1470, 700, [排泄小管], size: 6.2pt, bold: true, anchor: "west")
  T(1470, 732, [], size: 6.2pt, bold: true, anchor: "west")
  arw(1468, 712, 1486, 712)
  T(1472, 806, [生殖细胞], size: 6.2pt, bold: true, anchor: "west")
  T(1472, 838, [], size: 6.2pt, bold: true, anchor: "west")
  arw(1470, 816, 1414, 814)
  T(1476, 876, [排泄孔], size: 6.2pt, bold: true, anchor: "west")
  T(1476, 908, [], size: 6.2pt, bold: true, anchor: "west")
  arw(1482, 880, 1524, 860)
  T(1464, 948, [纤毛], size: 6.2pt, bold: true, anchor: "west")
  arw(1462, 954, 1418, 954)

  // ==================================================================
  // 面板 d：雷蚴（Echinoparyphium aconiatum）与胞蚴（Cotylurus sp.）
  // ==================================================================
  panelBox(8, 1075, 1662, 1558)
  T(20, 1104, [d], size: 14pt, bold: true)

  // ---- 左侧照片（灰褐色雷蚴，矢量示意近似） ----
  draw.rect(P(52, 1088), P(422, 1358), fill: rgb("#d8cfc0"), stroke: rgb("#b8ac98"), sw: 1pt)
  // 浅色背景渐变块
  draw.rect(P(52, 1088), P(422, 1230), fill: rgb("#cfc4b2"), stroke: none)
  draw.rect(P(52, 1300), P(422, 1358), fill: rgb("#e4e2dc"), stroke: none)
  // 雷蚴照片主体（C 形褐灰色虫体，限制在照片框内）
  draw.clip({ draw.rect(P(52, 1088), P(422, 1358), fill: none) }, {
  blob(((150, 1120), (206, 1096), (262, 1104), (312, 1136), (352, 1186), (380, 1244),
        (356, 1298), (316, 1340), (272, 1366), (232, 1370), (196, 1344), (176, 1298),
        (166, 1244), (146, 1192)), fill: rgb("#8f8672"), stroke: rgb("#5a5446"), sw: 2pt)
  // C 形开口
  blob(((226, 1240), (264, 1200), (310, 1206), (332, 1250), (316, 1298), (276, 1320),
        (238, 1300)), fill: rgb("#e4e2dc"), stroke: rgb("#5a5446"), sw: 1.6pt)
  // 内部深浅斑驳纹理
  for k in range(24) {
    let a = k * 2.39996
    let rr = 0.3 + 0.6 * calc.rem(k * 23, 10) / 10
    circ(250 + 70 * rr * calc.cos(a), 1230 + 80 * rr * calc.sin(a), 8 + 6 * calc.rem(k * 7, 5) / 5,
      fill: rgb("#6f6654"), stroke: none)
  }
  for k in range(12) {
    circ(200 + calc.rem(k * 17, 9) * 16, 1180 + calc.rem(k * 29, 9) * 16, 4, fill: rgb("#b0a68e"), stroke: none)
  }
  // 右侧尾部
  blob(((330, 1130), (372, 1142), (404, 1190), (420, 1260), (416, 1326), (394, 1362),
        (368, 1354), (368, 1300), (360, 1236), (340, 1180)), fill: rgb("#8f8672"), stroke: rgb("#5a5446"), sw: 2pt)
  }, mode: "inside")
  // 照片说明
  T(42, 1392, [#emph[Echinoparyphium aconiatum]], size: 6.2pt, anchor: "west")
  T(42, 1424, [雷蚴内含子雷蚴，], size: 6.2pt, anchor: "west")
  T(42, 1456, [子雷蚴将发育为尾蚴。], size: 6.2pt, anchor: "west")

  // ---- 雷蚴结构图 ----
  blob(((495, 1124), (520, 1096), (552, 1092), (578, 1112), (596, 1150), (604, 1200),
        (602, 1258), (614, 1300), (610, 1352), (596, 1400), (610, 1440), (604, 1474),
        (574, 1496), (540, 1492), (512, 1470), (496, 1430), (486, 1380), (492, 1330),
        (478, 1290), (486, 1240), (490, 1186)), fill: rgb("#e6cfa0"), stroke: rgb("#8a6a3a"), sw: 2pt)
  // 内部浅色
  blob(((512, 1136), (540, 1114), (566, 1128), (584, 1170), (588, 1230), (580, 1290),
        (590, 1350), (576, 1410), (584, 1450), (562, 1478), (534, 1472), (514, 1440),
        (506, 1380), (514, 1320), (504, 1260), (508, 1190)), fill: rgb("#f0e2c2"), stroke: none)
  // 咽与口
  circ(546, 1132, 15, fill: rgb("#b07a3c"), stroke: rgb("#6f4a1c"), sw: 1.8pt)
  circ(546, 1132, 6, fill: rgb("#6f4a1c"), stroke: none)
  // 肠（褐色弯曲管）
  curve(((546, 1150), (556, 1184), (542, 1220), (560, 1258), (546, 1296), (562, 1336)),
        stroke: (paint: rgb("#b07a3c"), thickness: 13pt))
  curve(((546, 1150), (556, 1184), (542, 1220), (560, 1258), (546, 1296), (562, 1336)),
        stroke: (paint: rgb("#e2c48c"), thickness: 5pt))
  // 体腔内尾蚴（褐色豆形）
  for p in ((532, 1210, 16, 10, 20deg), (566, 1232, 15, 9, -30deg), (536, 1276, 17, 11, 15deg),
            (574, 1310, 15, 10, -20deg), (540, 1344, 16, 10, 10deg), (568, 1376, 14, 9, -15deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#b07a3c"), stroke: rgb("#6f4a1c"), sw: 1.1pt, ang: p.at(4))
  }
  // 生发细胞（底部小点团）
  cellCluster(546, 1440, 34, 34, n: 22, seed: 31, rmin: 3, rmax: 6.5)
  // 侧面的芽足（ambulatory bud）
  blob(((606, 1318), (626, 1310), (630, 1330), (616, 1344), (602, 1340)), fill: rgb("#e6cfa0"), stroke: rgb("#8a6a3a"), sw: 1.6pt)
  // 标注
  T(658, 1136, [咽], size: 7pt, bold: true, anchor: "west")
  arw(634, 1140, 572, 1136)
  T(688, 1190, [产孔], size: 7pt, bold: true, anchor: "west")
  arw(632, 1194, 594, 1182)
  T(654, 1240, [肠], size: 7pt, bold: true, anchor: "west")
  arw(626, 1248, 574, 1248)
  T(674, 1296, [尾蚴], size: 7pt, bold: true, anchor: "west")
  arw(626, 1300, 572, 1300)
  T(664, 1352, [移行芽], size: 5.3pt, bold: true, anchor: "west")
  arw(656, 1352, 608, 1338)
  T(648, 1408, [尾蚴胚], size: 5.5pt, bold: true, anchor: "west")
  arw(640, 1412, 576, 1412)
  T(678, 1458, [生殖细胞], size: 5.5pt, bold: true, anchor: "west")
  arw(670, 1462, 570, 1462)

  // ---- 蓝底照片（Cotylurus sp. 胞蚴，灰蓝色带，矢量示意） ----
  draw.rect(P(846, 1082), P(1336, 1362), fill: rgb("#6f8ea8"), stroke: rgb("#4c6a86"), sw: 1pt)
  draw.rect(P(846, 1082), P(1336, 1200), fill: rgb("#587a98"), stroke: none)
  draw.rect(P(846, 1300), P(1336, 1362), fill: rgb("#8aa6bc"), stroke: none)
  // 上方 S 形胞蚴
  curve(((1010, 1110), (1090, 1096), (1160, 1112), (1200, 1150), (1190, 1200), (1150, 1250), (1130, 1286)),
        stroke: (paint: rgb("#3e5a70"), thickness: 26pt))
  curve(((1010, 1110), (1090, 1096), (1160, 1112), (1200, 1150), (1190, 1200), (1150, 1250), (1130, 1286)),
        stroke: (paint: rgb("#93b0c4"), thickness: 20pt))
  // 上方第二段
  curve(((1120, 1120), (1170, 1130), (1230, 1180), (1280, 1250), (1306, 1320)),
        stroke: (paint: rgb("#3e5a70"), thickness: 22pt))
  curve(((1120, 1120), (1170, 1130), (1230, 1180), (1280, 1250), (1306, 1320)),
        stroke: (paint: rgb("#9ab6c8"), thickness: 16pt))
  // 下方 S 形胞蚴
  curve(((880, 1230), (930, 1260), (980, 1320), (1040, 1340), (1100, 1320), (1150, 1280), (1180, 1260)),
        stroke: (paint: rgb("#3e5a70"), thickness: 28pt))
  curve(((880, 1230), (930, 1260), (980, 1320), (1040, 1340), (1100, 1320), (1150, 1280), (1180, 1260)),
        stroke: (paint: rgb("#9ab6c8"), thickness: 22pt))
  // 半透明斑驳纹理（浅色带上的颗粒）
  for k in range(40) {
    let px = 880 + calc.rem(k * 67, 42) * 10.4
    let py = 1100 + calc.rem(k * 43, 34) * 10
    circ(px, py, 2.2, fill: rgb("#c2d6e2"), stroke: none)
  }
  // 蓝底照片说明
  T(850, 1382, [来自 #emph[Cotylurus] sp. 的孢蚴，], size: 6.8pt, anchor: "west")
  T(850, 1414, [内含子孢蚴，], size: 6.8pt, anchor: "west")
  T(850, 1446, [子孢蚴将发育为尾蚴。], size: 6.8pt, anchor: "west")

  // ---- 胞蚴结构图（右侧） ----
  blob(((1372, 1120), (1396, 1092), (1420, 1092), (1436, 1114), (1456, 1160), (1474, 1210),
        (1494, 1260), (1508, 1320), (1516, 1380), (1510, 1432), (1490, 1466), (1460, 1476),
        (1430, 1466), (1408, 1438), (1392, 1394), (1378, 1340), (1372, 1280), (1380, 1220),
        (1378, 1160)), fill: rgb("#e6cfa0"), stroke: rgb("#8a6a3a"), sw: 2pt)
  blob(((1388, 1120), (1402, 1104), (1418, 1106), (1428, 1126), (1446, 1170), (1462, 1220),
        (1480, 1270), (1492, 1326), (1498, 1382), (1490, 1428), (1472, 1456), (1454, 1458),
        (1436, 1438), (1420, 1396), (1404, 1340), (1392, 1280), (1396, 1220), (1390, 1160)),
       fill: rgb("#f0e2c2"), stroke: none)
  // 顶部生殖孔
  circ(1404, 1112, 11, fill: rgb("#b07a3c"), stroke: rgb("#6f4a1c"), sw: 1.6pt)
  // 体腔内尾蚴（褐色豆形，沿纵轴排列）
  for p in ((1416, 1176, 18, 11, 66deg), (1432, 1216, 17, 10, 70deg), (1446, 1258, 18, 11, 68deg),
            (1460, 1300, 17, 10, 66deg), (1470, 1342, 16, 10, 64deg), (1476, 1384, 15, 9, 60deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#b07a3c"), stroke: rgb("#6f4a1c"), sw: 1.1pt, ang: p.at(4))
  }
  // 生发细胞（底部小点）
  cellCluster(1422, 1448, 22, 20, n: 18, seed: 32, rmin: 3, rmax: 6)
  // 标注
  T(1520, 1120, [产孔], size: 6.2pt, bold: true, anchor: "west")
  arw(1500, 1114, 1424, 1108)
  T(1526, 1260, [尾蚴], size: 6.2pt, bold: true, anchor: "west")
  arw(1518, 1264, 1474, 1262)
  T(1502, 1378, [尾蚴胚], size: 5.6pt, bold: true, anchor: "west")
  T(1502, 1394, [], size: 5.6pt, bold: true, anchor: "west")
  arw(1496, 1384, 1446, 1392)
  T(1496, 1442, [生殖细胞], size: 5.5pt, bold: true, anchor: "west")
  arw(1488, 1446, 1444, 1446)

  // ==================================================================
  // 面板 e：尾蚴形态 6 型 + 尾蚴内部解剖
  // ==================================================================
  panelBox(8, 1565, 1025, 2318)
  T(20, 1596, [e], size: 14pt, bold: true)

  // ---- e1：具简单尾的尾蚴（左上，体部宽圆） ----
  blob(((36, 1650), (44, 1608), (70, 1588), (100, 1586), (128, 1602), (144, 1640),
        (146, 1700), (140, 1760), (146, 1810), (138, 1850), (114, 1870), (84, 1870),
        (56, 1852), (38, 1810), (30, 1750), (30, 1694)), fill: blue, stroke: blueDark, sw: 2pt)
  // 内部器官（深青）
  circ(88, 1604, 16, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  cellCluster(70, 1660, 24, 26, n: 14, seed: 41, rmin: 4, rmax: 9)
  cellCluster(112, 1662, 18, 22, n: 8, seed: 42, rmin: 4, rmax: 8)
  // 腹吸盘（圆环）
  circ(88, 1738, 30, fill: rgb("#eef7f8"), stroke: blueDark, sw: 2.4pt)
  circ(88, 1738, 18, fill: rgb("#bfe1e8"), stroke: blueDark, sw: 1.8pt)
  circ(88, 1738, 7, fill: organ, stroke: none)
  cellCluster(88, 1810, 26, 28, n: 12, seed: 43, rmin: 3.5, rmax: 7)
  // 尾部（分节）
  blob(((62, 1868), (90, 1874), (118, 1874), (112, 1920), (108, 1960), (96, 1976), (76, 1972),
        (64, 1928)), fill: blue, stroke: blueDark, sw: 1.8pt)
  for k in range(5) {
    draw.line(P(66, 1892 + k * 15), P(112, 1894 + k * 15), stroke: (paint: blueDark, thickness: 1.6pt))
  }

  // ---- e2：长体尾蚴（细长，带长尾） ----
  blob(((196, 1620), (204, 1594), (222, 1586), (242, 1596), (254, 1628), (258, 1676),
        (252, 1724), (244, 1760), (252, 1794), (244, 1830), (232, 1858), (216, 1866),
        (202, 1850), (194, 1812), (188, 1764), (184, 1708), (186, 1658)), fill: blue, stroke: blueDark, sw: 2pt)
  circ(222, 1608, 14, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  cellCluster(218, 1650, 20, 22, n: 12, seed: 44, rmin: 3.5, rmax: 8)
  circ(222, 1700, 22, fill: rgb("#eef7f8"), stroke: blueDark, sw: 2.2pt)
  circ(222, 1700, 12, fill: rgb("#bfe1e8"), stroke: blueDark, sw: 1.6pt)
  cellCluster(220, 1756, 16, 22, n: 8, seed: 45, rmin: 3, rmax: 6)
  blob(((204, 1838), (238, 1840), (240, 1870), (230, 1920), (224, 1960), (220, 1980),
        (210, 1978), (206, 1928), (198, 1876)), fill: blue, stroke: blueDark, sw: 1.8pt)
  for k in range(5) {
    draw.line(P(204, 1860 + k * 14), P(238, 1862 + k * 14), stroke: (paint: blueDark, thickness: 1.4pt))
  }

  // ---- e3：大腹吸盘尾蚴（椭圆，单尾） ----
  blob(((344, 1646), (354, 1610), (380, 1588), (412, 1582), (442, 1594), (460, 1624),
        (464, 1664), (458, 1700), (440, 1724), (414, 1736), (388, 1728), (364, 1704),
        (348, 1676)), fill: blue, stroke: blueDark, sw: 2pt)
  ell(398, 1642, 30, 38, fill: rgb("#bfe1e8"), stroke: rgb("#1f5c68"), sw: 3pt)
  circ(398, 1606, 14, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  blob(((382, 1718), (412, 1716), (412, 1752), (404, 1800), (390, 1852), (380, 1880),
        (368, 1874), (370, 1830), (376, 1780)), fill: blue, stroke: blueDark, sw: 1.8pt)

  // ---- e4：叉尾尾蚴（左下，具两条长尾叉） ----
  blob(((104, 2010), (108, 1976), (122, 1952), (140, 1944), (158, 1956), (168, 1982),
        (170, 2020), (166, 2056), (172, 2086), (168, 2108), (152, 2122), (128, 2122),
        (108, 2112), (98, 2090), (100, 2062), (104, 2040)), fill: blue, stroke: blueDark, sw: 2pt)
  circ(134, 1974, 13, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  cellCluster(114, 2012, 12, 22, n: 6, seed: 46, rmin: 3, rmax: 5)
  cellCluster(152, 2014, 12, 22, n: 6, seed: 47, rmin: 3, rmax: 5)
  // 尾干（分节）
  blob(((120, 2110), (150, 2110), (150, 2150), (144, 2196), (140, 2220), (118, 2220),
        (122, 2176), (120, 2144)), fill: blue, stroke: blueDark, sw: 1.8pt)
  for k in range(3) {
    draw.line(P(122, 2132 + k * 16), P(148, 2134 + k * 16), stroke: (paint: blueDark, thickness: 1.4pt))
  }
  // 两条尾叉（长而尖，向左右下方展开）
  blob(((118, 2210), (96, 2232), (66, 2264), (40, 2290), (34, 2300), (54, 2288), (90, 2258), (120, 2228)),
       fill: blue, stroke: blueDark, sw: 1.8pt)
  blob(((140, 2214), (168, 2240), (204, 2274), (232, 2298), (240, 2308), (218, 2292), (178, 2260), (142, 2232)),
       fill: blue, stroke: blueDark, sw: 1.8pt)

  // ---- e5：具叉尾的尾蚴（中下，大椭圆体 + 短分叉尾） ----
  blob(((198, 2030), (206, 1994), (226, 1970), (252, 1954), (284, 1948), (314, 1960),
        (338, 1986), (352, 2024), (358, 2070), (354, 2120), (342, 2164), (324, 2200),
        (298, 2226), (268, 2234), (236, 2224), (210, 2196), (194, 2146), (190, 2090)),
       fill: blue, stroke: blueDark, sw: 2.2pt)
  circ(270, 1982, 16, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  // 顶端一对眼点
  circ(258, 1970, 6, fill: blueDark, stroke: none)
  circ(282, 1970, 6, fill: blueDark, stroke: none)
  // 腹吸盘大环
  circ(272, 2072, 38, fill: rgb("#eef7f8"), stroke: blueDark, sw: 3pt)
  circ(272, 2072, 24, fill: rgb("#bfe1e8"), stroke: blueDark, sw: 2pt)
  // 下方排泄囊（马蹄形深青环）
  blob(((232, 2140), (250, 2120), (272, 2114), (296, 2120), (312, 2140), (308, 2172),
        (288, 2196), (264, 2204), (240, 2196), (224, 2172)), fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 2pt)
  blob(((244, 2146), (262, 2132), (276, 2132), (292, 2148), (288, 2170), (272, 2184),
        (258, 2184), (242, 2168)), fill: rgb("#9fd2dc"), stroke: rgb("#174e5c"), sw: 1.4pt)
  // 小尾突（底部短分叉）
  blob(((256, 2228), (272, 2226), (274, 2252), (270, 2276), (258, 2276), (252, 2252)),
       fill: blue, stroke: blueDark, sw: 1.6pt)
  blob(((256, 2262), (244, 2274), (236, 2286), (250, 2282), (262, 2270)), fill: blue, stroke: blueDark, sw: 1.4pt)
  blob(((268, 2262), (282, 2274), (292, 2286), (278, 2282), (264, 2270)), fill: blue, stroke: blueDark, sw: 1.4pt)

  // ---- e6：长尾叉尾蚴（中右，细长身体 + 极长尾叉） ----
  blob(((468, 2040), (476, 2008), (494, 1988), (514, 1990), (530, 2014), (538, 2060),
        (538, 2104), (526, 2128), (506, 2134), (486, 2122), (472, 2090)), fill: blue, stroke: blueDark, sw: 2pt)
  circ(492, 2016, 12, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.4pt)
  cellCluster(500, 2062, 20, 26, n: 12, seed: 48, rmin: 3, rmax: 6.5)
  // 尾干（细长）
  curve(((494, 2124), (488, 2150), (490, 2180), (482, 2210), (478, 2236)),
        stroke: (paint: rgb("#2a7f92"), thickness: 8pt))
  curve(((494, 2124), (488, 2150), (490, 2180), (482, 2210), (478, 2236)),
        stroke: (paint: rgb("#9fd2dc"), thickness: 3.6pt))
  // 两条极长尾叉（细线）
  curve(((482, 2232), (450, 2226), (410, 2214), (370, 2198), (340, 2182), (332, 2172)),
        stroke: (paint: blueDark, thickness: 3.2pt))
  curve(((494, 2236), (520, 2260), (548, 2280), (576, 2292), (602, 2296)),
        stroke: (paint: blueDark, thickness: 3.2pt))
  // 体侧向上延伸的念珠状细丝
  curve(((478, 2050), (460, 2030), (440, 2010), (418, 1996), (396, 1990), (372, 1992), (360, 2000)),
        stroke: (paint: blueDark, thickness: 5pt))
  for k in range(12) {
    let pp = ((478, 2050), (460, 2030), (440, 2010), (418, 1996), (396, 1990), (372, 1992), (360, 2000))
    let tt = k / 11
    let idx = calc.min(5, calc.floor(tt * 6))
    let fr = tt * 6 - idx
    let ax = pp.at(idx).at(0) + (pp.at(idx + 1).at(0) - pp.at(idx).at(0)) * fr
    let ay = pp.at(idx).at(1) + (pp.at(idx + 1).at(1) - pp.at(idx).at(1)) * fr
    circ(ax, ay, 5, fill: rgb("#9fd2dc"), stroke: blueDark, sw: 1.2pt)
  }

  // ---- 尾蚴内部解剖（右侧大图） ----
  blob(((600, 1650), (612, 1616), (644, 1592), (686, 1584), (722, 1594), (750, 1622),
        (764, 1668), (770, 1730), (764, 1790), (750, 1844), (728, 1884), (702, 1904),
        (674, 1910), (654, 1902), (634, 1880), (614, 1836), (598, 1780), (590, 1716)),
       fill: rgb("#d8be88"), stroke: rgb("#7a6438"), sw: 2.2pt)
  // 内部浅色
  blob(((616, 1660), (628, 1630), (656, 1610), (688, 1604), (724, 1614), (750, 1640),
        (766, 1684), (770, 1738), (760, 1796), (740, 1848), (712, 1882), (684, 1892),
        (660, 1880), (642, 1850), (622, 1800), (610, 1740), (608, 1694)), fill: rgb("#efdfb8"), stroke: none)
  // 口吸盘（顶部）
  sucker(654, 1618, 24)
  // 咽（深色小球）
  circ(654, 1658, 13, fill: rgb("#5a4034"), stroke: rgb("#2e201a"), sw: 1.8pt)
  circ(654, 1658, 5, fill: rgb("#2e201a"), stroke: none)
  // 穿刺腺细胞（左侧褐红色分叶团）
  for p in ((594, 1716, 18, 30, 6deg), (584, 1760, 16, 28, 8deg), (594, 1800, 14, 20, 10deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#c0785a"), stroke: rgb("#7a3e24"), sw: 1.8pt, ang: p.at(4))
    for k in range(5) {
      circ(p.at(0) + 7 * calc.sin(k * 1.9), p.at(1) + (k - 2) * 9, 2.2, fill: rgb("#7a3e24"), stroke: none)
    }
  }
  curve(((600, 1680), (630, 1700), (648, 1730), (652, 1760)), stroke: (paint: rgb("#b06a4a"), thickness: 4pt))
  // 肠（灰蓝色盲管，自咽下方向两侧延伸）
  curve(((654, 1672), (636, 1690), (642, 1716), (664, 1740), (680, 1774), (672, 1814)),
        stroke: (paint: rgb("#b0a8bc"), thickness: 12pt))
  curve(((654, 1672), (636, 1690), (642, 1716), (664, 1740), (680, 1774), (672, 1814)),
        stroke: (paint: rgb("#e4dcea"), thickness: 5pt))
  curve(((660, 1680), (684, 1700), (706, 1730), (720, 1770), (716, 1812)),
        stroke: (paint: rgb("#b0a8bc"), thickness: 11pt))
  curve(((660, 1680), (684, 1700), (706, 1730), (720, 1770), (716, 1812)),
        stroke: (paint: rgb("#e4dcea"), thickness: 4.6pt))
  // 腹吸盘
  sucker(650, 1794, 28)
  // 排泄囊（Y 形，紫灰色）
  curve(((608, 1874), (630, 1862), (650, 1848)), stroke: (paint: rgb("#9a94b0"), thickness: 16pt))
  curve(((710, 1856), (682, 1850), (654, 1846)), stroke: (paint: rgb("#9a94b0"), thickness: 16pt))
  curve(((652, 1846), (654, 1876), (650, 1904)), stroke: (paint: rgb("#9a94b0"), thickness: 16pt))
  // 焰细胞与排泄毛细管（右侧细丝与点）
  curve(((690, 1690), (720, 1700), (742, 1730), (748, 1780), (736, 1820), (712, 1850)),
        stroke: (paint: rgb("#b08a80"), thickness: 2.2pt))
  for k in range(8) {
    circ(700 + calc.rem(k * 31, 7) * 9, 1710 + calc.rem(k * 17, 9) * 14, 4.5, fill: rgb("#e8c4b8"), stroke: rgb("#8a5a4a"), sw: 1pt)
  }
  // 体侧小卵圆颗粒（左缘）
  for k in range(9) {
    ell(606 + 4 * calc.sin(k), 1700 + k * 20, 9, 13, fill: rgb("#b8a8b8"), stroke: rgb("#6f5f74"), sw: 1pt, ang: -18deg)
  }
  // 尾部（tan 色长柱）
  blob(((632, 1900), (668, 1900), (676, 1940), (680, 1990), (676, 2040), (672, 2100),
        (668, 2160), (660, 2226), (644, 2232), (632, 2180), (626, 2110), (622, 2040),
        (624, 1970), (626, 1928)), fill: rgb("#d8be88"), stroke: rgb("#7a6438"), sw: 2pt)
  // 尾鳍褶（左侧波浪薄膜）
  blob(((622, 2030), (604, 2060), (598, 2100), (606, 2140), (598, 2180), (606, 2216),
        (620, 2244), (640, 2250), (640, 2216), (634, 2170), (640, 2120), (634, 2070),
        (638, 2036)), fill: rgb("#ead8b0"), stroke: rgb("#9a845a"), sw: 1.4pt)
  for k in range(9) {
    draw.line(P(608 + 2 * calc.sin(k), 2060 + k * 20), P(636, 2058 + k * 20), stroke: (paint: rgb("#b09a6a"), thickness: 1pt))
  }

  // 尾蚴标注
  T(778, 1608, [口吸盘], size: 7pt, bold: true, anchor: "west")
  arw(772, 1616, 682, 1616)
  T(780, 1668, [咽], size: 7pt, bold: true, anchor: "west")
  arw(774, 1666, 672, 1660)
  T(796, 1708, [穿刺腺细胞], size: 6.2pt, bold: true, anchor: "west")
  T(796, 1740, [], size: 6.2pt, bold: true, anchor: "west")
  arw(790, 1722, 604, 1720)
  T(782, 1782, [肠], size: 7pt, bold: true, anchor: "west")
  arw(776, 1788, 704, 1790)
  T(782, 1822, [腹吸盘], size: 6.4pt, bold: true, anchor: "west")
  arw(776, 1828, 680, 1802)
  T(776, 1880, [排泄囊], size: 6.2pt, bold: true, anchor: "west")
  T(776, 1912, [], size: 6.2pt, bold: true, anchor: "west")
  arw(770, 1888, 666, 1874)
  T(772, 1976, [焰细胞], size: 7pt, bold: true, anchor: "west")
  arw(766, 1982, 712, 1982)
  T(742, 2048, [尾], size: 7pt, bold: true, anchor: "west")
  arw(736, 2050, 678, 2050)
  T(748, 2238, [尾鳍褶], size: 7pt, bold: true, anchor: "west")
  arw(742, 2242, 648, 2244)

  // ==================================================================
  // 面板 f：囊蚴形成 3 期 + 后囊蚴（metacercaria）内部构造
  // ==================================================================
  panelBox(1045, 1580, 1660, 2318)
  T(1058, 1602, [f], size: 14pt, bold: true)

  // ---- f1：圆形蓝色囊（左上，含两个吸盘） ----
  circ(1158, 1680, 70, fill: rgb("#a9d6de"), stroke: blueDark, sw: 2.4pt)
  circ(1158, 1680, 60, fill: rgb("#c6e6ec"), stroke: rgb("#4e96a4"), sw: 1.2pt)
  circ(1122, 1658, 26, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.8pt)
  for k in range(8) {
    let a = k * calc.pi / 4
    draw.line(P(1122 + 6 * calc.cos(a), 1658 + 6 * calc.sin(a)), P(1122 + 22 * calc.cos(a), 1658 + 22 * calc.sin(a)),
      stroke: (paint: rgb("#6fb4c0"), thickness: 1.4pt))
  }
  circ(1168, 1712, 26, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.8pt)
  circ(1168, 1712, 14, fill: rgb("#9fd2dc"), stroke: rgb("#174e5c"), sw: 1.4pt)
  cellCluster(1176, 1738, 28, 18, n: 14, seed: 51, rmin: 3, rmax: 6)
  cellCluster(1108, 1700, 16, 20, n: 8, seed: 52, rmin: 2.5, rmax: 5)

  // ---- f2：圆形蓝色囊（中上，含折叠的幼虫） ----
  circ(1348, 1648, 74, fill: rgb("#a9d6de"), stroke: blueDark, sw: 2.4pt)
  circ(1348, 1648, 64, fill: rgb("#c6e6ec"), stroke: rgb("#4e96a4"), sw: 1.2pt)
  // 折叠的幼虫体（深青弯曲带）
  cellCluster(1338, 1608, 30, 16, n: 10, seed: 53, rmin: 2.5, rmax: 5)
  curve(((1310, 1620), (1318, 1660), (1310, 1700), (1322, 1736)),
        stroke: (paint: organ, thickness: 9pt))
  curve(((1338, 1620), (1378, 1640), (1390, 1672), (1376, 1696), (1344, 1700), (1330, 1680)),
        stroke: (paint: organ, thickness: 9pt))
  circ(1366, 1660, 29, fill: rgb("#eef7f8"), stroke: blueDark, sw: 2.2pt)
  circ(1366, 1660, 18, fill: rgb("#bfe1e8"), stroke: blueDark, sw: 1.6pt)
  circ(1366, 1660, 7, fill: organ, stroke: none)
  // 顶端小孔
  circ(1348, 1580, 10, fill: rgb("#eef7f8"), stroke: blueDark, sw: 1.6pt)
  blob(((1362, 1576), (1380, 1580), (1374, 1594), (1360, 1590)), fill: blue, stroke: blueDark, sw: 1.4pt)

  // ---- f3：斜置长囊（右上，内含幼体 + 颗粒） ----
  blob(((1478, 1620), (1496, 1594), (1522, 1586), (1552, 1602), (1582, 1642), (1606, 1698),
        (1620, 1758), (1614, 1802), (1594, 1824), (1568, 1820), (1540, 1792), (1510, 1746),
        (1488, 1694), (1474, 1654)), fill: rgb("#c6e6ec"), stroke: blueDark, sw: 2pt)
  // 内部颗粒
  for k in range(34) {
    let a = k * 2.39996
    let rr = calc.sqrt(calc.rem(k * 37 + 5, 100) / 100)
    circ(1546 + rr * 34 * calc.cos(a) * 0.8, 1700 + rr * 88 * calc.sin(a),
      2 + 3 * calc.rem(k * 13, 5) / 5, fill: organ, stroke: none)
  }
  // 口吸盘（顶部）与腹吸盘环
  circ(1572, 1612, 22, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.8pt)
  circ(1572, 1612, 12, fill: rgb("#9fd2dc"), stroke: rgb("#174e5c"), sw: 1.4pt)
  circ(1566, 1688, 18, fill: rgb("#eef7f8"), stroke: blueDark, sw: 2pt)
  circ(1566, 1688, 10, fill: rgb("#bfe1e8"), stroke: blueDark, sw: 1.4pt)
  // 下部深青色大卵圆体
  ell(1508, 1762, 28, 36, fill: rgb("#2a7f92"), stroke: rgb("#174e5c"), sw: 1.8pt, ang: 24deg)
  curve(((1512, 1736), (1520, 1768), (1502, 1796)), stroke: (paint: rgb("#6fb4c0"), thickness: 3pt))

  // ---- 后囊蚴（大圆囊，底部） ----
  let fx = 1228
  let fy = 2072
  // 外层囊壁（灰）
  circ(fx, fy, 172, fill: rgb("#c9c9c4"), stroke: rgb("#7a7a74"), sw: 2.6pt)
  circ(fx, fy, 158, fill: rgb("#d9d9d2"), stroke: rgb("#9a9a92"), sw: 1.4pt)
  // 内层囊壁（tan）
  circ(fx, fy, 148, fill: rgb("#d8be88"), stroke: rgb("#8a7448"), sw: 2pt)
  circ(fx, fy, 134, fill: rgb("#e6d2a0"), stroke: rgb("#b09a68"), sw: 1.2pt)
  // 囊内排泄颗粒（深蓝灰色小椭圆，沿周缘分布）
  for k in range(26) {
    let a = k * 2 * calc.pi / 26 + 0.2
    let rr = 86 + 16 * calc.sin(k * 1.7)
    ell(fx + rr * calc.cos(a), fy + rr * calc.sin(a), 8, 11, fill: rgb("#5a6274"), stroke: rgb("#343a48"), sw: 0.8pt,
      ang: (a * 180deg / calc.pi) + 90deg)
  }
  for k in range(10) {
    let a = k * 2 * calc.pi / 10 + 1.1
    circ(fx + 62 * calc.cos(a), fy + 60 * calc.sin(a), 5, fill: rgb("#5a6274"), stroke: rgb("#343a48"), sw: 0.7pt)
  }
  // 口吸盘（左上）
  sucker(1230, 1978, 42, fill: rgb("#f6f1d8"))
  // 腹吸盘（右下）
  sucker(1318, 2112, 42, fill: rgb("#f6f1d8"))
  // 肠（自口吸盘向下的灰蓝盲管）
  curve(((1228, 2020), (1224, 2046), (1232, 2072), (1240, 2098)), stroke: (paint: rgb("#b4b0bc"), thickness: 20pt))
  curve(((1228, 2020), (1224, 2046), (1232, 2072), (1240, 2098)), stroke: (paint: rgb("#e8e4ec"), thickness: 10pt))
  // 排泄囊（紫灰色 Y 形）
  curve(((1216, 2120), (1208, 2168), (1204, 2212)), stroke: (paint: rgb("#b0a0bc"), thickness: 15pt))
  curve(((1216, 2120), (1234, 2150), (1248, 2190)), stroke: (paint: rgb("#b0a0bc"), thickness: 15pt))
  curve(((1216, 2120), (1192, 2128), (1168, 2144)), stroke: (paint: rgb("#b0a0bc"), thickness: 12pt))
  // 口吸盘周围的小棘
  for k in range(10) {
    let a = (k * 36) * calc.pi / 180
    draw.line(P(1230 + 44 * calc.cos(a), 1978 + 44 * calc.sin(a)),
      P(1230 + 52 * calc.cos(a), 1978 + 52 * calc.sin(a)), stroke: (paint: rgb("#5a4a24"), thickness: 1.4pt))
  }

  // 后囊蚴标注
  T(1500, 1970, [口吸盘], size: 7pt, bold: true, anchor: "west")
  arw(1494, 1968, 1290, 1964)
  T(1510, 2104, [包囊], size: 7pt, bold: true, anchor: "west")
  arw(1504, 2104, 1408, 2102)
  T(1500, 2176, [腹吸盘], size: 7pt, bold: true, anchor: "west")
  T(1500, 2192, [], size: 7pt, bold: true, anchor: "west")
  arw(1494, 2118, 1372, 2120)
})
