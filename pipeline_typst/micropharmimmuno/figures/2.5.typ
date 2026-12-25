// =====================================================================
// 图 2.5 —— 原核生物的包涵体(prokaryote inclusion bodies)：
//   (a) 细菌细胞内多个白色储藏颗粒（TEM，比例 600 nm）；
//   (b) 链状排列的球菌（光学显微镜，比例 10 µm）；
//   (c) 细胞内大块储藏物 + 边缘颗粒（TEM，比例 2 µm）；
//   (d) 细菌横切面：CW 细胞壁、GV 气泡、V 异染粒（比例 2 µm）；
//   (e) 丝状体及其上的颗粒（TEM，比例 500 nm / 50 nm）
// 原图：2.5.jpg（884×610）；电镜/显微照片为矢量示意（灰度）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 884
#let H = 610
#let k = kit(W, H, wcm: 13.6)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.6cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

// 灰度 TEM 面板（细微噪声背景）
#let tempanel(x0, y0, x1, y1, base: rgb("#b8b8b8")) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: base, stroke: st(rgb("#8a8a8a"), 1.2pt))
  for i in range(40) {
    circle(x0 + 3 + calc.rem(i * 37, x1 - x0 - 6), y0 + 3 + calc.rem(i * 53, y1 - y0 - 6), 1.2, fill: rgb("#a8a8a8"), stroke: none)
  }
}

