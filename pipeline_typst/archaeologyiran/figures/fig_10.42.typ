// =====================================================================
// 图 10.42 —— 墓葬/灰坑发掘平面图与现场照片（人骨堆、陶器与陶容器）
// 原图：figures/fig_10.42.jpg（864×382）
// 说明：左为 2 m 方格发掘平面：倾斜方格网，密布结构线、陶容器（圆圈内三角）、
//       陶片/陶器（黑色小器形）与人骨堆（排线块），并有编号；右为发掘现场
//       黑白照片（台阶式探方壁、砌块与散落人骨）。左下附图例
//       （Pottery Containers / Pottery / Mass of Human Bone）与 0–2–5 m 比例尺；
//       指向北的指北针。照片以灰阶矢量示意近似重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 864
#let H = 382
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1c1c1c")
#let soft = rgb("#888888")

// 暖色纸面底（整幅）
#let paper = rgb("#f4efe2")

// 陶容器符号：小圆内含三角
#let potcont(x, y, r: 5) = {
  draw.circle(P(x, y), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(close: true, P(x - r * 0.5, y + r * 0.4), P(x + r * 0.5, y + r * 0.4), P(x, y - r * 0.5),
    fill: ink, stroke: (paint: ink, thickness: 0.5pt))
}
// 陶器（黑色小罐形）
#let pot(x, y, s: 5) = {
  draw.line(close: true, P(x - s * 0.6, y - s * 0.8), P(x + s * 0.6, y - s * 0.8),
    P(x + s * 0.8, y - s * 0.1), P(x + s * 0.5, y + s * 0.8), P(x - s * 0.5, y + s * 0.8),
    P(x - s * 0.8, y - s * 0.1), fill: ink, stroke: none)
}
// 人骨堆：小排线块
#let bones(x, y, w: 8, h: 6) = {
  draw.line(close: true, P(x - w, y - h), P(x + w, y - h), P(x + w, y + h), P(x - w, y + h),
    fill: rgb("#ddd6c4"), stroke: (paint: ink, thickness: 0.5pt))
  for i in range(4) {
    draw.line(P(x - w + i * 4 - 2, y - h + 1), P(x - w + i * 4, y + h - 1), stroke: (paint: ink, thickness: 0.45pt))
  }
}
// 结构线（墙面/沟槽小条）
#let struct(x0, y0, x1, y1, th: 1.0pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: th))
}
// 编号小字
#let lbl(x, y, s, sz: 6.2pt) = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)

  // ==================== 左：发掘平面 ====================
  // 倾斜方格网（-16°，2 m 格网，示意）
  let ox = 6
  let oy = 150
  let ang = -16deg
  let cs = calc.cos(ang)
  let sn = calc.sin(ang)
  let csx = 31
  let csy = 29
  let gridpt(i, j) = (ox + i * csx * cs - j * csy * sn, oy + i * csx * sn + j * csy * cs)
  // 网格线
  for j in range(0, 9) {
    let a = gridpt(0, j + 1)
    let b = gridpt(9, j + 1)
    if b.at(1) < 380 {
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: soft, thickness: 0.45pt))
    }
  }
  for i in range(0, 10) {
    let a = gridpt(i, 0)
    let b = gridpt(i, 9)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: soft, thickness: 0.45pt))
  }
  // 下部倾斜探方块的外缘线（原图下半部独立倾斜的探方带）
  struct(8, 262, 300, 381, th: 0.9pt)
  struct(300, 300, 332, 352, th: 0.9pt)
  // 结构遗迹：上部一带小墙/灰沟（大量）
  let walls = ((22, 132, 55, 142), (58, 118, 82, 126), (88, 128, 120, 140), (126, 112, 150, 122),
    (156, 122, 178, 130), (188, 108, 214, 116), (220, 118, 244, 124),
    (30, 148, 50, 156), (66, 140, 92, 150), (100, 150, 128, 158), (138, 142, 160, 150),
    (172, 136, 200, 146), (212, 132, 236, 140), (250, 128, 272, 138),
    (44, 160, 72, 166), (86, 162, 110, 170), (124, 166, 148, 174), (164, 158, 186, 166),
    (204, 152, 228, 160), (244, 148, 264, 156),
    (36, 172, 58, 180), (78, 176, 98, 184), (118, 178, 140, 186), (158, 172, 176, 180),
    (222, 170, 244, 180), (262, 166, 286, 176),
    // 中部斜向结构
    (30, 200, 52, 186), (64, 208, 86, 192), (102, 214, 122, 198), (140, 216, 162, 200),
    (178, 222, 200, 206), (218, 228, 240, 212), (258, 234, 280, 218),
    (60, 240, 84, 228), (100, 248, 124, 234), (142, 254, 164, 240),
    (182, 258, 206, 244), (222, 264, 246, 250), (262, 268, 286, 254),
    // 下部短墙
    (70, 286, 92, 290), (112, 292, 134, 296), (150, 298, 172, 302),
    (190, 304, 212, 308), (230, 310, 252, 314),
    (84, 320, 108, 322), (132, 326, 156, 328), (180, 330, 204, 332),
    (226, 338, 250, 340), (270, 346, 294, 348),
    (110, 356, 134, 358), (158, 362, 180, 364), (206, 366, 228, 368))
  for w in walls { struct(w.at(0), w.at(1), w.at(2), w.at(3), th: 0.75pt) }
  // 圆圈（柱洞/坑）
  let circs = ((70, 152, 7), (132, 138, 6), (196, 142, 6), (242, 160, 7), (46, 216, 6),
    (116, 228, 7), (176, 240, 6), (230, 244, 7), (94, 300, 6), (150, 310, 7),
    (212, 322, 6), (256, 352, 6), (40, 300, 5), (128, 340, 5))
  for c in circs {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2) * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  }
  // 陶容器与陶器符号（散布）
  for (x, y) in ((84, 144), (150, 154), (208, 168), (58, 190), (120, 196), (176, 206),
    (234, 216), (96, 232), (152, 242), (214, 252), (270, 260), (78, 272), (140, 280),
    (200, 290), (248, 300)) {
    potcont(x, y, r: 4.2)
  }
  for (x, y) in ((102, 134), (166, 144), (224, 156), (70, 170), (128, 180), (186, 188),
    (244, 200), (40, 240), (108, 258), (166, 266), (228, 276), (60, 310), (120, 320),
    (176, 334), (240, 344)) {
    pot(x, y, s: 4.2)
  }
  // 人骨堆（排线块）
  for (x, y) in ((118, 208), (160, 222), (204, 236), (88, 246), (146, 262), (200, 272)) {
    bones(x, y, w: 7, h: 5)
  }
  // 编号（示例性小字，位置与原图大致对应）
  let nums = (("85", 66, 34), ("82", 120, 30), ("86", 168, 92), ("72", 214, 62),
    ("76", 48, 100), ("71", 84, 112), ("81", 250, 100), ("79", 280, 120),
    ("73", 40, 132), ("77", 140, 120), ("83", 200, 118))
  for (s, x, y) in nums { lbl(x, y, s) }

  // 图例（左下）
  potcont(208, 310, r: 5)
  draw.content(P(216, 310), text(size: 7.0pt)[陶器 容器], anchor: "west")
  pot(208, 338, s: 5)
  draw.content(P(216, 338), text(size: 7.0pt)[陶器], anchor: "west")
  bones(208, 364, w: 8, h: 6)
  draw.content(P(216, 364), text(size: 7.0pt)[质量 的 人类 骨], anchor: "west")
  // 比例尺与指北针
  let bx = 108
  let bw = 42
  draw.rect(P(bx, 366), P(bx + 2 * bw, 372), fill: black, stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(bx, 366), P(bx + bw, 372), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(bx, 366), P(bx + 2 * bw, 372), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  lbl(bx + 2, 357, "0")
  lbl(bx + bw, 357, "2")
  lbl(bx + 2 * bw + 8, 357, "5m")
  // 指北针
  draw.content(P(288, 330), text(size: 8pt)[N], anchor: "center")
  draw.line(close: true, P(288, 338), P(295, 362), P(288, 355), fill: black, stroke: none)
  draw.line(close: true, P(288, 338), P(281, 362), P(288, 355), fill: white, stroke: (paint: ink, thickness: 0.6pt))

  // ==================== 右：发掘现场照片（灰阶矢量示意） ====================
  // 背景暗部（探方壁/阴影）
  draw.rect(P(334, 0), P(864, 382), fill: rgb("#8e8a7e"), stroke: none)
  // 远处台阶式平台（左上方浅色台阶）
  draw.line(close: true, P(360, 22), P(650, 12), P(700, 18), P(690, 50), P(650, 46), P(360, 56),
    fill: rgb("#cfc7b2"), stroke: (paint: rgb("#6f6a5c"), thickness: 0.7pt))
  draw.line(close: true, P(350, 56), P(655, 46), P(652, 62), P(350, 72),
    fill: rgb("#b7ae98"), stroke: (paint: rgb("#6f6a5c"), thickness: 0.6pt))
  draw.line(close: true, P(350, 72), P(650, 62), P(648, 78), P(352, 88),
    fill: rgb("#a39a84"), stroke: (paint: rgb("#6f6a5c"), thickness: 0.6pt))
  // 左侧台阶（纵向下降的砌块台阶）
  for i in range(5) {
    draw.line(close: true, P(336, 40 + i * 22), P(382, 36 + i * 22), P(384, 52 + i * 22), P(338, 56 + i * 22),
      fill: if calc.even(i) { rgb("#bdb49e") } else { rgb("#9c937e") },
      stroke: (paint: rgb("#5f5a4e"), thickness: 0.6pt))
  }
  // 后壁（上部横带砌块纹理）
  draw.rect(P(384, 88), P(760, 150), fill: rgb("#a9a08a"), stroke: none)
  for i in range(6) {
    for j in range(3) {
      draw.line(P(388 + i * 62 + (calc.rem(j, 2)) * 20, 90 + j * 20), P(440 + i * 62 + (calc.rem(j, 2)) * 20, 90 + j * 20),
        stroke: (paint: rgb("#7d7562"), thickness: 0.6pt))
    }
  }
  // 光照地面（探方底）
  draw.line(close: true, P(384, 150), P(760, 150), P(830, 240), P(790, 360), P(360, 360), P(336, 250),
    fill: rgb("#cdc4ac"), stroke: none)
  // 光亮带（斜照）
  draw.line(close: true, P(384, 150), P(560, 150), P(620, 260), P(420, 300), P(360, 250),
    fill: rgb("#ddd6c2"), stroke: none)
  // 右侧探方壁（暗灰、纵向阴影）
  draw.line(close: true, P(760, 150), P(830, 240), P(864, 240), P(864, 372), P(790, 360),
    fill: rgb("#6b6759"), stroke: none)
  // 右下平台（浅色砌块）
  draw.line(close: true, P(790, 360), P(864, 330), P(864, 382), P(760, 382),
    fill: rgb("#d3cbb5"), stroke: (paint: rgb("#6f6a5c"), thickness: 0.7pt))
  draw.line(P(800, 366), P(860, 342), stroke: (paint: rgb("#8a8370"), thickness: 0.7pt))
  // 散落的人骨（大量短骨棒与头骨圆）
  let sb = ((430, 220), (452, 230), (476, 218), (498, 238), (520, 226), (544, 240), (566, 228),
    (590, 244), (612, 232), (636, 246), (658, 236), (680, 250), (702, 240),
    (444, 262), (470, 270), (494, 258), (518, 276), (542, 266), (566, 282),
    (590, 272), (614, 288), (638, 278), (662, 292), (686, 282), (710, 296),
    (462, 302), (488, 310), (512, 300), (536, 318), (560, 308), (584, 322),
    (608, 312), (632, 328), (656, 318), (680, 332), (704, 322), (728, 338))
  for (x, y) in sb {
    draw.line(P(x - 8, y + 3), P(x + 9, y - 4), stroke: (paint: rgb("#efe7d2"), thickness: 1.7pt))
    draw.circle(P(x - 9, y + 4), radius: 2.4 * L, fill: rgb("#e6dcc4"), stroke: none)
    draw.circle(P(x + 10, y - 4), radius: 2.4 * L, fill: rgb("#e6dcc4"), stroke: none)
  }
  // 几处较大的头骨/盆骨（简化椭圆）
  for (x, y) in ((512, 246), (600, 250), (660, 300), (548, 290)) {
    draw.line(close: true, ..range(16).map(k => {
      let a = k * 22.5deg
      P(x + 9 * calc.cos(a), y + 6 * calc.sin(a))
    }), fill: rgb("#f1e9d6"), stroke: (paint: rgb("#8f8874"), thickness: 0.6pt))
  }
  // 上部与周边的碎石/土块阴影（点斑）
  let st = 7
  for k in range(70) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    draw.circle(P(660 + fx * 160, 60 + fy * 60), radius: (1.5 + fx * 2) * L,
      fill: rgb("#6f6a5c"), stroke: none)
  }
  for k in range(60) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    draw.circle(P(360 + fx * 420, 260 + fy * 100), radius: (1.2 + fy * 2) * L,
      fill: rgb("#a39a84"), stroke: none)
  }
})
