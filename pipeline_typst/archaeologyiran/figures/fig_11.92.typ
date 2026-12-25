// =====================================================================
// 图 11.92 —— 松戈尔（Songhor）地区河流—聚落分布图与 17 条河谷横剖面
// 原图：figures/fig_11.92.jpg（921×467）
// 说明：左侧为流域边界（粗黑线）、水系（蓝线）、城镇中心/乡村中心与遗址点；
//       左下角图例与比例尺；右侧 17 幅河谷横剖面示意（编号 1–17）。
//       地图边界与河流按原图位置近似描绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 921
#let H = 467
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let blue = rgb("#2f8fd0")

// 折线
#let pl(pts, stroke: black, th: 0.6pt, dash: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none {
    draw.line(..arr, stroke: (paint: stroke, thickness: th))
  } else {
    draw.line(..arr, stroke: (paint: stroke, thickness: th, dash: dash))
  }
}
// 文字
#let t(x, y, s, s1: 6.4pt, w: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: s1, weight: w)[#s], anchor: anchor)
}
// 实心三角（遗址点）
#let tri(x, y, sz: 3.4) = {
  draw.line(P(x - sz, y + sz), P(x, y - sz), P(x + sz, y + sz), close: true, fill: black, stroke: none)
}
// 乡村中心（小圆）
#let rural(x, y) = {
  draw.circle(P(x, y), radius: 3.6 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.circle(P(x, y), radius: 1.5 * u, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 流域边界（粗黑线） ----------------
  let bnd = (
    (180, 25), (222, 20), (258, 28), (288, 21), (312, 34), (340, 42), (360, 56),
    (354, 80), (372, 92), (398, 80), (426, 64), (456, 74), (470, 96), (465, 120),
    (480, 158), (476, 190), (446, 196), (440, 226), (420, 246), (402, 270),
    (392, 296), (352, 320), (312, 316), (292, 300), (272, 316), (232, 320),
    (192, 300), (162, 280), (142, 296), (112, 300), (86, 282), (76, 260),
    (96, 244), (86, 220), (62, 212), (36, 204), (26, 180), (46, 160),
    (30, 140), (46, 120), (72, 114), (92, 110), (126, 104), (150, 90),
    (160, 70), (172, 46),
  )
  pl(bnd, th: 1.0pt)

  // ---------------- 河流（蓝线） ----------------
  // 主干（自西向东汇流）
  let main1 = ((46, 140), (70, 142), (100, 146), (132, 150), (152, 150), (176, 158), (196, 170), (218, 176), (244, 166), (270, 150), (292, 155))
  let main2 = ((292, 155), (320, 160), (344, 164), (370, 160), (396, 166), (424, 168), (452, 176))
  // 北部支流
  let b1 = ((176, 158), (188, 128), (194, 106), (198, 88))
  let b2 = ((214, 175), (228, 140), (236, 112), (240, 88))
  let b3 = ((244, 166), (262, 130), (272, 106), (278, 82))
  let b4 = ((292, 155), (308, 122), (314, 95), (316, 72))
  let b5 = ((344, 164), (350, 130), (346, 100), (352, 82))
  let b6 = ((370, 160), (388, 130), (400, 108), (404, 92))
  // 南部支流
  let s1 = ((270, 150), (262, 188), (250, 218), (260, 242), (262, 258), (256, 282))
  let s2 = ((262, 188), (238, 204), (218, 214), (204, 222))
  let s3 = ((332, 162), (336, 192), (334, 216), (342, 240))
  let s4 = ((196, 170), (176, 190), (160, 206), (150, 222))
  let s5 = ((370, 160), (374, 190), (364, 210), (356, 228))
  let s6 = ((350, 196), (372, 180), (394, 190), (412, 204))
  let s7 = ((292, 214), (316, 230), (332, 248), (340, 266))
  for r in (main1, main2, b1, b2, b3, b4, b5, b6, s1, s2, s3, s4, s5, s6, s7) {
    pl(r, stroke: blue, th: 0.7pt)
  }

  // ---------------- 城镇中心 / 乡村中心 / 遗址点 ----------------
  // 城镇中心（较大黑圆）
  draw.circle(P(320, 226), radius: 5.2 * u, fill: black, stroke: none)
  // 乡村中心
  for q in ((152, 150), (292, 155), (370, 160), (400, 200), (212, 220), (62, 226), (262, 258), (360, 292), (150, 222)) {
    rural(q.at(0), q.at(1))
  }
  // 遗址三角形（按原图散布位置）
  let sites = (
    (132, 110), (170, 120), (200, 60), (228, 45), (255, 60), (280, 78), (300, 62),
    (322, 100), (338, 110), (360, 95), (390, 68), (410, 80), (430, 95), (444, 120),
    (470, 145), (452, 160), (430, 175), (405, 140), (380, 130), (340, 140),
    (300, 130), (270, 112), (240, 100), (210, 120), (180, 100), (150, 130),
    (100, 180), (80, 160), (60, 150), (110, 220), (140, 240), (160, 260),
    (185, 275), (200, 260), (230, 280), (250, 295), (285, 270), (300, 240),
    (310, 205), (355, 215), (380, 210), (395, 235), (410, 250), (420, 225),
    (380, 280), (350, 300), (320, 290), (290, 310), (245, 310), (170, 290),
    (100, 270), (360, 170), (335, 185), (300, 180), (270, 195), (240, 205),
    (190, 210), (120, 160), (95, 130), (70, 120), (390, 300), (400, 320),
  )
  for p in sites {
    tri(p.at(0), p.at(1))
  }

  // ---------------- 地名标注 ----------------
  t(152, 140, "Agah", s1: 6.6pt)
  t(292, 145, "Gayrod", s1: 6.6pt)
  t(372, 150, "Bayaleh", s1: 6.6pt)
  t(400, 190, "Ab Barik", s1: 6.6pt)
  t(320, 212, "Songhor", s1: 8.2pt)
  t(212, 210, "Satar", s1: 6.6pt)
  t(262, 268, "萨拉卜", s1: 6.6pt)
  t(92, 232, "Kayan", s1: 6.2pt)
  t(384, 292, "Phasilal", s1: 6.2pt, anchor: "east")

  // ---------------- 图例 ----------------
  let lx = 28
  draw.circle(P(lx, 258), radius: 4.6 * u, fill: black, stroke: none)
  t(lx + 12, 258, "Township 中心", s1: 6.2pt, anchor: "west")
  draw.circle(P(lx, 274), radius: 3.4 * u, fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.circle(P(lx, 274), radius: 1.4 * u, fill: black, stroke: none)
  t(lx + 12, 274, "乡村 centres", s1: 6.2pt, anchor: "west")
  draw.line(P(lx - 8, 290), P(lx + 8, 290), stroke: (paint: blue, thickness: 0.8pt))
  t(lx + 12, 290, "河", s1: 6.2pt, anchor: "west")
  tri(lx, 306, sz: 3.2)
  t(lx + 12, 306, "遗址", s1: 6.2pt, anchor: "west")

  // ---------------- 比例尺 ----------------
  let sx = 56
  let sy = 332
  let seg = 22
  for i in range(0, 5) {
    let fill = if calc.even(i) { black } else { white }
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 5), fill: fill, stroke: (paint: black, thickness: 0.4pt))
  }
  t(sx, sy - 10, "0", s1: 6pt)
  t(sx + 2 * seg, sy - 10, "3", s1: 6pt)
  t(sx + 3 * seg, sy - 10, "6", s1: 6pt)
  t(sx + 5 * seg + 4, sy - 10, "12 km", s1: 6pt, anchor: "west")

  // ---------------- 右侧 17 幅河谷剖面 ----------------
  // 每幅：一条水平基线 + 两侧谷坡曲线；一侧谷坡以黑色实心表示
  let prof(x, y, num, kind) = {
    let w = 82
    let h = 26
    // 基线
    draw.line(P(x, y), P(x + w, y), stroke: (paint: black, thickness: 0.45pt))
    // 谷坡：kind 1 = 左坡黑，2 = 右坡黑，3 = 两坡黑/平底
    if kind == 1 {
      draw.line(P(x + 4, y), P(x + 10, y - h), P(x + 16, y - h + 2), P(x + 22, y), close: true, fill: black, stroke: none)
      draw.line(P(x + w - 10, y), P(x + w - 8, y - h + 4), P(x + w - 2, y - h), stroke: (paint: black, thickness: 0.45pt))
    } else if kind == 2 {
      draw.line(P(x + 12, y), P(x + 18, y - h + 3), P(x + 26, y - h), P(x + w - 4, y - h + 2), P(x + w - 2, y), close: true, fill: black, stroke: none)
      draw.line(P(x + 4, y), P(x + 8, y - h + 6), P(x + 12, y), stroke: (paint: black, thickness: 0.45pt))
    } else {
      draw.line(P(x + 4, y), P(x + 12, y - h + 4), P(x + 20, y - h + 8), stroke: (paint: black, thickness: 0.45pt))
      draw.line(P(x + 24, y), P(x + w - 26, y - h + 2), P(x + w - 14, y - h + 6), P(x + w - 4, y), close: true, fill: black, stroke: none)
      draw.line(P(x + w - 10, y), P(x + w - 2, y - h), stroke: (paint: black, thickness: 0.45pt))
    }
    // 编号（斜体，置于剖面右端）
    draw.content(P(x + w + 6, y - 4), text(size: 7.0pt, style: "italic")[#num], anchor: "west")
  }

  // 3 列 × 6 行，最后一行仅 2 幅（16、17）
  let cols = (560, 704, 838)
  let rows = (46, 100, 164, 214, 276, 344)
  let kinds = (
    (2, 3, 1),
    (1, 2, 2),
    (2, 1, 3),
    (1, 3, 2),
    (1, 1, 2),
    (1, 3, 0),
  )
  let nums = (
    (1, 2, 3),
    (4, 5, 6),
    (7, 8, 9),
    (10, 11, 12),
    (13, 14, 15),
    (16, 17, 0),
  )
  for r in range(0, 6) {
    for c in range(0, 3) {
      let n = nums.at(r).at(c)
      if n != 0 {
        prof(cols.at(c), rows.at(r), n, kinds.at(r).at(c))
      }
    }
  }
  // 右上方小比例尺
  draw.line(P(830, 22), P(866, 22), stroke: (paint: black, thickness: 0.5pt))
  t(828, 16, "0", s1: 5pt)
  t(866, 16, "km", s1: 5pt)
})