// 比例尺
#let scalebar(x0, y, len, lab) = {
  draw.line(P(x0, y), P(x0 + len, y), stroke: st(ink, 1.8pt))
  draw.line(P(x0, y - 5), P(x0, y + 5), stroke: st(ink, 1.8pt))
  draw.line(P(x0 + len, y - 5), P(x0 + len, y + 5), stroke: st(ink, 1.8pt))
  txt(x0 + len / 2, y + 14, text(size: 8.6pt, lab))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(440, 18, [原核生物包涵体], size: 10.6pt)

  // ================= (a) 含白色储藏颗粒的细胞 =================
  tempanel(6, 48, 252, 274)
  for (bx, by, rx, ry, rot) in ((44, 84, 24, 16, -10deg), (100, 74, 24, 15, 6deg), (160, 80, 26, 16, -4deg),
                                 (220, 76, 20, 14, 10deg), (74, 132, 25, 16, 8deg), (130, 120, 24, 15, -8deg),
                                 (190, 126, 26, 16, 5deg), (40, 176, 22, 15, 10deg), (98, 178, 26, 16, -6deg),
                                 (160, 174, 24, 15, 0deg), (216, 166, 22, 15, -8deg), (58, 224, 23, 15, 4deg),
                                 (116, 224, 25, 15, -4deg), (180, 220, 24, 15, 8deg), (232, 212, 18, 13, 0deg),
                                 (150, 250, 20, 12, -4deg)) {
    // 细胞轮廓（深灰，浅边）
    let cp = ()
    for i in range(14) {
      let a = i * 25.7deg
      let px = rx * calc.cos(a)
      let py = ry * calc.sin(a)
      cp.push((bx + px * calc.cos(rot) - py * calc.sin(rot), by + px * calc.sin(rot) + py * calc.cos(rot)))
    }
    curve(cp, fill: rgb("#6a6a6a"), stroke: st(rgb("#e8e8e8"), 1.6pt), close: true)
    // 内部白色储藏颗粒（3–5 个）
    for j in range(4) {
      let a = j * 90deg + (bx + by) * 1deg
      circle(bx + rx * 0.35 * calc.cos(a), by + ry * 0.3 * calc.sin(a), 4.6, fill: rgb("#f8f8f8"), stroke: st(rgb("#3a3a3a"), 0.8pt))
    }
  }
  scalebar(188, 244, 40, [600 nm])
  txt(130, 300, [(a)], size: 9pt)

  // ================= (b) 链状球菌（明视野）=================
  draw.rect(P(290, 48), P(532, 274), fill: rgb("#fbfbf8"), stroke: st(rgb("#8a8a8a"), 1.2pt))
  // 以折线链形式分布的深色小球菌
  let chain(pts) = {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      let n = 11
      for j in range(n) {
        let t = j / n
        circle(a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t, 3.2,
               fill: rgb("#2a2a2a"), stroke: st(rgb("#8a8a8a"), 0.8pt))
      }
    }
  }
  chain(((318, 74), (360, 88), (392, 126), (372, 158), (410, 156), (430, 120)))
  chain(((340, 106), (350, 140), (338, 170), (356, 204)))
  chain(((396, 168), (420, 196), (448, 190), (470, 160)))
  chain(((430, 126), (462, 104), (496, 120), (504, 152), (488, 178)))
  chain(((360, 224), (392, 242), (424, 226), (452, 240), (486, 226)))
  chain(((318, 92), (330, 140), (318, 180)))
  scalebar(452, 240, 42, [10 µm])
  txt(410, 300, [(b)], size: 9pt)

  // ================= (c) 单细胞（大块灰储藏物 + 底部白颗粒）=================
  tempanel(574, 48, 878, 274, base: rgb("#9a9a9a"))
  // 细胞（卵圆，被厚壁/荚膜环）
  curve(((700, 68), (780, 66), (836, 104), (856, 164), (840, 228), (782, 262), (700, 264),
         (652, 224), (636, 162), (654, 100)),
        fill: rgb("#b0b0b0"), stroke: st(rgb("#e0e0e0"), 4pt), close: true)
  curve(((696, 84), (770, 82), (820, 114), (838, 166), (824, 214), (774, 244), (700, 246),
         (662, 212), (650, 162), (664, 108)),
        fill: rgb("#7a7a7a"), stroke: st(rgb("#5a5a5a"), 1.6pt), close: true)
  // 中央大块深灰储藏物
  curve(((700, 110), (760, 104), (800, 130), (806, 176), (786, 210), (730, 216), (686, 190), (674, 148)),
        fill: rgb("#5a5a5a"), stroke: st(rgb("#3a3a3a"), 1.4pt), close: true)
  // 底部白色小颗粒（5 个）
  for (dx, dy, r) in ((704, 228, 8), (724, 232, 9), (746, 230, 9), (766, 226, 8), (784, 222, 7)) {
    circle(dx, dy, r, fill: rgb("#fbfbfb"), stroke: st(rgb("#2a2a2a"), 1.2pt))
  }
  // 外周散在小细胞（背景）
  for (bx, by, r) in ((600, 84, 7), (860, 94, 7), (598, 190, 6), (866, 190, 7)) {
    circle(bx, by, r, fill: rgb("#8a8a8a"), stroke: st(rgb("#5a5a5a"), 1pt))
  }
  scalebar(584, 242, 46, [2 µm])
  txt(720, 300, [(c)], size: 9pt)

  // ================= (d) 细菌横切面：CW / GV / V =================
  tempanel(6, 324, 264, 566, base: rgb("#b0b0b0"))
  // 细胞轮廓（横切椭圆，厚波纹壁）
  let cellw = ()
  for i in range(34) {
    let a = i * 360 / 34 * 1deg
    let rr = 1 + 0.045 * calc.sin(i * 2.1)
    cellw.push((126 + 118 * rr * calc.cos(a), 444 + 92 * rr * calc.sin(a)))
  }
  curve(cellw, fill: rgb("#c8c8c8"), stroke: st(rgb("#4a4a4a"), 3pt), close: true)
  // 细胞壁细波纹带
  curve(cellw, fill: none, stroke: st(rgb("#7a7a7a"), 10pt))
  curve(cellw, fill: rgb("#c8c8c8"), stroke: st(rgb("#e8e8e8"), 4pt), close: true)
  // 内部细胞质（颗粒状）
  curve(((52, 430), (100, 370), (170, 362), (224, 396), (236, 450), (210, 502), (150, 524), (86, 506), (48, 470)),
        fill: rgb("#8a8a8a"), stroke: st(rgb("#5a5a5a"), 1.6pt), close: true)
  for i in range(60) {
    circle(60 + calc.rem(i * 37, 166), 374 + calc.rem(i * 53, 140), 1.8, fill: rgb("#6a6a6a"), stroke: none)
  }
  // 气泡 GV（右侧较浅区，成簇）
  for (dx, dy, r) in ((196, 420, 14), (204, 458, 15), (186, 486, 12), (214, 392, 10), (166, 500, 10)) {
    circle(dx, dy, r, fill: rgb("#b0b0b0"), stroke: st(rgb("#5a5a5a"), 1.6pt))
  }
  // 异染粒 V（中央白色亮颗粒，成对）
  circle(108, 434, 9, fill: rgb("#fbfbfb"), stroke: st(rgb("#2a2a2a"), 1.4pt))
  circle(122, 438, 7, fill: rgb("#fbfbfb"), stroke: st(rgb("#2a2a2a"), 1.4pt))
  // 标注 CW / GV / V
  txt(172, 336, [顺时针], size: 9pt)
  txt(232, 372, [GV], size: 9pt)
  txt(100, 404, [V], size: 9pt)
  scalebar(14, 548, 46, [2 µm])
  txt(132, 592, [(d)], size: 9pt)

  // ================= (e) 丝状体及颗粒（上下两幅）=================
  // 上：丝状体（带状）上散在深色小点
  draw.rect(P(330, 324), P(474, 452), fill: rgb("#c8c8c8"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  // 丝状体（弯带）
  curve(((336, 398), (370, 380), (404, 362), (436, 366), (462, 392)), stroke: st(rgb("#e8e8e8"), 34pt))
  curve(((336, 398), (370, 380), (404, 362), (436, 366), (462, 392)), stroke: st(rgb("#d0d0d0"), 28pt))
  // 中央深色颗粒链
  for i in range(18) {
    let t = i / 17
    circle(344 + t * 116, 396 - 30 * calc.sin(t * calc.pi) + 4 * t, 3, fill: rgb("#4a4a4a"), stroke: none)
  }
  scalebar(338, 424, 56, [500 nm])
  // 下：高倍颗粒链（深色方块状颗粒排成行）
  draw.rect(P(330, 462), P(474, 566), fill: rgb("#c0c0c0"), stroke: st(rgb("#8a8a8a"), 1.4pt))
  curve(((336, 522), (380, 504), (430, 500), (470, 512)), stroke: st(rgb("#e0e0e0"), 22pt))
  for i in range(9) {
    let t = i / 8
    let x = 348 + t * 112
    let y = 518 - 14 * calc.sin(t * calc.pi) + 4 * t
    draw.rect(P(x - 5, y - 7), P(x + 5, y + 7), fill: rgb("#4a4a4a"), stroke: st(rgb("#2a2a2a"), 1pt))
  }
  scalebar(382, 546, 40, [50 nm])
  txt(408, 592, [(e)], size: 9pt)
})
